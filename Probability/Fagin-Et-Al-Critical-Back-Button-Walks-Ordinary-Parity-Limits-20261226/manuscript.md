# Critical random walks with back buttons: ordinary limits, parity classification, and rate
Internally audited mathematical manuscript, 26 December 2026. Source Ronald Fagin, Anna R. Karlin, Jon Kleinberg, Prabhakar Raghavan, Sridhar Rajagopalan, Ronitt Rubinfeld, Madhu Sudan, Andrew Tomkins, Random walks with “back buttons,” Annals of Applied Probability 11 (2001), 810–862, DOI 10.1214/aoap/1015345350, §4.2 p831. The authors explicitly conjecture existence of an ordinary limiting distribution in the aperiodic null case, having established Cesaro convergence. This note gives a precise ordinary-limit classification of the entire irreducible null model, including the periodic cases and degenerate terminal labels, with O(t^-1/2) convergence to the parity limits. The source calls ordinary limits “stationary distributions”; here that refers to the top-label marginal, not a stationary probability measure on the null recurrent infinite stack chain.

## 1. Model and theorem
Let M be a stochastic matrix on a finite set V. The history is a stack, initially [i]. At the singleton stack, always push a state according to row i of M. At any other stack with top j, pop with probability α_j, otherwise push a state according to M_j. Let X_t be the top label. Work in the irreducible null case of the source. Its Proposition 4.1, Claims 4.11–4.12, Lemma 4.13 give:
* all α_j>0;
* the set B={j:α_j<1} is nonempty, and the directed support of M restricted to B is strongly connected;
* with D=diag(α_j), Q=(I−D)M and H=QD^-1, the Perron eigenvalue of H_B is one;
* the full attainable history chain is null recurrent from each initial label under consideration. Thus every pushed state can be popped eventually with probability one (the probability depends on its top label only).
The initial row M_i has some support in B, as follows from irreducibility of the backoff process: if an initial singleton only enters labels with α=1, every excursion is one push and pop, so it cannot reach the nonterminal core. These assumptions also state explicitly the precise class covered by the analysis below; no theorem on arbitrary reducible models is needed.

Write J=D^-1Q; its restriction to B is irreducible nonnegative with spectral radius one, by similarity to H_B. Choose v>0 on B with J_Bv=v, and extend v by zero off B. Choose left Perron vector u of J_B normalized u v=1. Define r=Dv on the full set. Let ℓ be the left eigenvector of H at one, normalized ℓr=1. On B it is uD_B^-1; on terminal labels it is uniquely determined by ℓ H=ℓ (since terminal rows of H vanish). Let L=Σ_j ℓ_j>0 and π=ℓ/L. This is the Cesaro limit already computed in the source (the point here is ordinary and parity limits).

Theorem. Let d be the period (gcd of directed closed-walk lengths) of the irreducible core support graph on B.
* If d is odd, from every initial label i,
  P_i(X_t=·)=π+O(t^-1/2), coordinatewise and hence in total variation.
* If d is even, choose signs σ_j=±1 on B such that every core edge goes between opposite signs. Define r^- by r^-_j=σ_j r_j on B, zero off B. Let ℓ^- be the left eigenvector of H at −1 with ℓ^-_j=σ_j ℓ_j on B, extended uniquely to terminal labels by ℓ^-H=−ℓ^-. Then ℓ^-r^-=1, Σ_j ℓ^-_j=0. Set
\[
 \eta_i=-\frac{\sum_{j\in B}M_{ij}\sigma_jv_j}{\sum_{j\in B}M_{ij}v_j}.
\]
For every i,
\[
 P_i(X_t=\cdot)=\pi+(-1)^t\eta_i\frac{\ell^-}{L}+O(t^{-1/2}).             (1)
\]
Thus convergence holds exactly when η_i=0. For a core root i∈B, η_i=σ_i, so no core start converges in the even-period case. A terminal root can converge if the two Perron-weighted branches balance. For every mixture of initial roots replace η_i by its mixture mean. 
In particular the source's aperiodic null conjecture holds whenever aperiodicity means no persistent common parity obstruction for paths starting at core states, as used in its Theorem 4.23 argument. A precise criterion is useful because aperiodicity of the underlying M alone (or merely positive-probability odd observed return segments at an exceptional start) need not exclude a parity obstruction with α=1. An explicit example is below.

