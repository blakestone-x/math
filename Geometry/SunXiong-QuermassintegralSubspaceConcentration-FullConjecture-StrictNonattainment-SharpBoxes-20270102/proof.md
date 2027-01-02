# The Sun–Xiong subspace concentration conjecture for all quermassintegrals

We prove the full subspace concentration conjecture stated at the end of Qiang Sun and Ge Xiong, *Subspace concentration of zonoids and a sharp Minkowski mixed volume inequality*, Advances in Mathematics 457 (2024), 109934, DOI 10.1016/j.aim.2024.109934. The conjecture concerns all origin-symmetric convex bodies and all cone-volume measures associated with quermassintegrals, beyond the zonoid bounds established in that paper. We prove the proposed coefficient is optimal, and show it is never attained in the nontrivial higher-order cases. The key observation is an exact local Kubota variation identity: each higher cone-volume measure is the average of ordinary cone-volume measures of orthogonal projections, which reduces the conjectured bound to the known ordinary cone-volume concentration theorem in a lower-dimensional space. The strictness argument uses continuity at exceptional projection planes; sharpness follows from a box family computed exactly.

## 1. Exact statement and normalization

Let K⊂R^n be a full-dimensional compact convex body with K=−K, n≥2. A subspace ξ is proper unless otherwise specified, with d=dim ξ. For i=0,...,n−1 let k=n−i. Write B for the unit ball, h_K for the support function, W_i(K)=V(K[k],B[i]) for the ith quermassintegral (the mixed volume is normalized by V(K[n])=|K|), and S_{k−1}(K,·) for the mixed surface area measure with k−1 copies of K and i copies of B. The ith cone-volume measure in the exact source definition is
\[
 dW_{i;K}(u)=\frac{1}{n}h_K(u)\,dS_{n-1-i}(K,u),
 \qquad W_{i;K}(S^{n-1})=W_i(K).                              \tag{1}
\]
The literal Sun–Xiong conjecture (last Open problem in their primary published article) is
\[
 \frac{W_{i;K}(\xi\cap S^{n-1})}{W_i(K)}
       \le\frac{i-\dim\xi}{i-n}=\frac{d-i}{n-i},
 \qquad 0\le i\le d.                                           \tag{2}
\]
Corollary 1.3 of their paper proves the weaker coefficient d/(n−i) for zonoids, and their Section 5 treats related special cases. We address the proposed full coefficient for all symmetric bodies.

**Theorem.** Inequality (2) holds for every origin-symmetric convex body K, every proper linear subspace ξ, and every i=0,...,d. In fact the same conclusion holds for arbitrary i=0,...,n−1 if the right side is replaced by (d−i)_+/(n−i). For 1≤i<d<n the inequality is always strict, but the proposed coefficient is the supremum over origin-symmetric convex bodies for every fixed ξ and such i. For i≥d with i>0 the numerator is identically zero. For i=0 the assertion is the classical ordinary cone-volume subspace concentration inequality, whose sharp equality cases are already known. The zero subspace has zero mass, and the full subspace R^n has ratio one trivially for all i.

For the ordinary cone-volume theorem we invoke the established result of Böröczky, Lutwak, Yang and Zhang (The logarithmic Minkowski problem, JAMS 26 (2013), 831–852): for any origin-symmetric full-dimensional convex body L in a k-dimensional Euclidean space E, its cone-volume measure
\[
 V_L^E=\frac{1}{k}h_L S_L^E
\]
has total mass |L|_k and satisfies V_L^E(F∩S(E))≤(\dim F/k)|L|_k for every linear subspace F⊂E. This includes the zero and full subspaces by definition, and k=1 is immediate for the symmetric interval. No claim of novelty for the ordinary theorem or its equality cases is made.

## 2. Exact local Kubota identity

Let G(n,k) have Haar probability measure dE, and denote the orthogonal projection of K onto E by K_E=P_E K. It is full-dimensional in E and symmetric. Let κ_j be the volume of the j-dimensional unit ball. Kubota's ordinary formula in the normalization of (1) is
\[
 W_i(K)=\frac{\kappa_n}{\kappa_k}
                  \int_{G(n,k)} |K_E|_k\,dE.                   \tag{3}
\]
A local version is all we need:
\[
 W_{i;K}(\omega)=\frac{\kappa_n}{\kappa_k}
     \int_{G(n,k)} V_{K_E}^E(\omega\cap S(E))\,dE
     \qquad\text{for every Borel }\omega\subset S^{n-1}.        \tag{4}
\]
Here S(E)=E∩S^{n−1}, and each measure on S(E) is regarded as a measure on the ambient sphere by inclusion.

