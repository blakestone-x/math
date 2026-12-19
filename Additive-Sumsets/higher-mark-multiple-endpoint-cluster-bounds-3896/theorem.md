# Vanishing contribution of moderately small comparable endpoint clusters

December 19, 2026 UTC. Independently internally audited.

**Strongest scope.** The final sections prove that one or two near-endpoint marks on each side, of any relative sizes, contribute vanishing expected generator count at all integer degrees. Also, three comparable near marks in dimension three are controlled when both smaller marks stay a fixed fractional distance from each end of their cluster. The argument does not prove unrestricted mean convergence.

 Fix \(d\ge3\), \(2\le k\le d\), and constants \(0<\eta<1/4\), \(0<u<v\) with \((k-1)v<1/(2d+2)\). At every integer degree, in the primitive ordered monomial-curve ensemble let \(a=p_k\) and restrict to
\[
 b^{1-v}\le a\le b^{1-u},\qquad
 p_i\ge\eta a\quad(1\le i\le k),\qquad
 \eta b\le p_j\le(1-\eta)b\quad(j>k).
\]
Then the expected ordinary number of minimal binomial generators **restricted to this sector** tends to zero at a power rate. There is no restriction on the internal gaps in the lower cluster, even the two pivots used below. The analogous upper cluster follows by reflection. This does not handle noncomparable lower clusters, narrower scales omitted from the window, or joint clusters at both endpoints.

## Mixed-width arithmetic cusp estimate

Let \(R=\max(1,\lambda_d(L_b))\), \(U=C_db^{1-1/d}/r\) for \(r\ge2\), with the dimension constant chosen for transference. Let \(B(A,N)\) impose that \(k\) designated low marks lie in \([0,A]\) (the actual interior ones are positive) and that a specified pair, either involving the true zero or two of those marks, has positive gap at most \(N\le A\). At all degrees and for \(U\ge1\),
\[
 \mathbb P(R\ge r,\ B(A,N))\ll_d b^{o(1)} r^{-d}\frac{N}{b}
       \left[(A/b)^{k-1}+1/U\right].
 \tag{1}
\]
The \(b^{o(1)}\) factor is bounded by a fixed divisor/log power. Before ordering, relabel the two chosen marks consistently with the positive gap, and replace the larger by their positive gap, simultaneously subtracting the corresponding dual numerator entries. That latter entry is at most twice the old radius; enlarge all radii by the same harmless factor. The map on tuples is unimodular and injective; the resulting \(k\) constrained marks have \(k-1\) widths \(A\) and one width \(N\). A pair involving zero requires no subtraction. Outer remaining marks are unrestricted.

As in 3883, fix the exact order \(\ell\mid b\) of a short nonzero dual vector, \(g=b/\ell\), \(U'=C U/g\) after enclosing the differenced entries, and a unit multiplier \(h\bmod\ell\). Every mark/numerator pair satisfies \(z\equiv hx\bmod\ell\); a short vector before the subtraction requires \(g\ll U\), hence the enclosing \(U'\ge1\) can be assumed. Write \(S_B(h)\) for the number of pairs in \(|x|\le U'\), \(1\le z\le B\), with this congruence. For unrestricted mark coordinates there are \(O(U'g)=O(U)\) choices per coordinate including lifts. It remains to bound \(\sum_h S_A(h)^{k-1}S_N(h)\).