The proof uses the elementary first-return generating equations and analytic square-root expansion, not a claim that any Cesaro limit implies an ordinary limit.

## 2. Pop-time generating functions
Let T_j be the number of steps from a newly pushed label j until that occurrence is popped. This distribution depends only on j; stack dynamics before popping j do not depend on deeper labels. T_j is odd and a.s. finite by null recurrence. Write
\[
 F_j(z)=E z^{T_j}=z f_j(z^2),\qquad
 f_j(w)=E w^{(T_j-1)/2}.
\]
Its coefficients are probabilities, and f_j(1)=1. On terminal j, α_j=1 and f_j=1. At any nonterminal root occurrence, before final pop there is a sequence of excursions to children, each consisting of a push and child's complete lifetime. Renewal at that occurrence gives exactly
\[
 F_j(z)=\frac{z\alpha_j}{1-z\sum_k Q_{jk}F_k(z)},\qquad
 f_j(w)=\frac{\alpha_j}{1-w\sum_k Q_{jk}f_k(w)}.                       (2)
\]
For |z|<1 this follows by absolutely convergent geometric summation, and identities extend at the unit circle by continuity of probability generating functions. At w=0, f_j(0)=α_j. For j∈B the coefficient of w is α_j Σ_k Q_{jk}α_k>0 (Q row sum 1−α_j>0 and all α_k>0). Thus both constant and first coefficients of f_j are strictly positive. In particular |f_j(w)|<1 for |w|≤1, w≠1 when on the boundary; for interior |w|<1 strict as well. For terminal labels f_j=1.

## 3. Critical analytic expansion
Put s=1−w, x_j=1−f_j(w) on B, extend x=0 off B. For real w\uparrow1, x→0 by monotone convergence, and each coordinate on B is positive. The polynomial form of (2), divided by α_j, gives
\[
 0=(J_B x-x)_j+s b_j-x_j(J_B x)_j+
 O(|s|\|x\|+|s|\|x\|^2),\qquad b_j=(1-\alpha_j)/\alpha_j.              (3)
\]
All remainders are finite polynomials (explicitly the other terms are −s(J_Bx)_j−s b_jx_j+s x_j(J_Bx)_j). Write x=h v_B+y with u y=0. Perron eigenvalue one is algebraically simple, even if J_B is periodic, so J_B−I is invertible on the hyperplane u y=0. Applying the analytic implicit function theorem to the projection of (3) onto that hyperplane yields analytic y=y(h,s) with y(0,0)=0, y=O(|s|+|h|²). The scalar residual equation after multiplying by u is
\[
 0=s\,u b-h^2\,u(v_B^2)+O(|s|^2+|s||h|+|h|^3),                    (4)
\]
where v_B² denotes componentwise square. Both coefficients u b and u(v_B²) are positive. Applying the analytic implicit function theorem first to solve for s as a function of h gives
\[
 s=h^2\frac{u(v_B^2)}{u b}+O(h^3).
\]
The right side is h² times an analytic function positive at zero. Taking its local analytic square root and inverting the resulting function of h gives a convergent analytic expansion in √s. On the real branch x>0, h=u x>0, selecting the positive sign; uniqueness and analytic continuation identify it with the generating function in its overlap with the disk. Thus, for w near 1 in a slit disk,
\[
 f(w)=\mathbf1-c v\sqrt{1-w}+O(1-w),\qquad
 c=\sqrt{\frac{u b}{u(v_B^2)}}>0,                                    (5)
\]
with a convergent Puiseux series (integer powers of the square root). The expansion includes terminal coordinates, where v_j=0.

