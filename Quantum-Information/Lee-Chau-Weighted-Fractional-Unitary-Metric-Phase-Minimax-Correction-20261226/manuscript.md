# Lee–Chau's weighted fractional eigenangle metric conjecture, a sharp fidelity inequality, and the correction of the phase-reference minimax formula

**Current verification status (26 December 2026):** two independent cold mathematical audits passed. Original exact source SHA256 2d6d5af0f49c07f04dcae9ac1517efecdeadab1730da657c08056dfb3d686401; only status updated, prior and external acceptance provisional.

Candidate for independent audit, 26 Dec 2026. Kai-Yan Lee and H. F. Chau, *Relation between quantum speed limits and metrics on U(n)*, J. Phys. A: Math. Theor. 46 (2013) 015305, DOI10.1088/1751-8113/46/1/015305, arXiv:1202.1899v2 https://arxiv.org/pdf/1202.1899 . Their last paragraph, p5, conjectures that the weighted sum of pth powers of absolute principal eigenangles is a metric for 0<p<1 and nonzero nonnegative weights. We give a short prior-derived full affirmative answer by combining two established matrix theorems. We also give an exact sharp fidelity inequality directly associated with both this metric and its global-phase quotient, and identify and correct a separate minimax equality error in the last line of their Eq.(5). This is not a claim that their valid quantum speed limit inequalities Eq.(10),(11) fail, nor a new underlying matrix inequality. No accepted erratum or first priority asserted. Exact repository source-ID search 1202.1899 returned no files; current conventional source title/author, conjecture phrase and matrix theorem combination searches did not find this exact answer, while clearly identifying the main two preexisting theorem ingredients. Later Chau–Zeng JPhysA57 (2024)235304 DOI10.1088/1751-8121/ad4c32 unifying time-independent QSL is different and should be credited as later physical-bound work, not claimed superseded.

## 1. Prior-derived metric theorem

For a unitary W, write θ_j∈(−π,π] for its eigenangles, with multiplicity, and a_1(W)≥…≥a_n(W)≥0 for the decreasing absolute angles. Let μ_1≥…≥μ_n≥0 be nonnegative weights with μ_1>0 (the source sorts arbitrary supplied weights; we start sorted), and let f:[0,∞)→[0,∞) be continuous, nondecreasing and concave with f(0)=0 and f(t)>0 for t>0. Then
\[
D_{f,\mu}(U,V)=\sum_{j=1}^n\mu_j f(a_j(UV^{-1}))
\]
is a bi-invariant metric on U(n). In particular, with f(t)=t^p and 0<p≤1 this is exactly the unrooted p-power metric conjectured by Lee–Chau for 0<p<1. Their rooted function d_{p,μ}=D_{t^p,μ}^{1/p} is a different quantity; we do not claim it is a metric when p<1.

**Proof.** For any matrix X define the unitarily invariant norm ||X||_μ=Σ μ_j s_j(X) (s_j decreasing singular values). Indeed it is the nonnegative linear combination Σ_{k=1}^n(μ_k−μ_{k+1})||X||_{(k)} of Ky Fan norms, with μ_{n+1}=0, and at least one coefficient positive. For unitary W=e^{iA}, choose any Hermitian principal logarithm A, taking eigenangles in (−π,π]. Then D_{f,μ}(W,I)=||f(|A|)||_μ.