If the symmetric \(A\)-box contains two independent lattice vectors, the rectangle lattice of covolume \(\ell\) gives \(S_A(h)\ll U'A/\ell\) by the successive-minimum point estimate after diagonal rescaling. Over all units we have
\[
 \sum_h S_N(h)\ll U'N\tau(\ell).
\]
For \(x\ne0\), put \(f=\gcd(x,\ell)\); the number of eligible \(z\le N\) is at most \(\lfloor N/f\rfloor\), each with at most \(f\) multipliers \(h\), hence \(O(N)\) per \(x\). For \(x=0\), only multiples of \(\ell\) can occur, giving at most \(\ell\lfloor N/\ell\rfloor\le N\). Thus the displayed estimate holds even without the divisor factor. This rank-two case contributes at most \(O((U'A/\ell)^{k-1}U'N\tau(\ell))\).

A rank-one horizontal box gives zero; the vertical case contributes at most \(\ell(A/\ell)^{k-1}(N/\ell)\) in total, absorbed in the preceding bound since \(U'\ge1\). Otherwise choose the lattice ray generator with \(z_0>0,\ x_0\ne0\); then \(S_A(h)\le U'/|x_0|,\ S_N(h)\le N/z_0\). For each such pair the number of multipliers is at most \(f=\gcd(x_0,\ell)\), and \(f\mid z_0\). Drop the primitive ray condition, write \(x_0=f x',\,z_0=f z'\), and sum \(U'^{\,k-1}N f^{1-k}/(|x'|^{k-1} z')\) over \(f\mid\ell\) and the bounded rectangle. Both sums over \(x',z'\) cost at most \(O_d(\log^2(2b))\), yielding \(O_d(U'^{k-1}N\tau(\ell)\log^2(2b))\). Thus, multiplying by \(O(U^{d-k})\), dividing by the primitive ordered sample size \(\gg_d b^d\), and summing over \(g\mid b\) proves (1). In fact the main term has a harmless \(1/g\) and the error term \(1/g^{k-1}\). None of these counts is conditioned on the event that the linear modular reparametrization itself yields primitive ordered marks; counting a superset is an upper bound.

## Two-fat-pivot bound with arbitrary internal gap

Work in integer exponent coordinates. Choose a spanning tree of common-variable support components in each disconnected fiber and a pair of representatives on each edge, hence all signed differences have disjoint supports and determine distinct edge classes. Put \(X=b^{1/d}R\). If height \(H\le C_{d,\eta}X\), the usual congruence-lattice ball bound counts \(O_{d,\eta}(R^d)\) differences. In a dyadic bin \(A/2<p_k\le A\le 2 b^{1-u}\), put \(\delta=A/b\). The coarse endpoint-only height ceiling of 3889 gives \(H\ll_{d,\eta}X/\delta\) because all low marks are at least \(\eta A/2\), and far interiors are in the fixed \(\eta\)-window. In addition every far interior coefficient has size \(O_{d,\eta}(X)\) individually, by exactly the one-fat-pivot true-endpoint mass transfer and rounding of the one-near proof. The far true endpoint coefficient is also of that size, from the weight relation \(|u_b|\le \sum_{i\le k}(p_i/b)|u_i|+\sum_{j>k}|u_j|\), using the coarse height ceiling to control the sum over small marks. Thus there are \(k+1\) lower cluster locations (including true zero), and every outside coordinate is \(O_{d,\eta}(X)\).

For a taller edge \(H>C_{d,\eta}X\), each endpoint monomial must have a fat cluster coordinate with exponent at least \(H/(2(k+1))\); choose one in each support. The two distinct chosen marks \(p_i,p_j\) have positive gap \(n\le A\) after ordering them. Eliminate these two coordinates from the relation equations. In remaining \(d\) coordinates the lattice is the kernel modulo \(n\) of the coefficients \(p_s-p_i\), and has index \(n\): a common divisor of the coefficients and \(n\) divides \(p_i,b\), and all original marks, since both true endpoints remain or true zero itself is a pivot. Let \(S=\max(1,\lambda_d(n^{-1/d}K_n))\) for this projected kernel and \(Y=n^{1/d}S\). Rounding to this kernel costs \(O_d(Y)\) on its remaining coordinates and \(O_d(bY/n)\) on the eliminated positions, by the explicit linear lifts from the two degree equations. From the midpoint add a margin \(C_dY\) to all remaining positions and correct the two pivots to preserve both equations, costing \(O_d(bY/n)\). If \(H>C'_d bY/n\), both fat pivots still have enough clearance; rounding from the original edge endpoint yields a strictly positive fiber point, a contradiction. Therefore \(H\ll_d bY/n\).

The projection of a long edge also lies in a slab: \(|\sum_{s\ne i,j}(p_s-p_i)u_s/b|=|n u_j/b|\ll_d Y\). The coefficient of the true mark \(b\) in this row is at least \(1/2\) when \(A\le b/2\). Of the remaining coordinates, \(k-1\) are in the lower cluster and bounded by \(O_{d,\eta}(X/\delta)\); \(d-k+1\) far coordinates (including \(b\)) are bounded by \(O_{d,\eta}(X)\). Thicken their box and the slab by Voronoi cells of the projected lattice, of radius \(O_d(Y)\) and volume \(n\). Solve the slab-width bound in the true-\(b\) coordinate and bound rectangular volume in the other directions. Counting differences for this chosen pivot pair therefore costs
\[
 O_{d,\eta}\!\left(\frac{(X/\delta+Y)^{k-1}(X+Y)^{d-k}Y}{n}\right)
 \ll_{d,\eta} \delta^{-(k-1)}(b/n)^{(d-1)/d}\bigl(R^{d-1}S+S^d\bigr).
 \tag{2}
\]
For the last inequality \(X/\delta+Y\le(X+Y)/\delta\), \(X+Y\le b^{1/d}(R+S)\), expand \((R+S)^{d-1}S\le C_d(R^{d-1}S+S^d)\). A fixed finite sum over pivot pairs suffices; assigning each edge one of its fat pairs gives a disjoint contributor count, though the upper bounds need not be disjoint.

## Averaging the two shapes, including tiny n

Choose a fixed \(\epsilon_0\) with \((k-1)v<\epsilon_0<1/(2d+2)\). The extreme-cusp theorem of 3887 bounds by a negative power of \(b\) the entire expected contribution from curves with a nonzero short integer dual numerator \(\le b^{\epsilon_0}\). Outside that event, transference makes \(R\ll_d b^{1-1/d-\epsilon_0}\). For \(r\) up to this bound, (1) has \(U\gg b^{\epsilon_0}\), and its second term is absorbed by \(\delta^{k-1}\). Thus on the moderate region and for a fixed pivot pair with dyadic \(N/2<n\le N\le 2A\), integrate the joint cusp probability against \(d r^{d-1}dr\) up to the deterministic end. The trivial count covers bounded \(r\), and the result is
\[
 \mathbb E[R^d;\ \text{bin, moderate},\,n\asymp N]\ll_d b^{o(1)}
                 \delta^{k-1} N/b .
 \tag{3}
\]
The equal-width version (or ignoring the gap and applying (1) with \(N=A\)) gives \(b^{o(1)}\delta^k\) for the short-edge cap.

For the projected shape \(S\) use the conditional one-fixed-coefficient moment proof in the one-near-endpoint strip theorem. Its hypothesis is satisfied by a joint probability bound \(C_d/\ell^{d-1}\) for each full residue vector of the \(d-1\) nonfixed coefficients modulo any \(\ell\mid n\); no independence after an integer invertible change is needed. For a fixed \(n\), if one pivot is true zero then the coefficient at true \(b\) is fixed and all other marks may be independently overcounted in \([1,A]\) for low marks and \([1,b]\) for others, with density bounds since those interval lengths are at least \(n\). If both pivots are interior, sample \(p_i\in[1,A]\) and set \(p_j=p_i+n\), dropping the upper mark restriction for an upper bound. Of the remaining coefficients the true endpoint pair \((-p_i,b-p_i)\) may undergo a fixed unimodular column change to \((-p_i,b)\), with bounded distortion of Euclidean shape. The other coefficients become \(p_s-p_i\). The \(d-1\) nonfixed coordinates in this list are a unimodular image of the independent original interval choices (including \(p_i\)); hence their joint residue density is at most \(2^{d-1}/\ell^{d-1}\) for \(\ell\mid n\). In either case the original primitive condition forces primitivity of the coefficient tuple modulo \(n\). The conditional moment lemma therefore bounds the unconditioned primitive shape moment by \(b^{o(1)}(1+\gcd(n,b)^2/n)\). There are at most \(O_d(A^{k-1}b^{d-k})\) unrestricted choices at each fixed \(n\); for \(n\asymp N\), summing over \(n=g j\), \(g\mid b\), gives
\[
 \sum_{N/2<n\le N}\gcd(n,b)^2/n
 \le \sum_{g\mid b,\ g\le N} g\sum_{N/(2g)<j\le N/g}j^{-1}
 \ll N\tau(b).
\]
Thus
\[
 \mathbb E[S^d;\ \text{bin},\,n\asymp N]\ll_d b^{o(1)}
                   \delta^{k-1} N/b .
 \tag{4}
\]
This step includes gaps of size one and does not assume comparable pivot distances.

By Hölder, (3) and (4) bound the \(R^{d-1}S\) moment on the moderate bin by the same right side. Multiplying by (2), the bin contribution is at most \(C_{d,\eta}b^{o(1)}(N/b)^{1/d}\). Geometric dyadic summation up to \(N\le2A\) gives \(b^{o(1)}\delta^{1/d}\); the number of possible pivot pairs is dimensional. The same or smaller bound covers the short-edge cost. Sum dyadic \(A\le2b^{1-u}\), where \(\delta^{1/d}\) is itself a geometric progression, yielding \(b^{-u/d+o(1)}\) on the moderate region. Adding the earlier extreme-cusp estimate proves the power-saving conclusion. No independence of the degree-\(b\) lattice and alternate projected lattice is asserted or used.


## Addendum: charge the small-radius rank-one sectors instead of discarding them

This strengthens the previous scope. For \(k=2\), remove the lower width cutoff \(b^{1-v}\): the contribution from
\[
 p_2\le b^{1-u},\quad p_1\ge\eta p_2,\quad
 \eta b\le p_3<\cdots<p_d\le(1-\eta)b
\]
vanishes at a power rate at all integer degrees. For \(k\ge3\), the same moderate-comparable result remains valid in the larger range
\[
 0<u<v<\frac{k-1}{2(k-1)^2-1},\qquad b^{1-v}\le p_k\le b^{1-u}.
\]
In particular for \(d=k=3\), combining this with the comparable small-cap estimate in the [cluster-circuit proof](circuit-bounds.md) removes the lower cutoff for all-three near marks if \(p_i\in[\eta p_3,(1-\eta)p_3]\) for \(i=1,2\). The upper comparability margin in that corollary is needed solely for the small-cap theorem. These are still restricted cluster contributions, not the unrestricted mean convergence.

### Classification in each shape and width shell

Fix the dyadic width bin \(A/2<p_k\le A\), \(\delta=A/b\), and a dyadic shape shell \(r\le R<2r\), including \(r=1\). Choose a shortest dual witness with \(U=C_db^{1-1/d}/r\) sufficiently large. At its exact order \(\ell=b/g\) the unshifted numerator entries are \(y_s\), \(|y_s|\le U'=U/g\), \(U'\ge1\); the sample obeys \(p_s\equiv h y_s\bmod\ell\) for one unit multiplier. Inspect whether the **original** symmetric \(A\)-box \([-U',U']\times[-A,A]\) in \(\Gamma_h\) has rank two. If so, call the sample good. Also call the sample good if \(U\ge\delta^{-(k-1)}\), whether or not its box has rank two. Otherwise the witness box is rank one, and call the sample exceptional.

For any specified gap \(n\le N\) and a good sample, the earlier mixed-width counting yields
\[
 \mathbb P(\text{good bin and shell},\,n\le N)
 \ll_d b^{o(1)} r^{-d}\delta^{k-1}N/b.
\]
If \(U\ge\delta^{-(k-1)}\), this follows from (1), using the fixed shell bound on \(\|y\|\), also for \(r=1\). If the original box has rank two, enlarging the \(x\) bound to \(2U'\) for a subtraction preserves rank two. Thus only the rank-two part of the mixed-width proof is needed, with no error term. Summing shell by shell (at most \(O_d(\log(2b))\), because \(R\ll_d b^{1-1/d}\)) recovers (3) on the good portion without any width lower cutoff. Using (4), Hölder, and exactly the same pivot geometry now gives \(O_{d,\eta}(\delta^{1/d}b^{o(1)})\) for the expected good contribution.

### Exceptional shells: deterministic ray caps and weighted arithmetic count

In a rank-one witness box containing an actual positive small mark, the lattice ray cannot be vertical. If \(A<\ell\) every vertical point in the box has \(z=0\). If \(A\ge\ell\) and \(\ell>1\), the points \((0,\ell)\) and \((1,h\bmod\ell)\) are both in the box and are independent, because \(U'\ge1\) and a unit has least residue between 1 and \(\ell-1\). The case \(\ell=1\) is visibly rank two from the coordinate units; a horizontal ray also has no positive mark. Hence a ray generator \((x_0,y_0)\) has \(x_0\ne0,\ y_0>0\). All \(k\) selected cluster marks and numerator coordinates are \(p_i=t_i y_0,\ y_i=t_i x_0\) with positive integers \(t_i\le U'/|x_0|\le U'\). In particular \(p_k=t_k y_0\). On the lower cluster, the usual homogeneous circuit can now consume only \(t_k\) copies of mark \(p_i\) and produce \(t_i\) copies of mark \(p_k\) and \(t_k-t_i\) copies of zero. The component-preserving argument in the [circuit proof](circuit-bounds.md) caps all \(k-1\) selected exponents by \(t_k\le U'\), including small heights where reduction is not needed. Outer active coordinates still have caps \(O_{d,\eta}(X)\) by the individual pivot-clearing bound, independent of total height. The last active coordinate (at \(p_k\)) lies in the global height box \([-2b,2b]\) and solves one linear residue congruence modulo \(b\). Consequently every sample on this ray has
\[
 G_b\ll_{d,\eta} (U')^{k-1} X^{d-k}\gcd(p_k,b).
\tag{5}
\]

We may bound the weighted probability of rank-one samples with weight \(\gcd(p_k,b)\) as follows. For a fixed non-axis ray, let \(L=\min(U'/|x_0|,A/y_0)\) be an upper bound for the possible positive multiplicities \(t_i\). The number of lattice-compatible marks weighted by the last gcd is at most
\[
 L^{k-1}\sum_{t\le L}\gcd(t y_0,b)
 \le L^k \gcd(y_0,b)\tau(b),
\]
since \(\gcd(t y_0,b)\le\gcd(t,b)\gcd(y_0,b)\) and \(\sum_{t\le L}\gcd(t,b)\le L\tau(b)\). Ignore ordering. For each possible ray generator \((x_0,y_0)\), there are at most \(f=\gcd(x_0,\ell)\) corresponding units \(h\), and \(f\mid y_0\). Expand the ray weight \(\gcd(y_0,b)=\sum_{e\mid y_0,b}\varphi(e)\). Among rays with \(L\ge t\), for each \(f\mid\ell,e\mid b\) the weighted count is bounded by
\[
 f\varphi(e)\,2\left\lfloor\frac{U'}{t f}\right\rfloor
                 \left\lfloor\frac{A}{t\,\operatorname{lcm}(f,e)}\right\rfloor
 \le\frac{2U'A}{t^2},
\]
because \(\varphi(e)\le\operatorname{lcm}(f,e)\). Sum over divisors and integrate the \(k\)-th power of \(L\) up to \(U'\), using integer dyadic tails if \(L\) is not integral (the actual multiplicity cap is \(\lfloor L\rfloor\)). The weighted joint ray/multiplier/cluster count is at most \(b^{o(1)} A (U')^{k-1}\) for \(k\ge2\). The \(d-k\) unrestricted coordinates give \(O_d(U^{d-k})\) choices as before. Divide by \(\gg_d b^d\), sum the exact orders (each \(g\) replaces \(U\) by \(U/g\) in the near factor), and obtain
\[
 \mathbb E[\gcd(p_k,b);\ \text{this bin, shell, rank one}]
 \ll_d b^{o(1)} r^{-d}\delta/U.
\tag{6}
\]
All inequalities hold also when a modulus \(b\) is composite. The role of the exact order is only a relative shrink of the numerator window, not an assumption that individual entries are units.

Use \(U'\le U\), \(X\ll_d b/U\) in the shell, and \(r^{-d}\asymp_d U^d/b^{d-1}\). Multiplying (5) and (6) proves that the expected exceptional-shell cost is at most
\[
 b^{o(1)}\delta (U^2/b)^{k-1},
 \qquad U\le \min(C_d b^{1-1/d},\delta^{-(k-1)}).
 \tag{7}
\]
For \(k=2\) this is bounded by \(b^{o(1)}\min(A b^{-2/d},\,1/A)\le b^{-1/d+o(1)}\), uniformly in \(A\). The good contribution is \(O_{d,\eta}(b^{-u/d+o(1)})\); logarithmic numbers of width and shape shells are harmless. For \(k\ge3\), (7) is at most \(b^{1-k+o(1)}\delta^{1-2(k-1)^2}\), vanishing at a power rate on \(\delta\ge b^{-v}\) under the range stated above. Lastly \(k=d=3\) has \(v\)-threshold \(2/7>1/4\); the comparable small-cap result covers \(A\le b^{3/4-\varepsilon}\) for any fixed \(\varepsilon>0\). Choose \(\varepsilon>0\) smaller than \(2/7-1/4\) to overlap the two windows. This gives the stated complete restricted corollary.

Exact small regression: `node check-cluster.cjs` covers 11,788 rectangle charts, 58,600 mixed subset counts, 4,974 weighted rank-one checks, 9,940 cluster circuit/column-difference checks, and 635,180 exact alternate-pivot lifts. It tests the integer mechanism, not the asymptotic averages. The checker correctly finds no vertical rank-one positive-mark charts.


### Removing the comparability condition for k=2; up to two isolated marks at each end

For \(k=2\), the full-width assertion above does **not** require \(p_1\ge\eta p_2\). In a bin \(A/2<p_2\le A\), individual one-pivot clearing at any lower interior \(p_i\) gives \(|u_i|\ll_d Xb/p_i\), from the true-endpoint balancing argument with local margin \(\min(p_i,b-p_i)/b\). The weight relation then bounds \(|u_b|\ll_{d,\eta}X\), since each low term \((p_i/b)|u_i|\) is \(O_d(X)\) individually and all central terms are \(O_{d,\eta}(X)\). Thus long edges again have two fat pivots among \(0,p_1,p_2\). If the chosen pair contains \(p_2\), fatness and the individual bound at \(p_2\) imply \(H\ll_d Xb/A\), so the remaining cluster coordinate is bounded by this width. If the pair omits \(p_2\), the one remaining cluster coordinate is \(p_2\) itself, bounded by the same width without using \(H\). These are all cases. Therefore (2) is valid with one inflated coordinate and all the prior arithmetic averaging applies verbatim. The rank-one circuit caps only used the ray identities and central pivot clearing; they never used a lower bound for \(p_1/p_2\).

More generally, allow at each true endpoint one or two near interior marks inside a strip of width \(b^{1-u}\), with every other interior mark in a fixed \([\eta b,(1-\eta)b]\). The expected restricted contribution tends to zero at a power rate at all degrees (the [isolated-endpoint theorem](../higher-mark-isolated-endpoint-strip-3891/theorem.md) when the responsible end has one mark, this theorem when it has two). To see this, define short edges as height \(H\le C_{d,\eta}X\); their cap \(O_{d,\eta}(R^d)\) is chargeable to either designated strip, using the corresponding unrestricted arithmetic bound for short edges (for the two-mark case the weighted-rank-one count even bounds every contributing edge separately). On a long edge both sign supports have a fat position not in the central window, since every central coefficient is \(O_{d,\eta}(X)\). A pair of fat positions from opposite clusters would have normalized gap at least \(1-2b^{-u}\), and ordinary two-coordinate correction/rounding would clear the fiber, contradiction. Hence choose fat pivots from a single cluster. Every coordinate outside the responsible cluster is \(O_{d,\eta}(X)\): if one such coordinate had larger magnitude, its midpoint entry together with one of the fat pivots would fund the two-coordinate positivity correction, because their gap is at least a fixed multiple of \(\eta b\). This works also when the outside coordinate is in the opposite endpoint cluster. Apply the responsible cluster's projection/slab estimates and affine arithmetic count with all outside mark choices enlarged to unrestricted choices as in the original expectation. For the exceptional rank-one sector, the circuit moves inside the responsible cluster preserve the far coordinates of both representatives, so the bound (5) still counts every edge in that class (irrespective of whether a changed representative would have made a different pair of pivots preferable). Reflect for the upper edge classes. This proof does not cover long edges dominated by a cluster of three or more near marks with arbitrary hierarchy.
