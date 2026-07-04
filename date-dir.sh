#!/bin/bash
#
#use in qbittor  /home/nutz/md5tor.sh "%F" "%N"
#
PASSED=$1

if   [ -d "${PASSED}" ]
then echo "${PASSED} is a directory";
cd "${1}"
#/usr/bin/find -maxdepth 2 -type f -exec md5sum {} + >> "${1}".md5 
#/usr/bin/find -maxdepth 2 -type f -exec sha256sum {} + >> "${1}".sha256 
#mv "${1}".md5 "${1}"
#mv "${1}".sha256 "${1}"
date_dir="$1 $(date "+%Y-%m-%d")"
#mkdir -p "$date_dir"
mv "${1}" "$date_dir"
elif [ -f "${PASSED}" ]
then echo "${PASSED} is a file";
date_dir="$1 $(date "+%Y-%m-%d")"
mkdir -p "$date_dir"
mv "${1}" "$date_dir"
#cd "$date_dir"
#/usr/bin/find -maxdepth 2 -type f -exec md5sum {} + >> "${1}".md5 
#/usr/bin/find -maxdepth 2 -type f -exec sha256sum {} + >> "${1}".sha256 
#mv "${1}".md5 "$date_dir"
#mv "${1}".sha256 "$date_dir"
#else echo "${PASSED} is not valid";
echo `date +"%Y-%m-%d- - -${2}"` >> /home/nutz/torrent-history.list
exit 0
fi
