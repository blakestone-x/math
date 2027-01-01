# Unweighted MaxLA: EPTAS on bounded rank-width and clique-width

A deterministic (1−ε)-approximation scheme with running time f(w,1/ε)poly(input) for unrestricted MaxLA on unweighted graphs of rank-width at most w, hence on any fixed bounded clique-width class. Returns an actual permutation. The argument balances a rank decomposition, tracks counts by exact external-neighborhood types and position bins, and retains actual witnesses in multiplicative buckets; nonnegative cross products control loss at joins. Sorting the labels at the end has a uniform prefix-displacement error bound.

This complements the weighted sparse EPTAS (immutable d9e4ae121e070a47477da92b0498c51c74b299df) from the same Al Mamun–Ameen–Sarkar–Islam family, extending to dense bounded-rank-width graphs, not arbitrary edge weights. The source block rounding, Lampis geometric rounding, Courcelle–Kanté balancing, and Hliněný–Oum decomposition construction are credited. Azar–Vainstein's metric MaxLA approximation is distinct. No absolute priority or external acceptance claim.

Files: paper.tex, paper.pdf (upon rendering), VERIFICATION.md.
