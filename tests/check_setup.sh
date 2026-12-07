#!/usr/bin/env bash
# Check the starter without any model: tools installed, files in place,
# paper-search MCP starts and offers the CrossRef tools.
#
#   bash tests/check_setup.sh
#
# Run it from the repository root (the starter, or your thesis repository after copying).
set -u
pass=0; fail=0
ok()  { echo "  ok    $1"; pass=$((pass + 1)); }
bad() { echo "  FAIL  $1"; fail=$((fail + 1)); }

echo "Tools"
for c in node npx uv uvx; do
  if command -v "$c" >/dev/null 2>&1; then ok "$c found"; else bad "$c not found: see README, What you need"; fi
done

echo "Files"
for f in AGENTS.md CLAUDE.md .mcp.json .claude/skills/lit-review/SKILL.md \
         .claude/skills/lit-review/scripts/convert_pdf.py lit/topic.md lit/status.md \
         lit/insights/verification.md; do
  if [ -f "$f" ]; then ok "$f"; else bad "$f missing"; fi
done
grep -q '^@AGENTS.md' CLAUDE.md 2>/dev/null && ok "CLAUDE.md imports AGENTS.md" || bad "CLAUDE.md does not import AGENTS.md"
grep -q '.claude/skills/lit-review/SKILL.md' AGENTS.md 2>/dev/null && ok "AGENTS.md points to the skill" || bad "AGENTS.md does not point to the skill"

echo "paper-search MCP (first start can take a minute while uv downloads it)"
init='{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"check","version":"1"}}}'
note='{"jsonrpc":"2.0","method":"notifications/initialized"}'
list='{"jsonrpc":"2.0","id":2,"method":"tools/list"}'
out=$( { printf '%s\n%s\n%s\n' "$init" "$note" "$list"; sleep 40; } \
       | uvx --with "mcp<2" paper-search-mcp 2>/dev/null | head -c 200000 )
for t in get_crossref_paper_by_doi search_crossref search_semantic; do
  case "$out" in *"\"$t\""*) ok "tool $t";; *) bad "tool $t not offered";; esac
done

echo
echo "$pass ok, $fail failed"
[ "$fail" -eq 0 ]
