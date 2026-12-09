#!/bin/sh

# functions

# $1 = sources
# $2 = tarball name

check_root()
{
	if [ "$(id -u)" -ne 0 ]; then
		printf "02-fetch-sources.sh: ERROR: this scripts must be ran with root privileges\n"
		exit 1
	fi
}

fetch_sources()
{
	for link in $1; do
		if curl -fL "$link" -o /workspace/sources/$2; then
			break
		fi

		printf "02-fetch-sources.sh: link '%s' failed, continuing\n" "$link"
	done

	if [ ! -f /workspace/sources/$2 ]; then
		printf "02-fetch-sources.sh: ERROR: all links for '%s' failed\n" "$2"
		rm -rf /workspace/sources
		exit 1
	fi
}

# links

GLIBC_SOURCES="
https://ftp.gnu.org/gnu/glibc/glibc-2.44.tar.xz
https://mirrors.kernel.org/gnu/glibc/glibc-2.44.tar.xz
https://mirrors.tuna.tsinghua.edu.cn/gnu/glibc/glibc-2.44.tar.xz
"
BUSYBOX_SOURCES="
https://busybox.net/downloads/busybox-1.38.0.tar.bz2
"

GIT_SOURCES="
https://www.kernel.org/pub/software/scm/git/git-2.55.0.tar.xz
"

CURL_SOURCES="https://curl.se/download/curl-8.21.0.tar.xz"

# checking and creating sources directory

check_root
mkdir -p /workspace/sources || exit 1

# fetching sources

fetch_sources "$GLIBC_SOURCES" "glibc-2.44.tar.xz" || exit 1
fetch_sources "$BUSYBOX_SOURCES" "busybox-1.38.0.tar.bz2" || exit 1
fetch_sources "$GIT_SOURCES" "git-2.55.0.tar.xz" || exit 1 
fetch_sources "$CURL_SOURCES" "curl-8.21.0.tar.xz" || exit 1

printf '02-fetch-sources.sh: sucessfully downloaded all sources'