Use Thompson's exponential product formula: for Hermitian A,B there are unitaries P,Q with
\[
e^{iA}e^{iB}=e^{iC},\qquad C=PAP^*+QBQ^*.
\]
This is the established theorem (Thompson, *Proof of a conjectured exponential formula*, Linear Multilinear Algebra19 (1986)187–197, DOI10.1080/03081088608817715, originally outlined relying on then-announced eigenvalue sum results; the latter Horn/Lidskii theorem is now established). Each absolute principal eigenangle of e^{iC}, before sorting, is distance of an eigenvalue of C to 2πZ, hence is at most its absolute value. Decreasing rearrangement preserves coordinatewise comparison: if x_i≤y_i then kth largest of x≤kth largest of y, e.g. from counting coordinates above every threshold. By f nondecreasing and μ≥0,
\[
D_{f,\mu}(e^{iA}e^{iB},I)\leq ||f(|C|)||_\mu.
\]
Apply the established Bourin concave subadditivity theorem, Theorem2.1 in *A matrix subadditivity inequality for symmetric norms*, arXiv:0906.1447v1 (2009), subsequently Proc. Amer. Math. Soc.138 (2010) 495–504: for normal X,Y and nonnegative concave f on the positive half-line,
\[
||f(|X+Y|)|| \leq ||f(|X|)+f(|Y|)||
\]
for every unitarily invariant norm. Here X=PAP*,Y=QBQ* are Hermitian, so this followed by the ordinary norm triangle and conjugation invariance gives
\[
||f(|C|)||_\mu\leq||f(|A|)||_\mu+||f(|B|)||_\mu.
\]
Choose A,B principal logarithms of UV^{-1}, VW^{-1}; their product is UW^{-1}. This proves the triangle inequality. Symmetry follows by unitary inverse and conjugation (absolute principal phases unchanged), nonnegativity obvious, and zero implies a_1=0 because μ_1>0 and f positive away0, hence U=V. Left/right multiplication changes relative product by conjugation or not at all, giving bi-invariance. QED.

The global-phase quotient
\[
\widehat D_{f,\mu}(U,V)=\min_{x\in\mathbb R}D_{f,\mu}(e^{ix}U,V)
\]
is a pseudometric on U(n) and an actual metric on PU(n)=U(n)/U(1). The phase function is continuous and 2π-periodic: absolute eigenangles are geodesic distance to 1 on the circle, continuous even at the principal branch cut, and sorted values of finitely many continuous functions are continuous. Thus min attained. Bi-invariance and centrality of phases allow adding minimizing phases in the triangle inequality; symmetry immediate. \widehat D=0 iff U=e^{iy}V, by attainment and positive definiteness. No mathematical novelty asserted for the two cited matrix theorems or this ordinary quotient construction; the specific application exactly answers the source's named question.

## 2. Exact finite phase optimization for the original fractional metric

For 0<p≤1, let φ_i be circle locations of the spectrum of UV^-1 and d(x,φ_i)=min_{k∈Z}|x−φ_i+2πk|. Then
\[
\widehat D_{t^p,\mu}(U,V)=\min_{x\in E}\sum_j\mu_j d_{(j)}(x)^p
\]
where decreasing distances d_(j) are sorted and E is the finite set consisting of each distinct φ_i, its antipode φ_i+π, and the two circle bisectors (midpoints of both arcs) for each pair of distinct φ_i,φ_j. Indeed each distance is continuous piecewise affine with possible slope breaks only at its zero and antipode; ordering can change only at equidistance points, exactly those two bisectors for distinct sites. For coincident sites the two distance functions are identical, so they add no breakpoints. On every open arc between successive E points, distance order is fixed, each distance is affine nonnegative on the closed arc, and each powered distance is concave for p≤1. Their nonnegative weighted sum is concave there, hence has min at an endpoint (or both). Compactness completes equality. Thus at most 2n+2 binom(n,2) candidate phases, evaluable by sorting n distances each (O(n³log n) elementary real-arithmetic operations once eigenangles supplied). For all f as above, the same finite optimization holds with f in place of t^p. This is an exact algorithm, not a bit-complexity claim for transcendental eigenangle input.

## 3. Correct operational moment identities and explicit failure of source Eq.(5)

Let W=UV^-1 and S=Σμ_j>0. Work with dimensionless Hermitian K, where physical K=Ht/ℏ; let k_i be its eigenvalues with multiplicity and \mathcal C(K,μ) the source's state kets \sum_i α_i |k_{P(i)}\rangle with |α_i|²=μ_i/S and arbitrary permutation P. Degeneracy poses no problem since the following expectations depend only on the eigenvalues and assigned weights. For p>0, define
\[
A_p(K,r,P)=\sum_i\mu_i|k_{P(i)}-r|^p.
\]
Here A_p(K,r,P) denotes a finite weighted energy objective, not the separate scalar QSL constant below.

The rearrangement inequality gives max_P A_p(K,r,P)=Σ μ_i |K−rI|_{(i)}^p. One elementary proof swaps any inverted assignment (a≥b and w≥v implies wa+vb≥wb+va) until both lists ordered. Since the principal eigenangles simultaneously minimize absolute lifts of each given circular eigenvalue,
\[
D_p(W,I):=\sum_i\mu_i a_i(W)^p
=\inf_{K=K^*,\,e^{-iK}=W}\ \max_P A_p(K,0,P).
\]
This holds for every p>0 and is the p-power, dimensionless form of source Eq.(4), which their own Remark1 says is valid independent of metric status.

