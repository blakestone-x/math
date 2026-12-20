# The sharp liminal-burning width for many long path components

Let \(G\) be a disjoint union of \(q\) paths and cycles on \(n\) vertices, with \(p\) path components. Put \(t=\lceil\sqrt n\rceil\) and \(d=t^2-n\). Consider sequences where \(p\to\infty\), \(q=o(t)\), and every component has at least \(3t\) vertices. Let \(k^*(G)\) be the least width attaining ordinary burning time in the persistent reveal game, using either reveal-slot convention in [4149](../sharp-burning-scales-4149/theorem.md).

**Theorem.** In this regime \(b(G)=t\), and
\[
 \frac{k^*(G)}{pt}=C(d/t)+O\!\left(\frac qt+\frac1p\right).
\]
Here \(C(0)=2\), and for \(0<\lambda\le2\), \(C(\lambda)\) is the unique solution \(0<C<2\) of
\[
 S(C):=\sum_{i\ge1}(1-Ci/2)_+=\lambda .
\]
The implicit constant is absolute. Equivalently,
\[
 C(\lambda)=\frac{4(j-\lambda)}{j(j+1)}
 \qquad\left(\frac{j-1}{2}\le\lambda\le\frac j2,\quad j=1,2,3,4\right).
\]
In particular the values at \(0,1/2,1,3/2,2\) are respectively \(2,1,2/3,1/2,2/5\). The piecewise-linear interpolation is exact. This implies a factor of five between the leading constants at the two ends of the square gap in this mixed-component regime. It is not a statement for bounded \(p\).

