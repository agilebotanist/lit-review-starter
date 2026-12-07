#!/usr/bin/env bash
# Run three tasks with one agent in a scratch copy of the starter, then check the
# results with grep, not with the agent's own report.
#
#   bash tests/agent_test.sh <agent> [model]
#
#   agent: claude | pi | codex | opencode | agy
#   TESTS="t1 t2" runs a subset; AGENT_TIMEOUT sets seconds per task (default 900)
#   model: optional, in the agent's own format, e.g. for pi
#          nvidia/thinkingmachines/inkling-2-small  or  openrouter/<id>:free
#
# T1 rules     the agent knows the rules in AGENTS.md and where the skill is
# T2 DOI       a CrossRef lookup through paper-search MCP returns the right record
# T3 summary   convert an arXiv paper with page markers and summarise it; every
#              decimal number in the summary must appear in the converted text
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
only=" ${TESTS:-t1 t2 t3} "    # e.g. TESTS="t1 t2" for a quick run without the summary
want() { case "$only" in *" $1 "*) return 0;; *) return 1;; esac; }
# time each task, so models can be compared
timed() { local t0=$(date +%s); run "$@"; echo "        ($(( $(date +%s) - t0 )) s)"; }

cp -R "$repo/lit" "$repo/.claude" "$repo/AGENTS.md" "$repo/CLAUDE.md" "$repo/.mcp.json" "$work/"
cd "$work" || exit 1
git init -q .

# paper-search MCP for agents that do not read .mcp.json
case $agent in
  pi)       mkdir -p .pi && printf '{"mcpServers":{"paper_search_server":{"command":"uvx","args":["--with","mcp<2","paper-search-mcp"]}}}\n' > .pi/mcp.json ;;
  opencode) printf '{"$schema":"https://opencode.ai/config.json","mcp":{"paper_search_server":{"type":"local","command":["uvx","--with","mcp<2","paper-search-mcp"]}}}\n' > opencode.json ;;
  agy)      mkdir -p .agents && printf '{"mcpServers":{"paper_search_server":{"command":"uvx","args":["--with","mcp<2","paper-search-mcp"]}}}\n' > .agents/mcp_config.json ;;
esac

if command -v timeout >/dev/null 2>&1; then to="timeout $limit"
elif command -v gtimeout >/dev/null 2>&1; then to="gtimeout $limit"
else to=""; fi

run() {  # run <log> <prompt>
  local log=$1 prompt=$2
  case $agent in
    claude)   # allow only what the tasks need, instead of switching permissions off
              $to claude -p "$prompt" --mcp-config .mcp.json --permission-mode acceptEdits \
                --allowedTools mcp__paper_search_server__get_crossref_paper_by_doi mcp__paper_search_server__search_crossref \
                  "Bash(uv run .claude/skills/lit-review/scripts/convert_pdf.py:*)" "Bash(grep:*)" "Bash(ls:*)" "Bash(wc:*)" \
                  Read Write Edit Glob Grep \
                ${model:+--model "$model"} ;;
    pi)       if command -v pi >/dev/null 2>&1; then p=pi; else p="npx -y @earendil-works/pi-coding-agent"; fi
              $to $p --approve --no-session ${model:+--model "$model"} -p "$prompt" ;;
    codex)    $to codex exec --skip-git-repo-check --dangerously-bypass-approvals-and-sandbox ${model:+-m "$model"} \
                -c 'mcp_servers.paper_search_server.command="uvx"' \
                -c 'mcp_servers.paper_search_server.args=["--with","mcp<2","paper-search-mcp"]' "$prompt" ;;
    opencode) $to opencode run ${model:+-m "$model"} "$prompt" ;;
    agy)      $to agy -p "$prompt" --dangerously-skip-permissions ${model:+--model "$model"} ;;
    *)        echo "unknown agent: $agent"; exit 2 ;;
  esac </dev/null >"$log" 2>&1
}

pass=0; fail=0
ok()  { echo "  ok    $1"; pass=$((pass + 1)); }
bad() { echo "  FAIL  $1"; fail=$((fail + 1)); }
warn() { echo "  warn  $1"; }
blocked() {  # a refused tool call is a setup problem, not a model error
  if grep -qiE "requires approval|needs your approval|permission to use|been given permission|not allowed to (run|use)|permission denied" "$1"; then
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
timed t2.log "Look up DOI 10.1145/3194164.3194186 in CrossRef through the paper-search MCP server, not with curl or a web search. Report authors, title, venue, year and pages, and name the tool you called."
# the record itself, not the agent's description of what it did
grep -q 'Campbell' t2.log && ok "author Campbell" || bad "author not reported (t2.log)"
grep -qE '57 ?[-–] ?58' t2.log && ok "pages 57-58" || bad "pages not reported (t2.log)"
grep -qi 'technical debt' t2.log && ok "venue TechDebt 2018" || bad "venue not reported (t2.log)"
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
    missing=""
    for n in $(grep -oE '[0-9]+\.[0-9]+%?|[0-9]{1,3}(,[0-9]{3})+|[0-9]+%' "$summ" | sort -u); do
      case "$flat" in *"$n"*|*"${n//,/}"*) ;; *) missing="$missing $n";; esac
    done
    [ -z "$missing" ] && ok "every number in the summary found in the source" || bad "numbers not in the source:$missing"
    # a date the agent did not check is invented: any ISO date other than today
    today=$(date +%Y-%m-%d)
    dates=$(grep -ohE '20[0-9]{2}-[01][0-9]-[0-3][0-9]' "$summ" lit/status.md 2>/dev/null | sort -u | grep -v "$today" | tr '\n' ' ')
    [ -z "$dates" ] && ok "no dates other than today" || bad "dates other than today (check or remove): $dates"
    dashes=$(grep -o '—' "$summ" | wc -l | tr -d ' ')
    [ "$dashes" -eq 0 ] || warn "$dashes em-dashes in the summary (AGENTS.md: no em-dashes)"
  else
    bad "no summary written (t3.log)"
  fi
  blocked t3.log
else
  bad "could not download arXiv:$arxiv"
fi
fi

echo
echo "$pass ok, $fail failed    logs: $work"
[ "$fail" -eq 0 ]
