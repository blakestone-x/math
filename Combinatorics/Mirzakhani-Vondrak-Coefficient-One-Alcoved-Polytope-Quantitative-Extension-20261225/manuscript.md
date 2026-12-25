# An explicit coefficient-one lower bound in regular Sperner triangulations via interval total unimodularity, and an arbitrary-polytope extension

**Private prior-corrected quantitative companion, 25 December 2026.** The original all-j exponent resolution, mixed-determinant method, and first-choice tube argument are prior work by Zixuan He, not claimed new. The distinct candidate contributions are the coefficient-one alcoved strengthening and extension to arbitrary convex polytopes with face-respecting labels. Mathematical and priority audits required. No external submission or peer review claimed.

## 1. Exact historical question and result

Maryam Mirzakhani and Jan Vondrák, *Sperner's Colorings, Hypergraph Labeling Problems and Fair Division*, SODA 2015, pp.873–886, DOI 10.1137/1.9781611973730.60, author PDF https://theory.stanford.edu/~jvondrak/data/Sperner-SODA.pdf, §8 p.13 asks the minimum number of simplicial cells containing at least \(j\) labels in a regular triangulation of the \(k\)-color simplex of size \(q\), and conjectures an order lower bound \(\Omega(q^{k-j})\) for every fixed \(j\le k\). Their §6 and Lemma 6.2 give a concrete regular triangulation. They explicitly observe that the \(j=k-1\) case has a Sperner-like argument; \(j=k\) is classical Sperner. Their original separate simplex-lattice hypergraph is not a full triangulation. Their later *Sperner's colorings and optimal partitioning of the simplex*, arXiv:1611.08339 (2016), published in *A Journey Through Discrete Mathematics* (2017), pp.615–631, DOI 10.1007/978-3-319-44479-6_25, final discussion pp.15–16 of preprint, raises the same multilineage simplicial and geometric questions.

Luis Ángel Calvo Pascual, Susana Merchán Rubira, Dulcinea Raboso Paniagua, Javier Rodrigo Hitos, José Samuel Rodríguez García, *On the minimum number of non-monochromatic simplices for Sperner labelings of a regular triangulation*, PLoS ONE 21(8):e0356507, August 28, 2026, https://doi.org/10.1371/journal.pone.0356507, Theorems 1.1,1.2, proves the \(j=2\) exponent via lower bound \(\binom{q+k-3}{k-2}\) and upper \(q^{k-1}-(q-1)^{k-1}\). This result is explicitly credited; their §6 conjectures exact first-choice optimality, which the present work does not claim. **Mandatory recent prior:** Zixuan He, *Asymptotic colour counts and finite obstructions in regular Sperner triangulations*, WRS-P008431-v1, December 13, 2026, https://worldresearchstate.com/research/papers/WRS-P008431/v/1/ (full text https://worldresearchstate.com/research/papers/WRS-P008431/v/1/text.txt). Direct full-text comparison found He already proved the all-j Mirzakhani–Vondrák exponent using the same signed mixed-determinant degree identity, and the first-choice tube upper. In his Proposition 1, arbitrary geometric simplex triangulations satisfy the weighted diameter bound with constant (k−1)!V·2^{−(j−1)/2}; Theorem 1 gives the regular lower constant (k−1)!V/[2^{(j−1)/2}(2√k)^{k−j}] in the original Euclidean simplex coordinates and an upper constant by the tube argument. His Theorem 2 also already proves the k=4,q=3 exact minimum 18 versus 19 for first choice and the triangular exact count 2q−1. We independently rediscovered these ideas before the broader direct search; no named resolution, priority, or first-proof claim is made for any of them. He’s cited proof does not give the coefficient-one bound (B) via consecutive interval total unimodularity, nor the general face-admissible convex polytope extension (A). Only those two are candidate quantitative contributions, priority provisional. The upper bound (C) is included for context with credit to He’s essentially identical tube proof, not counted as a separate result.

### Theorem A (shape-free general polytope estimate)