We use the [exact odd-length partition lemma](https://github.com/blakestone-x/math/blob/b05e4eb1009921f99765d59c1652efeb536ea8b0/Graph-Burning/four-tile-constants-and-mixed-4153/theorem.md): if \(b\ge2\) integer bin sizes sum to \(m^2\) and each is at least \(12000b\), then the first \(m\) odd lengths can be allocated to those bins with those exact sums. For one bin the assertion is immediate. In ordinary burning, any play of \(\ell\) rounds on these graphs covers at most \(\ell^2\) vertices. Also \(3t\ge12000q\) eventually; one can pad any one component to square order (extending a path or subdividing a cycle edge), apply the lemma, and project the midpoint sources to the original components. This gives ordinary time \(t\). The padding and projection below also give the upper bound directly.

## 1. Lower bound from the physical endpoints

Fix \(c>0\) and consider any \(k\le cpt\). For the finitely many consecutive rounds \(i\ge1\) with \(1-ci/2>0\), set
\[
 u_i=\left\lceil \frac{ik+i^2}{2p}\right\rceil .
\]
Reveal only among the first \(u_i\) vertices at each physical path endpoint. These strips are disjoint for the \(c\) used below: \(u_i\le cit/2+i^2/(2p)+1\le t+O(1)\) while each path has at least \(3t\) vertices. The strips expand with \(i\). There are \(2p u_i\) available positions before excluding previous reveals and burns, at most \((i-1)k\) previous reveals, and at most \(i^2-1\) vertices burned before the current source is selected (sum the ball capacities from previous sources). Hence it is possible to fill all \(k\) slots with fresh unburned vertices in the strips. This is valid under either reveal rule. Every possible source in round \(i\) is within \(u_i-1\) of some physical endpoint. Its final radius is \(t-i\), so it loses at least \(t-i-u_i+1\) vertices relative to the nominal capacity \(2(t-i)+1\). An omitted source loses at least as much. This considers only truncation, so overlaps can never invalidate the inequality.

Write \(C_t=C(d/t)\) and choose \(c=C_t-200/t\). For sufficiently large \(t\) we have \(c>.39\), so at most five rounds contribute. Since
\[
 t-i-u_i+1\ \ge\ t(1-ci/2)-i-\frac{i^2}{2p},
\]
the summed loss is at least \(tS(c)-43\). The first summand of \(S\) has slope \(-1/2\) all the way to \(2\), and the other summands are nonincreasing, so \(S(c)-S(C_t)\ge (C_t-c)/2=100/t\), including \(C_t=2\). This makes the loss strictly larger than \(d\). No such width attains time \(t\), proving \(k^*/(pt)>C_t-200/t\).

## 2. Upper bound: commit real balls with limited endpoint loss

Let \(\eta=q/t+1/p\), put \(\beta=C_t+200000\eta\), \(c=\beta+200000\eta\), and use width \(k=\lceil cpt\rceil\). Write \(r=\lceil n/k\rceil\) and \(T=12000(q+r)\). In the stated regime \(k<n\), \(r=o(t)\), \(T=o(t)\). More quantitatively \(r\le t/(cp)+1\), so \(T/t\le42000\eta\). At early round \(i<r\) let \(\rho=t-i\) and set
\[
 A_i=\max\{0,\lceil(1-\beta i/2)t\rceil\}.
\]
Our real tile for source \(i\) is its final real radius-\(\rho\) ball. Require it to be disjoint from previous tiles; allow truncation at a physical endpoint only if the loss is at most \(A_i\); and require every newly created nonempty residual gap to have size at least \(T\). A real path tile cannot truncate at both ends, as the path has at least \(3t\) vertices. A midpoint anywhere in an untouched cycle leaves a single complement interval of length at least \(3t-(2t-1)>T\). A path or cycle without any early source is a residual bin in its entirety.

The total caps fit the slack. If \(\beta\ge2\) they all vanish. Otherwise there are at most four positive caps since \(\beta>.4\), and \(\sum_i A_i\le tS(\beta)+4\). The first term of \(S\) gives \(S(C_t)-S(\beta)\ge(\beta-C_t)/2\), so \(tS(\beta)+4\le d\) for all large \(t\). Caps on rounds that do not get an early placement do not need to be spent.

**Real centre count.** At round \(i\), previously committed tiles occupy at most \(2t(i-1)\) sites. They also contain every vertex already burned: each earlier source \(j\) has propagated distance at most \(i-j\le t-j\). In a free interval, a boundary with a previous tile forbids at most \(\rho\) midpoint sites due to overlap and at most \(T-1\) due to creating a short positive gap there (a zero gap is allowed). There are at most \(2(i-1)\) such boundaries. An unused physical endpoint forbids at most \((\rho-A_i)_+\) midpoint sites for excessive truncation and at most \(T-1\) for a short positive gap, with at most \(2p\) such endpoints. These charges may count some sites twice, which only makes the bound safer. Since \((\rho-A_i)_+\le\beta it/2\), the total number of forbidden centres is at most
\[
 \beta p i t+2pT+(i-1)(4t+2T).
\]
This is strictly less than \(ik\) at every \(i<r\): after division by \(ipt\), the extra terms beyond \(\beta\) are bounded by \(2T/t+4/p+2T/(pt)<200000\eta\) for all sufficiently large \(t\). When the reveals so far have all been full there are \(ik\) distinct revealed sites, with \(ik<n\); even previously burned revealed sites are already counted among the forbidden sites. At least one revealed site is an eligible centre. Select it and continue. The first short reveal, if any, exhausts the unrevealed unburned sites under either convention; at that point skip the early strategy and apply exact completion in the same round. If there is no earlier short reveal, by reveal \(r\) all unburned sites have been revealed, since \(rk\ge n\).

## 3. Exact completion with padding chosen after disclosure

At full unburned disclosure, let \(j\) be the number of committed early tiles, so \(j\le r-1=o(t)\). Append the missing dummy tail of each clipped tile at the relevant physical path endpoint, extending that tile to its full odd length. An endpoint was used by at most one such tile by disjointness, and adding its tail changes no other tile. This spends at most \(d\). Put any unused padding into one residual bin by subdividing an edge within that bin. There is a nonempty residual bin since the committed tiles occupy only \(o(t^2)\) real vertices, and the bin has at least \(T\ge2\) sites. It may be an interval on a path or partially tiled cycle, an untouched path, or an untouched cycle.

There are at most \(q+j\le q+r\) residual bins: each placed tile increases their number by at most one. All remaining bin lengths are at least \(T\), and their exact sum is \((t-j)^2\), as the extended graph has \(t^2\) vertices and the first \(j\) full tiles have already been assigned. Apply the exact odd-length partition lemma to these bins, laying the allocated lengths in order within each interval or cyclically in an untouched cycle. This completes the virtual tiling. Its remaining midpoint sources can all be played in the prescribed order from this disclosure round onward. Indeed contract each dummy stretch: consecutive virtual sites map to neighbors or the same real site, and earlier virtual source centres were exactly the real centres already played. Induction on rounds shows that the real burned set contains the projected virtual burned set. Use the projected centre if it is unburned (it is already revealed), or any legal real source if the projected centre has already burned. This preserves containment and finishes within \(t\). Since \(k/(pt)\le C_t+400000\eta+1/(pt)\), this proves the upper estimate.

## Relation to earlier results

[Bonato et al.](https://doi.org/10.1016/j.disc.2026.115198) introduce the persistent game. [Ambrose et al.](https://arxiv.org/html/2509.20572v2#S3) study obstructions on square paths. Earlier estimates for long mixed components are in [4150](../mixed-path-cycle-reveal-width-4150/theorem.md) and [4153](../four-tile-constants-and-mixed-4153/theorem.md). The connected-path and cycle lower bound of [4156](../four-leading-lower-4156/theorem.md) is a different regime. The new argument uses the distribution of physical endpoints and commits early centres before deciding where virtual padding belongs. A targeted search did not find the slack curve in earlier work. The real reveal count, capacity loss, exact partition conditions and contraction were independently checked internally. No claim is made about the exact threshold at finite order, the leading constant for a single component, or Tan and Teh's \(12q\) cutoff conjecture.
