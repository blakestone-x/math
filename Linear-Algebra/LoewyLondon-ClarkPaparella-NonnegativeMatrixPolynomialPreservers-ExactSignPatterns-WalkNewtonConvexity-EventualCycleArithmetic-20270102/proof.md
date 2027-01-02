# Exact sign patterns of Loewy–London nonnegative-matrix polynomial preservers: walk-count convexity and the eventual cycle arithmetic criterion

January 2, 2027

## 1. Source and scope

For a fixed integer n≥1 define
\[
{\cal P}_n=\{p\in\mathbb R[x]:p(A)\ge0\text{ entrywise for every real }A\in\mathbb R_{\ge0}^{n\times n}\}.
\]
This is the conventional matrix polynomial \(p(A)=\sum c_m A^m\), not entrywise application of p. Loewy and London introduced this cone in their 1978/79 work on nonnegative inverse eigenvalue problems. See R. Loewy and D. London, *A note on an inverse problem for nonnegative matrices*, Linear Multilinear Algebra 6 (1978/79), 83–90; and the directly checked modern source [CP], B. J. Clark and P. Paparella, *Polynomials that preserve nonnegative matrices*, Linear Algebra Appl. 637 (2022), 110–118, https://arxiv.org/pdf/2109.03360. Their Theorem 4.11, Corollaries 4.2, 4.5 and 4.9 give necessary coefficient conditions, including nonnegativity of the first and last n coefficients and nonnegativity of all residue-class subpolynomials for each modulus ≤n. Their Problem 5.3 on extreme rays and the original Loewy–London problem on the complete coefficient cone are not resolved by the present results. Their strict containment conjecture was settled by Loewy [L], arXiv:2202.00110, and is credited. Brannan–Clark–Kepler [BCK], arXiv:2402.04508, study the fixed-degree cone and numerical central-coefficient bounds; we do not claim those results.

Our question is the exact sign-pattern projection of the classical coefficient cone: prescribe which coefficient degrees must be strictly positive, strictly negative, or zero; decide whether there exists a polynomial in \({\cal P}_n\) of exactly those signs. We obtain a finite combinatorial and rational-linear criterion, a complete explicit arithmetic characterization at the first possible negative degree n, and a complete eventual arithmetic classification after multiplying by an arbitrary sufficiently high common power of x.

Let E,F be disjoint finite subsets of nonnegative integers, the prescribed positive and negative degrees. All remaining coefficients must be zero. We allow E or F empty. If F is empty, the answer is automatically yes; if E is empty and F nonempty, the answer is no (test xI, x>0). Henceforth assume both nonempty.

For 1≤i,j≤n and m≥0 define \(W_m(i,j)\subset\mathbb Z_{\ge0}^{n^2}\) to consist of the directed edge-count vectors of length-m walks from i to j in the complete directed graph on n labeled vertices with loops. Each edge (a,b), including a=b, gives a coordinate. In particular, W_0(i,i)={0} and W_0(i,j)=∅ if i≠j.

**Theorem 1 (exact sign-pattern test).** The sign pattern E,F is realizable in \({\cal P}_n\) if and only if
\[
 W_m(i,j)\subseteq
 \operatorname{conv}\left(\bigcup_{e\in E}W_e(i,j)\right)
 \quad(1\le i,j\le n,\ m\in F).
\tag{1}
\]
Here the convex hull of an empty set is empty. If (1) holds, any strictly positive coefficients on E may be prescribed in advance, and all the negative coefficients on F can be chosen strictly negative and sufficiently small in magnitude. This criterion involves no unknown real matrix parameters and is a finite family of rational linear feasibility problems. For fixed n the walk vectors can be generated in polynomial time in the maximal degree (as a unary parameter).

**Theorem 2 (complete arithmetic test when the only negative coefficient is at n).** Suppose F={n}. Then E,F is realizable if and only if
\[
 \{0,1,\ldots,n-1\}\subseteq E,\qquad
 \forall l\in\{1,\ldots,n\}\ \exists e\in E,\quad e>n,\quad e\equiv n\pmod l.
\tag{2}
\]
No further conditions on E are needed. Consequently:

