#!/usr/bin/env bash
# Validate the Claude Code setup: JSON, sizes, frontmatter, hooks, and leaks. Run before every commit.
set -uo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"
abk=plugins/ai-build-kit
errors=0
ok() { echo "✅ $1"; }
bad() { echo "🔴 $1"; errors=$((errors + 1)); }

# 1. JSON files parse
while IFS= read -r -d '' f; do
  jq empty "$f" 2>/dev/null || bad "invalid JSON: $f"
done < <(find . -name '*.json' -not -path './.git/*' -not -path './.abk/*' -not -path './node_modules/*' -not -path './.venv/*')
ok "JSON files checked"

# The plugin manifest must contain one JSON object, including the plugin name.
if jq -es 'length == 1 and (.[0] | type == "object" and .name == "ai-build-kit")' \
     "$abk/.claude-plugin/plugin.json" >/dev/null 2>&1; then
  ok "AI Build Kit manifest checked"
else
  bad "missing or invalid AI Build Kit manifest: $abk/.claude-plugin/plugin.json"
fi
for f in CREDITS.md UPSTREAM.md; do
  [[ -s $f ]] && ok "$f exists" || bad "$f is missing or empty"
done

# 2. CLAUDE.md stays small (it is paid for on every message)
# CLAUDE.md imports AGENTS.md, so both load on every message: count them together
lines=$(cat CLAUDE.md AGENTS.md 2>/dev/null | wc -l | tr -d ' ')
((lines <= 100)) && ok "CLAUDE.md + AGENTS.md: $lines lines (limit 100)" || bad "CLAUDE.md + AGENTS.md: $lines lines (limit 100)"
grep -q '^@AGENTS.md' CLAUDE.md && ok "CLAUDE.md imports AGENTS.md" || bad "CLAUDE.md must import AGENTS.md (one shared rule file)"

