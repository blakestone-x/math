# Correction: a straight edge with a prescribed normal integral

**December 13, 2026.** The exact scaled integral penalty has coefficient **12**, not **4**, when the length and the normal integral are both divided by $\sqrt3$. The affected calculations with 4 remain valid **lower bounds**, not identities for the minimum. The stability, multiplicity and order-of-growth conclusions below are unchanged. In particular the maximum for a single labelled oriented topology with isolated interiors and sufficiently near-equal distinct pressures remains $5^{\lfloor(N-2)/5\rfloor}$ for $N\ge3$. This correction does not concern a common fixed area vector or global minimization.

## Exact formula and source of the factor

Let $u$ be a normal velocity on a straight edge of length $l=\sqrt3\,d>0$ with endpoint values $U,V$ and integral $m=\sqrt3\,\mu$. Write $w(z)=u(\sqrt3\,z)$, so
$$
 \sqrt3\int_0^l |u'(s)|^2\,ds=\int_0^d |w'(z)|^2\,dz,
 \qquad \int_0^d w(z)\,dz=\mu.
$$
Put $\delta=\mu-d(U+V)/2$. The unique minimizer is
$$
 w(z)=U+(V-U)z/d+6\delta z(d-z)/d^3 .
$$
It has the prescribed endpoints and integral; the cross term against any remainder of zero endpoints and integral vanishes by integration by parts since $w''$ is constant. Its linear and quadratic summands are also derivative-orthogonal. Since $\int_0^d(d-2z)^2\,dz=d^3/3$, the exact scaled minimum on a line is
$$
 \boxed{\sqrt3\,E_{\min}=(U-V)^2/d+12\delta^2/d^3.} \tag{1}
$$
Equivalently the unscaled formula is $(U-V)^2/l+12(m-l(U+V)/2)^2/l^3$. At $l=\sqrt3\,d$ the scaled penalty is $4(m-\sqrt3\,d(U+V)/2)^2/d^3$ **before** passing from $m$ to $\mu$; making that substitution introduces the missing factor 3. For example, $U=V=0,\ d=\mu=1$ gives cost 12, not 4.

## Affected passages and exact edits

The following links identify the archived versions. For each exact line-minimum display replace the factor 4 in front of the integral discrepancy square by 12. Read the corresponding finite check as first reducing 12 to 4, **then** replacing $\lambda=\pi/\sqrt3$ by $9/5$. No angular, curvature, endpoint, bridge matching or vertex term changes.

