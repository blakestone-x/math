# Verification

The frozen 14,273-byte proof received two independent full internal mathematical passes (root and prior-art lane), including reconstructing the FIFO discovery group characterization, union closure and nested feasible boundary chains, DFS component precedence and ideal-interval closure, and the output-sensitive complexity.

The primary published article (DOI 10.37236/12654), §4.2 p13 and §7 p34, explicitly asks about single-exponential PSOP and bounded-width partial orders for non-forgetful searches. Its previous forgetful-search ideal enumeration and earlier end-vertex algorithms are credited. Direct current and historical exact searches, the 14,045-record WRS index, and the own repositories returned no exact corresponding BFS/DFS PSOP result. This is a scoped search finding, not a claim of exhaustive coverage.

Run `python verify.py` (Python standard library only). The diagnostic compares both proposed recurrences with independent exhaustive legal search-prefix enumeration: every connected labelled graph through n=4 crossed with every partial order compatible with the fixed label order, then deterministic random graph/order pairs at n=5 through 8. Total: 2,651 graph/order instances and 25,938 rooted BFS/DFS comparisons, all exact matches. See checker.log. This finite diagnostic supplements the general mathematical proofs.

The final PDF was compiled twice without reported warnings and all four pages visually inspected.
