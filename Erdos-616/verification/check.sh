#!/bin/sh
# Run in the directory containing this script.
set -eu
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
"${CXX:-c++}" -std=c++17 -Wall -Wextra -O3 cells.cpp -o "$tmp/cells"
for rank in 21 26
do
    gzip -dc "../../Erdos-616-rank-$rank/proof.events.gz" > "$tmp/$rank"
    "$tmp/cells" "$rank" < "$tmp/$rank" > "$tmp/output"
    cmp "$tmp/output" "expected$rank.txt"
    cat "$tmp/output"
done
expect_rejection() {
    status=0
    "$tmp/cells" "$1" < "$tmp/bad" > "$tmp/output" 2> "$tmp/error" || status=$?
    if [ "$status" -ne 1 ] || ! grep -Fxq "Verification failed near line $2." "$tmp/error"
    then
        echo "Unexpected outcome for control $3" >&2
        exit 1
    fi
    echo "Rejected $3"
}
sed '9706d' "$tmp/21" > "$tmp/bad"
expect_rejection 21 9706 'missing rank-21 event'
{ sed -n '2096p' "$tmp/26"; cat "$tmp/26"; } > "$tmp/bad"
expect_rejection 26 1 'early rank-26 deletion'
sed '1s/ 7 11 29 30 14$/ 7 7 7 7 7/' "$tmp/26" > "$tmp/bad"
expect_rejection 26 1 'overfilled rank-26 cell'
