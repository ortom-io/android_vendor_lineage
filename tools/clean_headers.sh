#!/bin/bash
set -eu

export ANDROID_BUILD_TOP="$PWD"

# Remove single-arch asm headers installed for KERNEL_ARCH so multilib targets
# (e.g. arm32 + arm64) use bionic's per-architecture kernel/uapi/asm-* headers,
# and drop kernel linux/eventpoll.h so bionic's <linux/eventpoll.h> (which
# delegates struct epoll_event to <bits/epoll_event.h>) avoids redefinition.
rm -rf "$1/usr/include/asm" "$1/usr/include/linux/eventpoll.h"

./bionic/libc/kernel/tools/clean_header.py -u \
    "$1/usr/include/asm-generic/signal.h" \
    "$1/usr/include/linux/swab.h"