| Version | Exact scaled minimum to correct | Archived lower-bound coefficient, retained for the original check |
|---|---|---|
| 1820 | [stability.md line 66](https://github.com/blakestone-x/math/blob/c742211a32a25ce0cdd6aeb0c2f34291d943f0cb/Square-Partitions/decorated-planar-flower-pressure-examples-1820/stability.md#L66) | [check.py line 79](https://github.com/blakestone-x/math/blob/c742211a32a25ce0cdd6aeb0c2f34291d943f0cb/Square-Partitions/decorated-planar-flower-pressure-examples-1820/check.py#L79) |
| 1829 | [stability.md line 29](https://github.com/blakestone-x/math/blob/1a1519fdc1ea9b7b0e8b372c949065f6681d8f68/Square-Partitions/twin-flower-twenty-five-equilibria-1829/stability.md#L29) | [check.py line 96](https://github.com/blakestone-x/math/blob/1a1519fdc1ea9b7b0e8b372c949065f6681d8f68/Square-Partitions/twin-flower-twenty-five-equilibria-1829/check.py#L96) |
| 1831 | [stability.md line 30, (4)](https://github.com/blakestone-x/math/blob/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831/stability.md#L30) | [check.py line 62](https://github.com/blakestone-x/math/blob/d57a301bb83351c0b359197f9f314d48e408ec42/Square-Partitions/flower-chain-product-pressure-multiplicity-1831/check.py#L62) |
| 1833 | [certificate.md line 13](https://github.com/blakestone-x/math/blob/1793544e0704fa7b91b4d2c583ff585d079c23da/Square-Partitions/flower-chain-terminal-pressure-multiplicity-1833/certificate.md#L13) | [check.py line 97](https://github.com/blakestone-x/math/blob/1793544e0704fa7b91b4d2c583ff585d079c23da/Square-Partitions/flower-chain-terminal-pressure-multiplicity-1833/check.py#L97) |

* **1843:** in [theorem.md line 51](https://github.com/blakestone-x/math/blob/80b83bf7b8d74113409118a870de1e40153f44d2/Square-Partitions/flower-chain-sharp-stability-gap-1843/theorem.md#L51) and [ends.md line 7](https://github.com/blakestone-x/math/blob/80b83bf7b8d74113409118a870de1e40153f44d2/Square-Partitions/flower-chain-sharp-stability-gap-1843/ends.md#L7), add to the difference between the true and the archived rational reduced forms the nonnegative term
$$
             \sum_{\text{lines, including half bridges}} 8\delta^2/d^3.       \tag{2}
$$
  The new term vanishes on rigid data, but in general **not** on the upper-bound trial field. The trial estimate is checked separately below.
* **1844:** in the [review manuscript, p. 15](https://github.com/blakestone-x/math/blob/f2e95df6746f5acb68e7a0bba43e7b702907d8a1/Square-Partitions/planar-pressure-multiplicity-review-manuscript-1844/chains.pdf) correct the first row of the interval display as in (1), and explicitly note both lower-bound replacements in the text under it ([source lines 803–818](https://github.com/blakestone-x/math/blob/f2e95df6746f5acb68e7a0bba43e7b702907d8a1/Square-Partitions/planar-pressure-multiplicity-review-manuscript-1844/chains.tex#L803-L818)). The tables on pp. 16 and 20 are unchanged.
* **Not affected:** the [physical formula in 1792](https://github.com/blakestone-x/math/blob/d6cdfc1c10cf1f7238c7f8f189e10d4a13d00d7d/Square-Partitions/stable-planar-flowers-noninjective-pressure-coordinates-1792/stability.md#L38-L46), [1807](https://github.com/blakestone-x/math/blob/f9692304c5a80212bdd7c9a1d3a63599184eec1b/Square-Partitions/planar-flower-pressure-coordinates-review-manuscript-1807/pressure.tex#L292-L295), and [1820 line 41](https://github.com/blakestone-x/math/blob/c742211a32a25ce0cdd6aeb0c2f34291d943f0cb/Square-Partitions/decorated-planar-flower-pressure-examples-1820/stability.md#L41) use the physical $m$ correctly. The [1813 endpoint check](https://github.com/blakestone-x/math/blob/e2a00efc35c55054bda28e2d67f5e97bba1eb7c6/Square-Partitions/near-equal-planar-flower-uniform-endpoint-stability-1813/check.py#L6-L31) uses unscaled integrals at $d=1$; its 4 is correct.

## Why all the finite positivity and kernel results survive

On every admissible vector, (2) is a sum of nonnegative squares. This comparison is unchanged by area constraints or eliminating primitives, and the telescoping cut corrections are identical in the two forms. The circular-arc replacements remain lower estimates: the coefficient $3/(2t-k\lambda/3)$ for turn $k\pi/3$, $k=1,2$, with $t=1/3,1$ respectively, increases in $\lambda$ on the relevant interval, as does the semicircle coefficient $3\lambda/4$. No line weight is changed by this second replacement. The true constrained form therefore dominates the archived rational matrix plus the nonnegative fixed-data interval remainders.

A normal trace of any rigid motion on a straight segment is affine in arclength, including on either half bridge. Its integral in scaled variables is exactly $d(U+V)/2$. Hence (2) vanishes on all rigid data and on the additive primitive gauge. On the unit arcs the rigid traces are harmonic; their integrals are $\tan(\ell/2)(U+V)$ for $\ell<\pi$, and $U+V=0$ on a semicircle. Thus all arc weakenings also vanish there. The three rigid motions in 1820 and 1829, and the three motions plus one primitive constant in the corrected local forms of 1831 and 1833, remain precisely the kernels. Strict positivity modulo these subspaces, compactness and transfer to the actual opened clusters, and the pressure counts using that positivity all follow as before. In 1843 the equivalence of norms on each of finitely many module complements applies to the **true** forms with these same kernels, so both sides of its local comparison (6) still hold.

## Direct upper-bound check for 1843

The [bend construction](https://github.com/blakestone-x/math/blob/80b83bf7b8d74113409118a870de1e40153f44d2/Square-Partitions/flower-chain-sharp-stability-gap-1843/theorem.md#L86-L104) takes rigid data in each module, then changes only the tip primitives by $\pm9/16$ at the four marked tips of each join. Use the **true** interval minima. Within a module the rigid part is in the radical; compute solely on the edits. Their velocities are zero, so all velocity and cut products vanish. Each edit touches one straight spoke of $d=2/3$ and one ordinary circular arc of turn $\pi/3$ or $2\pi/3$. Indeed the terminal additions do not change these spokes, and can only shorten the adjacent ordinary arc by one step. On that spoke the true weight is $12/(2/3)^3=81/2$. The arc weight is at most 54, since $\lambda<11/6$ (e.g. $\pi<22/7,\ \sqrt3>12/7$). If both endpoints of an arc are edited, bound the square of the difference by twice the sum of squares. Hence for the bare and all four terminal counts,
$$
 \sqrt3 Q_0\le4(r-1)(9/16)^2(81/2+108)
          =24057(r-1)/128,\qquad Q_0\le109(r-1).
$$
The untouched central vertex test (8) of 1843 gives $N_\perp\ge r^5/162$ for $r\ge3$. This proves the upper order $O(r^{-4})$ using actual minimum energies, independently of any weak lower certificate. The high-frequency straight tests in that paper have zero endpoints and integral, hence their energies are the derivative integrals themselves. The fixed-length variational convergence proof uses the full forms directly, not an equality with any weakened matrix.

## Reproduction

Run **python3 -IB compare.py** in this directory of the repository. Alternatively pass the four archived directories in table order as positional arguments. The [comparison script](compare.py) checks SHA-256 of each original script and reference output, tests the integrated polynomial formula and runs each checker twice, with its original 4 and, separately, with 12 at just the indicated line. There are no source edits on disk. Both runs keep the rational arc bound $9/5$; the run with 12 is exact **on the lines**, not an assertion of rational equality on the arcs.

Each run reproduces the same 19 table rows and 670 positive pivots in total, with identical nullities and zero residual tests. See [comparison output](replay.txt). The individual nonzero pivot values are not claimed to agree. The proof of (1) and the comparison for all lengths above are analytic, not extrapolations from these checks.