To prove (4), take any compact convex body Q and differentiate (3) for K+tQ at t=0 from the right, using Minkowski addition. The standard mixed volume derivative on the left and the k-dimensional first volume variation on the right give
\[
 \frac{k}{n}\int_{S^{n-1}}h_Q\,dS_{k-1}(K)
       =\frac{\kappa_n}{\kappa_k}\int_{G(n,k)}
                     \int_{S(E)}h_Q(u)\,dS_{K_E}^E(u)\,dE.    \tag{5}
\]
Indeed \frac{d}{dt}W_i(K+tQ)|_0=kV(K[k−1],Q,B[i]) and the support-function formula for the mixed volume supplies the factor 1/n. Orthogonal projection commutes with Minkowski addition, and h_{P_E Q}(u)=h_Q(u) for u∈E, so the right derivative is as stated. Differentiation under dE is legitimate: the projected bodies lie in a common ball in their intrinsic spaces, and the volume polynomial has nonnegative mixed coefficients uniformly bounded by corresponding coefficients for common Euclidean balls (by monotonicity of mixed volume). For 0<t≤1 the difference quotients are thus uniformly bounded. Measurability follows from continuity in E after aligning nearby planes by rotations; surface area measures vary weakly under Hausdorff convergence of full-dimensional convex bodies in a fixed space. This also defines the averaged finite Borel measure on the right of (5), via its integrals of continuous test functions (or the corresponding measurable kernel).

The identity for every h_Q identifies the measures on the two sides of (5). For completeness, the linear span of support functions is uniformly dense in continuous functions on the sphere: smooth functions are dense, and for any smooth test f, adding a sufficiently large constant ensures the spherical Hessian plus support matrix of f+C is nonnegative, so f+C is the support function of a convex body and C is the support function of a ball. One may first use C² smooth functions and a large constant making positivity strict; no regularity of K is needed. Equality of the finite measures on continuous test functions thus follows. Multiply the resulting identity by h_K/k, using h_{K_E}=h_K on S(E) and (1), to obtain (4) exactly. Positive h_K makes measure multiplication legitimate on all Borel sets.

## 3. Proof of the full conjectured coefficient

Fix ξ with dim ξ=d. For Haar-almost every E∈G(n,k) the intersection F_E=E∩ξ has dimension
\[
 \dim F_E=\max\{0,k+d-n\}=(d-i)_+ .                            \tag{6}
\]
For example this generic dimension follows by taking a random independent full-rank matrix with a continuously distributed density spanning E; rank of its projection to ξ^\perp is generically min(k,n−d), as seen from a nonzero maximal minor. Haar random E can be produced from Gaussian columns. The resulting rank failure is a polynomial null condition.

For these E, the established k-dimensional ordinary cone-volume concentration theorem for the symmetric body K_E gives
\[
 V_{K_E}^E(\xi\cap S(E))
 =V_{K_E}^E(F_E\cap S(E))
 \le\frac{(d-i)_+}{k}|K_E|_k .
\]
Integrate using (4) and divide by the positive expression in (3). This yields exactly (2) and its extension to all indices. If i≥d, d−i≤0 and i>0, the generic intersection with ξ is zero, so the numerator vanishes identically. (For i=d=0 the same zero statement is immediate.) This argument proves the conjecture without needing K to be a zonoid. It uses only the previously established ordinary cone-volume concentration theorem, not any stronger higher-order inequality.

## 4. Strict nonattainment for higher nontrivial index

Assume 1≤i<d<n, and put a=d−i>0, k=n−i. Suppose equality were attained in (2). Because the integrand gap in §3 is nonnegative, (4) implies that for a full Haar-measure set of generic E,
\[
 V_{K_E}^E((E\cap\xi)\cap S(E))
                      =\frac{a}{k}|K_E|_k .                    \tag{7}
\]
This full-measure set is dense in G(n,k), since every nonempty open set has positive Haar measure.

Choose an exceptional k-plane E_0=F_+\oplus W, where F_+⊂ξ has dimension a+1 (possible because i≥1) and W⊂ξ^\perp has dimension n−d−1 (possibly zero). The sum is orthogonal and has dimension a+1+n−d−1=k. Hence E_0∩ξ=F_+. For any a-dimensional subspace F⊂F_+, choose a unit e∈F_+ orthogonal to F and a unit b∈ξ^\perp orthogonal to W. For ε>0 set
\[
 E_\varepsilon=F\oplus W\oplus \operatorname{span}(e+\varepsilon b).
\]
This k-plane tends to E_0 and E_ε∩ξ=F, because its projection to ξ^\perp has rank n−d, with independent W and b components. Maximal rank is open; on an open neighborhood of E_ε the intersection subspace with ξ varies continuously (it is the kernel of the restriction of P_{\xi^\perp} to a continuously chosen orthonormal frame of E, of fixed rank). Thus for a sequence ε_j→0 one can choose planes E_j from the full-measure set (7), sufficiently close to E_{ε_j} that E_j→E_0 and E_j∩ξ→F in the Grassmannian of a-planes.