(a) At degree at most 2n, the exact mandatory positive degrees are
\[
 0,\ldots,n-1,\qquad n+\lfloor n/2\rfloor+1,\ldots,2n.
\tag{3}
\]
Every other degree above n and at most 2n can independently be zero or positive. In particular the minimum possible degree of a negative-coefficient polynomial in \({\cal P}_n\) is 2n, with the minimum number of nonzero terms among degree-2n negative examples equal to \(n+\lceil n/2\rceil+1\). The degree minimum was already implied by [CP] and the existence proof of [L]; the exact mandatory support and sparsity here are the additional conclusion.

(b) Among polynomials whose unique negative coefficient is at n, the minimum possible number of nonzero coefficients without degree bound is n+2. Such minimally supported sign patterns have exactly the n initial positive coefficients and a single final positive degree \(n+jL_n\), where \(L_n=\operatorname{lcm}(1,\ldots,n)\) and j is a positive integer. In this support class the minimum highest degree is \(n+L_n\).

**Theorem 3 (eventual common-shift sign patterns).** Given arbitrary finite E,F as above, there exists a nonnegative integer T for which the sign pattern E+T,F+T is realizable in \({\cal P}_n\) if and only if
\[
 \forall m\in F,\ \forall l\in\{1,\ldots,n\},\
 \exists e_{m,l}^-,e_{m,l}^+\in E:
 e_{m,l}^-<m<e_{m,l}^+,\quad e_{m,l}^{\pm}\equiv m\pmod l.
\tag{4}
\]
In fact (4) is sufficient for every sufficiently large integer T. With any choices of the bracketing exponents in (4), put \(D=\max_{m,l}(m-e_{m,l}^-)\). The explicit sufficient bound is \(T\ge n^2D+n\). Thus the elementary residue-class obstructions from [CP], which are not sufficient for arbitrary unshifted sign patterns, become exactly sufficient after a common high-degree shift.

In particular the least possible number of nonzero terms among **all** negative-coefficient polynomials in \({\cal P}_n\) (not requiring the first possible negative degree) is exactly three, for every fixed n. More precisely any three-exponent sign pattern \(a^+,b^-,c^+\), \(a<b<c\), can be made realizable by a common high-degree shift if and only if both gaps b−a and c−b are divisible by \(L_n\). For example, for \(m\ge n^2 L_n+n\) some \(\epsilon>0\) gives
\[
 x^{m-L_n}-\epsilon x^m+x^{m+L_n}\in{\cal P}_n .
\tag{5}
\]
The value of \(\epsilon\) need not be universal or optimal. We do not determine the minimum degree of such a global trinomial or the coefficient amplitude cone.

## 2. Walk Newton convexity — proof of Theorem 1

Write \(X=(x_{ab})\ge0\), with variables independently nonnegative. For any directed walk w, its contribution to \((X^m)_{ij}\) is the monomial \(X^{\alpha(w)}=\prod_{a,b}x_{ab}^{\alpha_{ab}(w)}\). Each \(\alpha\in W_m(i,j)\) appears with a strictly positive integer multiplicity. Different lengths never share an edge-count vector, because the total of its coordinates equals the walk length. In particular no negative-degree monomial is directly canceled by a positive-degree monomial of the same exponent.

Necessity: if some \(\alpha\in W_m(i,j)\) lies outside the convex hull in (1), finite-dimensional strict hyperplane separation gives a real vector \(u=(u_{ab})\) with \(u\cdot\alpha>\max_{\beta}u\cdot\beta\), where the maximum ranges over the union of positive walk-count sets. If that union is empty the same conclusion of impossibility follows immediately from the expansion at a strictly positive X, so assume it is nonempty. Put \(x_{ab}=t^{u_{ab}}>0\), \(t\to\infty\). The monomial attached to \(\alpha\) has a strictly negative coefficient and grows strictly faster than every positive monomial in \((p(X))_{ij}\), regardless of the prescribed nonzero coefficient magnitudes. All other negative monomials are nonpositive, hence cannot rescue this entry, which becomes negative for large t. This proves (1). This is the elementary supporting-functional Newton polytope obstruction, applied to each conventional matrix entry.

