#!/bin/bash
#
# File name: diy-part1.sh
# Description: OpenWrt/ImmortalWrt DIY script part 1 (Before Update feeds)
#

# 确保 feeds.conf.default 存在
if [ ! -f "feeds.conf.default" ]; then
  echo "Error: feeds.conf.default not found!"
  exit 1
fi

# 添加第三方插件源辅助函数（避免重复写入）
add_feed() {
  local feed_type="$1"
  local feed_name="$2"
  local feed_url="$3"

  if grep -qE "^[[:space:]]*${feed_type}[[:space:]]+${feed_name}[[:space:]]+" feeds.conf.default; then
    echo "Feed '${feed_name}' already exists in feeds.conf.default, skipping."
  else
    echo "${feed_type} ${feed_name} ${feed_url}" >> feeds.conf.default
    echo "Added feed: ${feed_type} ${feed_name} ${feed_url}"
  fi
}

# 引入 OpenClash 插件源（默认拉取 master 分支）
add_feed "src-git" "openclash" "https://github.com/vernesong/OpenClash.git;master"

# 如有其他第三方源，可按相同格式继续追加：
# add_feed "src-git" "istore" "https://github.com/linkease/istore;main"
# add_feed "src-git" "mosdns" "https://github.com/sbwml/luci-app-mosdns.git;v5"

echo "Current feeds.conf.default:"
cat feeds.conf.default
