#!/bin/bash
#
# File name: diy-part1.sh
# Description: OpenWrt/ImmortalWrt DIY script part 1 (Before Update feeds)
#

if [ ! -f "feeds.conf.default" ]; then
  echo "Error: feeds.conf.default not found!"
  exit 1
fi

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

# 如需后续手动添加单个插件源，可取消下方注释示例：
# add_feed "src-git" "custom_pkg" "https://example.com/repo.git;main"

echo "Current feeds.conf.default:"
cat feeds.conf.default
