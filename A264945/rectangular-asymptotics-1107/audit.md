# Independent width-two and width-three contractions

For width 3, choose r rows with one marked adjacency and t rows with both marked. Contract the marked edges. The r doublets and t triplets must all receive distinct colors: two blocks of size at least two do not fit in a color with three copies. Writing b=m−r−t, there are m!/b! choices of those colors. The remaining 3m−2r−3t singletons have capacity one in the doublet colors, zero in the triplet colors, and three in the other b colors. Thus the exact **labelled** count is
```
Σ_(r+t≤m) (−1)^r binom(m,r) binom(m−r,t) 2^r
            (m!/b!) (3m−2r−3t)!/(3!^b).
```
The factor 2^r chooses which single edge is marked; two edges in a row have positive sign. Divide by m! for canonical names. Width 2 instead uses t=0, no factor 2^r, and replaces the last factor by (2m−2r)!/(2!^(m−r)). These exact formulas provide independent numerical checks of the first correction. They are not used to infer the general asymptotic.

The separate three-row check recursively assigns the next color with explicit remaining multiplicities and a last-color state, resetting the state at each row boundary. Again divide by 3! to compare with the canonical array count. The limits of the scaled corrections are `−1/4` and `−22/27` in the fixed-width checks and `−14/9` in the three-row check.

For a triangle block on three vertices, use the same width-three sum with `(−1)^r 2^r` replaced by `(−3)^r 2^t`: three single-edge subsets, three two-edge connected subsets and one three-edge subset give signed weights −3 and +2. This checks the triangle term of the arbitrary-graph formula (scaled first correction `−14/9` in the number of blocks).
