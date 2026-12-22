# A sharp treewidth threshold for homomorphism-density inequality decidability: even cycles suffice for undecidability

Dec22. Companion to [finite signed forest witness theorem](../signed-forest-finite-witness-4429/theorem.md) (exact finite realization and decidability for signed forest density profiles). Here a reduction from Hilbert's tenth problem proves undecidability already for homogeneous polynomial inequalities involving ONLY densities of simple even cycles C4,C6,...; after expansion each source graph is a disjoint union of even cycles, all terms the SAME total edge count. Thus treewidth two is a sharp threshold for universal homogeneous signed hom-density inequalities (forests decidable, treewidth-two input graphs undecidable). Prior Hatami–Norine 2011 proves general graphon undecidability; Blekherman–Raymond–Wei, Forum Math Sigma 12 (2024) e40, DOI10.1017/fms.2024.19, arXiv:2207.12378, proves arbitrary real kernel undecidability via necklace graphs whose cycle edges are replaced by cliques of varying sizes. Their §2.1 defines q-necklaces and §2.3 uses independent copies with multiple q. Our proposed strengthening uses one spectral operator, fixed-support spectral multiplicities, and no clique replacements. All input graphs bipartite 2-regular, treewidth2. Primary Oberwolfach report OWR_2024_15 pp37–38 describes the necklace mechanism similarly. Targeted prior searches on undecidability, cycle densities, bounded treewidth, spectral moments found those results but not the strengthening below. Novelty provisional pending independent specialist review.

## Theorem

There is no algorithm that, given a rational-coefficient polynomial f in finitely many even-cycle homomorphism densities (each cycle length at least 4), decides whether f(t(C4,U),t(C6,U),...)≥0 for every bounded symmetric real kernel U. This remains true when:
1. f is homogeneous with respect to edge weights (weight 2j on t(C_{2j}));
2. the kernel class is all graphons U:[0,1]^2→[0,1], or all kernels with values in [-1,1], or all finite simple host graphs;
3. there is one fixed finite list of allowed cycle lengths and a fixed homogeneous edge degree, independent of the input polynomial coefficients.
Equivalently, one can fix a finite list of 2-regular bipartite graphs, all having the same total number of edges, such that deciding the universal nonnegativity of an input rational (or integer) linear combination of their homomorphism densities is undecidable. We do not prove undecidability of comparing just two tree densities or two graph densities by cross-powers. This is about general polynomial (linear quantum graph) inequalities.

## 1. Spectral moments

For bounded real symmetric U, let T be its Hilbert–Schmidt self-adjoint integral operator, real eigenvalues λ_i repeated by multiplicity. Thus Σ λ_i²<∞. For simple even cycles C_{2j}, j≥2, ordinary trace identity gives
M_j=t(C_{2j},U)=tr(T^{2j})=Σ_i λ_i^{2j}.
This follows e.g. by Hilbert–Schmidt kernel composition and Fubini, t(C_{2j})=||T^j||_{HS}². In particular all M_j≥0, and M_2>0 and M_3>0 unless T=0.

We first use abstract nonnegative summable sequences x_i (including finite sequences) and moments X_j=Σ_i x_i^j, j≥2. Later x_i will be the normalized squared eigenvalues. For such sequences all moments finite.

## 2. A robust integer multiplicity encoding

Fix k≥1 distinct positive rational support values c_1,...,c_k. Define polynomials in a real variable x:
\[
 p(x)=\prod_{j=1}^k(x-c_j),\qquad
 L_j(x)=\frac{x^2}{c_j^2}\prod_{l\ne j}\frac{x-c_l}{c_j-c_l}.
\]
Then L_j(c_i)=1 if i=j and 0 otherwise, and L_j vanishes to order at least two at 0. Put
\[
 R=\sum_i x_i^2p(x_i)^2\ge0,\qquad z_j=\sum_i L_j(x_i).
\]
These are finite rational linear combinations of X_2,...,X_{2k+2}, because both polynomials have no degree 0 or 1 terms. R=0 forces all nonzero x_i to equal one of the c_j; then z_j is exactly the nonnegative integer multiplicity there (finite because sequence summable). We require a robust version valid when R merely tiny.

Choose positive rational a<min_j c_j/2. Choose disjoint rational-radius neighborhoods I_j=(c_j−ε,c_j+ε) above a, with ε>0 smaller than one quarter of the minimum distinct-support separation (if k=1 use any small ε). Round each x_i in I_j to c_j and let n_j count it; x outside all I_j is rounded to zero. Thus n_j nonnegative integer and n_j≤X_2/a².

