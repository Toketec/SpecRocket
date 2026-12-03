#!/bin/bash
# SpecRocket init — 手动初始化新项目（无 AI 工具时使用）
# Usage:
#   /path/to/SpecRocket/init.sh           # 询问项目名后创建同名子目录
#   /path/to/SpecRocket/init.sh "项目名"  # 直接创建同名子目录
#
# 自动从 template/ 复制骨架 → git init

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TEMPLATE="$SCRIPT_DIR/template"

if [ ! -d "$TEMPLATE" ]; then
  echo "错误：找不到 template/ 目录。请确保已克隆完整仓库：" >&2
  echo "  git clone https://github.com/Toketec/SpecRocket.git"
  exit 1
fi

if [ "$#" -gt 1 ]; then
  echo "用法：init.sh [项目名]。含空格的项目名请加引号。" >&2
  exit 1
fi

if [ "$#" -eq 0 ]; then
  printf '请输入项目名称：' >&2
  if ! IFS= read -r NAME && [ -z "$NAME" ]; then
    echo "未收到项目名称。请重新运行并输入项目名。" >&2
    exit 1
  fi
else
  NAME="$1"
fi

case "$NAME" in
  .|..|*/*|*[[:cntrl:]]*)
    echo "错误：请提供能作为单个子目录名称的项目名。" >&2
    exit 1
    ;;
esac
if [[ "$NAME" != *[![:space:]]* ]]; then
  echo "错误：项目名称不能为空。" >&2
  exit 1
fi

TARGET_DIR="./$NAME"
echo "→ 创建 $TARGET_DIR ..."
mkdir -- "$TARGET_DIR"

echo "→ 复制骨架 ..."
shopt -s dotglob
cp -r -- "$TEMPLATE"/* "$TARGET_DIR/"
shopt -u dotglob

for file in README.md AGENTS.md docs/product-overview.md; do
  {
    IFS= read -r title
    case "$title" in
      '# {Project Name}'*|'# {项目名}'*) printf '# %s%s\n' "$NAME" "${title#*\}}" ;;
      *) printf '%s\n' "$title" ;;
    esac
    cat
  } < "$TEMPLATE/$file" > "$TARGET_DIR/$file"
done

cd -- "$TARGET_DIR"

echo "→ 初始化 Git ..."
git init
git add .
if ! git commit -m "init: SpecRocket project skeleton"; then
  echo "提示：首次提交失败，骨架已加入暂存区，可处理 Git 错误后提交" >&2
fi

echo ""
echo "✅ 完成！项目已初始化"
echo "下一步建议："
echo "  1. 打开 AI 工具，使用 /spec-rocket brainstorm 引导写文档"
echo "     或手动编辑 docs/product-overview.md"