Similarly the **correct common-reference** identity is
\[
\widehat D_p(W,I)=\inf_{K=K^*,\,e^{-iK}=W}\ \inf_{r\in\mathbb R}\max_P A_p(K,r,P). \tag{1}
\]
Indeed K−rI exponentiates to e^{ir}W. Conversely any Hermitian logarithm of e^{ir}W is K−rI for a Hermitian logarithm K of W. Infimum over all such K,r thus exactly gives all phase logarithms; principal folding for every fixed phase achieves the inner minimum over logs. In particular an infimizer exists (continuous phase, principal logarithm at its minimum). Dividing by S and multiplying by ℏ^p/t^p restores the physical pth moment; for rooted source quantities take positive pth roots.

But the last line of Lee–Chau Eq.(5), as literally displayed one column on p2, places their state-optimized D_pE inside max_\phi. Their Eq.(7) defines D_pE(H,φ) as min over a reference energy x of the rooted moment. Thus, after taking pth powers and simplifying the redundant global-phase minimization (r absorbs the uniform eigenvalue shift), their last equality claims the right side of (1) is equal to
\[
B_p(W)=\inf_{K=K^*,\,e^{-iK}=W}\ \max_P\inf_{r\in\mathbb R} A_p(K,r,P). \tag{2}
\]
The universal minimax inequality gives B_p≤\widehat D_p, but equality need not hold. The key point is that the minimizing reference r in (2) can depend on the state assignment P, while in (1) one common reference must work for all P. This is not a notation issue: source Eq.(5) has outer min in phase, then min in Ht, then max over kets of D_pE from Eq.(7), so max and the latter min really are interchanged.

### Two-level exact all-p counterexample and classification

Take n=2, two distinct unitary eigenvalues with shorter arc length δ∈(0,π] and weights w≥v≥0, w>0. Define μ=(w,v). Any log K has two eigenvalues whose separation is at least δ, and one realizes δ. The exact formulas are:
\[
\begin{array}{ll}
0<p\le1:&
 \widehat D_p=\delta^p\min\{w,(w+v)2^{-p}\},\quad B_p=v\delta^p,\\
p>1:&
 \widehat D_p=(w+v)(\delta/2)^p,\quad
 B_p=\delta^p\big(w^{-1/(p-1)}+v^{-1/(p-1)}\big)^{1-p}\ (v>0),\\
p>1,\ v=0:& B_p=0.
\end{array}
\]
Hence for every p>0 and any unequal weights w>v, the claimed equality is strictly false, even strictly positive weights. Equal weights attain equality in this two-level setting; no general higher-dimensional equality classification asserted.

**Derivation of common phase.** For any center x, if d_1,d_2 are the angular distances to the endpoints then d_1+d_2≥δ by circle triangle, so there is a point on the shorter arc with distances a,δ−a componentwise ≤ d_1,d_2 (choose a in [max(0,δ−d_2),min(δ,d_1)]). The sorted weighted objective cannot increase. By symmetry restrict to 0≤a≤δ/2, giving w(δ−a)^p+v a^p. For 0<p≤1 this is concave, so minimum at 0 or δ/2 gives first formula. For p>1 it is decreasing on this interval because derivative p[v a^{p−1}−w(δ−a)^{p−1}]≤0; midpoint gives second formula.

**Derivation of statewise value.** For every fixed real log separation L>0, both permutations have the same minimized value by symmetry of a real reference; project r to the interval between eigenvalues (distance to both can only decrease). If 0<p≤1 the weighted moment is concave on this interval so choose larger-weight endpoint, value vL^p. If p>1 and v>0 strict convexity gives the unique minimizing distance a from the heavier endpoint from w a^{p−1}=v(L−a)^{p−1}, with stated formula replacing δ by L. If v=0 choose its support point, value0. In each case minimizing over lifts gives L=δ. Strictness for p≤1,w>v since min{w,(w+v)2^-p}>v. For p>1,w>v, the derivative of the unmaximized weighted moment w a^p+v(δ−a)^p at midpoint is positive, so shifting reference toward heavier point strictly lowers its value from (w+v)(δ/2)^p. This proves strictness. In particular even for p=2, w=3/4,v=1/4 and δ=1 the claimed rooted Eq.(5) gives √3/4 versus geometric quotient 1/2. With w=1,v=0 any allowed ket is an eigenstate, D_pE=0, yet quotient separates the distinct projective unitaries. The same discrepancy holds in the original source's p≥1 scope, so it is independent of the fractional metric conjecture.

