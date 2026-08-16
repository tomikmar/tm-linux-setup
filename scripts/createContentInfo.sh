#!/bin/bash

set -euo pipefail


CREATION_TIME=$(date +"%Y-%m-%d-%H%M")
CONTENT_FILE=content.${CREATION_TIME}.md5

FIND_EXCLUDE=( ! -name 'content*.md5*' )

echo "# Created                        :  ${CREATION_TIME}"          | tee ./${CONTENT_FILE}
echo "# Base dir                       :  $(pwd)"                    | tee -a ./${CONTENT_FILE}

echo "# Files and dirs (no excludes)   : $(find . | wc -l)"          | tee -a ./${CONTENT_FILE}
echo "# Files only (no excludes)       : $(find . -type f | wc -l)"  | tee -a ./${CONTENT_FILE}
echo "# Dirs only (no excludes)        : $(find . -type d | wc -l)"  | tee -a ./${CONTENT_FILE}

echo "# Files and dirs (with excludes) : $(find . "${FIND_EXCLUDE[@]}" | wc -l)"         | tee -a ./${CONTENT_FILE}
echo "# Files only (with excludes)     : $(find . -type f "${FIND_EXCLUDE[@]}" | wc -l)" | tee -a ./${CONTENT_FILE}

echo "# Space used (h, no excludes)    : $(du -sh)"                  | tee -a ./${CONTENT_FILE}
echo "# Space used (b, no excludes)    : $(du -s)"                   | tee -a ./${CONTENT_FILE}
echo "# Command                        : " \
   "find . -type f ${FIND_EXCLUDE[*]} -print0 | sort -z | xargs -0 md5sum -b" | tee -a ./${CONTENT_FILE}
echo "# Script version :  1.1.0 (2026.08.16) "        | tee -a ./${CONTENT_FILE}
echo "#"                                              | tee -a ./${CONTENT_FILE}

find . -type f "${FIND_EXCLUDE[@]}" -print0 | sort -z | xargs -0 md5sum -b | tee -a ./${CONTENT_FILE}
# The pipeline above may complete even if errors occur (e.g. no access permissions) - check the status code $?