The corresponding cone-volume measures, viewed on the common ambient sphere, converge weakly:
\[
 V_{K_{E_j}}^{E_j}\ \rightharpoonup\ V_{K_{E_0}}^{E_0}.
\]
Here is a precise justification. Choose orthogonal maps O_j→Id sending E_0 onto E_j (possible for converging planes by local orthonormal frames). The pulled-back bodies O_j^{-1} P_{E_j}K=P_{E_0}(O_j^{-1}K) converge in Hausdorff distance to P_{E_0}K and all contain a common positive-radius ball in E_0. Their support functions converge uniformly and surface area measures weakly in E_0, so their cone-volume measures converge weakly there by multiplication of the measures by the uniformly converging support functions. Rotating them back preserves the asserted ambient weak convergence. Their total masses converge to the positive volume |K_{E_0}|_k.

For moving subspaces F_j=E_j∩ξ tending to F, the limit of masses on their spherical sets obeys
\[
 V_{K_{E_0}}^{E_0}(F\cap S^{n-1})
       \ \ge\ \limsup_j V_{K_{E_j}}^{E_j}(F_j\cap S^{n-1})
       \ =\frac{a}{k}|K_{E_0}|_k .                             \tag{8}
\]
To see the inequality, every F_j∩S^{n−1} eventually lies inside any fixed closed δ-neighborhood of F∩S^{n−1}; apply the closed-set Portmanteau upper bound to that neighborhood and let δ decrease to zero, using continuity from above of the finite limit measure. This proves (8) for *every* a-dimensional F⊂F_+.

But the Haar average of the left side of (8) over G(F_+,a) is zero. Indeed for a fixed unit vector u outside F_+ the event u∈F is impossible, and for u inside F_+ it has probability zero because a<dim F_+=a+1. Fubini, using the finite positive cone-volume measure, gives the zero average. This contradicts the strictly positive constant on the right of (8). Thus the inequality is strict for all 1≤i<d<n. This proof uses no assumption on curvature or polyhedrality of K and does not require the geometric characterization of equality in the ordinary cone-volume inequality.

## 5. Sharpness by stretched boxes

Fix an orthonormal coordinate system with ξ=span(e_1,...,e_d), and take
\[
 K_t=\sum_{j=1}^{d}[-e_j,e_j]
                  +t\sum_{j=d+1}^{n}[-e_j,e_j],\qquad t>0 .
\]
We show the ratio tends to a/k as t→∞. Let l=n−d, so k=l+a. We recall the following elementary exact formula for a zonotope in a k-dimensional Euclidean space E, Z=\sum_{j=1}^n [-v_j,v_j]. For each k-element subset J of {1,...,n} with linearly independent vectors, let P_J be their parallelepiped. Then
\[
 |Z|_k=\sum_J |P_J|_k,\qquad V_Z^E=\sum_J V_{P_J}^E.             \tag{9}
\]
The volume identity is the standard zonotope determinant formula. For clarity the local measure identity also follows directly, without treating cone-volume measures as additive under Minkowski sum. Differentiate the mixed-volume expansion of |Z+sQ| at s=0. For each independent (k−1)-tuple T, the iterated mixed-volume formula for k−1 segments gives its contribution
\[
 2^{k-1}\Delta(v_T)\,[h_Q(u_T)+h_Q(-u_T)]
\]
to the derivative, where Δ(v_T) is their (k−1)-parallelepiped volume and u_T is a unit normal to their span in E. Dependent tuples give zero. This mixed-volume formula can be obtained by successively extruding a convex body along a segment: |L+[-v,v]|=|L|+2|v|\,|P_{v^\perp}L|, by integration of one-dimensional parallel fibers, and induction in dimension. Differentiating the resulting polynomial or collecting terms of degree k−1 in segment parameters and degree one in s gives the displayed coefficient (with distinct subset T counted once). It identifies S_Z^E as the sum of masses 2^{k−1}Δ(v_T) at the two normals ±u_T, by the density of test support functions used in §2. Multiplication by h_Z/k, and expansion h_Z(u)=\sum_j |v_j·u|, shows that for each k-tuple J=T∪{j} which is independent, each of the two opposite facet normals associated to j has mass
\[
 \frac{2^{k-1}}{k}\Delta(v_T)\,|v_j\cdot u_T|
       =\frac{|P_J|_k}{2k}.
\]
These are exactly the cone-volume masses of P_J, while dependent tuples vanish in the determinant. Summing proves the second formula in (9). This is also the finite zonotope case of the local mixed-volume measure representation established by Sun–Xiong in their 2024 paper; the short derivation above makes the sharpness computation self-contained.