Sufficiency: if \(\alpha\) belongs to the stated convex hull, choose a convex representation \(\alpha=\sum_t\theta_t\beta_t\) by positive-degree walk vectors, \(\theta_t\ge0,\sum_t\theta_t=1\). Weighted AM–GM for strictly positive entries gives
\[
 X^\alpha=\prod_t(X^{\beta_t})^{\theta_t}\le\sum_t\theta_t X^{\beta_t}
 \le \sum_{e\in E}(X^e)_{ij}.
\tag{6}
\]
The last inequality holds because each distinct positive walk vector occurs with multiplicity at least one; group repeated \(\beta_t\) and use their combined weight ≤1. Continuity extends (6) to all nonnegative X, including zeros. Summing over all length-m walks yields
\[
 (X^m)_{ij}\le C_m\sum_{e\in E}(X^e)_{ij},\quad
 C_m=\max\{1,n^m\}.
\tag{7}
\]
For m≥1 the number of walks between fixed endpoints is at most \(n^{m-1}\), so the stated conservative bound suffices; m=0 is immediate.

Prescribe coefficients \(c_e>0\), \(e\in E\), let \(c_*=\min_E c_e\), and choose strictly positive \(b_m\), m∈F, with \(\sum_m b_m C_m\le c_*/2\), e.g. \(b_m=c_*/(2|F|C_m)\). Then
\[
 \sum_{e\in E}c_e X^e-\sum_{m\in F}b_m X^m
 \ \ge_{\rm entrywise}\ (c_*/2)\sum_{e\in E}X^e\ge0.
\]
Thus exactly the requested signs are attained, establishing sufficiency, including arbitrary prescribed positive coefficients.

For the computational assertion, at degree at most M the number of edge-count vectors of a given length is at most \(\binom{M+n^2}{n^2}\). One can generate all vectors by dynamic programming on length and final vertex: append any directed edge to a known partial walk, add the corresponding unit count, and retain each distinct vector. Repeat for the finite choices of initial vertex. The complexity is polynomial in M for fixed n (not claimed polynomial in the logarithm of a binary encoded large degree). Test inclusion for each negative vector by a rational LP with one nonnegative weight per positive vector, weight sum one, and coordinate equality to the negative vector. This gives a finite exact algorithm and witness, not a numerical search over arbitrary matrices. A failing LP also gives a separating weight vector and hence a positive-matrix family explicitly certifying impossibility.

## 3. Exact arithmetic at the first negative degree — proof of Theorem 2

### 3.1 Necessity, including all the initial positive coefficients

For each \(l\in[1,n]\), set r=n−l. Consider a directed path of length r from i to j, followed at its last vertex j by a directed simple l-cycle (a loop when l=1); no other edges have positive weights. When r=0 the path is the single vertex i=j. Use distinct new vertices for the path and cycle except their shared j. There are \(r+1+(l-1)=n\) vertices exactly. Every directed walk from i to j using these edges consists of the full path and an arbitrary nonnegative number a of full cycle traversals: the only lengths are r+al. In particular there is exactly one walk of length n=r+l, and it uses every edge of the path and cycle once.

Taking all supported edges of weight \(t>0\), \((p(X))_{ij}\) is the scalar polynomial formed by retaining precisely the coefficients at degrees r+al. Its coefficient at n is strictly negative. To be nonnegative for every positive t, it must have a positive degree below n and a positive degree above n in that progression. Below n the progression contains only r=n−l. Vary l to obtain all the requirements (2). This argument includes the case i=j and l=n, where the path is empty and the negative term is the first cycle traversal. It also works directly with the support restriction in (1): an original count vector cannot be a convex combination using absent edges.

### 3.2 Sufficiency by removal and repetition of a simple cycle

Any length-n walk on n vertices visits n+1 vertices with repetition. It contains a contiguous simple directed cycle of some length \(1\le l\le n\): choose an equal pair of visited vertices at minimum positive separation. Removing that cycle gives a valid walk between the same endpoints, with length n−l and count vector \(\alpha-\gamma\), where \(\gamma\) is the edge-count vector of that simple cycle.

By (2) fix \(e=n+b l\in E\) with positive integer b. Repeating the cycle an additional b times at the same position gives a valid length-e walk with count vector \(\alpha+b\gamma\). Both degrees n−l and e are prescribed positive. Exact interpolation gives
\[
 \alpha=\frac{b}{1+b}(\alpha-\gamma)
               +\frac{1}{1+b}(\alpha+b\gamma).
\]
Thus (1) holds for every negative walk vector, proving sufficiency. This uses the same basic deletion/repetition idea credited in [L] but yields the exact arithmetic support condition with arbitrary chosen higher degrees, not only the contiguous supports considered there; coefficient magnitudes need not be equal.

### 3.3 Sharp sparsity consequences

