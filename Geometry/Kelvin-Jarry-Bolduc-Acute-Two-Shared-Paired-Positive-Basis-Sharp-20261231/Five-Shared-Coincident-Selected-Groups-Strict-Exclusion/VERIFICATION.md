# Verification

## Replay (Node.js; no packages required)

```sh
node coincident-checker.js 0 1 2 3
node aggregate-checker.js
```

Do not invoke the legacy first checker without explicit arguments: its default includes an abandoned individual-singleton fifth chart. The fifth partition instead uses the new aggregate checker. Treat any missing terminal PASS, unresolved status, exception, or mismatch as failure.

| Assignment partition | Nodes | Leaves | Maximum depth |
|---|---:|---:|---:|
| 4+1 | 43 | 22 | 7 |
| 3+2 | 163 | 82 | 12 |
| 3+1+1 | 1559 | 780 | 18 |
| 2+2+1 | 22589 | 11295 | 26 |
| 2+1+1+1 | 32041 | 16021 | 27 |
| Total | 56395 | 28200 | |

The final exact JSON terminal is `{"n":32041,"counts":[0,0,10,1902,1136,12973],"depth":27,"leaves":16021,"status":"PASS","fallbacks":0}`. First four terminal fallback counts are zero. No unresolved leaves. The forest identity is 56395 = 2·28200 − 5.

Two independent nonauthor reviews reconstructed the geometric inequalities and fixed-point interval logic, and actually replayed the five charts with matching counts. The first independent review used the original four-part checker and then the new aggregate checker; the second independently replayed both. In the aggregate diagonal inequality the own selected coefficient is `a_ii`, not the actual total `T_i`; the valid bound is `C_i U_i ≥ a_ii² ≥ [p_i/(1−p_i)]²`. The code uses this valid lower bound.

All certificate decisions use rational outward arithmetic; safe-integer verification guards arithmetic and BigInt fallback is available. Split priority is heuristic only. Independent internal mathematical review and exact replay are not formal proof-assistant verification or external peer review.

Scope: e=0, r=5, at most four selected attaining groups, arbitrary group dimensions; no all-distinct or all-deficit-five claim.