Apply (9) to Z=P_EK_t, whose generators are v_j=P_E e_j for j≤d and tP_E e_j for j>d. For Haar-almost every E all k-subsets of projected coordinate vectors are independent: their determinants vanish only on a proper algebraic condition (each given k-subset is a basis at the plane which it spans). This also makes every (k−1)-subset independent. For such E write F=E∩ξ; it is the orthogonal complement in E of the span of all l projected long generators. The cone-volume masses of P_J on F are zero unless J includes every long index: for a facet missing one generator j∈J, its normal is orthogonal to the k−1 generators indexed by T=J\{j}. If there is any long index outside T distinct from j or equal to j, then adding it to T gives a k-subset of independent vectors, so that normal cannot be orthogonal to it. Thus a facet normal lies in F exactly when T contains every long index. For J containing all l long indices, this occurs precisely at each of the a=k−l short indices j∈J. Therefore
\[
 V_{P_E K_t}^E(F\cap S(E))
   =\frac{a}{k}\sum_{J\supset\{d+1,\ldots,n\}} |P_J|_k .         \tag{10}
\]
Each full J contributes exactly t^{s(J)} times the determinant volume of its unscaled projected coordinates, where s(J) counts its long indices. The maximal power l occurs exactly for the J in (10). By (4) and (9), integrating this identity yields the exact ratio
\[
 \frac{W_{i;K_t}(\xi\cap S^{n-1})}{W_i(K_t)}
 =\frac{a}{k}\,
   \frac{t^l\sum_{J\supset\{d+1,\ldots,n\}}c_J}
        {\sum_{|J|=k} t^{s(J)}c_J},
 \quad c_J=\int_{G(n,k)} 2^k |\det_E(P_E e_j:j\in J)|\,dE.      \tag{11}
\]
All coefficients c_J are finite strictly positive (generic independence and bounded determinants), and by coordinate permutations are equal. In particular the top coefficient in numerator and denominator is identical and positive, while every other power in the denominator is smaller than l. Thus (11) tends to a/k, proving sharpness despite strict nonattainment. Formula (11) actually specifies the entire one-parameter box ratio. For i=0 it gives the usual sharp d/n; for i=d>0 the ratio is zero as already shown.

## 6. Sources and exact scope

* Qiang Sun and Ge Xiong, *Subspace concentration of zonoids and a sharp Minkowski mixed volume inequality*, Adv. Math. 457 (2024), 109934, DOI https://doi.org/10.1016/j.aim.2024.109934 . The primary article's last subsection titled Open problem defines exactly (1) and states (2) for every origin-symmetric convex body, proper ξ and integer i≤dim ξ. Their Corollary 1.3 proves an earlier weaker coefficient for zonoids; their local mixed-volume measure machinery is credited in §5.
* K. Böröczky, E. Lutwak, D. Yang and G. Zhang, *The logarithmic Minkowski problem*, J. Amer. Math. Soc. 26 (2013), 831–852, ordinary cone-volume subspace concentration. The established theorem is essential prior applied in each projected dimension. Kubota's projection formula, mixed-volume first variation, and continuity of ordinary surface area measures are classical. We supply the exact local identity (4), the strictness argument and sharp example above.
* The symmetry hypothesis is used in applying the ordinary cone-volume inequality to every projected body. A merely centered original K need not have all its projected bodies centered, so we do not assert a nonsymmetric centroid-zero extension. The result concerns the exact unweighted quermassintegral cone-volume measure proposed by Sun–Xiong, not all mixed volume measures.

Current-source screening: the exact 2024 Open problem and preceding partial results were read in the primary article. Fresh 07:23 UTC, January 2, 2027 searches of WRS (14,045 records) and AIRR (5,360 records), and targeted current-source queries, found no matching arbitrary symmetric-body result. The canonical repository tree at 6f377c8d3eed13eb19cfc25c598113d577999f9d was independently checked for broad relevant aliases. Three independent claim-only cold reconstructions and a fourth director reconstruction all passed the frozen 16,926-byte mathematical manuscript, including strictness, moving projected subspaces, and sharpness. These are internal manuscript audits, not external peer review or a Lean formalization. The 2013 projected-dimensional inequality is explicitly credited above.