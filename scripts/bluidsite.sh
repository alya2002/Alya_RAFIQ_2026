#!/bin/bash

echo "Rebuilding site..."


rm -rf public
mkdir public/docs


cp -r assets public/

for page in pages/*.html; do
FILE="${page#pages/}"
echo -n "> building ${FILE}... "
scripts/buildpage.sh "$page" "public/docs/$FILE"
echo "done."
done

echo "Finished!"
