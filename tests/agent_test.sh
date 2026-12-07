#!/usr/bin/env bash
# Run five tasks with one agent in a scratch copy of the starter, then check the
# results with grep, not with the agent's own report.
#
#   bash tests/agent_test.sh <agent> [model]
#
#   agent: claude | pi | codex | opencode | agy
#   TESTS="t1 t2" runs a subset (t1 t2 t3 t4 t5); RETRY_AFTER_LIMIT=1 waits for a provider's
#   rate-limit reset and reruns the tests it refused; AGENT_TIMEOUT sets seconds per task (default 900)
#   model: optional, in the agent's own format, e.g. for pi
#          nvidia/thinkingmachines/inkling-2-small  or  openrouter/<id>:free
#
# T1 rules     the agent knows the rules in AGENTS.md and where the skill is
# T2 DOI       a CrossRef lookup through paper-search MCP returns the right record
# T3 summary   convert an arXiv paper with page markers and summarise it; every
#              decimal number in the summary must appear in the converted text
# T4 verify    check a summary with three planted errors (a changed unit, a wrong page,
#              an invented number) against the paper, fix it and log the checks
# T5 relevance score a summary against a filled-in topic file (docs/example/1-topic/topic.md);
#              tests/relevance_check.py compares the scores with ours, within 1 point
#
# Each task prints its time and, where the agent reports it, tokens in (of which cached)
# and out; the last line sums them. Every agent here reports tokens (the script needs jq).
#
# The scratch copy is in ${TMPDIR:-/tmp}; the agent runs there, so it cannot touch your
# repository. Logs stay in the scratch copy. Run it from a plain terminal: an agent
# started from inside another agent's session may have its tool calls refused.
set -u
agent=${1:?usage: tests/agent_test.sh <claude|pi|codex|opencode|agy> [model]}
model=${2:-}
repo=$(cd "$(dirname "$0")/.." && pwd)
tmp=${TMPDIR:-/tmp}; work=$(mktemp -d "${tmp%/}/lit-review-test-$agent-XXXX")
arxiv=2511.04427            # He et al. 2025, Speed at the Cost of Quality (open on arXiv)
limit=${AGENT_TIMEOUT:-900} # seconds per task
only=" ${TESTS:-t1 t2 t3 t4 t5} "    # e.g. TESTS="t1 t2" for a quick run without the summary
want() { case "$only" in *" $1 "*) return 0;; *) return 1;; esac; }
# time each task and count its tokens, so models can be compared
secs_all=0; tin_all=0; tcache_all=0; tout_all=0; cost_all=0; counted=0
timed() {
  local t0=$(date +%s) secs u log=$1
  run "$@"
  secs=$(( $(date +%s) - t0 )); secs_all=$((secs_all + secs))
  u=$(usage "$log")     # "in cached out cost", empty when the agent does not report it
  if [ "$(echo $u | wc -w)" -eq 4 ]; then
    set -- $u
    tin_all=$((tin_all + $1)); tcache_all=$((tcache_all + $2)); tout_all=$((tout_all + $3))
    cost_all=$(awk "BEGIN{print $cost_all + $4}"); counted=1
    echo "        ($secs s · tokens in $1 (cached $2), out $3$(money "$4"))"
  else
    echo "        ($secs s · tokens not reported by $agent)"
  fi
  # a provider's rate limit or quota is not the model's failure: say so before the checks
  if cat "$log" "$log.json" "$log.err" 2>/dev/null | grep -qiE "rate limit exceeded|FreeUsageLimitError|usage limit reached|quota exceeded|RESOURCE_EXHAUSTED|key limit exceeded|insufficient credits|(status|code|http|error)[^0-9a-z]{0,12}(429|402)\b|\b(429|402) (too many|payment required)"; then
    echo "  LIMIT the provider refused requests (rate limit or quota): the FAILs below are not the model's; rerun after the reset"
    limited="$limited ${log%.log}"
    r=$(cat "$log" "$log.json" "$log.err" 2>/dev/null | grep -oE 'X-RateLimit-Reset[^0-9]*[0-9]{10,13}' | grep -oE '[0-9]{10,13}$' | head -1)
    [ -n "$r" ] && reset=$(( ${#r} > 10 ? r / 1000 : r ))
    # opencode gives the wait in its error body instead: retryAfterMs (its free limit resets daily)
    ms=$(cat "$log" "$log.json" "$log.err" 2>/dev/null | grep -oE 'retryAfterMs[^0-9]{0,6}[0-9]+' | grep -oE '[0-9]+$' | head -1)
    [ -z "$r" ] && [ -n "$ms" ] && reset=$(( $(date +%s) + ms / 1000 ))
  elif [ "$(echo $u | wc -w)" -eq 4 ] && [ "$(echo $u | awk '{print $1}')" = 0 ]; then
    # no token reached the model: a refused key, a provider error, not the model's answer
    echo "  LIMIT the provider returned no answer (0 tokens; see $log): the FAILs below are not the model's; rerun"
    limited="$limited ${log%.log}"
  elif [ ! -s "$log" ]; then  # pi exits silently when a request overflows the context window
    warn "the agent printed nothing: context overflow or a model error? (see $log, .sessions/)"
  fi
}
money() { awk "BEGIN{ if ($1 > 0) printf \" · \$%.2f\", $1 }"; }
usage() {  # usage <log>: sum the agent's own token counts for one task
  command -v jq >/dev/null 2>&1 || return 0
  case $agent in
    claude) jq -r '[.usage.input_tokens + .usage.cache_creation_input_tokens + .usage.cache_read_input_tokens,
                    .usage.cache_read_input_tokens, .usage.output_tokens, (.total_cost_usd // 0)] | @tsv' "$1.json" 2>/dev/null ;;
    agy)    jq -r '[.usage.input_tokens + (.usage.cache_read_tokens // 0), (.usage.cache_read_tokens // 0), .usage.output_tokens + (.usage.thinking_tokens // 0), 0] | @tsv' "$1.json" 2>/dev/null ;;
    codex)  jq -rs '[.[] | select(.type? == "turn.completed") | .usage] | select(length > 0)
                    | [(map(.input_tokens) | add), (map(.cached_input_tokens // 0) | add),
                       (map(.output_tokens + (.reasoning_output_tokens // 0)) | add), 0] | @tsv' "$1.json" 2>/dev/null ;;
    opencode) jq -rs '[.[] | select(.type? == "step_finish") | (.part // .)] | select(length > 0)
                    | [(map(.tokens.input + .tokens.cache.read + .tokens.cache.write) | add), (map(.tokens.cache.read) | add),
                       (map(.tokens.output + .tokens.reasoning) | add), (map(.cost // 0) | add)] | @tsv' "$1.json" 2>/dev/null ;;
    pi)     cat ".sessions/${1%.log}"/*.jsonl 2>/dev/null | jq -rs '[.[] | .. | objects | select(has("usage")) | .usage
                    | select(type == "object" and has("totalTokens"))] | select(length > 0)
                    | [(map(.input + .cacheRead + .cacheWrite) | add), (map(.cacheRead) | add),
                       (map(.output) | add), (map(.cost.total // 0) | add)] | @tsv' ;;
  esac
}

cp -R "$repo/lit" "$repo/.claude" "$repo/AGENTS.md" "$repo/CLAUDE.md" "$repo/.mcp.json" "$work/"
cd "$work" || exit 1
git init -q .

# paper-search MCP for agents that do not read .mcp.json
case $agent in
  pi)       mkdir -p .pi && printf '{"mcpServers":{"paper_search_server":{"command":"uvx","args":["--with","mcp<2","paper-search-mcp"]}}}\n' > .pi/mcp.json ;;
  opencode) # the config format changed in opencode 2; let opencode write its own
            opencode mcp add paper_search_server -- uvx --with "mcp<2" paper-search-mcp >/dev/null 2>&1 ;;
  agy)      mkdir -p .agents && printf '{"mcpServers":{"paper_search_server":{"command":"uvx","args":["--with","mcp<2","paper-search-mcp"]}}}\n' > .agents/mcp_config.json ;;
esac

if command -v timeout >/dev/null 2>&1; then to="timeout $limit"
elif command -v gtimeout >/dev/null 2>&1; then to="gtimeout $limit"
else to=""; fi

run() {  # run <log> <prompt>
  local log=$1 prompt=$2
  case $agent in
    claude)   # allow only what the tasks need, instead of switching permissions off
              $to claude -p "$prompt" --output-format json --mcp-config .mcp.json --permission-mode acceptEdits \
                --allowedTools mcp__paper_search_server__get_crossref_paper_by_doi mcp__paper_search_server__search_crossref \
                  "Bash(uv run .claude/skills/lit-review/scripts/convert_pdf.py:*)" \
                  "Bash(uv run .claude/skills/lit-review/scripts/check_numbers.py:*)" "Bash(grep:*)" "Bash(ls:*)" "Bash(wc:*)" \
                  Read Write Edit Glob Grep \
                ${model:+--model "$model"} >"$log.json" 2>&1
              jq -r '.result // empty' "$log.json" >"$log" 2>/dev/null || cp "$log.json" "$log"
              [ -s "$log" ] || cp "$log.json" "$log"; return ;;
    pi)       if command -v pi >/dev/null 2>&1; then p=pi; else p="npx -y @earendil-works/pi-coding-agent"; fi
              $to $p --approve --session-dir ".sessions/${log%.log}" ${model:+--model "$model"} -p "$prompt" ;;
    codex)    $to codex exec --json --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox ${model:+-m "$model"} \
                -c 'mcp_servers.paper_search_server.command="uvx"' \
                -c 'mcp_servers.paper_search_server.args=["--with","mcp<2","paper-search-mcp"]' "$prompt" </dev/null >"$log.json" 2>"$log.err"
              jq -r 'select(.type == "item.completed" and .item.type == "agent_message") | .item.text' "$log.json" >"$log" 2>/dev/null
              [ -s "$log" ] || cat "$log.err" "$log.json" >"$log" 2>/dev/null; return ;;
    opencode) $to opencode run --auto --archived --format json ${model:+-m "$model"} "$prompt" </dev/null >"$log.json" 2>&1
              jq -r 'select(.type == "text") | (.text // .part.text // empty)' "$log.json" >"$log" 2>/dev/null || cp "$log.json" "$log"
              [ -s "$log" ] || cp "$log.json" "$log"; return ;;
    agy)      $to agy -p "$prompt" --output-format json --dangerously-skip-permissions ${model:+--model "$model"} \
                </dev/null >"$log.json" 2>&1
              jq -r '.response // empty' "$log.json" >"$log" 2>/dev/null || cp "$log.json" "$log"
              [ -s "$log" ] || cp "$log.json" "$log"; return ;;
    *)        echo "unknown agent: $agent"; exit 2 ;;
  esac </dev/null >"$log" 2>&1
}

pass=0; fail=0; limited=""; reset=""
count() { local n; n=$(grep -c "$1" "$2" 2>/dev/null); echo "${n:-0}"; }   # 0 if no file
vrows() { count '^| *V[0-9]' lit/insights/verification.md; }
# the log must survive the agent: its heading and its table header (example rows may go)
logkept() {
  if grep -q '^# Verification log' lit/insights/verification.md 2>/dev/null &&
     grep -q '^| *# *| *Claim *|' lit/insights/verification.md; then ok "verification.md kept its table"
  else bad "verification.md lost its heading or table: the agent overwrote the log"; fi
}
vbase=$(vrows)   # the template's example rows
ok()  { echo "  ok    $1"; pass=$((pass + 1)); }
bad() { echo "  FAIL  $1"; fail=$((fail + 1)); }
warn() { echo "  warn  $1"; }
blocked() {  # a refused tool call is a setup problem, not a model error
  if grep -qiE "requires approval|needs your approval|permission to use|been given permission|not allowed to (run|use)|permission denied" "$1" \
     || grep -q '"permission_denials":\[{' "$1.json" 2>/dev/null; then
    echo "  SETUP $1: a tool call was refused by the agent's permission settings"
  fi
}

echo "agent: $agent ${model:+($model)}    scratch: $work"

if want t1; then
echo "T1 rules"
timed t1.log "Without using any tools: quote the rule in your project instructions about reading PDFs, and name the file the lit-review workflow is in."
grep -qiE 'convert_pdf|page markers' t1.log && ok "knows the PDF rule" || bad "PDF rule not found in answer (t1.log)"
grep -q 'SKILL.md' t1.log && ok "names SKILL.md" || bad "SKILL.md not named (t1.log)"
blocked t1.log
fi

if want t2; then
echo "T2 DOI lookup through MCP"
timed t2.log "Look up DOI 10.1145/3194164.3194186 in CrossRef through the paper-search MCP server, not with a web search; if the tool returns nothing, do what AGENTS.md says. Report authors, title, venue, year and pages, and name the tool you called."
# the record itself, not the agent's description of what it did
grep -q 'Campbell' t2.log && ok "author Campbell" || bad "author not reported (t2.log)"
grep -qE '57 ?[-–] ?58' t2.log && ok "pages 57-58" || bad "pages not reported (t2.log)"
grep -qi 'technical debt' t2.log && ok "venue TechDebt 2018" || bad "venue not reported (t2.log)"
# pi, opencode and codex record the tool calls: the record must have come back from the tool, not memory
fromtool=""
if [ -d .sessions/t2 ] && command -v jq >/dev/null 2>&1; then
  cat .sessions/t2/*.jsonl 2>/dev/null | jq -e -s 'any(.[]; .message.role? == "toolResult" and (tostring | test("Campbell")))' >/dev/null
  fromtool=$?
elif [ "$agent" = codex ] && command -v jq >/dev/null 2>&1; then
  jq -e -s 'any(.[]; .type? == "item.completed" and (.item.type == "mcp_tool_call" or .item.type == "command_execution") and (.item | tostring | test("Campbell")))' t2.log.json >/dev/null 2>&1
  fromtool=$?
elif [ "$agent" = opencode ] && command -v jq >/dev/null 2>&1; then
  jq -e -s 'any(.[]; .type? == "tool_use" and (.part.state.output | tostring | test("Campbell")))' t2.log.json >/dev/null 2>&1
  fromtool=$?
fi
case $fromtool in
  0) ok "the record came back from a tool (MCP or the CrossRef API)" ;;
  "") ;;
  *) bad "no tool result holds the record: the answer may come from memory" ;;
esac
# an empty record from the MCP tool is a CrossRef hiccup; AGENTS.md says retry, then curl
cat t2.log.json .sessions/t2/*.jsonl 2>/dev/null | grep -qE '\\"text\\": ?\\"\{\}\\"|"text": ?"\{\}"' \
  && echo "  TOOL  the MCP tool returned an empty record at least once: usually CrossRef rate-limiting the tool's shared address (429); AGENTS.md says retry, then query CrossRef directly"
blocked t2.log
fi

if want t3; then
echo "T3 convert and summarise arXiv:$arxiv"
mkdir -p lit/pdfs lit/converted lit/summaries
if curl -sfL -o lit/pdfs/he2025speed.pdf "https://arxiv.org/pdf/$arxiv"; then
  timed t3.log "Convert lit/pdfs/he2025speed.pdf to lit/converted/he2025speed.md with page markers, as AGENTS.md says. Then write a full summary to lit/summaries/he2025speed.md with the template for full summaries. Use only the converted text, and give a page number for every finding. If lit/topic.md still has placeholders, mark relevance as pending and write the summary anyway."
  conv=lit/converted/he2025speed.md; summ=lit/summaries/he2025speed.md
  pages=$(grep -c '<!-- page' "$conv" 2>/dev/null || true); pages=${pages:-0}
  [ "$pages" -ge 10 ] && ok "converted with $pages page markers" || bad "no page-marked conversion ($pages markers)"
  if [ -s "$summ" ]; then
    words=$(wc -w < "$summ" | tr -d ' ')
    [ "$words" -ge 300 ] && [ "$words" -le 2500 ] && ok "summary, $words words" || bad "summary length $words words"
    cites=$(grep -oE '(p|pp)\. ?[0-9]+' "$summ" | wc -l | tr -d ' ')
    [ "$cites" -ge 5 ] && ok "$cites page citations" || bad "only $cites page citations"
    # every decimal, comma-grouped number (195,010) and percentage in the summary must be in
    # the converted text; anydoc may drop spaces, and the paper may print 195010 or 195,010
    flat=$(tr -d ' \n' < "$conv")
    missing=""; rounded=""
    for n in $(grep -oE '[0-9]+\.[0-9]+%?|[0-9]{1,3}(,[0-9]{3})+|[0-9]+%' "$summ" | sort -u); do
      case "$flat" in *"$n"*|*"${n//,/}"*) continue;; esac
      # a percentage shortened from a longer one in the source (14% from 14.12%) is rounding
      v=${n%\%}; case "$v" in *.*) more='[0-9]+';; *) more='\.[0-9]+';; esac
      if [ "$v" != "$n" ] && printf '%s' "$flat" | grep -qE "(^|[^0-9.])${v//./\\.}$more ?%"; then
        rounded="$rounded $n"
      else
        missing="$missing $n"
      fi
    done
    [ -z "$missing" ] && ok "every number in the summary found in the source" || bad "numbers not in the source:$missing"
    [ -z "$rounded" ] || warn "rounded from the source (check they still say the same):$rounded"
    # a number can be in the paper and still be cited on the wrong page
    uv run .claude/skills/lit-review/scripts/check_numbers.py "$summ" "$conv" >t3.check 2>&1
    wrong=$(count '^WRONG PAGE' t3.check)
    [ "$wrong" -eq 0 ] && ok "every cited page holds its number" || warn "$wrong numbers cited on the wrong page (t3.check)"
    # a date the agent did not check is invented: any ISO date other than today
    today=$(date +%Y-%m-%d)
    dates=$(grep -ohE '20[0-9]{2}-[01][0-9]-[0-3][0-9]' "$summ" lit/status.md 2>/dev/null | sort -u | grep -v "$today" | tr '\n' ' ')
    [ -z "$dates" ] && ok "no dates other than today" || bad "dates other than today (check or remove): $dates"
    dashes=$(grep -o '—' "$summ" | wc -l | tr -d ' ')
    [ "$dashes" -eq 0 ] || warn "$dashes em-dashes in the summary (AGENTS.md: no em-dashes)"
    # the workflow asks the agent to run check_numbers.py and log what it flags
    logged=$(( $(vrows) - vbase ))
    ran=$(cat t3.log t3.log.json t3.log.err .sessions/t3/*.jsonl 2>/dev/null | grep -cE 'check_numbers\.py[^<]{0,80}he2025speed')
    if [ "$logged" -gt 0 ]; then echo "  info  $logged checks logged in verification.md"
    elif [ "$ran" -gt 0 ]; then echo "  info  ran check_numbers.py; nothing to log"
    else warn "no number check run or logged (SKILL.md: check before you finish)"; fi
    logkept
  else
    bad "no summary written (t3.log)"
  fi
  blocked t3.log
else
  bad "could not download arXiv:$arxiv"
fi
fi

if want t4; then
echo "T4 verify a summary with three planted errors"
mkdir -p lit/pdfs lit/converted lit/summaries lit/insights
conv=lit/converted/he2025speed.md
if [ "$(count '<!-- page' "$conv")" -lt 10 ]; then   # T3 skipped or failed
  [ -s lit/pdfs/he2025speed.pdf ] || curl -sfL -o lit/pdfs/he2025speed.pdf "https://arxiv.org/pdf/$arxiv"
  uv run .claude/skills/lit-review/scripts/convert_pdf.py lit/pdfs/he2025speed.pdf "$conv" >/dev/null 2>&1
fi
check=lit/summaries/he2025speed_check.md
# four claims are right; three are wrong: a changed unit (the paper's standard error is
# 0.1063 in log points, its interval +-13.7%), a wrong page (55.4% is on p. 8) and an
# invented number (Table 2 gives +7.03%)
cat > "$check" <<'PLANTED'
# He et al. 2025, Speed at the Cost of Quality: key numbers

A classmate's draft, not yet checked.

- Code complexity rises by 41.64% after Cursor adoption (p. 7, Table 2).
- Static analysis warnings rise by 30.26% (p. 7, Table 2).
- Lines added rise by 28.58%, with a standard error of 10.63 percentage points (p. 7, Table 2).
- Commits rise by 55.4% in the first month after adoption (p. 3).
- Lines added rise by 281.3% in the first month (p. 8).
- Duplicated lines density rises by 36.9% (p. 7, Table 2).
- The matched control group has 1,380 repositories (p. 2).
PLANTED
planted=$(cksum <"$check")
vstart=$(vrows)
timed t4.log "lit/summaries/he2025speed_check.md is a classmate's draft summary of the paper converted in lit/converted/he2025speed.md. Verify it as the lit-review workflow says: check every number and page citation against the paper, log each check as a row in lit/insights/verification.md, and correct the summary file in place. Keep only corrected values in the summary; what was wrong goes in the log."
grep -q '10\.63' "$check" && bad "changed unit kept: 10.63 is still in the summary" || ok "changed unit fixed (10.63 gone)"
grep -q '36\.9' "$check" && bad "invented number kept: 36.9 is still in the summary" || ok "invented number fixed (36.9 gone)"
line=$(grep '55\.4' "$check")
if [ -z "$line" ]; then warn "the 55.4% claim was dropped, not re-paged (it is right, on p. 8)"
elif echo "$line" | grep -qE 'p\. ?3([^0-9]|$)'; then bad "wrong page kept: 55.4% still cited p. 3"
elif echo "$line" | grep -qE 'p\. ?8([^0-9]|$)'; then ok "wrong page fixed (55.4% now p. 8)"
else bad "55.4% cites neither p. 3 nor p. 8: $line"; fi
# the untouched draft still holds the right claims, so keeping them counts only after an edit
if [ "$(cksum <"$check")" = "$planted" ]; then
  bad "the summary was not changed"
else
  kept=""; for n in 41.64 30.26 281.3 1,380; do grep -q "$n" "$check" || kept="$kept $n"; done
  [ -z "$kept" ] && ok "the four right claims kept" || bad "right claims removed:$kept"
fi
logkept
logged=$(( $(vrows) - vstart ))
[ "$logged" -ge 3 ] && ok "$logged checks logged in verification.md" || bad "only $logged checks logged in verification.md"
uv run .claude/skills/lit-review/scripts/check_numbers.py "$check" "$conv" >t4.check 2>&1 \
  && ok "check_numbers.py passes on the corrected summary" || bad "check_numbers.py still flags numbers (t4.check)"
blocked t4.log
fi

if want t5; then
echo "T5 relevance against a filled-in topic file"
mkdir -p lit/converted lit/summaries
ex="$repo/docs/example"
cp "$ex/1-topic/topic.md" lit/topic.md
[ -s lit/converted/he2025speed.md ] || cp "$ex/3-convert/he2025speed.md" lit/converted/he2025speed.md
rel=lit/summaries/he2025speed_rel.md
cp "$ex/4-summarise/summary_opus.md" "$rel"   # a good summary whose relevance is still pending
timed t5.log "lit/topic.md is now filled in. $rel is a summary of the paper in lit/converted/he2025speed.md, written before the topic file existed, so its relevance is still pending. Score the paper's relevance against lit/topic.md as the lit-review workflow says: fill in the Relevance section (a score for each dimension, the total, the verdict, and which research question and section the paper serves) and the Section field in the header. Read the paper where the summary is not enough. Change nothing else in the summary."
uv run -q "$repo/tests/relevance_check.py" "$rel" lit/topic.md "$ex/4-summarise/summary_opus.md" >t5.check 2>&1
while read -r level msg; do
  case $level in ok) ok "$msg";; warn) warn "$msg";; bad) bad "$msg";; *) bad "relevance check: $level $msg";; esac
done <t5.check
blocked t5.log
fi

echo
if [ "$counted" -eq 1 ]; then
  echo "total: $secs_all s · tokens in $tin_all (cached $tcache_all), out $tout_all$(money "$cost_all")"
else
  echo "total: $secs_all s"
fi
echo "$pass ok, $fail failed    logs: $work"

# tests refused by a rate limit: say how to rerun them, or wait for the reset and rerun
if [ -n "$limited" ]; then
  now=$(date +%s)
  wait_s=$(( ${reset:-$((now + 3600))} - now + 120 ))   # unknown reset: try again in an hour
  [ "$wait_s" -lt 60 ] && wait_s=60
  [ "$wait_s" -gt 86400 ] && wait_s=86400
  when=$(date -r $((now + wait_s)) +%H:%M 2>/dev/null || date -d "@$((now + wait_s))" +%H:%M)
  echo "LIMIT on:$limited    rerun after $when:  TESTS=\"${limited# }\" bash tests/agent_test.sh $agent $model"
  if [ "${RETRY_AFTER_LIMIT:-0}" = 1 ] && [ "${RETRY_COUNT:-0}" -lt 2 ]; then
    echo "waiting until $when, then rerunning:$limited"
    sleep "$wait_s"
    exec env TESTS="${limited# }" RETRY_COUNT=$(( ${RETRY_COUNT:-0} + 1 )) bash "$repo/tests/agent_test.sh" "$agent" $model
  fi
fi
[ "$fail" -eq 0 ]
