#!/bin/sh

# functions

# $1 = sources
# $2 = tarball name

check()
{
	if [ "$(id -u)" -ne 0 ]; then
		printf "02-fetch-sources.sh: ERROR: this scripts must be ran with root privileges\n"
		exit 1
	fi

	if [ -z "$LFN" ]; then
		printf "02-fetch-sources.sh: ERROR: '%s' is not defined\n" '$LFN'
		exit 1
	fi
}

fetch_sources()
{
	for link in $1; do
		if curl -fL "$link" -o $LFN/tools/$2; then
			break
		fi

		printf "02-fetch-sources.sh: link '%s' failed, continuing\n" "$link"
	done

	if [ ! -f $LFN/tools/$2 ]; then
		printf "02-fetch-sources.sh: ERROR: all links for '%s' failed\n" "$2"
		rm -rf $LFN/tools/ 
		exit 1
	fi
}

# links

MUSL_SOURCES="
https://musl.libc.org/releases/musl-1.2.6.tar.gz
"
BUSYBOX_SOURCES="
https://busybox.net/downloads/busybox-1.38.0.tar.bz2
"

KERNEL_SOURCES="
https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.8.tar.xz
"

LLVM_SOURCES="
https://github.com/llvm/llvm-project/releases/download/llvmorg-23.1.7/llvm-project-23.1.7.src.tar.xz
"

GIT_SOURCES="
https://www.kernel.org/pub/software/scm/git/git-2.55.0.tar.xz
"

CURL_SOURCES="
https://curl.se/download/curl-8.21.0.tar.xz
"

# checking and creating sources directory

check
mkdir -p $LFN/tools || exit 1

# fetching sources

fetch_sources "$MUSL_SOURCES" "musl-1.2.6.tar.gz" || exit 1
fetch_sources "$BUSYBOX_SOURCES" "busybox-1.38.0.tar.bz2" || exit 1
fetch_sources "$KERNEL_SOURCES" "linux-7.3.8.tar.xz"
fetch_sources "$LLVM_SOURCES" "llvm-project-23.1.7.src.tar.xz" || exit 1
fetch_sources "$GIT_SOURCES" "git-2.55.0.tar.xz" || exit 1 
fetch_sources "$CURL_SOURCES" "curl-8.21.0.tar.xz" || exit 1

printf '02-fetch-sources.sh: sucessfully downloaded all sources\n'
