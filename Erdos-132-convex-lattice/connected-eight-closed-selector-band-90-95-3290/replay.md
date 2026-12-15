# Reproducing the [9,9.5] original connected P8 certificate

Required: g++ on a 64-bit Linux host, Python 3, and nm. The slow step is the full independent 320-shard replay; no part of it is required to use canonical historical gzip headers or the historical executable. Keep assertions enabled. The exact tested executable used Debian g++ 14.2.0-19, C++20, optimization, and UBSan without recovery, with macros LO10=90 and HI10=95. See [historical-build.json](historical-build.json). Build with the driver: the source's default bounds are for a different experiment.

~~~sh
sha256sum -c 3290.sha256
cat expected.part01.txt expected.part02.txt expected.part03.txt expected.part04.txt > expected.json
printf '%s\n' '78ade1a593d45a074f3b866ed8fb39010113289d83c13052bf0ca331c5702866  expected.json' | sha256sum -c -
python3 -IB cold90.py radix
python3 -IB cold90.py build
python3 -IB cold90.py run --expected expected.json --expected-sha 78ade1a593d45a074f3b866ed8fb39010113289d83c13052bf0ca331c5702866
python3 -IB cold90.py verify --expected expected.json --expected-sha 78ade1a593d45a074f3b866ed8fb39010113289d83c13052bf0ca331c5702866 > regenerated.log
cmp qualified.log regenerated.log
cmp qualified.log independent-summary.json
printf '%s\n' '75ea48f5044f81a21e90f9d574b7e5e7062a31be955d8bab36ea23d084500884  independent-ranges.json' | sha256sum -c -
~~~

The flat radix is standalone in cold90.py: it independently reconstructs the weak combinations, applies the exact rational prefix filter at 9, and checks the canonical input-word hash. The original P9 packet has the same word/rank input family, not the same P8 root predicate stream or checks. No P9 predicate or certificate is used here. The range partition is \([ \lfloor737594i/320\rfloor,\lfloor737594(i+1)/320\rfloor )\) for \(0\le i<320\); an existing atomic file is reused only after qualifying it. Every successful range must produce ordinary stdout with the exact word and root identities and tree/counter equations and empty stderr. The raw SHA-256 in each range row refers to uncompressed native stdout. A partial, interrupted or nonzero-exit result cannot be counted. The run has an exclusive writer lease; if interrupted, rerun the same command without deleting successful files.

The four expected chunks reconstruct the exact author freeze containing the source pin, original summary, and all 320 ranges. The independent replay regenerated a byte-identical range ledger at the SHA-256 above. The summary records 149,226 words, 25,380 retained, 737,594 examined roots, depth 31, zero open, 14,777,806 splits, and 77,186 algebra + 9,842,770 population + 5,085,429 path + 510,015 prefix leaves. The independent root stream hash is 3078fd9f7f527a2a20f9c486c2fe93c918a3de171f5959aedb1cb3e99f5da9be; the input word hash is 4b097ee77afd3c640eb672a69c013146faf945ad83d2d1d134a69024220c33df. A positive displacement root must be precisely one path leaf with no splits, because the original nonminimum cut/no-cut results are used analytically instead. The half-open integer range indices do not make the physical selector band half-open: its two endpoints are included in the initial geometric enclosure.
