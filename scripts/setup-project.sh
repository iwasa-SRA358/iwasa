#!/usr/bin/env bash
# プロジェクトのリポジトリに、AI開発チームのルール・プロンプト・テンプレートを配置する。
#
# 使い方: scripts/setup-project.sh <プロジェクトのディレクトリ>
#
# - チームのルールの写し(docs/team/、.claude/agents/、.claude/skills/)は、実行のたびに最新の内容で上書きする。
# - プロジェクトの記録(docs/project/)と CLAUDE.md は、すでにあれば上書きしない。
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "使い方: $0 <プロジェクトのディレクトリ>" >&2
  exit 1
fi

SRC="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$1"

if [ ! -d "$DEST" ]; then
  echo "ディレクトリがありません: $DEST" >&2
  exit 1
fi
DEST="$(cd "$DEST" && pwd)"
if [ "$DEST" = "$SRC" ]; then
  echo "運用基盤リポジトリ自身には配置できません。" >&2
  exit 1
fi

# チームのルールの写し: 常に上書きする
overwrite_dir() {
  mkdir -p "$2"
  cp -R "$1/." "$2/"
  echo "更新: ${2#"$DEST"/}/"
}

# プロジェクトのファイル: すでにあれば残す
copy_if_absent() {
  if [ -e "$2" ]; then
    echo "既存のため変更なし: ${2#"$DEST"/}"
  else
    mkdir -p "$(dirname "$2")"
    cp "$1" "$2"
    echo "追加: ${2#"$DEST"/}"
  fi
}

overwrite_dir "$SRC/prompts/agents"        "$DEST/.claude/agents"
overwrite_dir "$SRC/prompts/skills"        "$DEST/.claude/skills"
overwrite_dir "$SRC/templates/project"     "$DEST/docs/team/templates/project"
overwrite_dir "$SRC/templates/deliverables" "$DEST/docs/team/templates/deliverables"
overwrite_dir "$SRC/templates/checklists"  "$DEST/docs/team/checklists"

mkdir -p "$DEST/docs/team/rules"
cp "$SRC"/docs/0*.md "$DEST/docs/team/rules/"
echo "更新: docs/team/rules/"

if [ -e "$DEST/CLAUDE.md" ] && ! cmp -s "$SRC/prompts/CLAUDE.md" "$DEST/CLAUDE.md"; then
  cp "$SRC/prompts/CLAUDE.md" "$DEST/docs/team/CLAUDE.md"
  echo "注意: CLAUDE.md がすでにあり、内容が異なります。上書きしていません。"
  echo "      最新の内容を docs/team/CLAUDE.md に置きました。内容を確かめて CLAUDE.md に反映してください。"
else
  cp "$SRC/prompts/CLAUDE.md" "$DEST/CLAUDE.md"
  rm -f "$DEST/docs/team/CLAUDE.md"
  echo "配置: CLAUDE.md"
fi

copy_if_absent "$SRC/config/gates.yaml"                "$DEST/docs/project/gates.yaml"
copy_if_absent "$SRC/templates/project/status.md"       "$DEST/docs/project/status.md"
copy_if_absent "$SRC/templates/project/decisions.md"    "$DEST/docs/project/decisions.md"
copy_if_absent "$SRC/templates/project/issues.md"       "$DEST/docs/project/issues.md"
copy_if_absent "$SRC/templates/project/traceability.md" "$DEST/docs/project/traceability.md"

for d in docs/project/gate-records docs/project/reports docs/test/reports/unit docs/inputs docs/requirements docs/design/basic \
         docs/design/detailed docs/test/specs docs/test/reports docs/bugs docs/changes \
         docs/reviews docs/release; do
  mkdir -p "$DEST/$d"
  if [ -z "$(ls -A "$DEST/$d")" ]; then
    touch "$DEST/$d/.gitkeep"
  fi
done

{
  echo "取得元: AI開発チーム 運用基盤"
  echo "版: $(git -C "$SRC" rev-parse --short HEAD 2>/dev/null || echo 不明)"
  echo "取得日: $(date +%Y-%m-%d)"
} > "$DEST/docs/team/VERSION"
echo "記録: docs/team/VERSION"

echo
echo "配置が終わりました。次に行うこと:"
echo "  1. docs/project/status.md にプロジェクト名とPMを記入する"
echo "  2. docs/project/gates.yaml を確かめ、このプロジェクトで承認者を変える場合はPMが変更する"
echo "  3. お客様から受領した資料を docs/inputs/ に置く"
echo "  4. Claude Code を起動し、/start-session から始める"
