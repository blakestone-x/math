# Verification — author and independent exact terminal replay complete

This is a computer-assisted proof with exact rational certificate checks, not a floating-point optimization argument or a formal proof-assistant verification.

## Artifacts and reproduction

Python 3 with NumPy and SciPy 1.17 / bundled HiGHS (numerical certificate proposer only); `Fraction` from the Python standard library performs every acceptance comparison. No network/data dependency. The programs use the persistent HiGHS internal binding for numerical proposals; any numerical solver failure or timeout is not accepted as a certificate. Exact dual lower bounds, phase-slack certificates, and outward range bounds are checked in rational arithmetic.

Exact files including final newline:
- `verify-compact-A.py`: 12,282 bytes, SHA256 `e2dca4d4e8b7383f16b183b22bdf529b85371a34f4dc72c33ad62b30eb1f583a`.
- `verify-M-band.py`: 31,512 bytes, SHA256 `a5203bfbbc71187b37d844917dc356166e55e46b6a7f981be1aada4df4de3b8b`.
- `verify-unique-cutter.py`: 33,880 bytes, SHA256 `8c10f00da1fac61093084445324e0ec8dbf0d8544b0153344204702fb4850ac4`.
- `verify-masks.py`: 33,570 bytes, SHA256 `cff6b2d79cb5634e5957da5acda1ea8ea2ef213505e2ae05456a53e3d5262528`.
- `verify-mask6.py`: 34,776 bytes, SHA256 `3da02b2ccdc17d505d795b5d47c0955a7f7b2a05f4c1af94a2aab04170243b4e`.

Run:
```sh
export OPENBLAS_NUM_THREADS=1
python verify-compact-A.py
python verify-M-band.py
python verify-unique-cutter.py
python verify-masks.py 0 1 2 3 4 5 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26
python verify-mask6.py 6
```
The explicit mask index lists matter: the main program's default would also try the unreviewed original branch6 algorithm, whereas variant6 is the exact terminal certificate for that branch. The programs assert complete terminal results and may be run with separate explicit subsets of indices. CPU/runtime and numerical proposal choices affect elapsed times and could affect exact tree counts on a different solver version; only exact terminal PASS establishes each branch.

## Exact prerequisite terminals

- Compact A enclosure: 747 nodes,175 exact LP exclusions,3 geometric,196 residual cells,0 pending. All 196 residual cells assert exactly within the stated A enclosure. This is confinement only, not an exclusion of those cells.
- Five M-attainer categories: exact inequalities 3/8≤M≤3/4, selected off-sum bound .7991071428571429<1. Sixth attainer globally excluded in preceding independently verified paper (35 nodes14 bare+4 geometric).
- Unique cutter: 121 nodes,61 LP leaves, zero geometry/range/repair/unresolved/pending, depth9; min displayed strict lower 12.000180747205237. Corrected raw removes an unused categorical simple call from the unlabelled program; prior terminal had zero such cuts and corrected author replay reproduced exactly the same results.
- Uncut equality: independent analytic proof; the orthogonal block configuration genuinely has r=0 after normalized Gale reduction, so strictness in the genuine r4 class.

## All 27 distinct exact mask terminals

Index | Nodes | Bare LP | Exact range | Repaired law
---:|---:|---:|---:|---:
0 | 315 | 7 | 0 | 151
1 | 147 | 41 | 0 | 33
2 | 169 | 44 | 0 | 41
3 | 235 | 45 | 0 | 73
4 | 201 | 43 | 0 | 58
5 | 291 | 46 | 0 | 100
6* | 135 | 7 | 27 | 34
7 | 15 | 8 | 0 | 0
8 | 21 | 11 | 0 | 0
9 | 23 | 12 | 0 | 0
10 | 29 | 15 | 0 | 0
11 | 21 | 11 | 0 | 0
12 | 25 | 13 | 0 | 0
13 | 51 | 26 | 0 | 0
14 | 77 | 37 | 0 | 2
15 | 89 | 43 | 0 | 2
16 | 45 | 23 | 0 | 0
17 | 57 | 29 | 0 | 0
18 | 105 | 47 | 0 | 6
19 | 15 | 8 | 0 | 0
20 | 3 | 2 | 0 | 0
21 | 3 | 2 | 0 | 0
22 | 19 | 10 | 0 | 0
23 | 3 | 2 | 0 | 0
24 | 19 | 10 | 0 | 0
25 | 47 | 24 | 0 | 0
26 | 7 | 4 | 0 | 0
**Total** | **2167** | **570** | **27** | **500**

All actual author mask runs printed True, and every mask had zero geometry exclusions, zero unresolved and zero pending nodes. Total binary forest check 2167=2(570+27+500)−27. Starred index6 uses alternate exact necessary safe-pair McCormick cuts and retained-max upper endpoint contraction; it had 36 pair-law attempts, 34 successful pair-law leaves, 27 exact range leaves, depth9, and terminal exit0. All other masks use the main bounded exact raw and no range-only leaves. The author ran disjoint mask subsets in parallel; the main CLI wrapper asserts each True. The authoritative machine-readable author receipt is included.

## Independent review and exact replay

Analytic reviews of the source/structural synthesis, compact A/M and unique cutter, genuine uncut equality, rho-law, mask partition, exact outer LP arithmetic, and mask6 variant passed independent internal reviewers. Independent exact runs of every one of the 27 distinct masks reproduced all author counts. The 20 multi-edge masks gave 674 nodes,337 bare+10 pair leaves; single mask1 gave147 nodes,41 bare+33 repair; mask2 169/44+41; mask3 235/45+73; mask4 201/43+58; mask5 291/46+100; variant6 135/7 bare+27 range+34 repair; the last empty mask0 gave315/7 bare+151 repair, depth10, elapsed1277.617473602295s, exact terminal exit0. All independent terminals had zero unresolved/pending, and the total distinct mask-tree counts remain2167/570 bare+27 range+500 repair. Do not add repeating reviewer runs to domain counts.

No counts add overlapping author and reviewer replays. No formal Lean verification or external journal review claimed.

## Exact replay environment and convenience driver
The independent last mask used Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0, HiGHS 1.8.0, Linux 6.18.64 x86_64, glibc 2.41. The included requirements.txt pins NumPy/SciPy. `python replay_all.py --hashes-only` passed for all five sources, and the driver passed Python compilation. `python replay_all.py` runs the same independently verified checker commands in sequence, checking hashes and exit codes first; actual independent terminal runs were performed separately in parallel rather than through this convenience driver. No runtime guarantee.
