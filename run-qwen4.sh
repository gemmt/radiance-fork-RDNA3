#!/bin/sh
# radiance gfx1100-port Qwen4-35B-A3B IQ4R 生产启动
# 单卡 gfx1100 / 320K ctx / i8 KV / MTP 草稿 1（实测峰值）
#
# 两个必需环境，缺一个就起不来：
#   RADIANCE_HOME  指向构建树的插件目录。服务默认找 /usr/local/share/radiance/kernels,
#                  该路径不存在, 会报 io error 直接退出（错误信息误导为磁盘问题）。
#   LimitMEMLOCK  KV 流式镜像需 3.64 GiB 可锁宿主内存, 由单元文件给 infinity。
#                  默认 8 MiB 会静默跳过锁定。
cd "/home/gemmt/radiance"
export RADIANCE_HOME="/home/gemmt/radiance/build/radiance_home"
export HOME="/home/gemmt"
export TMPDIR="/tmp"
exec "/home/gemmt/radiance/build/bin/radiance" --config "/home/gemmt/radiance/qwen4.yaml"