If the maximum degree is at most 2n, for l>n/2 only a single offset above n divisible by l is possible, namely l itself. For each l≤n/2, an integer multiple \(b l\in(\lfloor n/2\rfloor,n]\) exists (take b=floor(n/l)). Therefore the positive degrees in (3) are both necessary and sufficient for (2). In particular 2n is mandatory by l=n. To see that no degree <2n polynomial with any negative coefficient is possible, apply the simple l=n directed cycle test from [CP]: within any residue modulo n, a negative coefficient requires both a preceding and a following positive coefficient; these differ by at least n each. Thus degree≥2n; with degree exactly 2n, only degree n can be negative. Counting (3) plus that negative gives \(n+\lceil n/2\rceil+1\) terms, attainable by the sufficiency just proved. If degree is unbounded, n lower positives and at least one upper positive are necessary. One upper positive suffices precisely if its gap from n is a positive multiple of all l≤n, equivalently a positive multiple of L_n. This proves both assertions.

## 4. Exact eventual-shift arithmetic — proof of Theorem 3

Necessity of (4) for any shift follows from the directed l-cycle, l≤n, embedded among n vertices with the unused vertices isolated. Choose an initial vertex and the final vertex reached after T+m steps (offset \(T+m\bmod l\)). Take all cycle-edge weights t>0. The corresponding entry of the polynomial on the cycle is exactly the subpolynomial of degrees congruent to T+m modulo l. A negative coefficient in such a scalar polynomial nonnegative on t>0 must have some strictly positive coefficient at a smaller degree and at a larger degree in that same residue: otherwise its first or last nonzero coefficient would be negative, since all even lower or higher coefficients present would also be nonpositive. Subtracting T from all degrees gives (4).

For sufficiency we need a finite directed multigraph lemma.

**Lemma.** Let \(\alpha\) be the edge-count vector of a nonempty walk of length M on n vertices from i to j. Then \(\alpha\) is the sum of the count vector of a simple directed i→j path of length at most n−1 (empty when i=j) and at most n² simple directed cycle types \(\gamma_t\) each with a positive integer multiplicity \(b_t\). If \(M>n^2D+n-1\), for any nonnegative D, some cycle type of length l has \(b_tl>D\). Removing any nonnegative integer number \(h<b_t\) of copies of this cycle from \(\alpha\) leaves a count vector of a directed walk from i to j, as does adding any nonnegative number of copies.

Proof. Loop-erase any i→j walk to obtain a simple path using only available edges. Subtract one copy of it from the count vector. The remaining counts are a nonnegative integral circulation: at every vertex indegree equals outdegree, because the endpoint imbalance of the original walk is exactly that of the simple path. A nonzero finite circulation contains a directed simple cycle, found by following outgoing positive edges until a vertex repeats. Subtract from the remaining circulation the minimum count on this cycle times its unit count vector. This is a positive integral multiplicity, preserves circulation, and removes at least one formerly positive directed edge from the remaining support. Iterate until all counts vanish; there are at most n² iterations. This proves the decomposition, where the types need not be distinct but their total number is at most n².

If every cycle type had total length \(b_tl_t\le D\), the full count length would be at most n−1+n²D. Hence some type violates that bound. If one removes h<b_t copies of a selected cycle, every edge of that cycle retains at least one copy from the remaining multiplicity \(b_t-h\); all edges outside the cycle are unchanged. Consequently the directed edge support of the entire count multigraph is unchanged. The count remains nonnegative and the same flow imbalance at the endpoints holds. It is weakly connected after removing isolated vertices because it has the support of the original walk, and contains its endpoints. By the directed Euler walk theorem, there exists a single directed walk from i to j using exactly this count vector: add an arc j→i if i≠j, use the weakly connected balanced directed multigraph Euler circuit theorem, and remove that added arc after rotating the circuit to it. When i=j use the circuit starting at i directly. The support is still nonempty after the deletion since a full cycle copy remains. Addition of copies also leaves support and imbalance unchanged and has the same Euler realization. QED.