There are no other singularities on the w unit circle. Indeed at |w|=1,w≠1 the denominators in (2) are nonzero, using the equation and α_j>0. The Jacobian of the right side of (2) in its nonterminal coordinates is w diag(f_j²)J_B. Its entrywise absolute value is bounded by diag(|f_j|²)J_B, which has spectral radius strictly less than one because all |f_j|<1 on B, and ρ(J_B)=1. Hence I minus the Jacobian is invertible, and analytic IFT extends f near every such w. This local analytic function agrees with the original generating function by continuity at the boundary and local uniqueness. Absolute probability series convergence at |w|=1 ensures that continuity. Compactness of the circle away from an arbitrarily small neighborhood of 1, combined with the local slit branch at 1, yields an analytic extension across the whole circle except the single square-root cut. In particular near z=±1 the functions f(z²) have the corresponding convergent expansions in √(1−z²), and near every other unit z they are analytic.

## 4. Exact top-label generating function
Let e_i denote the row basis vector at the singleton initial label i. The generating function of exact visits to the singleton (not merely top label i) is
\[
 G_i(z)=\frac{1}{1-z\sum_j M_{ij}F_j(z)}
       =\frac{1}{1-z^2\sum_j M_{ij} f_j(z^2)}.                       (6)
\]
A visit to any final finite stack has a unique last-departure decomposition: complete singleton-return excursions, followed by the final first push, complete excursions above its child occurrence until its final departure, and so on along the final stack, ending with complete excursions at the current top. At a nonroot j, the generating factor for zero or more complete child excursions without popping j is
\[
 D_j(z)=\frac1{1-z\sum_k Q_{jk}F_k(z)}=
 \frac{f_j(z^2)}{\alpha_j}.
\]
Thus each subsequent final-stack push has factor zQ_{jk} D_k(z); the first root push has factor zM_{ij}D_j(z). This decomposition is bijective for trajectories at each fixed time: the last departures from successive ancestors are forced by the recorded final history, and complete excursions between are exactly the push/pop loops that end at that ancestor. Summing over all final stack heights gives the row generating function of the top marginal
\[
 P_i(z)=\sum_{t\ge0}z^t P_i(X_t=\cdot)
 = G_i(z)\left[e_i+z e_i M D^{-1}\operatorname{diag}(f(z^2))
           (I-z H\operatorname{diag}(f(z^2)))^{-1}\right].           (7)
\]
Here fixed D=diag α, distinct from scalar excursion factors D_j(z). Absolute convergence holds for |z|<1 since each probability is at most one; alternatively the matrix geometric series converges by comparison with |z|H on the unit disk, whose spectral radius is |z|<1. Terminal nonroot types have no forward pushes, correctly reflected in zero rows of Q and H.

For |z|=1, z≠±1, the matrix zHdiag(f(z²)) has spectral radius bounded by that of |H|diag(|f(z²)|)<1 on its only nonzero diagonal block B; zero terminal block introduces no issue. Also |Σ M_{ij}f_j(z²)|<1 since row i has some core support. Thus both denominators in (7) are invertible at every other boundary point, analytic nearby by Section 3.

## 5. Endpoint asymptotics and exact parity limits
Put k=√(1−z²) on the branch positive for real |z|<1, and m_i=Σ_j M_{ij}v_j>0. From (5),(6),
 G_i(z)=1/(c m_i k)+O(1)                                      (8)