## 4. A sharp metric-associated fidelity/QSL inequality

We explicitly distinguish repairing the Eq.(5) interpretation from disputing Eq.(10)/(11); the latter time-independent statewise bounds remain valid. We give a precise universal sharp relation for the newly established metric, not an unproved statement that every fixed spectrum and weight vector saturates QSL.

For 0<p≤1 let
\[
C_p=\max_{x\in[0,\pi]}\frac{1-\cos x}{x^p},
\]
with value0 at x=0. This is exactly the source's Lemma1 constant A_p (renamed to avoid the weighted objective notation above), positive and attained at x_c∈(0,π), with p tan(x_c/2)=x_c. Source proof also gives cos x≥1−C_p|x|^p for all real x. Let Ψ be any source state ket with probabilities μ_i/S assigned (by any permutation) to an eigenbasis of W; write F=|\langle Ψ,WΨ\rangle|². For arbitrary global phase x, fidelity magnitude unchanged and
\[
\sqrt F=\left|\sum_i\frac{\mu_i}{S}e^{i(\theta_{P(i)}+x)}\right|
\ge \sum_i\frac{\mu_i}{S}\cos(\theta_{P(i)}+x)
\ge 1-\frac{C_p}{S}\sum_i\mu_i a(\theta_{P(i)}+x)^p,
\]
where a is absolute principal angle and cos unaffected by folding. Rearrangement bounds this assignment sum above by D_p(e^{ix}W,I). Thus
\[
1-\sqrt F\ \le\ (C_p/S)\widehat D_p(W,I)\ \le\ (C_p/S)D_p(W,I). \tag{3}
\]
The same relation with D_p is directly the source's unshifted weighted moment/QSL viewpoint through Eq.(4), but now its additive p-power is a genuine metric. The stronger common-phase inequality (3) involves the corrected minimax (1), not false (2). Restoring H,t by Eq.(1) gives the corresponding worst-state, common-reference time-energy inequality raised to p. Per-state optimized reference QSL Eq.(11) already available and may be stronger; no claim otherwise.

**Sharp universal constant in both inequalities.** Take n≥5, equal weights μ_i=1, and W with eigenangles x_c,−x_c and n−2 zeros; every allowed state has probabilities 1/n on these eigenvectors. Then sqrt F=(n−2+2cos x_c)/n>0 (as n≥5). The unshifted D_p=2x_c^p. Moreover the common phase minimum is exactly at zero: angular geodesic distance d on the circle obeys d^p triangle for 0<p≤1 by scalar subadditivity. For any reference phase x, d(x,±x_c)^p≥x_c^p−d(x,0)^p, so the sum including n−2 zeros is at least 2x_c^p+(n−4)d(x,0)^p≥2x_c^p. Thus \widehat D_p=D_p=2x_c^p and
\[
1-\sqrt F=\frac{2(1-\cos x_c)}n
=\frac{C_p}{n}\widehat D_p
=\frac{C_p}{n}D_p.
\]
Consequently C_p cannot be reduced uniformly over dimensions and weight vectors in either inequality. No claim every prescribed fidelity at every weight vector attains equality (source's tight scalar-state QSL statements have their own scope).

## 5. Scope and attribution

The fractional metric conjecture is fully affirmative as stated by Lee–Chau, through new source-specific synthesis of preexisting Thompson and Bourin results (the latter even predates the conjecture). The finite phase calculation, common-reference minimax repair, two-level all-p strict classification and sharp universal metric-associated fidelity relation are explicit additions. The Eq.(5) issue is a candidate correction to the displayed equality, not an accepted published erratum. Original statewise QSL formulas and their scalar sharp constants are credited and not invalidated. Author Chau and Zeng's later broader 2024 QSL results also not challenged. The claims concern finite-dimensional unitaries and ordinary time-independent moment interpretations only; no hardware, time-dependent path cost, or operational experimental claim. Conventional priority provisional.