# Three-dimensional Loewner nonembedding: a quantified application of the regular enlargement

## Statement

The arbitrary-dimension versions of the regular enlargement and endpoint Poincaré theorems require an integer \(q>\dim_A X\). The originally quoted universal doubling constant from the reported September 2026 Lang–Plaut obstruction gives only a comparatively large dimension threshold. We show that the **same explicit source construction and its compact witnesses** have
\[
\dim_A X\le a_*:=2+\frac{\log5}{\log1000}<3.
\]
Consequently the enlargement and endpoint PI theorems apply with \(q=3\) in every infinite-dimensional real Banach space, including Hilbert space. They yield compact Ahlfors 3-regular, uniformly 3-rectifiable, quasiconvex spaces supporting the \((1,p)\)-Poincaré inequality for every \(p\ge1\) which cannot be embedded bi-Lipschitzly into any finite-dimensional normed space, even after deletion of any Hausdorff-null set. By the classical Poincaré–Loewner equivalence these spaces are also 3-Loewner. The same construction works for all integers \(q\ge3\). The cutoff \(q=3\) is a sufficient threshold, **not a claimed necessary or optimal one**; no conclusion about \(q\le2\) is made.

The regular enlargement and quasiconvex construction are at immutable commit [331746315efae93423eb405eb83ce016fc5f4d19](https://github.com/blakestone-x/math/commit/331746315efae93423eb405eb83ce016fc5f4d19); the endpoint PI proof is the companion *The endpoint (1,1)-Poincaré inequality on colored-strip enlargements*. The nonembedding input is conditional on the credited source Theorem 1 and its finite witness argument; we do not reprove either.

## 1. Actual source geometry and tighter local covering estimate

Use OpenAI, *A doubling Hilbert subset with no finite-dimensional bi-Lipschitz embedding*, September 25, 2026, actual PDF pp.3–4, Section 2, (1)–(2), Proposition 2, at the pinned primary manuscript:

https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/A-doubling-Hilbert-subset-with-no-finite-dimensional-bi-Lipschitz-embedding-September-25-2026/main.pdf

It defines \(r_j=1000^{-j}\) and
\[
\mathcal H=\mathbb R^2\oplus_2\bigoplus_{j\ge1}\mathbb R^{N_j}.
\]
At each level j, horizontal strips of width \(r_j\), and vertical strips of width \(W_jr_j\) with \(W_j\ge1\), are separately periodically colored using \(N_j\) labels. Their open union of horizontal and vertical color-i strips is \(U_{j,i}\). A point of the obstruction candidate S has a base point \(p\in\mathbb R^2\) and finitely supported coordinates \(w_j=0\) or \(r_je_{j,i}\) for a color i with \(p\in U_{j,i}\). The zero choice is always permitted, including strip boundaries. The source proves its doubling constant bounded by 76800. We use these same labels and radii to obtain a stronger multiscale estimate.

Fix \(0<s\le R\) and any radius-R ball centered in S. At levels \(r_j>R\) all choices are fixed throughout the ball, since distinct choices are separated by at least \(r_j\). The base projection lies in a square of side \(2R\); partition it into cells of side at most \(s/256\) using a rectangular grid (boundary points may be assigned to one adjacent cell arbitrarily). Their number is at most \(C(R/s)^2\).

Record all choices at the intermediate levels
\[
s/64<r_j\le R .
\]
For a fixed base cell and one such level, either base coordinate ranges in an interval of length \(s/256<r_j/4\). That interval intersects at most two open strips of width \(r_j\), and the same is true for the widths \(W_jr_j\ge r_j\). Hence over that cell there are at most two horizontal labels and two vertical labels, together with the zero choice. There are therefore at most five possible coordinate choices per recorded level. This bound does not require divisibility of the base grid by any level width, or boundedness of \(N_j,W_j\).

The number of recorded levels is at most \(1+\log(64R/s)/\log1000\), since consecutive scale radii have ratio 1000. Group the points of the ball by their base cell and their exact choices at every recorded level. The number of possible groups is at most
\[
C (R/s)^2\,5^{1+\log(64R/s)/\log1000}
 \le C'(R/s)^{a_*}.
\tag{1}
\]
For two points in a group, the coarse and recorded coordinates agree. By the very same fine-tail estimate as source Eq. (2),
\[
\sum_{r_j\le s/64}\|w_j-w'_j\|^2
\le \frac{2}{1-10^{-6}}(s/64)^2<(s/32)^2.
\]
The base diameter of a cell is at most \(\sqrt2\,s/256\). Thus the total group diameter is strictly less than s, so choosing one point from every nonempty group covers the original ball by radius-s balls centered in S. The constants in (1) are independent of the ball, every strip period, and the support patterns. This proves the asserted Assouad exponent for S. All centers and coverings may use closed balls; open ball versions follow from the strict diameter estimate.

## 2. The exponent persists in the source's compact Banach witnesses

The source Corollary 6, actual PDF pp.10–12, constructs for every infinite-dimensional real Banach space B a compact nonembedding set
\[
K_B=\{0\}\cup\bigcup_{j\ge1}C_j,\qquad
C_j\subset B_B(a_jv,\eta a_j),\quad
a_j=2^{-j},\quad \eta=1/100,
\]
where v is a fixed unit vector. Each C_j is a translated/rescaled image of a finite subset of S under a map of distortion at most two, by the finite Hilbert-space version of Dvoretzky. Its finite witness guarantee and the nonembedding of \(K_B\) follow exactly from the proof of the cited source. We only improve the advertised bound on the geometry of \(K_B\).

By (1), the finite subsets of S and their bi-Lipschitz images of distortion at most two have Assouad covering exponent \(a_*\) with uniform constants. Indeed restrict any S-ball cover to the finite subset and replace each nonempty cover member's center by one of its points at the cost of a factor two in radius; a map with metric bounds \(\ell d\le d'\le Ld\), \(L/\ell\le2\), pulls back a radius-R ball into a ball of radius \(R/\ell\), and the source cover at radius \(s/(4L)\), recentered if necessary, gives a radius-s image cover of size \(\le C(4LR/(\ell s))^{a_*}\). Similarities leave the uniform constants unchanged. Thus each cluster C_j inherits this exponent uniformly.