# 3. Skills: frontmatter rules from Anthropic's skill authoring guide
for f in .claude/skills/*/SKILL.md; do
  dir=$(basename "$(dirname "$f")")
  name=$(sed -n 's/^name: *//p' "$f" | head -1)
  desc=$(sed -n 's/^description: *//p' "$f" | head -1)
  n=$(wc -l <"$f" | tr -d ' ')
  [[ $name == "$dir" ]] || bad "$f: name '$name' must match folder '$dir'"
  [[ $name =~ ^[a-z0-9-]{1,64}$ ]] || bad "$f: name must be lowercase letters, digits, hyphens, max 64"
  [[ $name == *claude* || $name == *anthropic* ]] && bad "$f: name may not contain 'claude' or 'anthropic'"
  [[ -n $desc && ${#desc} -le 1024 ]] || bad "$f: description missing or over 1024 chars"
  [[ $desc =~ ^(I |You ) ]] && bad "$f: description must be third person"
  ((n <= 500)) || bad "$f: $n lines (limit 500, split into reference files)"
done
ok "skills checked"

# ABK uses simple one-line YAML fields. Validate only the opening block,
# so body examples cannot supply a missing or invalid field.
check_abk_frontmatter() {
  awk -v expected="$2" '
    NR == 1 {
      if ($0 != "---") invalid = 1
      next
    }
    $0 == "---" { closed = 1; exit }
    /^$/ || /^ *#/ { next }
    {
      if ($0 !~ /^[a-z-]+: /) { invalid = 1; next }
      field = substr($0, 1, index($0, ":") - 1)
      value = substr($0, index($0, ":") + 2)
      if (++seen[field] > 1) invalid = 1
      if (field == "name") {
        if (value != expected) invalid = 1
      } else if (field == "description") {
        if (value !~ /^[A-Za-z]/ || value ~ /:([[:space:]]|$)|[[:space:]]#/ ||
            value ~ /^(I|You)[[:space:]]/ || tolower(value) ~ /^(true|false|null)$/ ||
            length(value) > 1024) invalid = 1
      } else if (field == "disable-model-invocation") {
        if (expected == "abk-start" || value != "true") invalid = 1
      } else if (field == "argument-hint") {
        if (value !~ /^[a-zA-Z]/ || value ~ /:([[:space:]]|$)|[[:space:]]#/) invalid = 1
        if (expected == "abk-plan" && value != "quick|production") invalid = 1
      } else {
        invalid = 1
      }
    }
    END {
      manual = (expected != "abk-start")
      if (invalid || !closed || !seen["name"] || !seen["description"] ||
          manual != seen["disable-model-invocation"] ||
          (expected == "abk-plan" && !seen["argument-hint"])) exit 1
    }
  ' "$1"
}

abk_skills=(start plan challenge design tasks build stop secure launch deploy eval upstream)
for skill in "${abk_skills[@]}"; do
  f="$abk/skills/abk-$skill/SKILL.md"
  [[ -f $f ]] || bad "missing AI Build Kit skill: $f"
done
abk_valid=0
for f in "$abk"/skills/abk-*/SKILL.md; do
  [[ -f $f ]] || continue
  dir=${f%/SKILL.md}
  dir=${dir##*/}
  if [[ ! $dir =~ ^abk-[a-z0-9-]+$ || ${#dir} -gt 64 || $dir == *claude* || $dir == *anthropic* ]] ||
     ! check_abk_frontmatter "$f" "$dir"; then
    bad "$f: invalid skill name, description, or invocation frontmatter"
  elif (( $(awk 'END { print NR }' "$f") >= 120 )); then
    bad "$f: must be under 120 lines"
  else
    abk_valid=$((abk_valid + 1))
  fi
done
ok "$abk_valid AI Build Kit skills checked"

# 3b. Long instruction files start with a contents list: Claude may preview only the first 100 lines
for f in $(find .claude docs packs -name '*.md' 2>/dev/null); do
  n=$(wc -l <"$f" | tr -d ' ')
  ((n > 100)) && ! head -30 "$f" | grep -qiE '^#+ *(contents|table of contents)' \
    && bad "$f: $n lines, needs a '## Contents' list near the top"
done
ok "long docs have a contents list"

# 3c. Code files: warn past 300 lines, fail past 600 (modularity rule)
for f in $(find src tests -type f \( -name '*.py' -o -name '*.js' -o -name '*.ts' -o -name '*.tsx' -o -name '*.jsx' -o -name '*.go' -o -name '*.rs' -o -name '*.java' \) \
    -not -path '*/migrations/*' -not -path '*/generated/*' -not -name '*_pb2*.py' 2>/dev/null); do
  n=$(wc -l <"$f" | tr -d ' ')
  if ((n > 600)); then bad "$f: $n lines (limit 600), split it"
  elif ((n > 300)); then echo "⚠️  $f: $n lines (aim under 300)"
  fi
done
ok "code file sizes checked"

# 4. Agents and commands have the fields Claude Code needs
for f in .claude/agents/*.md; do
  grep -q '^name: ' "$f" && grep -q '^description: ' "$f" || bad "$f: needs name and description"
done
for f in .claude/commands/*.md; do
  grep -q '^description: ' "$f" || bad "$f: needs a description"
done
ok "agents and commands checked"

# 5. Hooks are executable and actually block what they should
for f in .claude/hooks/*.sh scripts/*.sh; do
  [[ -x $f ]] || bad "not executable: $f"
done
scripts/test-hooks.sh || bad "hook tests failed"

# 6. Nothing private or secret is committed
if grep -rnE '(/Users/|/home/)[A-Za-z0-9_-]+/' --exclude-dir={.git,.venv,node_modules} \
     --exclude=check.sh . >/dev/null; then
  bad "local machine paths found: grep -rnE '(/Users/|/home/)' ."
fi
if [[ -e .env ]] && ! git check-ignore -q .env 2>/dev/null; then
  bad ".env exists and is not git-ignored"
fi
gitleaks_bin=$(command -v gitleaks || true)
# CI downloads gitleaks to the runner temp folder for its history scan.
if [[ -z $gitleaks_bin && -n ${RUNNER_TEMP:-} && -x $RUNNER_TEMP/gitleaks ]]; then
  gitleaks_bin=$RUNNER_TEMP/gitleaks
fi
if [[ -n $gitleaks_bin ]]; then
  "$gitleaks_bin" dir . --no-banner --redact >/dev/null 2>&1 &&
    ok "gitleaks: no secrets" || bad "secret scan failed: gitleaks dir . --redact"
else
  bad "gitleaks is required for the secret scan"
fi

echo
((errors == 0)) && echo "All checks passed." || echo "$errors check(s) failed."
exit $((errors > 0))
