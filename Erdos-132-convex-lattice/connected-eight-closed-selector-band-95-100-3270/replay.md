# Reproducing the closed [9.5,10] P8 certificate

The check is intentionally slow and serial. The historical cold run used Debian g++ 14.2.0-19, C++20, assertions enabled and undefined-behavior checks. No logs from other bands are used. The threshold macros below are mandatory; the unchanged source has default macros for other experiments.

~~~sh
sha256sum -c 3270.sha256
cat ranges.json.part1 ranges.json.part2 ranges.json.part3 > ranges.json
printf '%s\n' '81bdd4d8bd3be53ed848297aa1d304e6ca5bc93e0732f080337a07cc60ec7f37  ranges.json' | sha256sum -c -
g++ -std=c++20 -O3 -fsanitize=undefined -fno-sanitize-recover=all \
  -DLO10=95 -DHI10=100 verify-p8.cpp -o native-cold-p8-95
python3 -I qualify.py
~~~

For the historical range partition, the two timeout parent ranges have exact midpoint splits. Starting in a clean checkout, specify those partition entries before running:

~~~sh
mkdir -p cold-p8-95
printf '339385\n' > cold-p8-95/p-338424-340347.split
printf '352845\n' > cold-p8-95/p-351884-353807.split
python3 -I drive.py
python3 -I qualify.py cold-p8-95 regenerated-ranges.json > regenerated.log
diff -u qualified.log regenerated.log
diff -u ranges.json regenerated-ranges.json
~~~

The driver accepts completed ranges, splits timed-out ranges with empty diagnostic output, and never counts partial output. If a slower machine adds further splits or a different successful partition is chosen, the number of shards and the per-range index can differ. The qualifier still requires the same canonical word and root stream hashes, all exact global counters, the same depth 31, no open roots, and complete disjoint coverage. To reproduce exactly the supplied range ledger on a slower machine, run each listed half-open interval directly with the same native executable, save standard output unmodified as the uncompressed contents of the corresponding p-LO-HI.log.gz, and keep its actual p-LO-HI.err (which must be empty). Do not count a nonzero exit. Then qualify as above. The reference range SHA-256 values concern **uncompressed** logs, not nondeterministic gzip headers.

The exact historical executable hash is 1da0086b7986b97b6d031eb7fe10612f56576f51512259ce74ee14e0d9f181c6. Executable bytes can vary by compiler build; the mathematical certificate is the unchanged C++ and the qualified exact stream and range data, not a requirement to use that binary. Its independently checked execution had assertions enabled, UBSan without recovery, and empty stderr per successful range.

The historical final qualification reports:
- 149,226 words, 20,335 retained words, 505,714 roots;
- depth 31, zero open, 265 successful shards;
- 11,462,277 splits; 136,589 algebra, 7,306,252 population, 3,897,951 path and 627,199 prefix terminal boxes;
- canonical word SHA-256 73758df51812476e5e532ccb565a5ddab61ecce57f21883fa1a6472dcc35ad3a;
- canonical root SHA-256 840e6dff717bf58dc29a583834d521df260dde6c8087fea11015efdab31eb4a5.

The range ledger has 265 exact contiguous range entries with counters and digests. It is intentionally stored in three byte chunks to keep individual artifacts manageable. The combined raw range ledger SHA-256 and expected qualifier stdout are sufficient to check the historical partition; the raw full log archive is not needed in the repository.
