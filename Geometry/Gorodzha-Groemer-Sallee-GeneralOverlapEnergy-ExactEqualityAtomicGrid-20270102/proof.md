# Complete equality characterization in the general overlap-energy bound

## Scope

Gorodzha's September 2026 paper, *Fractional illumination and the optimal exponential rate in Hadwiger’s covering conjecture*, arXiv:2609.23913v1, Proposition 1, establishes the Cauchy–Schwarz overlap-energy lower estimate for a compact center set and a convex translating body. Proposition 2 treats the equal-body case, whose equality is a parallelotope. We identify every equality probability law for arbitrary convex compact center sets and arbitrary convex translating bodies. The geometric finite translative tiling ingredient is classical Groemer–Sallee theory, not a new priority claim.

## Theorem

Let \(T\subset\mathbb R^d\) be a convex body and \(A\subset\mathbb R^d\) a nonempty compact convex set (possibly lower dimensional). For a Borel probability \(\mu\) on \(A\), put \(F=\mu*1_T\) and \(c=|T|/|A+T|\). Then
\[
 \int F^2\ge |T|^2/|A+T|.
\]
Equality holds if and only if, after a common invertible linear coordinate change and independent translations of \(A\) and \(T\), there are \(0\le r\le d\), integers \(n_i\ge2\) (\(1\le i\le r\)) and a convex body \(B\) in \(\mathbb R^{d-r}\) such that
\[
 T=B\times[0,1]^r,\qquad A=\{0\}^{d-r}\times\prod_{i=1}^r[0,n_i-1],
 \qquad
 \mu=\frac1{\prod_i n_i}\sum_{v\in\prod_i\{0,\ldots,n_i-1\}}\delta_{(0,v)}.
\]
Here a zero-dimensional body is a singleton, and an empty product is a singleton. In particular the equality measure is unique, \(c^{-1}=\prod_i n_i\) is an integer, and if \(A\) is full dimensional then \(A,T\) are co-oriented parallelotopes whose corresponding side-length ratios \(|A_i|/|T_i|\) are positive integers.

### 1. Equality forces a finite, uniform atomic law

Since \(F\) is nonnegative, supported in \(A+T\), and \(\int F=|T|\) by Tonelli, Cauchy–Schwarz gives the bound and equality is exactly
\[
 F=c1_{A+T}\quad\text{a.e.}
\tag{1}
\]

We prove that (1) implies \(\mu=c\sum_{a\in V}\delta_a\) for a finite set of distinct centers \(V\), with the interiors of \(T+a\) pairwise disjoint, their union equal to \(A+T\). This step does not require convexity of the center set except to conclude that the host is convex.

Begin with \(\sigma=\mu\). Suppose distinct atoms of mass exactly \(c\) have already been deleted and their translates are interior-disjoint. The residual nonnegative measure \(\sigma\) satisfies
\[
 f_\sigma=\sigma*1_T=c1_{(A+T)\setminus\bigcup_{a\in V_0}(T+a)}
 \quad\text{a.e.},
\tag{2}
\]
since the boundaries of the finitely many translates have Lebesgue measure zero. In particular \(f_\sigma\in\{0,c\}\) a.e.

If \(\sigma\ne0\), let \(S=\operatorname{supp}\sigma\), a nonempty compact set. There is a linear functional with a unique maximizer \(a\in S\): for example, a direction where the support function of \(\operatorname{conv}S\) is differentiable has a singleton exposed face. Write the functional as \(u\cdot x\) with \(|u|=1\), and \(M=u\cdot a\). For each \(\eta>0\) choose \(t\in\operatorname{int}T\) with \(u\cdot t>h_T(u)-\eta/2\). Some open ball \(D\) around \(x_0=a+t\) has the property that \(x-b\in T\) for all \(x\in D\), \(b\in B(a,\rho)\) for some \(\rho>0\); shrinking \(D\) ensures \(u\cdot x>M+h_T(u)-\eta\) there. Since \(a\in S\), \(\sigma(B(a,\rho))>0\), hence \(f_\sigma>0\) on \(D\). By (2), \(f_\sigma=c\) at almost every \(x\in D\). For such \(x\),
\[
 c=f_\sigma(x)\le \sigma\{b\in S:u\cdot b>M-\eta\}.
\]
Monotone continuity of \(\sigma\) as \(\eta\downarrow0\) and uniqueness of the exposed point give \(\sigma\{a\}\ge c\). Conversely \(f_\sigma(x)\ge \sigma\{a\}\) on \(a+\operatorname{int}T\), a positive-measure open set, so (2) gives \(\sigma\{a\}\le c\). Thus \(\sigma\{a\}=c\). Its translate cannot overlap the interior of a previous translate: otherwise an open set of positive measure would have \(f_\sigma\ge c\) while (2) gives zero there. Delete this atom and continue.

