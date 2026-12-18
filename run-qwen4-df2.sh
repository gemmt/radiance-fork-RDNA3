#!/bin/sh
# radiance v2.10.1 Qwen4-35B-A3B IQ4R-V4-DF2 启动 — 8080
# 单卡 gfx1100 / 320K ctx / i8 KV / 草稿 1 (df2 含 dflash+mtp)
# 必需: RADIANCE_HOME 指构建树插件目录; LimitMEMLOCK 由 systemd 单元给 infinity.
TREE="${TREE:-$HOME/radiance-290}"   # <按自己环境改树根>
cd "$TREE" || exit 1
export RADIANCE_HOME="$TREE/build/radiance_home"
export TMPDIR="/tmp"
exec "$TREE/build/bin/radiance" --config "$TREE/${CONF:-qwen4-df2.yaml}"