Now fix any radius-R ball centered at \(K_B\) and target radius \(0<s\le R\). All clusters with \(a_j\le s/4\), together with 0, lie in the radius-s ball about 0, since \(\|z\|\le(1+\eta)a_j<s\) for all their points. The center 0 need not lie in the ball being covered, as in the source's cover convention.

Among the other clusters, consider those meeting the radius-R ball. If exactly one exists, cover its intersection using its uniform Assouad bound at radii \(2R,s\), recentering the larger ball at any point of the intersection. If none exist there is only the tail ball. If at least two meet the ball, the actual source separation estimate implies, for points \(x\in C_i,y\in C_j\) with \(i<j\),
\[
\|x-y\|\ge (a_i-a_j)-\eta(a_i+a_j)
 \ge (1/2-3\eta/2)a_i=\frac{97}{200}a_i .
\]
Taking the largest scale among meeting clusters and any other one, points in that radius-R ball are at distance at most \(2R\), so every meeting scale is at most \(400R/97\). A whole cluster C_j of scale \(a_j>s/4\) is coverable by at most \(C\max(1,(a_j/s)^{a_*})\le C'(a_j/s)^{a_*}\) radius-s balls centered in C_j: its diameter is at most \(2\eta a_j\) and its own uniform covering estimate applies whenever the target radius is smaller than this diameter. Consequently the sum of all these covering numbers is at most
\[
C'\sum_{s/4<a_j\le400R/97}(a_j/s)^{a_*}
 \le C''(R/s)^{a_*}
\]
by the dyadic geometric series. Adding the tail ball and the other cases proves the \(a_*\) covering exponent for \(K_B\), with constants independent of B. This proof uses arbitrary pairs \(s,R\), not just a repeated doubling bound.

## 3. Application and Loewner terminology

The preceding sharper exponent is less than three since \(5<1000\). Choose for example any fixed \(a\in(a_*,3)\). The companion extension and endpoint (1,1)-PI results may thus be applied with q=3 and uniform constants, not just q strictly larger than \(\log_2\Lambda\) from the source's universal doubling bound. For a prescribed infinite-dimensional real Banach space, take an infinite-dimensional complemented kernel of a sufficiently large fixed finite-dimensional subspace with an Auerbach coordinate basis. In its original induced norm choose the source \(K_{B_0}\) from Section 2. The dimension estimate above is universal, so the number of Euclidean coordinates required by the extension theorem is uniformly bounded in the prescribed integer q. Map the extension back into B along the complemented coordinates by the companion's bi-Lipschitz linear map, preserving X isometrically. In Hilbert space the product embedding can be made isometric. The prior compact nonembedding obstruction is preserved, and any conull subset is dense by Ahlfors regularity, so its hypothetical bi-Lipschitz map into a finite-dimensional normed target extends to the entire compact enlargement.

For each integer q≥3, the result is complete (in fact compact), Ahlfors q-regular and supports the (1,p)-Poincaré inequality for every \(p\ge1\), all in the metric upper-gradient sense of the endpoint proof. As a standard credited consequence it is q-Loewner. Precisely, Keith and Zhong, *The Poincaré inequality is an open ended condition*, Annals of Mathematics 167 (2008), 575–599, Theorem 1.0.3, p.577, https://annals.math.princeton.edu/wp-content/uploads/annals-v167-n2-p05.pdf#page=3, state the quantitative equivalence of the Loewner condition for a complete Ahlfors \(\alpha\)-regular space, \(\alpha>1\), with a \((1,\alpha-\varepsilon)\)-Poincaré inequality for some \(\varepsilon>0\). Apply it with \(\alpha=q\) and for instance \(p=(q+1)/2\in(1,q)\), available because the endpoint PI holds. Their §1.1 also discusses the equivalence of the standard PI definitions in a complete doubling space. The foundational equivalence is due to Heinonen–Koskela, *Quasiconformal maps in metric spaces with controlled geometry*, Acta Math.181 (1998), 1–61.

In particular these examples are quantitatively connected by curve families in the modulus sense of Loewner, in addition to the explicit every-ball Euclidean pieces and the lack of any finite-dimensional bi-Lipschitz model. This statement does not assert that removing a null set preserves PI or Loewner; only nonembedding is preserved under that deletion. It also does not assert nonembedding under quasisymmetric maps (which is a different metric question), or an optimal smallest dimension for this phenomenon. The only extra geometry proved here is the tighter Assouad exponent (1) and its persistence in the source witnesses. The rest is a direct application of the already established companion enlargement and endpoint PI together with the classical Loewner equivalence.
