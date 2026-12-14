# Sources and reproduction boundaries

The scope is a bare diameter path on t >= 5 vertices plus a separate diameter edge, exactly one occupied jump, a selected seam, and the strict original high ratio delta/m+m > sqrt(3). The main corollary additionally assumes a pin and retained unit surplus -1 with positive original surplus. The sufficient test controls the number and minimum graph of the pins; it is not unconditional for other deficits. It proves minimum rarity, not third-distance rarity.

The exact pinned local sources in theorem.md were fetched and hashed:

| Source | SHA-256 | Use |
|---|---|---|
| 1960 theorem | 7f6e3aa1c37a6b4c1ce0770f9d4f8f614113ab288f470eecb8ee67d8ce3b0880 | Opposite shores, cut graph, active unit arms and cut marks. |
| 2106 theorem | b4051747df2d223f3c4e17ca2765e029e90af0d5787a115c880f4989798055a1 | No active-active minimum pair and the active degree bound. The source's global support-layer alternatives are not applied. |
| 2579 theorem | d732bea794a7968c72fa45088f13011a33369c5ce3ac09d99dd9dbec81be80be | Bare-path parity word, induced triple of diameters, units and original word. Equation (3) applies for the seam-deleted census, not its global third-rank theorem. |
| 2597 theorem | 732b3cfdd9ca3672c4b898facae630dbcbf0ea36de2e88bf226a1d6eaa236c74 | Original cut geometry, strict seam height and its exactly two supports, count change under seam deletion. No minimum rank is counted after deletion and the source's low-ratio theorem is not applied. |
| 2202 mixed note | 49da763c0a112091173064d53d83af510107ae9dc758a1ba2552241633aaf8ed | Prior angular-cell mechanism, comparison only. The necessary fixed-scale normal bounds and saturated-pin independence are rederived. |
| 2120 theorem | def4b7b798ec10d7076cb03d77ae4a96e7d88332eb17f41eab557d8886916d47 | Prior threshold context, not a proof dependency. |

General problem context: Erdős–Pach multiplicity question, Erdős Problems #132 (https://www.erdosproblems.com/132, checked 2026-12-14); the convex-position theorem and other geometric subcases do not imply a two-component result with pins. Neither novelty priority nor an answer to the general problem is claimed.

Run `python3 -IB verify.py` and compare to `replay.txt`. The result does not depend on code coverage for geometric realizability. All source dependencies are public; no unreviewed companion result or private argument is needed.
