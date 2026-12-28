#!/usr/bin/env bash
# ============================================================
# picbed 图床上传脚本
# 用法:
#   ./upload.sh 图片1.png [图片2.jpg ...]     # 本机文件
#   PICBED_TOKEN=ghp_xxx ./upload.sh a.png    # 无 gh 登录时传 token
# 输出: raw / jsdelivr / fastly 三种链接（Markdown 格式）
# ============================================================
set -euo pipefail

REPO="Yhaixiong/picbed"          # 图床仓库
BRANCH="main"                     # 分支
DIR="img"                         # 图片目录
TOKEN="${PICBED_TOKEN:-}"         # 可选：GitHub token（没有 gh 登录时用）

[ $# -ge 1 ] || { echo "用法: $0 图片文件..."; exit 1; }

# ---------- 模式一：有 gh 登录，直接 git push ----------
if command -v gh >/dev/null && gh auth status >/dev/null 2>&1 && [ -z "$TOKEN" ]; then
  WORK=$(mktemp -d)
  git clone --depth=1 "https://github.com/$REPO.git" "$WORK/picbed" -q
  cd "$WORK/picbed"
  for f in "$@"; do
    name="$(date +%Y-%m-%d)-$(basename "$f")"
    cp "$f" "$DIR/$name"
    echo "已加入: $DIR/$name"
  done
  git add -A
  git -c user.name=picbed -c user.email=picbed@bot commit -q -m "upload: $(date +%F)" || true
  git push origin "$BRANCH" -q
  echo "推送完成 ✅"
else
  # ---------- 模式二：GitHub Contents API（单文件 ≤100MB）----------
  [ -n "$TOKEN" ] || { echo "需要 PICBED_TOKEN 或 gh 登录"; exit 1; }
  api() { curl -sS -H "Authorization: Bearer $TOKEN" -H "Accept: application/vnd.github+json" "$@"; }
  for f in "$@"; do
    name="$(date +%Y-%m-%d)-$(basename "$f")"
    path="$DIR/$name"
    b64=$(base64 -w0 "$f")
    # 查已有文件的 sha（覆盖用），没有就新建
    sha=$(api "https://api.github.com/repos/$REPO/contents/$path?ref=$BRANCH" | grep -o '"sha": *"[^"]*"' | head -1 | cut -d'"' -f4 || true)
    if [ -n "$sha" ]; then
      body=$(printf '{"message":"upload: %s","content":"%s","sha":"%s","branch":"%s"}' "$name" "$b64" "$sha" "$BRANCH")
    else
      body=$(printf '{"message":"upload: %s","content":"%s","branch":"%s"}' "$name" "$b64" "$BRANCH")
    fi
    api -X PUT "https://api.github.com/repos/$REPO/contents/$path" -d "$body" >/dev/null
    echo "已上传: $path ✅"
  done
fi

# ---------- 生成链接 ----------
echo
echo "================ 链接 ================"
for f in "$@"; do
  name="$(date +%Y-%m-%d)-$(basename "$f")"
  p="$DIR/$name"
  echo "--- $name ---"
  echo "raw     : https://raw.githubusercontent.com/$REPO/$BRANCH/$p"
  echo "jsdelivr: https://cdn.jsdelivr.net/gh/$REPO@$BRANCH/$p"
  echo "fastly  : https://fastly.jsdelivr.net/gh/$REPO@$BRANCH/$p"
  echo "MD      : ![$name](https://cdn.jsdelivr.net/gh/$REPO@$BRANCH/$p)"
done