There exists an effectively computable positive rational C such that for all j,
\[
 |L_j(x)|\le C x^2p(x)^2\quad(0\le x<a),
 \qquad |L_j(x)-1_{x\in I_j}|\le C |x p(x)|\quad(x\ge a).
\]
Indeed on [0,a], divide by x² p(x)² using the x² factor and p nonvanishing there, bounded continuous ratio. For x≥a, divide by |x p(x)|: at each support root the numerator polynomial on its local piece vanishes at least to first order, cancels simple factor, so ratio bounded near every root. Away from roots, denominator nonzero, including at interval endpoints (piecewise indicator jump causes no problem). At infinity numerator and denominator degree ≤k+1 and k+1 respectively, ratio bounded. Piecewise ratio therefore bounded over all x≥a. C can be computed by explicit polynomial root bounds or, more simply, enumerate positive integers C and use elementary real quantifier elimination to test these two univariate inequalities on their finitely many rational endpoint pieces (square the latter to remove absolute values); termination guaranteed by the boundedness proof. This is independent of input sequence.

Summing first bound on small x_i gives at most C R. For large x_i≥a their number is ≤X_2/a²; then Cauchy–Schwarz bounds total error by C sqrt(X_2 R)/a. Thus for explicit computable rational C'≥max(C,C/a),
\[
       |z_j-n_j|\le C'(R+\sqrt{X_2 R})\qquad\text{for each }j.
\]

Let P∈Z[y_1,...,y_k] be a polynomial, D=max(1,deg P), H=1+X_2. Fix a computable large positive integer Λ to be specified and define polynomial in the moments
\[
            Q=P(z)^2+\Lambda H^{2D+2}R-1/4.
\]
Claim: if Q<0 for any sequence then P has a nonnegative integer zero; conversely any tuple n with P(n)=0 yields a finite sequence x consisting of n_j copies c_j and Q=−1/4.

The converse immediate. For necessity Q<0 implies |P(z)|<1/2 and R<1/(4Λ H^{2D+2}). Thus
\[
 |z_j-n_j|\le C'\left(\frac{1}{4\Lambda}+\frac{1}{2\sqrt\Lambda}\right)H^{-D}
 =:delta_\Lambda H^{-D},
\]
using H≥1 and X_2≤H. Choose Λ≥1 so δ_Λ<1; then |z_j|,|n_j|≤(a^{-2}+1)H. On this box a polynomial derivative estimate gives sum of absolute partial derivatives ≤K H^{D−1}, where K explicitly computable from coefficients of P and a (e.g. for each monomial coefficient p_α multiply |p_α| |α| (a^{-2}+1)^{|α|−1}; sum over nonconstant monomials). Mean value bound therefore
\[
 |P(z)-P(n)|\le K H^{D-1}\max_j|z_j-n_j|\le K\delta_\Lambda.
\]
Choose Λ further so Kδ_Λ<1/2, possible effectively (take a sufficiently large square integer). Then |P(n)|<1 and P(n) integer, hence zero. This proves equivalence exactly; no numerical precision or compactness approximation needed. Strictness of <1/4 and <1/2 ensures final integer bound strict.

Consequently universal Q≥0 over nonnegative sequences is equivalent to P having no integer zero. At this stage it immediately implies undecidability of nonhomogeneous polynomial inequalities using unrestricted signed even-cycle densities: set x_i=λ_i², realize any finite support multiplicity tuple via positive diagonal step kernels. Next strengthen to homogeneous and graphons without any edge variable.

## 3. Homogeneous normalization without using K2

For nonzero symmetric real kernel U set θ=M_3/M_2>0 and normalized eigenvalues
\[
              x_i=\lambda_i^2/\theta,
              \qquad X_j=\frac{M_j}{\theta^j}=\frac{M_j M_2^j}{M_3^j}\quad(j\ge2).
\]
Then x_i nonnegative summable and X_3=X_2 by definition. This last constraint must be accommodated by the exact multiplicity realization.

Given arbitrary integer Diophantine polynomial D_H10 in k−2 variables (rename total k≥3), choose fixed support values c_1=1/2, c_2=2, and c_3,...,c_k distinct integers ≥3, e.g. c_j=j. Let
\[
        P(y_1,...,y_k)=D_{H10}(y_3,...,y_k)^2+(y_2-1)^2.
\]
Then P has a nonnegative integer zero iff D_H10 does; y_1 auxiliary and free. In fact if D_H10(n_3,...,n_k)=0, set n_2=1 and
\[
       n_1=8\sum_{j=2}^k n_j c_j^2(c_j-1).
\]
This is a strictly positive integer, and balances moments because c_1²(c_1−1)=−1/8. Thus Σ n_j c_j^3=Σ n_j c_j²>0. Such tuple realizes a sequence of nonzero x equal to c_j with normalized constraint X_3=X_2, while P=0 and R=0 exactly.

Take the polynomial Q from Section 2 using this P. Substitute X_j=M_j M_2^j/M_3^j into Q, and multiply by M_3^L where L≥1 any integer at least the largest Σ jα_j over monomials ∏X_j^{α_j} in Q. This clears every denominator, giving rational polynomial
\[
         f(M_2,...,M_{2k+2})=M_3^L Q\left(\left(\frac{M_j M_2^j}{M_3^j}\right)_{j=2}^{2k+2}\right).
\]
It is homogeneous in edge-density scaling, every monomial having total edge count 6L: indeed if J=Σ jα_j then corresponding term M_3^{L−J} M_2^J∏ M_j^{α_j} has total 6(L−J)+4J+2J=6L. At zero kernel all M_j=0 and f=0 since L≥1. For every nonzero kernel f and Q have same sign.

