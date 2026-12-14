# Exact source and diagnostic boundaries (2621)

The theorem applies only to a bare path on at least five vertices plus a separate diameter edge, both jumps occupied, at least one pin, positive original unit surplus, and retained unit surplus exactly minus one after deleting selected seams. The low ratio (including equality) uses the third-largest distance; the strict high ratio uses the minimum from the original configuration. The theorem does not assert rarity of the third-largest distance in the high branch, no-cut rarity, more general deficit, or unrestricted Erdős #132.

| Local source | Exact SHA-256 | Role |
|---|---|---|
| 1960 | 7f6e3aa1c37a6b4c1ce0770f9d4f8f614113ab288f470eecb8ee67d8ce3b0880 | Cut opening, staircase and mark inventory, inactive-site gap order. |
| 1963 | a0865f70bf01caa004035ae8df065e716f6247db080270bad48d32c16b3ef2f6 | Two-witness exterior comparison only. |
| 2106 | b4051747df2d223f3c4e17ca2765e029e90af0d5787a115c880f4989798055a1 | Active minimum degree and absence of active minimum pairs without short sibling leaves. |
| 2255 | bc4baf428d5705f45a1ec4b6d8b673f678ad67ee1925b51f0c49f3bd080bc191 | Consecutive active unit arcs and absence of triple supports in this cut geometry. |
| 2278 | 7fcfeeba5ef2a355bde39eed12cd3b26faf91de4633e404268513caaa15b0382 | Local angular external slots and both occupied jump roles in the long path; its global theorem is not used. |
| 2566 | 058fe159fed71a16de28baebaadb4f45d5b305c9d0ab2339d2835b4e81c6af4a | Local five-vertex path geometry and external slots, not its weak-minimum full theorem. |
| 2579 | d732bea794a7968c72fa45088f13011a33369c5ce3ac09d99dd9dbec81be80be | Original word fragment, mutual flank, adjacent pivot and pin-to-H bounds as local facts. |
| 2594 | ad94602e1460eaa02601e8199c6bc30a2f46c62244cb7159b9026e96e0ffd745 | Local virtual ordinary bound; no use of a claim about three or more diameter components. |
| 2597 | 732b3cfdd9ca3672c4b898facae630dbcbf0ea36de2e88bf226a1d6eaa236c74 | Original scale, exact seam removal and restoration, and local singleton-bonus exclusion. |
| 2619 | 2ec69aa396fdc87859bf9e6a4138e44c794f493ea605e44dc02f879e794006a8 | Related public antecedent; the high-ratio proof is reconstructed here for both occupied jumps and does not invoke its theorem. |

Links are pinned in theorem.md. All proof dependencies are public. General problem context: Erdős Problems #132 (https://www.erdosproblems.com/132, checked 2026-12-14). No novelty priority claim or external review is implied. The exact low-only fallback was preserved separately before the combined freeze.

Run `python3 -IB verify.py` and compare its stdout bytewise with `replay.txt`. This is an auxiliary integer and rational check, not a geometric enumeration.