near either ±1. Let A(k)=Hdiag(f(z²))=H−c k Hdiag(v)+O(k²), an analytic matrix function of k. The eigenvalue at 1 is simple, right r, left ℓ. Its derivative in k is
\[
 -c\,\ell H\operatorname{diag}(v)r=-c\,\ell\operatorname{diag}(v)r=-c R,
 \quad R=u(v_B^2)>0.
\]
This is the standard simple-eigenvalue derivative obtained by differentiating the eigenvalue equation and multiplying by its left eigenvector. Its spectral projection is rℓ+O(k), by analytic simple-eigenvalue perturbation. At z→1, z=1+O(k²), so
\[
 (I-z A(k))^{-1}=\frac{r\ell}{cR k}+O(1).                          (9)
\]
All other eigenvalues stay separated from 1. Combining with the root push term, whose projection onto r at z=1 equals e_i M D^-1r=m_i, gives
\[
 P_i(z)=\frac{\ell}{c^2R(1-z^2)}+O((1-z^2)^{-1/2})
       =\frac{\pi}{1-z}+O((1-z)^{-1/2}).                          (10)
\]
For the last equality use c²R=u b=Σ_{j∈B}ℓ_j(1−α_j), because u=ℓ D_B on B. Multiplying ℓH=ℓ by the column vector α=D1 gives Σℓ_jα_j=Σℓ_j(1−α_j). Hence L=2u b=2c²R and the residue is exactly π.

At z→−1, if d is odd, H has no eigenvalue −1 (Perron–Frobenius peripheral spectrum), so the inverse factor in (7) is bounded and P_i(z)=O((1+z)^-1/2). If d is even, the eigenvalue −1 is simple. The sign reversal across every core arc indeed gives H_B r^-_B=−r^-_B and ℓ^-_B H_B=−ℓ^-_B, with terminal extensions specified above. Full normalization ℓ^-r^-=1 follows since signs square to one and r has zero terminal coordinates. The eigenvalue derivative is
\[
 -c\ell^- H \operatorname{diag}(v) r^-
 =+c\ell^-\operatorname{diag}(v)r^-=+cR.
\]
At −1, z=−1+O(k²). Thus (9) holds with r^-ℓ^- replacing rℓ. The root projection at z=−1 is −Σ M_{ij}σ_jv_j, so
\[
 P_i(z)=\frac{\eta_i\,\ell^-}{L(1+z)}+O((1+z)^{-1/2}).            (11)
\]
The identity Σℓ^-_j=0 follows multiplying ℓ^-H=−ℓ^- by α, obtaining Σℓ^-_j(1−α_j)=−Σℓ^-_j α_j. For core root all nonzero core transition terms have opposite sign to σ_i, hence η_i=σ_i. Every η_i lies in [−1,1], and ℓ^- is nonzero.

Subtract the simple poles in (10),(11) from P_i. The remainder is analytic in the disk, extends across the unit circle except ±1, and has convergent local Puiseux expansions whose most singular power is (1−z)^−1/2 or (1+z)^−1/2 respectively. The analyticity neighborhoods just established and compactness produce a disk of radius 1+δ minus two outward-slanting sectors at ±1 on which these expansions and analytic continuations hold; one can choose any fixed small positive angular opening for the cuts. The classical transfer theorem for finitely many dominant singularities (or its standard Cauchy contour proof) gives coefficient error O(t^-1/2), since the leading potential singular remainders are inverse square roots. Explicitly one can subtract their coefficients times (1∓z)^−1/2 as well: the remaining local expansions consist of bounded analytic terms and half-power positive terms, yielding O(t^-3/2) after discarding nonsingular analytic terms locally. Applying coefficient extraction to simple poles gives π and (−1)^t η_i ℓ^-/L, respectively. This proves (1) and its odd-period version, including convergence rate. Finite initial mixtures by linearity. This proof does not require M itself to be aperiodic.

