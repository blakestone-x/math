# Eulerian matrix square: exact contiguous certificate through row 1536

The [outward dyadic interval verifier](verify_square_ball_rows.cpp) exactly certifies every row 1281–1536 at precision 1664, including 360,320 additional simple negative roots and 256 simple zeros at the origin. The [previous exact range](dyadic-ball-rows.md) covers rows 1–1280; thus each row through **1536** is real-rooted, with all roots simple.

```sh
g++ -O3 -fopenmp verify_square_ball_rows.cpp -lgmpxx -lgmp -o verify_square_ball_rows
set -o pipefail
OMP_NUM_THREADS=4 ./verify_square_ball_rows 1281 1536 1664 | sort -nk2
```

The [sorted receipt](dyadic-ball-rows-gmp-replay-1281-1536.txt) reports all 256 exact completions. This is a finite certificate, separate from the [effective lower-side root count](effective-positive-ladder.md). The remaining effective annular estimate is still open.