Now take \(T\ge n^2D+n\). Given any negative degree T+m and any directed walk of that length, the lemma supplies a cycle of some length l≤n with total repeated length \(b_tl>D\). Choose the bracketing exponents \(e^\pm_{m,l}\) in (4). The deletion count
\(h=(m-e^-_{m,l})/l\) is a positive integer with h l≤D, so \(h<b_t\). The addition count \(k=(e^+_{m,l}-m)/l\) is a positive integer. The lemma realizes the vectors
\[
 \alpha-h\gamma\in W_{T+e^-_{m,l}}(i,j),\qquad
 \alpha+k\gamma\in W_{T+e^+_{m,l}}(i,j).
\]
Their convex combination with weights \(k/(h+k)\), \(h/(h+k)\) equals \(\alpha\). Thus condition (1) holds for every shifted negative walk vector. Theorem 1 gives exact realization of all prescribed positive and negative shifted degrees. This proves (4) sufficient after every shift beyond the displayed threshold.

The trinomial assertion follows immediately. A nonzero real polynomial with a negative coefficient that is nonnegative on every positive scalar (test the scalar multiple of the identity) must have a positive term on each side of each negative degree, so at least three nonzero terms. For a trinomial these are the only bracketing choices in (4); both gaps must be divisible by every l≤n, hence by L_n. Conversely this congruence condition suffices under the common-shift theorem. For the explicit symmetric trinomial (5) use original degrees 0,L_n,2L_n and shift \(T=m-L_n\). The sharper sufficient bound in (5) than the uniform T≥n²D+n follows directly from the proof: only the negative length m itself must exceed n²D+n−1. Here D=L_n, as required.

## 5. Sources, limitations and exact scope

[CP] Clark–Paparella, *Polynomials that preserve nonnegative matrices*, Linear Algebra Appl. 637 (2022), 110–118, https://arxiv.org/pdf/2109.03360 . Directly checked Theorem 4.1, Corollaries 4.2/4.5/4.9, Theorems 4.11–4.12 and Problem 5.3. This supplies the known derivative and congruence necessary conditions and first/last coefficient restriction. The problem of the complete cone of coefficient magnitudes (including the identification of all extreme rays) is not solved here.

[L] Loewy, *Proof of a conjecture on polynomials preserving nonnegative matrices*, Linear Algebra Appl. 676 (2023), 267–276, https://arxiv.org/pdf/2202.00110 . Actual Theorem 2 directly uses simple cycle deletion/repetition to establish the existence of a negative center coefficient at degree 2n; the strict inclusions \({\cal P}_{n+1}\subsetneq{\cal P}_n\) are prior. We credit this walk idea. Our exact walk convex-hull criterion, complete arithmetic support condition at n, minimal support, and eventual-shift characterization are separate from their contiguous coefficient example.

[BCK] Brannan–Clark–Kepler, *Properties of the cone of polynomials of fixed degree that preserve nonnegative matrices*, arXiv:2402.04508, August 2024 revision, https://arxiv.org/pdf/2402.04508 . Their non-polyhedral and center-coefficient magnitude questions are distinct; their numerical optimum assertions are not invoked in our proof. They also propose volume conjectures, not addressed in this manuscript.

The classical weighted AM–GM and Newton polytope separating-hyperplane mechanism is credited as elementary standard mathematics; the result is its exact application to conventional matrix walk-count supports. The general Loewy–London cone problem remains open: for fixed numerical coefficients, convex-hull inclusion of walk exponents alone is not sufficient; the construction here may choose negative magnitudes small enough, as prescribed in the sign-projection question. In particular the eventual-shift result gives existence of some magnitude assignment after shifting degrees, not that multiplying a previously fixed non-preserver by a large power of x necessarily preserves nonnegativity.

Own complete repository gate at 60b85d5c6b0e9c32381425dc529bec68a535aef9: no matching Loewy–London polynomial, Clark–Paparella, nonnegative matrix polynomial, or walk Newton path. The three primary papers were directly reopened before investment. Independent Director, combinatorial, and prior-review mathematical cold checks all passed HARD. Fresh direct WRS14,045/AIRR5,372 broad title/abstract gate at 10:20 UTC found no conventional polynomial sign-projection theorem; current direct primary searches returned [CP],[L],[BCK] but no walk Newton or eventual-shift arithmetic criterion. Scoped GREEN. Independent exact diagnostic `/agent_notes/LoewyLondon-WalkNewton-ExactCycleInterpolationEulerDiagnostic-20270102.py` (3,029 bytes) checks all length-n walks for n=1,…,5 (16,739 cases), exact tail-cycle necessity, contiguous deletion/repetition integer count interpolation, and 72 long shifted Euler-count witnesses, including pure loop and periodic support, for n=2,…,7. It passed both tests. The proof is unrestricted and not inferred from these finite checks.
