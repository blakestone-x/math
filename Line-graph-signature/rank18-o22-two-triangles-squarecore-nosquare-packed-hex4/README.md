# Rank 18: adaptive no-surviving-square projected pilot

In the square-core two-sterile-triangle family, restrict to center pairs that hit every core square. The expanded seed has no surviving square and hence no square conflict. The [previous complete pentagon count](../rank18-o22-squarecore-nosquare-symbolic/README.md) covers all 94,149 such representatives and 542,493,561 post-pentagon projected masks. The emitter adds row printing only to that exact checksum-guarded calculation. The arithmetic plan divides the original row order without gaps into 1,519 logical blocks and 311 packs.

Only packs 0, 77, 155, and 233 ran projected clean-hex verdicts. The sole overlap with the earlier 64-type count and 32-type witness proof is exact original row 0. Its 54 masks (46 old hex, 0 pure, 8 already witnessed) are bound to the pinned earlier receipts and omitted from new computation and new folds.

| Scope | Types | Active | After pentagon | Old hex | Pure hex | Direct |
|---|---:|---:|---:|---:|---:|---:|
| Newly checked | 1,156 | 1,148 | 6,472,698 | 6,137,947 | 60,843 | 273,908 unsearched |
| Prior row reused | 1 | 1 | 54 | 46 | 0 | 8 already witnessed |
| Pilot union | 1,157 | 1,149 | 6,472,752 | 6,137,993 | 60,843 | 273,916 total |

The worker checks canonical centers, no surviving square on the literal core conditions, the exact 21 eligible links, and projected pentagon and clean-hex rules. No actual expanded graph or new matching witness ran.

## Replay

Set `CORES` to the pinned smoothing catalogue, `LEGACY_SYMBOLIC` to the previous 64-type `nosquare-pilot-final.txt`, and `LEGACY_WITNESS` to the exact `squarecore-pilot-witness-final.txt`. The freezer authenticates all three.

```sh
g++ -O3 -std=c++20 -Wall -Wextra -pedantic emit_nosquare_penta_rows.cpp -o emit
./emit "$CORES" "$LEGACY_SYMBOLIC" > emitted.txt
grep '^row ' emitted.txt > rows.txt
python3 plan_no_square_packs.py "$CORES" rows.txt > plan.json
python3 freeze_nosquare_hex4.py "$CORES" rows.txt plan.json "$LEGACY_SYMBOLIC" "$LEGACY_WITNESS" fresh-inputs > preflight.txt
cmp preflight.txt nosquare-hex4-preflight-final.txt
g++ -O3 -std=c++20 -Wall -Wextra -pedantic count_o22_t2_squarecore_nosquare_hex4.cpp -o count
python3 run_nosquare_hex4.py ./count nosquare-hex4-preflight-final.txt fresh-inputs fresh-counts nosquare-hex4-receipts-SHA.txt > replay.txt
cmp replay.txt nosquare-hex4-final.txt
```

Rows SHA-256 `429a0e5f1429a51367c729bf549fdaea7a7d6ab11534e6dc5721d506f427d6b6`; plan SHA-256 `4974d84c57e9272d9046a094d81c889fbfb0ec8307ce210e3c0c777ec5db9c87`. A fresh build independently matched all 22 pinned receipt hashes and the exact aggregate `67f607c1a89b2e8248f128e90a0a5b34132f533ab1c422077068321789a8aed1` in a 0.349-second projected replay. Each worker ran sequentially with a 180 MiB address-space, 40 CPU-second and 50 wall-second guard.