If D_H10 has no nonnegative integer zero, Section 2 shows Q≥0 for every summable sequence, hence f≥0 for every real symmetric kernel, including graphons and finite simple host graphs.

If D_H10 has a zero, take balanced n tuple above. Let total r=Σ n_j (finite positive). On r equal atoms of measure1/r define positive diagonal step kernel U_0 with diagonal block entries r sqrt(c_j), repeated n_j times, and offdiagonal entries zero. The operator has eigenvalues sqrt(c_j) with multiplicities n_j. Hence M_3/M_2=1 by balance. It exactly realizes normalized x sequence with R=P=0, giving Q=−1/4 and f<0. Scale by any sufficiently small positive factor so kernel entries lie in [0,1]. Then θ scales quadratically, normalized x and Q unchanged, f scales by positive homogeneous factor; strict negative preserved. Thus a genuine nonnegative graphon counterexample. Strict negative at this graphon also implies a finite simple graph counterexample by standard graphon sampling/approximation: homomorphism densities of finitely many fixed graphs converge simultaneously in probability for sampled simple graphs of growing order, or use a random block graph approximation. Rational polynomial continuity gives failure for some finite sample. Thus equivalence holds for every stated kernel class.

Davis–Putnam–Robinson–Matiyasevich theorem (Hilbert's tenth problem; nonnegative integers form equivalent version) implies no decision algorithm. Since construction from D_H10 is effective (only rational polynomial arithmetic and univariate exact bounds), transfers undecidability.

## 4. Fixed list of cycles and fixed homogeneous degree

Fix one recursively enumerable undecidable subset A of nonnegative integers. DPRM supplies a single fixed integer polynomial D(n,x_1,...,x_s) such that n∈A iff D(n,x)=0 has a solution in nonnegative integers x. Specialize n to each input integer. Number of variables s and polynomial degree are bounded uniformly; k=s+2 and c_j values fixed. The added anchor polynomial P degree D≤D₀ uniformly. Use fixed exponent 2D₀+2 in Q (robust proof still works), and choose Λ computably as function of specialized coefficients. Hence maximum monomial exponent weight Σ jα_j in Q is uniformly bounded by a fixed L, regardless of n. Use that fixed L to homogenize. Every resulting f uses only fixed even cycle lengths 4 through 4k+4 and has total graph-edge degree 6L uniformly. Expanding into linear combination of graph densities via t(F⊔G)=t(F)t(G), each monomial becomes a disjoint union of even cycles with exactly 6L edges. Only finitely many such graphs exist (even with arbitrary allowed cycle lengths, at fixed edge total). Thus a single fixed finite collection suffices for all inputs n, coefficients rational computable; multiply by positive common denominator for integer coefficients. A decision algorithm on their universal inequalities would decide n∈A.

## 5. Sharp boundary and scope

Finite signed forest profile theorem gives universal homogeneous polynomial inequalities decidable for all signed kernels on treewidth-one input graphs, including signed cross-power comparisons. Even-cycle reduction above proves undecidability at treewidth two, already 2-regular bipartite input graphs, and nonnegative graphon domain as well. The positive forest graphon domain alone is not addressed by finite signed realization (its entrywise positivity may be lost); sharp threshold is specifically for signed universal homogeneous inequalities. A related fixed three-cycle profile (C4,C6,C8) is nonsemialgebraic: on equality t(C6)^2=t(C4)t(C8)>0, Cauchy–Schwarz implies all nonzero squared eigenvalues equal, hence ratio t(C4)^3/t(C6)^2=rank is precisely a positive integer; all ranks attained by equal diagonal blocks, and positive integers not semialgebraic. This does not by itself prove inequality undecidability; Sections 2–4 supply robust rounding and H10 reduction.

Primary references: Hatami–Norine, *Undecidability of linear inequalities in graph homomorphism densities*, JAMS 24 (2011) 547–565; Blekherman–Raymond–Wei, *Undecidability of polynomial inequalities in weighted graph homomorphism densities*, Forum Math Sigma 12 (2024) e40, DOI10.1017/fms.2024.19, arXiv:2207.12378; Matiyasevich, *Enumerable sets are Diophantine*, Soviet Math Dokl. 11 (1970) 354–357; standard cycle trace identity (also BRW Lemma 2.5 for necklaces, q=2 is a cycle). The new argument's claimed contribution is the elementary spectral fixed-support multiplicity rounding and low-treewidth restriction, not the already-established general undecidability. No external peer review or absolute priority asserted. Two independent internal cold proof audits passed; absolute priority remains provisional.