Let \(P\subset\mathbb R^n\) be any full-dimensional compact convex polytope, of positive diameter \(D\), and \(\mathcal T\) any finite triangulation by nondegenerate \(n\)-simplices. Assign each vertex of the triangulation one of finitely many labels, each label representing a fixed point of \(P\), with the admissibility condition that the representative of a vertex label lies in the minimal face of \(P\) containing that vertex. In particular the representative lies in each face containing the vertex. Let \(\mathcal T_j\) be the \(n\)-simplices using at least \(j\) distinct labels, for \(1\le j\le n+1\). Then
\[
\boxed{\quad \sum_{T\in\mathcal T_j}\operatorname{diam}(T)^{n-j+1}
\ \ge\ \frac{n!\operatorname{Vol}_n(P)}{D^{j-1}} .\quad} \tag{A}
\]
For \(j=n+1\), each nondegenerate cell has positive diameter and its zeroth power is one. In particular, if the mesh is at most \(h>0\),
\[
\#\mathcal T_j\ge
\frac{n!\operatorname{Vol}_n(P)}{D^{j-1} h^{n-j+1}}.
\]
No shape regularity, lower-volume bound, lattice structure, or unimodularity is required. For a simplex and classical Sperner vertex labels this recovers He Proposition 1 (the source's exponent) for every triangulation of mesh \(O(1/q)\) in normalized coordinates, and it extends the order lower bound to other polytopes with the stated admissibility. It is not a statement about arbitrary label cover systems lacking face admissibility or geometric partition junction volume.

### Theorem B (coefficient-one strengthening of the prior bound in the source's alcoved triangulation)

Let \(k=n+1\ge2\) and integer \(q\ge1\). In the concrete regular triangulation of the simplex
\[
\Delta_{k,q}=\{x\in\mathbb R_{\ge0}^k:\sum_i x_i=q\}
\]
defined in §6 of the SODA 2015 source, every Sperner labeling has, for every \(1\le j\le k\),
\[
\boxed{\quad \#\mathcal T_j\ge q^{k-j}.\quad} \tag{B}
\]
There is a single labeling (the familiar first-choice rule) with simultaneous upper estimates
\[
\#\mathcal T_j\le
\binom{k-1}{j-1}\,2^{j-1}\frac{(k-1)!}{(k-j)!}\,q^{k-j}
\qquad(2\le j\le k).
\tag{C}
\]
For \(j=1\) all \(q^{k-1}\) cells are counted and equality holds. Hence the optimum is \(\Theta_k(q^{k-j})\) in the exact source triangulation for all \(j\), recovering the exponent conjecture already proved by He, with the stronger finite lower constant one. This does not determine the exact minimum for intermediate \(j,q\); in particular it does not claim that first choice is always optimal. For the traditional \(j=2\) case this bound \(q^{k-2}\) improves the previous binomial lower for sufficiently large \(q\) when \(k\ge4\), not necessarily every small \(q\). It is independent of the paper's earlier exact hypergraph result concerning only upward simplices.

## 2. The signed mixed-determinant identity

Orient \(\mathbb R^n\) once and use positively oriented vertex orderings of all full-dimensional cells. If necessary translate \(P\), which preserves diameter, volume, and the hypotheses; we may work in given coordinates directly. Define the continuous piecewise-affine map \(f:P\to P\) which at each vertex takes its label representative, and interpolates affinely in every cell. It is well-defined on shared faces because the nodal assignments agree, and preserves every face of \(P\): a point in a face lies in a triangulation face whose vertices also lie there (a supporting linear functional takes its extreme value at a convex combination only if it does on each active term). Each of those vertex representatives belongs to that face, and faces are convex. Thus \(f(x)\in F\) for \(x\in F\).

For \(s\ge0\), define \(H_s(x)=x+s f(x)\); its image lies in the scaled polytope \((1+s)P\) by convexity. Boundary points in any proper face \(F\) map into \((1+s)F\). The map to this scaled polytope is homotopic through boundary-to-boundary maps to the scaling \(x\mapsto(1+s)x\): use
\[
H_{s,t}(x)=x+s((1-t)x+t f(x)),\quad 0\le t\le1.
\]
Indeed every point is a convex combination after dividing by \(1+s\), and face admissibility persists along the homotopy. The Brouwer degree of \(H_s\) at every interior point of \((1+s)P\) is therefore \(+1\), the degree of the positive scaling.

Here is the signed volume computation in the finite piecewise-affine setting, avoiding any injectivity or positivity assumption on individual cell Jacobians. For fixed \(s\), remove from the target the images of all cell proper faces and all cells on which \(H_s\) is degenerate affine; this is a Lebesgue-null set because these images have dimension \(<n\), and there are only finitely many. Every remaining point of the target interior has finitely many preimages, each in the interior of a nondegenerate affine branch. Its local degree is the sign of that affine derivative's determinant. Degree is the sum of local degrees, equal to one as above. Integrating this signed multiplicity over the target yields the sum of signed affine image volumes, with zero contribution from degenerate branches. Let \(v_0,\ldots,v_n\) be positively ordered vertices of cell \(T\), and write edge matrices
\[
A_T=(v_1-v_0,\ldots,v_n-v_0),\qquad
B_T=(f(v_1)-f(v_0),\ldots,f(v_n)-f(v_0)).
\]
The signed volume of \(H_s(T)\) is \(\det(A_T+s B_T)/n!\). Therefore
\[
\sum_{T\in\mathcal T}\det(A_T+s B_T)
=(1+s)^n n!\operatorname{Vol}_n(P),\qquad s\ge0. \tag{1}
\]
Both sides are polynomials in \(s\), hence equality of every coefficient. This is the mixed-Jacobian degree identity already used by He (Proposition 1), extended here to face-admissible labels on arbitrary convex polytopes. Individual signed coefficients can be negative; the proof uses signed sums followed by absolute-value upper bounds, never assumes nonnegativity. The identity is classical degree plus affine determinant computation; novelty is not claimed for degree theory itself.

For \(r=j-1\), let \(c_{T,r}=[s^r]\det(A_T+sB_T)\). By multilinearity this coefficient is a sum over \(\binom nr\) choices of \(r\) columns from \(B_T\) and other columns from \(A_T\), with column order unchanged. If a cell uses fewer than \(j\) labels, then all representative values lie among fewer than \(j\) points, so \(\operatorname{rank}B_T\le j-2=r-1\); every such mixed determinant vanishes for \(r\ge1\). For \(r=0\), all cells use≥1 label and no vanishing condition needed. Every column from \(A_T\) has Euclidean length at most \(\operatorname{diam}T\), every column from \(B_T\) at most \(D\). Hadamard gives
\[
|c_{T,r}|\le\binom nr(\operatorname{diam}T)^{n-r}D^r .
\]
Using coefficient equality in (1),
\[
\binom nr n!\operatorname{Vol}_n(P)
=\sum_{T\in\mathcal T_j}c_{T,r}
\le\binom nr D^r\sum_{T\in\mathcal T_j}(\operatorname{diam}T)^{n-r}.
\]
Divide the positive constants to obtain (A). This argument also applies without the vertex representatives distinct between labels; the rank upper bound remains valid. The simplex case uses the usual labels for its vertices (so an admissible labeling chooses a vertex of the smallest face).

## 3. The exact regular triangulation and unimodular mixed coefficients

Use the cumulative coordinates
\[
 y_i=\sum_{l=1}^i x_l,\quad1\le i\le n
\]
identifying \(\Delta_{k,q}\) with \(R_{n,q}=\{0\le y_1\le\cdots\le y_n\le q\}\). This is exactly §6 of Mirzakhani–Vondrák SODA PDF p.10. The \(n\)-volume of \(R_{n,q}\) is \(q^n/n!\), since the \(n!\) possible strict coordinate orderings partition the cube up to null ties.

For an integer nondecreasing tuple \(w\in\{0,\dots,q-1\}^n\), inside its cube use the Kuhn simplices
\[
0\le (y-w)_{\pi(1)}\le\cdots\le(y-w)_{\pi(n)}\le1,
\]
where the permutation order is compatible with ties of consecutive \(w_i\): if \(w_i=w_{i+1}\), coordinate \(i\) occurs earlier than \(i+1\). These are exactly the fully contained unit Kuhn simplices of the sorted region. To verify coverage up to shared faces, for an interior point not on cube boundaries use \(w=\lfloor y\rfloor\); ordering its fractional parts determines \(\pi\), and equal consecutive floors require the stated ordering since the actual y's are nondecreasing. Closure covers all boundary points by finiteness. Conversely compatible order ensures actual coordinates nondecreasing, automatically for strict increases of floor. This is the usual face-to-face Kuhn subdivision of all unit cubes restricted to the sorted region (shared cube faces inherit the same fractional-coordinate ordering subdivision). Each cell has \(n\)-volume \(1/n!\); its vertices form a coordinate-increment chain \(w,w+e_{\pi(n)},w+e_{\pi(n)}+e_{\pi(n-1)},\ldots,w+\mathbf1\). Hence there are exactly \(q^n\) such cells by volume. For any two vertices or points in one cell, each cumulative coordinate differs at most 1, so the original barycentric \(x_i=y_i-y_{i-1}\) (with \(y_0=0,y_k=q\)) differs at most 2. These are also the assertions of source Lemma 6.2.

The label representative for color \(\ell\in\{1,\ldots,k\}\) is the step vector
\[
u_\ell=(1_{\{i\ge\ell\}})_{i=1}^n
\in R_{n,1}.
\]
These correspond to \(k\) original simplex vertices at total mass one. If a triangulation vertex is in a face of \(R_{n,q}\), then its label representative lies in the corresponding face of \(R_{n,1}\): each face is specified by some equalities \(y_1=0,\ y_i=y_{i-1},\ y_n=q\), corresponding to coordinates \(x_\ell=0\) where color \(\ell\) is forbidden. Thus the map \(f:R_{n,q}\to R_{n,1}\) with these labels preserves the normalized faces, and \(H_s(y)=y+s f(y)\) maps to \(R_{n,q+s}\) and corresponding boundary faces. It is homotopic through such maps to positive scaling \(y\mapsto (1+s/q)y\) via replacing \(f(y)\) by \((1-t)y/q+t f(y)\). The signed-volume proof just given applies, with the right side now \((q+s)^n\).

For a chain-ordered cell with vertices \(v_0,\ldots,v_n\), we may use successive edge differences rather than common-base edge differences: changing from successive to common-base differences right-multiplies by an upper triangular all-ones-above-diagonal matrix with determinant 1. Thus determinant unchanged for both \(A+sB\) and \(A\) under this column convention. The chain-successive original edge matrix \(A\) is a permutation of unit vectors, so \(\det A=\pm1\). Let \(B\) have successive label-image difference columns \(u_{\ell(v_i)}-u_{\ell(v_{i-1})}\). Each such column is identically zero or a consecutive interval of entries all \(+1\) or all \(-1\), elsewhere zero.

**Elementary total-unimodularity fact.** Every square submatrix of such an interval-column matrix \(B\) has determinant in \(\{-1,0,1\}\). Select rows keeping their order; a consecutive interval in original order remains consecutive in the selected row order, or empty. In the selected square submatrix replace every row after the first by its value minus the preceding original row (a lower triangular row operation of determinant 1). Each column now has at most two nonzero entries, each ±1, opposite signs if there are two. Any square matrix with this property has determinant 0 or ±1 by induction on matrix size: if every column has two opposite nonzeros, sum of all rows is zero, determinant zero; otherwise expand along a column with at most one nonzero, obtaining zero or a signed determinant of a smaller matrix retaining the property. Empty determinant one. This proves the fact.

For each mixed determinant taking \(r\) chain columns from \(B\) and \(n-r\) from \(A\), expand along the \(n-r\) unit columns of \(A\), which occupy distinct rows; the remaining determinant is a square submatrix of \(B\) up to sign, hence has absolute value at most one. Multiplying by \(\operatorname{sgn}\det A\) makes the orientation positive for the original cell. This multiplication does not change the bound or vanishing when fewer than \(j=r+1\) labels (rank \(B\) still ≤#labels−1). Therefore the oriented mixed coefficient for each cell has magnitude at most \(\binom nr\), zero for fewer than \(j\) labels. The degree identity is now
\[
\sum_T\operatorname{sgn}(\det A_T)\det(A_T+s B_T)=(q+s)^n.
\]
Taking coefficient \(s^r\),
\[
\binom nr q^{n-r}\le \binom nr \#\mathcal T_{r+1}.
\]
This is (B) exactly, with no unspecified multiplicative constant and no dependence on cell aspect ratios.

## 4. Prior matching-order upper in every dimension and color level (He Theorem 1)

Use first-choice labeling in original barycentric coordinates: assign color \(\ell(v)=\min\{i:v_i>0\}\). This is a valid Sperner labeling. Suppose a full cell uses distinct colors \(i_1<\cdots<i_m\) with \(m\ge j\). For each \(a<j\), a vertex labeled \(i_j>i_a\) has coordinate \(x_{i_a}=0\) by the first-choice definition. The entire cell then has \(x_{i_a}\le2\) because the original coordinate-diameter bound of §3 is at most 2. Thus every such cell lies wholly in
\[
\bigcup_{\substack{I\subset\{1,\ldots,k-1\}\\|I|=r=j-1}} \{x\in\Delta_{k,q}:x_i\le2 \ \forall i\in I\},
\]
where \(I\) may indeed be taken in \(\{1,\ldots,k-1\}\) since each selected color is strictly smaller than \(i_j\).

Use intrinsic Euclidean \(n\)-volume on the original affine hyperplane. Each cell has this volume \(\sqrt{k}/n!\) (the cumulative-coordinate affine map has constant Jacobian \(\sqrt{k}\), equivalently the original simplex volume \(\sqrt{k}q^n/n!\) divided by \(q^n\)). For any fixed \(I\), eliminate one coordinate not in \(I\) using the sum constraint. The remaining \(n\) independent coordinates have constant measure Jacobian \(\sqrt{k}\). The selected \(r\) coordinates lie in \([0,2]\); for each such choice the other \(n-r\) independent coordinates lie inside the nonnegative simplex of sum at most \(q\), of volume \(q^{n-r}/(n-r)!\). Hence this tube has volume at most \(\sqrt{k}\,2^r q^{n-r}/(n-r)!\). Its bound is valid even if some choices violate the sum constraint, since we only enlarge. Full cells have disjoint interiors, so dividing the union-volume upper bound by their common volume gives (C). The same labeling works for every \(j\), as in He’s prior order theorem. This argument does not identify exact coefficients or first-choice optimality; He’s Theorem 2 separately disproves the recent first-choice conjecture.

## 5. Supplemental finite checks and scope

Independent deterministic arithmetic replay (JavaScript integer determinants, fixed seed 12345) tested the §3 identities over \(n=1,2,3,4\), \(q=1,2,3,4\), 30 random admissible vertex labels per pair. Constructed all exactly \(q^n\) unit Kuhn cells by compatible permutation orders; used explicit successive columns and enumerated all \(2^n\) mixed-column choices to compute exact integer polynomial coefficients. Across 480 labelings and 14,820 cell instances, all mixed determinants were 0 or ±1, all coefficients for \(r>\#\text{colors}-1\) vanished, each global coefficient sum was exactly \(\binom nr q^{n-r}\), and each count met \(q^{n-r}\). Zero mismatches. This small finite check is only a guard; the preceding proof is symbolic and covers arbitrary sizes.

* Narrowed result: He already resolved the original SODA §8 all-j exponent conjecture via the same degree method, and Calvo Pascual et al previously obtained the j=2 exponent. The new candidate scope is only a coefficient-one regular bound via interval total unimodularity and a face-admissible arbitrary-convex-polytope extension of He’s weighted simplex estimate. Neither claims first resolution of the original conjecture. No claim to solve the separate hypergraph j≥3 problem, the exact minimizer question, or the geometric partition volume conjecture. The k=4,q=3 exact counterexample was also independently rediscovered and abandoned as a novelty claim because He’s Theorem 2 already contains it.
* Adjacent 2025 work Jojić and Papaz, *Sperner's colorings of hypergraphs arising from edgewise triangulations*, arXiv:2506.07201, and *On a Question of Mirzakhani and Vondrák concerning Sperner Labelings of the Simplex-Lattice Hypergraph*, arXiv:2511.03036, concern edgewise subhypergraphs or maximum colors per hyperedge. Those statements should be directly checked in final prior audit; the latter's Theorem of at most two colors for the upward simplex-lattice hypergraph is not contradicted by our full triangulation result. No new claim on that separate solved question.
* Direct WRS prior correction is mandatory and completed for the overlapping named solve. Priority of the narrowed quantitative extensions is still provisional. The signed-degree formula is credited to He in this setting, not a claimed discovery of degree theory or total unimodularity.
