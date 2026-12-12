# Rank-20 order-20 cyclically-four exact-girth-five pilot

The canonical generator independently reproduces 5,751 simple connected cubic seeds of order 20 and exact girth five. Literal removal of edges leaves 5,743 cyclically-four-edge-connected types, one 2-edge-cut type and seven nontrivial 3-edge-cut types. The exact clean-pentagon conflict projection leaves 694,638,890 masks on 4,320 active types. This is a prospective count, not a solved class.

For nine specified diverse seeds the projected masks total **878,624**. The exact solver checks each with a nine-edge forest matching, and a separate endpoint auditor verifies each by leaf pairing. No fallback occurred. The clean-pentagon transfer excludes the other markings on those nine; it drops fictitious rank two to the proven rank-18 eight-edge witness and gains one.

```sh
g++ -std=c++20 -O3 -Wall -Wextra -pedantic census.cpp -o census
./census > census.txt
python3 gates_count.py > fresh-counts.txt
cmp counts.txt fresh-counts.txt
python3 make_pilot.py
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify.cpp -o verify
g++ -std=c++20 -O3 -Wall -Wextra -pedantic audit.cpp -o audit
(ulimit -Sv 184320 -t 40; timeout -k 1 50 ./verify g5-pilot 0 9 878624; timeout -k 1 50 ./audit g5-pilot 0 9 878624) > replay.txt
cmp replay.txt final.txt
```

The remaining cyclically-four types and other girths are outside this pilot.
