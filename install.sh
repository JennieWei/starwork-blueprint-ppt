#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/starwork-blueprint-ppt"
SKILL_NAME="starwork-blueprint-ppt"

usage() {
  printf '%s\n' \
    "StarWork 蓝色系统蓝图 PPT Skill 安装器" \
    "" \
    "用法：" \
    "  ./install.sh --global" \
    "  ./install.sh --project /你的/项目路径" \
    "  ./install.sh --claude"
}

if [[ ! -f "$SOURCE_DIR/SKILL.md" ]]; then
  echo "错误：未找到 $SOURCE_DIR/SKILL.md"
  exit 1
fi

MODE="${1:---global}"

case "$MODE" in
  --global)
    TARGET_ROOT="${CODEX_HOME:-$HOME/.codex}/skills"
    ;;
  --project)
    PROJECT_PATH="${2:-$PWD}"
    TARGET_ROOT="$PROJECT_PATH/.agents/skills"
    ;;
  --claude)
    TARGET_ROOT="$HOME/.claude/skills"
    ;;
  --help|-h)
    usage
    exit 0
    ;;
  *)
    usage
    exit 1
    ;;
esac

TARGET_DIR="$TARGET_ROOT/$SKILL_NAME"
mkdir -p "$TARGET_ROOT"

if [[ -e "$TARGET_DIR" ]]; then
  BACKUP_DIR="${TARGET_DIR}.backup-$(date +%Y%m%d-%H%M%S)"
  mv "$TARGET_DIR" "$BACKUP_DIR"
  echo "检测到旧版本，已备份到：$BACKUP_DIR"
fi

cp -R "$SOURCE_DIR" "$TARGET_DIR"

if [[ ! -f "$TARGET_DIR/SKILL.md" ]]; then
  echo "错误：安装后未找到 SKILL.md"
  exit 1
fi

echo "安装完成：$TARGET_DIR"
echo '调用示例：使用 $starwork-blueprint-ppt，把这份内容做成 16:9 中文图片版 PPT。'
