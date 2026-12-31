# Verification and source correspondence

## Frozen proof

`freeze.md`, 15,965 bytes, SHA-256 `7e644ab37865bb0664617dc268cb01f0c011d8909f7a82420ea62eb779eb36a7`.

Three independent cold reconstructions (root, geometry and combinatorics reviewers) each returned HARD on this exact text; the author also reconstructed it separately. The final typesetting retains the same mathematical assertions and proof steps. No numerical approximation or unproved asymptotic estimate is used.

### Checks

1. Uniform local resolvent bounds, time derivative bounds, Arzelà–Ascoli time translations, vague subprobability limits and passage through the continuum equation.
2. Holomorphic backward flow derivative and exact hyperbolic length derivative: the quadratic real-vector-field term cancels, the Stieltjes term gives $-2b y^2\int|r-z|^{-4}\,d\mu$, at most $-2b(\operatorname{Im}G)^2$ using mass at most one. Short geodesic flow compared to the trajectory starting at i proves completeness without assuming boundary smoothness.
3. Coupled autonomous characteristics with $z'=z^2-a+bg$, $g'=-2zg-1$ and conserved $h=b g^2/2+(z^2-a)g+z$.
4. Finite real boundary: bounded root of the quadratic and nonreal invariant force positive imaginary part of $g$, so translated two-sided limiting path crosses outside the upper half-plane. Infinite boundary: $w=-1/z$ obeys $(w')^2=(1-aw^2)^2+2bw^3+2bhw^4$; the analytic-root local solution through zero has imaginary term $\pm b\operatorname{Im}(h)s^5/5$ and cannot remain in the closed upper half-plane in both time directions. Both arguments use finite-time ODE continuous dependence and only need nonreal invariant.
5. On the resulting compact trajectory, if the nonnegative imaginary part were square-integrable in backward time then uniform Lipschitz regularity forces it to zero, hence $g\to0$ and $g'\to-1$, impossible. Jacobian contraction follows, and the differentiated conservation identity forces the spatial derivative of $F$ to vanish at every nonreal value. Holomorphic open mapping and identity principles give spatial constancy at each time and hence stationarity.
6. The stationary equation divided by $z=iy$ at infinity forces mass one. Source stationary uniqueness applies and every ancient translated limit is the same, yielding local uniform attractor and weak convergence.

## Primary correspondence and prior-art scope

- Direct arXiv:1404.5265v1 actual PDF, §4.1 Theorem 4.1 and Eq. (4.3), §4.2 Conjecture 4.2, §5 Theorem 5.1. The stationary uniqueness proof assumes existence from Conjecture 4.2/Proposition 4.3 and gives the exact stationary law in both phases; in §5.1 the authors explicitly say a direct existence/normalization argument in the current-carrying subcritical regime was missing, whereas §5.2 constructs the stationary transform in the compact-support regime independently. Thus using the uniqueness does not rely circularly on the convergence conjecture.
- Direct WIAS 1973 PDF (June 24, 2014), `https://www.wias-berlin.de/preprint/1973/wias_preprints_1973.pdf`, independently confirms Conjecture 4.2 with the same evolution numbered (12). The 2015 published record at Springer DOI 10.1007/s10955-015-1258-1 gives Journal of Statistical Physics 160, 681–714; full Springer body was not directly retrieved, so the exact numbered statement is attributed to the directly inspected arXiv and WIAS versions.
- Recent primary Fyodorov–Le Doussal–Ossipov, J. Math. Phys. 67(2026) 103301 DOI 10.1063/5.0351290 (October 5, 2026), actual Section II.B–C and Appendix C use Allez–Dumaz's stationary cubic equation and phase transition to relate Schrödinger density of states and finite-N barrier crossing. They do not establish this continuum large-time convergence. The source's finite-time uniqueness already uses characteristics; ordinary holomorphic hyperbolic metric contraction and characteristic methods are classical antecedents.
- Own-repository exact source-ID search returned no match. Raw WRS (14,045 entries) and AIRR (5,021 entries) source-ID and title/term searches found no exact counterpart, with unrelated quartic Langevin and run-and-tumble stationary results excluded. Targeted historical and recent primary searches for the named conjecture, cubic non-confining Dyson convergence, author publication pages and Hexagon/IsItSolved returned no exact later proof. The priority statement is necessarily limited to this checked search, not a guarantee of first publication.

The PDF compiled in five pages, visually inspected all pages; no unresolved references or overfull boxes in the final run. Written proof only; no formal verification or outside review claimed.