Since \(\sigma\) loses exactly \(c>0\) at each step, it must terminate after finitely many steps with zero residual measure (a remaining mass less than \(c\) cannot satisfy the previous extraction). Consequently \(\#V=1/c\), all masses equal \(c\), and (1) gives \(\bigcup_{a\in V}(T+a)=A+T\) a.e. The union is compact. Every neighborhood of every point of the full-dimensional convex set \(A+T\) meets it in positive volume, so the union is exactly \(A+T\), including the boundary. Taking convex hulls gives \(\operatorname{conv}V+T=A+T\). Cancelling \(h_T\) in support functions gives \(\operatorname{conv}V=A\).

### 2. Classical finite convex translative partitions and explicit grid form

We invoke the following established theorem of H. Groemer, as stated in V. Soltan, *Classes of homothetic convex sets*, Extracta Math. 39 (2024), 135–171, §10, subsection “Homothetic partitions,” assertion 1, printed p.164: if a convex body is partitioned into at least two pairwise translated convex bodies, then all these bodies are prisms with \((d-1)\)-dimensional bases. See Groemer's original papers cited there as [46,48,50], and G.T. Sallee, *Tiling convex sets by translates*, Israel J. Math. 24 (1976), 368–376, DOI 10.1007/BF02834766, for a more general tiling framework including nonconvex tiles. We use only the prism implication here, and give an elementary slicing derivation of the grid form for completeness.

Claim: whenever \(U=\bigcup_{a\in V}(T+a)\) is convex with the finitely many tiles having disjoint interiors, the pair \((T,U)\) and centers \(V\) have the affine form
\[
 T=B\times[0,1]^r,\quad U=B\times\prod_i[0,n_i],
 \quad V=\{0\}^{d-r}\times\prod_i\{0,\ldots,n_i-1\},
\tag{3}
\]
up to the independent translations just described.

Proof by induction on dimension. One translate is trivial, with \(r=0\). In dimension one a finite interior-disjoint partition of an interval into equal intervals has the usual consecutive integer grid after normalization. Otherwise the prism theorem supplies an axis for \(T\). Choose linear coordinates and a translation making \(T=C\times[0,1]\), with \(C\) a convex body in \(\mathbb R^{d-1}\). Write \(a=(b_a,z_a)\). Project \(U\) onto its horizontal base \(D\), again a convex body. For \(x\in\operatorname{int}D\), the vertical fiber of \(U\) is \([\ell(x),h(x)]\), where \(\ell\) is convex, \(h\) concave and both continuous on \(\operatorname{int}D\).

Outside the boundaries of the finitely many \(C+b_a\), each fiber is partitioned into unit intervals with disjoint interiors. Indeed, if two vertical interval interiors overlap while \(x\) lies in both horizontal interiors, then the two full tile interiors overlap. Thus \(h-\ell\) is a positive integer on a dense subset of \(\operatorname{int}D\), hence everywhere there by continuity; connectedness gives a common integer \(n\ge1\). On that same dense set \(\ell(x)\in\{z_a:a\in V\}\). Continuity and connectedness give a constant \(\ell\), so \(h=\ell+n\). By closure of the interior of \(U\), \(U=D\times[\ell,\ell+n]\). Translate vertically so \(\ell=0\), changing the vertical centers correspondingly.

For each \(a\), choose \(x\in\operatorname{int}(C+b_a)\) avoiding the finitely many base boundaries. Its base interior is contained in \(\operatorname{int}D\). The vertical unit intervals in the partition of \([0,n]\) then have left endpoints \(0,1,\ldots,n-1\), each once, so \(z_a\in\{0,1,\ldots,n-1\}\). At each level \(j\), the translates \(C+b_a\) for \(z_a=j\) partition \(D\) with disjoint interiors: coverage on the dense generic base set gives exact coverage by closedness, and an interior overlap would give a full tile overlap.

The horizontal set of centers in each layer is identical. In fact for any finite center sets \(W,W'\) giving interior-disjoint tilings of the same \(D\) by the same \(C\),
\[
 1_C*\sum_{b\in W}\delta_b=1_D=1_C*\sum_{b\in W'}\delta_b\quad\text{a.e.}
\]
Fourier transformation gives equality of the two finite exponential sums on a neighborhood of the origin, since \(\widehat{1_C}(0)=|C|>0\). Their entire analytic dependence forces equality everywhere, and Fourier uniqueness gives \(W=W'\). Apply the induction hypothesis to \((C,D,W)\). This produces the horizontal grid factors; if \(n\ge2\), append the vertical grid factor of length \(n\), and if \(n=1\), absorb the vertical segment into \(B\). This proves (3).

Returning to equality in (1), the preceding section yields exactly such a tiling of \(U=A+T\). Taking convex hull of the grid \(V\) gives the asserted form of \(A\), and the atomic extraction gives the asserted probability law. Conversely the displayed grid law makes the translates of \(T\) tile \(A+T\) with disjoint interiors, so (1) holds. Uniqueness also follows directly from the Fourier argument applied to two compactly supported probability measures: their Fourier transforms are entire and agree near the origin.

### 3. Two immediate consequences

A strictly convex translating body of dimension \(d\ge2\) cannot be a prism, so equality is impossible for every non-singleton compact convex center set. The equal-body case \(A=T=K\) forces \(r=d\) and \(n_i=2\) for every \(i\), recovering the known parallelotope rigidity and identifying the unique uniform vertex law.

The generalized equality result is an exact measure-theoretic bridge to classical finite translative partition theory. It does not purport to originate that theory, nor to quantify the deficit for every pair \(A,T\).

Sources: Gorodzha arXiv:2609.23913v1, Proposition 1 and 2; Soltan (2024) §10, https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf ; Sallee (1976), DOI 10.1007/BF02834766.


## Final independent review and source record (2027-01-02 04:42 UTC)

Three independent cold reviews reconstructed the complete 9,598-byte mathematical argument. The original Gorodzha equation (3) and the literal Groemer prism statement as reproduced in Soltan 2024, p.164, were directly checked. Fresh broad WRS (14,045 records) and AIRR (5,340 records) title/abstract and focused current-source screens found no matching general probabilistic equality classification. The geometric finite tiling classification is expressly credited to the classical Groemer–Sallee antecedents; the proof is a measure-theoretic equality bridge and an explicit slicing derivation.
