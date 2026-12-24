# Exact supplementary guarded-leaf replay (December 24, 2026)
Run `node EST-XP-Guarded-Leaf-Exhaustive-Checker-20261224.js`. The checker exhaustively enumerates connected labelled simple graphs on 2 through 6 vertices. For each vertex v of nonbridge degree at most two and each other vertex u, it applies the manuscript's deletion transform, checks connectedness, feedback-edge rank and all surviving nonbridge degrees, then checks every original connected vertex subset containing both u and v (which includes all prefixes relevant under the common-neighbour assumption). It directly verifies that the number of vertices losing nonbridge degree is at most twice the rank drop. This finite replay supplements the general proof, not a proof of the arbitrary-size theorem or a test of the complete path-packing DP.

Source: 2354 bytes, SHA256 23b32163d5727403b285d2da48fb724362d6f61130eec5ccd092198d1a23bc56.

```json
{
  "graphs": 27475,
  "transforms": 425144,
  "prefixChecks": 3883628,
  "drops": 152358,
  "failures": [],
  "totalFailures": 0
}
```