## 6. Aperiodicity interpretation and explicit example
The source defines ordinary limit at the level of X_t, distinct from Cesaro. It does not provide a precise separate formal definition of aperiodicity of the non-Markov top process in its definitions section; its Theorem 4.23 proof uses that the gcd of lengths of paths from any nonterminal i back to its own label is one, considering paths starting at singleton i. For i∈B, stack parity equals time parity. If core period is even, any attainable stack ending at a core label has chain of core labels from root to top (terminal labels cannot occur internally), whose bipartition determines depth parity. Therefore all returns of X to that core initial label are even. Conversely in the odd-period case every core i has a directed odd closed walk in the core, realizable by all pushes from singleton and giving an odd return of label i, and also a two-step return by a push followed by pop (all α>0). Thus the source's operative core-root aperiodicity condition holds exactly for odd core period. Under that interpretation theorem gives an affirmative answer to the conjecture. Even without any particular convention for the non-Markov process's period, the exact criterion above specifies precisely when an ordinary limit exists.

Caution if “aperiodic” is interpreted as only the underlying M being irreducible and aperiodic, or all top labels having possible odd and even return segments somewhere along one exceptional initial process: that weaker property does not suffice. Take three labels A,B,L, with α_A=α_B=1/3 and α_L=1, and
\[
 M=\begin{pmatrix}0&1/2&1/2\\1/2&0&1/2\\a&1-a&0\end{pmatrix},\qquad 0<a<1.
\]
The underlying M is irreducible and aperiodic (cycles lengths 2 and 3). Core H_B has off-diagonal entries one and zero diagonal, so critical and period two. The source's null criterion applies. One may normalize with v_A=v_B=1, v_L=0; ℓ components proportional to (1,1,2/3), π=(3/8,3/8,1/4); with σ_A=1,σ_B=−1, ℓ^- proportional on core to (1,−1), terminal coordinate zero. From L, η_L=1−2a, and
\[
 P_L(X_t=\cdot)= (3/8,3/8,1/4)+(-1)^t(1-2a)(3/8,-3/8,0)
 +O(t^{-1/2}).
\]
Thus ordinary convergence occurs exactly when a=1/2. For a≠1/2, all labels have positive-probability return segments of lengths two and three in the process starting L (for A, after first push into A pop to singleton L, push B and push A; B analogous; L→A→B→L by pushes). Each length-two return can push/pop, including from initial L. Yet those segments do not remove the asymptotic parity imbalance. This is a caution about a weaker possible definition, not a claim the authors explicitly adopted that definition. For α strictly below one everywhere, core is the whole underlying M; its assumed aperiodicity implies core period one, so the source's main nondegenerate case is unambiguous.

## 7. Prior work and limits
Primary: https://people.csail.mit.edu/madhu/papers/2000/back-button-journ.pdf §4.2 manuscript pp19–20, published Annals of Applied Probability 11 (2001), 810–862, DOI 10.1214/aoap/1015345350, §4.2 p831; identical conjecture located in publisher-indexed page22: https://projecteuclid.org/journals/annals-of-applied-probability/volume-11/issue-3/Random-walks-with-back-buttons/10.1214/aoap/1015345350.pdf#page=22. Source's first-return/revocation relationships, null classification, Cesaro convergence and Perron left formula are prior and explicitly credited. Constant α=1/2 was already given by source §3, no new claim there. The analytic implicit function theorem, simple Perron eigenvalue perturbation, and singularity analysis with multiple dominant singularities (e.g. Flajolet–Sedgewick, Analytic Combinatorics, Chapter VI) are standard. Our claimed new result is ordinary and parity limits for varying rates with explicit rate, answering the conjecture under its core-root aperiodicity interpretation and giving exact criteria otherwise.

Conventional prior search on Dec26 2026 using exact source title, authors, DOI, “aperiodic null case”, “backoff process” and ordinary convergence/generating functions located source, conference and journal references but no matching solution. Internal repository search “backoff process” returned only unrelated generic search receipt; no prior research packet. Specialist archive completeness not established, no priority claim or external peer review. No claim for reducible critical decompositions, positive-recurrent parity or transient case. No repo edits or external submissions performed.
