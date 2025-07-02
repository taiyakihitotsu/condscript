#!/bin/bash

echo ""
echo -e "[condsmith🔨] Comparing with the original ..."

diff -ruN src .ignore/.tmp/src > .ignore/diff.patch

if [ -s .ignore/diff.patch ]; then
   git --no-pager diff --color src .ignore/.tmp/src
   rm -rf .ignore/.tmp .ignore/diff.patch
   echo -e "\n\033[31m[condsmith🔨] Original src file is not formatted.\033[0m"
   exit 1
else
   rm -rf .ignore/.tmp .ignore/diff.patch
   echo -e "\033[32m[condsmith🔨] Original src file is formatted well.\033[0m"
   exit 0
fi
