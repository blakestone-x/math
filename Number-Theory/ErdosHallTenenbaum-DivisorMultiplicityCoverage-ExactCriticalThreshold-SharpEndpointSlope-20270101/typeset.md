# The exact critical threshold and sharp endpoint slope for divisor multiplicity coverage
Blake Stone — 1 January 2027

## Abstract
For a set A of integers greater than one, let t_k(A) denote the logarithmic density of integers having at most k divisors in A. Erdős, Hall and Tenenbaum (1994) asked whether the infimum of σ for which φ_k(σ)=sup_{t_0(A)≤σ}t_k(A)=1 equals the corresponding minimum for sets of at most k divisors, namely the product π_k=∏_{i=1}^k(1−1/p_i) over the first k primes. We prove this equality for arbitrary sets A, with an explicit quantitative stability bound. Moreover
\[
 1-\varphi_k(\pi_k-h)=
 \frac{h}{\prod_{i=1}^k(p_i-1)}+O_k(h^2),\qquad h\downarrow0.
\]
The first k primes are forced in every sufficiently near-extremal set, and a single additional integer coprime to their product gives the matching slope. We also prove infinitely many nondegenerate intervals of constancy accumulating at the critical threshold, resolving the further question raised in the same 1994 introduction, and characterize exactly when the sharp endpoint tangent is attained. The proof uses a general positively associated event packing lemma and the elementary uniform separation of the finite optimal sieve.

## 1. Exact historical problem
In P. Erdős, R. R. Hall and G. Tenenbaum, On the densities of sets of multiples, J. reine angew. Math. 454 (1994), 119–141, the discussion immediately after Theorem 4 (printed pp. 121–122, Eqs. (1.7)–(1.9)) asks for the infimum of the σ such that φ_k(σ)=1, where
\[
 \varphi_k(\sigma)=\sup\{t_k(A):t_0(A)\le\sigma\},\quad 0\le\sigma\le1,
\]
and \(t_k(A)=1-\delta M(A^{(k)})\), with \(A^{(k)}\) the lcms of k+1 distinct members of A. Here δ is logarithmic density. Their Theorem 5 evaluates the infimum π_k of t_0(A) over |A|≤k as the product over the first k primes. They explicitly note that equality of the two infima is not clear in general, and prove it for pairwise relatively prime A in the corollary to Theorem 6. We directly resolve the arbitrary-set version. Their continuity result and their existing bounds on φ_k are prior, not asserted as new. We use \(\rho_k\) for the infimum in the question to distinguish it from the function φ_k.

Primary source: https://tenenb.perso.math.cnrs.fr/PPP/dens-som.pdf, actual introduction pp. 121–123, theorem statements 4–7, and proof of Theorem 5 in §6. On printed p.123, after Theorem 7, they expressly state nonconcavity/intervals of constancy for the pairwise-coprime function and hope to extend the constancy conclusion to the unrestricted function. They also raise the stronger global identity of the two functions; we do not claim that identity.

## 2. Independent prime valuations and Harris
For each prime p take independent geometric V_p with P(V_p≥a)=p^{-a}, a≥0. For integer a≥2 let E_a={V_p≥v_p(a) for every p}. Each has P(E_a)=1/a. Define the extended count X_A=Σ_{a∈A}1_{E_a}. For any fixed k≥0 the increasing event {X_A≥k+1} is the union of the events E_b with b an lcm of k+1 distinct members of A. The Chinese remainder theorem gives literal ordinary density for any finite union of such divisibility events. Davenport–Erdős finite approximation gives equality of the logarithmic and lower natural densities of any set of multiples with the supremum of its finite-subset densities. Thus
\[
 t_k(A)=P(X_A\le k),\qquad t_0(A)=P(X_A=0).
\]
This is exact for arbitrary A, even when the natural density of the set of multiples does not exist. All A are sets of distinct integers ≥2, not multisets or primitive-only families. We do not replace A by its primitive reduction, which could change X_A.

All E_a and their unions are increasing in the product of the ordered valuation spaces, hence positively associated by Harris's inequality. One may equivalently realize them using independent p^{-1} Bernoulli prefix slots for each prime. Harris applies to arbitrary increasing events here by finite-coordinate approximation; the particular countable unions and finite intersections we use are monotone limits of finite events. A decreasing event is negatively correlated with an increasing event, by taking its complement.

## 3. General event packing lemma
LEMMA 1. Let (E_i) be a finite or countable family of distinct-index increasing events in an independent product probability space, with the usual Harris positive association for their finite intersections and unions. Put X=Σ_i1_{E_i}, and suppose P(X≥k+1)≤ε. Then there is a subfamily B with at most k indices such that
\[
 P\left(\bigcup_{i\notin B} E_i\right)
 \le 2(k+1)\varepsilon^{1/(k+1)}.                    \tag{2}
\]
No bound on event sizes, supports or pair dependence is needed. Repeated identical events, if considered under different indices, also satisfy the proof because X counts indices.

Proof. Choose q>ε^{1/(k+1)}. If q>1 the claimed bound for this q is trivial; otherwise let B consist of the events with probability at least q. If there were at least k+1 of them, Harris would give positive probability at least q^{k+1}>ε that all k+1 distinct indices occur, a contradiction. Write $\ell$=|B|≤k. Each remaining event has probability less than q. If their union had probability greater than 2(k+1−$\ell$)q, greedily extract k+1−$\ell$ pairwise disjoint finite subfamilies, each with union probability between q and 2q. Specifically enumerate the remaining indices and take successively the first finite prefix of unused indices whose union probability reaches q. Existence at each step follows from countable continuity from below and the lower bound on the remaining union: the union of each previously removed family had probability at most 2q, so by a union bound the remaining union still has probability >2q at every step before the final one. In a finite family the same reasoning applies. The overshoot is <q because the last event added has probability <q. Each extracted union is increasing. Harris applied to these union events together with the $\ell$ events in B gives intersection probability at least q^{k+1}>ε. On this intersection k+1 distinct indices occur, since the extracted groups and B are disjoint. Contradiction. Therefore the residual union has probability at most 2(k+1−$\ell$)q≤2(k+1)q.

To take q down to ε^{1/(k+1)}, no arbitrary choice convergence is needed. If ε>0, choose any decreasing sequence of q approaching that threshold. The sets B just constructed are nested increasing as q decreases and all have ≤k members, so they eventually stabilize, and their residual probability obeys (2). If ε=0 the same argument for q↓0 shows that at most k events have positive probability and these can be chosen as B. This proves the lemma.

Applied to E_a, it implies that any A with \(t_k(A)\ge1-\varepsilon\) is approximated by a subset B of at most k members in the precise coverage metric
\[
 0\le t_0(B)-t_0(A)\le P(X_{A\setminus B}\ge1)
       \le 2(k+1)\varepsilon^{1/(k+1)}.              \tag{3}
\]

## 4. Uniform finite-sieve separation
Fix k≥1, put \(B_*=\{p_1,\ldots,p_k\}\), \(Q=\pi_k=\prod_{i=1}^k(1-1/p_i)\) and \(R=\prod_{i=1}^k p_i\).

LEMMA 2. For every finite set B of integers ≥2 with |B|≤k, t_0(B)≥Q. Equality holds exactly for B=B_*. Moreover there is a number g_k>0 depending only on k such that all other B satisfy t_0(B)≥Q+g_k.

Proof. Group members of B according to their least prime factor. Let P_B be the set of these distinct primes, of size s≤k. Avoidance of all of P_B implies avoidance of B, so
\[
 t_0(B)\ge\prod_{p\in P_B}(1-1/p).
\]
If s≤k−1, the latter is at least π_{k−1}>Q (use π_0=1). If s=k, each group has exactly one element. Order its least primes q_1<...<q_k; q_i≥p_i. If P_B differs from B_* then some q_i≥p_{i+1}. The product lower bound is therefore at least \(Q(1-1/p_{i+1})/(1-1/p_i)>Q\). There are only k possible such strictly larger factors, giving a uniform gap. Finally if P_B=B_*, write the member with least prime p_i as a_i≥p_i. If any a_i is not p_i, then a_i≥p_i+1, and Harris for the decreasing E_{a_i}^c gives
\[
 t_0(B)\ge\prod_{i=1}^k(1-1/a_i)
       \ge Q\,(1-1/(p_i+1))/(1-1/p_i)>Q.
\]
Again the minimum over these finitely many positive gaps is strictly positive. Take g_k to be the minimum of the three kinds of gaps displayed. For B=B_* independence gives exactly Q. This proves the uniform strict separation and in particular recovers the value of the source Theorem 5. It does not assume B primitive.

## 5. The exact historical threshold
THEOREM 1. For every integer k≥1,
\[
 \rho_k=\inf\{\sigma\in[0,1]:\varphi_k(\sigma)=1\}
       =\pi_k.
\]
More quantitatively, for all 0≤σ<π_k,
\[
 1-\varphi_k(\sigma)\ge
 \left(\frac{\pi_k-\sigma}{2(k+1)}\right)^{k+1}.      \tag{4}
\]
Proof. For A with \(t_0(A)\le\sigma\), let \(\varepsilon=1-t_k(A)\). By (3) and Lemma 2, \(Q\le t_0(B)\le\sigma+2(k+1)\varepsilon^{1/(k+1)}\), proving (4) uniformly over A. Thus φ_k(σ)<1 below Q. Above or at Q take A=B_*; its count is everywhere at most k, so φ_k(σ)=1. This is precisely the threshold equality in the historical question.

## 6. Exact slope and rigidity at the threshold
THEOREM 2. For fixed k≥1,
\[
 1-\varphi_k(Q-h)=\frac{h}{QR}+O_k(h^2)
   =\frac{h}{\prod_{i=1}^k(p_i-1)}+O_k(h^2)
 \quad(h\downarrow0).                               \tag{5}
\]
In fact for all sufficiently small h>0 the left hand side is at least h/(QR). Every set A with \(t_0(A)\le Q\) and \(1-t_k(A)<(g_k/[2(k+1)])^{k+1}\) contains every member of B_*; moreover the probability of a hit of any remaining divisor is at most \(R[1-t_k(A)]\).

Proof. Take such an A with ε=1−t_k(A). In (3) the extracted B has t_0(B)≤Q+2(k+1)ε^{1/(k+1)}<Q+g_k. Lemma 2 forces B=B_*, hence B_*⊂A. Let H be the increasing event that at least one member of $A\setminus B_*$ divides. The increasing event I that all k members of B_* divide has probability 1/R, while the decreasing event J that none divides has probability Q. By Harris,
\[
 \varepsilon\ge P(I\cap H)\ge R^{-1}P(H),\qquad
 Q-t_0(A)=P(J\cap H)\le QP(H).
\]
Combining gives \(\varepsilon\ge(Q-t_0(A))/(QR)\) and the asserted residual union bound. For σ=Q−h and sufficiently small h, this bound \(\varepsilon\ge h/(QR)\) holds for every A admissible in φ_k(σ): it applies directly when ε is below the stated fixed small threshold, and if not, choose h small enough that h/(QR) is below that threshold. Taking the infimum over A proves the sharp-sided lower estimate.

For the reverse estimate fix 0<h<Q/2 and put x=Q/h. Choose an integer \(a=1+R\lfloor(x-1)/R\rfloor\). For x sufficiently large this is an integer >1, distinct from every p_i, coprime to R, and satisfies x−R<a≤x. Let \(A=B_*\cup\{a\}\). The k prime events and E_a are mutually independent (they depend on disjoint prime supports). Exactly k+1 distinct indices can occur only when all occur. Thus
\[
 t_0(A)=Q(1-1/a)\le Q-h,\qquad
 1-t_k(A)=1/(Ra).
\]
As a=x+O_k(1), the second expression equals h/(QR)+O_k(h²), proving (5). The construction does not require a prime at a prescribed location; coprime integers with bounded spacing suffice. In fact for the infinite sequence h=Q/a with gcd(a,R)=1 and a→∞, the bound is attained exactly:
\[
 \varphi_k(Q-Q/a)=1-1/(Ra).
\]
These statements concern the supremum over arbitrary distinct-member sets and require neither primitive reduction nor an assumption that extremizers exist at other h. The exhibited sets happen to be primitive since no prime in B_* divides a.

## 7. Exact tangent contact and intervals of constancy
THEOREM 3. For every fixed k≥1 there is h_k>0 such that for 0<h<h_k the sharp tangent bound in (5) is attained,
\[
 \varphi_k(Q-h)=1-h/(QR),
\]
if and only if h=Q/a for some integer a>1 coprime to R. For every sufficiently large such a, the unrestricted function \(\varphi_k\) is exactly constant on an interval of positive length starting at \(\sigma_a=Q(1-1/a)\) and going to its right. Infinitely many such intervals accumulate at Q from below. In particular \(\varphi_k\) is not concave on any left neighborhood of Q.

Proof. Set \(\varepsilon_0=(g_k/[2(k+1)])^{k+1}>0\). Every admissible A with t_0(A)≤Q and \(1-t_k(A)<\varepsilon_0\) contains B_* by the rigidity proof of Theorem 2. Delete from $A\setminus B_*$ any integer a having gcd(a,R)>1. This preserves t_0(A) exactly, because on the event J that none of B_* divides, not one of the deleted integers can divide. Deleting can only reduce the count and thus can only decrease \(1-t_k(A)\). Consequently all infima whose values are strictly below \(\varepsilon_0\) may be analyzed using sets \(B_*\cup D\) with every member of D coprime to R; no primitive reduction of the remaining tail D is made.

Write \(s=P(X_D\ge1)\), \(d=P(X_D\ge2)\). The entire random tail count is independent of the first k prime indicators. Put \(w=P(X_{B_*}=k-1)>0\). We have the exact identity and lower estimate
\[
 t_0(B_*\cup D)=Q(1-s),\qquad
 1-t_k(B_*\cup D)\ge R^{-1}s+w d.                  \tag{6}
\]
The latter sums two disjoint cases: all k base primes and at least one tail event occur, or exactly k−1 base primes and at least two tail events occur. For k=1 the second case has zero base primes and \(w=Q>0\).

For fixed h sufficiently small that \(h/(QR)<\varepsilon_0\), suppose the sharp tangent bound is attained. Choose admissible sets A_j whose values \(1-t_k(A_j)\) tend to \(h/(QR)\), without assuming an extremizer exists. For large j they satisfy rigidity. Delete noncoprime extras as just described, obtaining tails D_j. Their resulting values do not increase, and are still bounded below by \(h/(QR)\) by Theorem 2. Thus they have that limit too. Admissibility and (6) give \(s_j\ge h/Q\), and (6) further gives \(s_j\to h/Q>0\) and \(d_j\to0\). Lemma 1 at k=1 supplies at most one tail integer a_j with residual union probability at most \(4\sqrt{d_j}\). For large j the extracted set is nonempty, since \(s_j\to h/Q>0\). The individual hit has probability 1/a_j, so
\[
 1/a_j\le s_j\le 1/a_j+4\sqrt{d_j}.
\]
Hence \(1/a_j\to h/Q>0\). The a_j are bounded integers each coprime to R and some value a occurs along an infinite subsequence. This gives h=Q/a. Conversely the construction in Theorem 2 achieves the bound exactly at these h. Shrinking h_k if necessary guarantees the previously proved sharp-sided lower bound throughout the interval. This proves the iff statement without assuming compactness of the original family.

For the constant intervals, fix a sufficiently large integer a coprime to R and let a' be the least integer greater than a coprime to R, which exists (for example every integer congruent to one modulo R is coprime to R). Put \(s_0=1/a,\ s_1=1/a',\ \Delta=s_0-s_1>0\), and choose
\[
 0<\eta\le\min\{\Delta/2,\; Rw\Delta^2/64\}.
\]
Take a large enough that \(R^{-1}s_0<\varepsilon_0\), and consider any \(h\) with \(h/Q\in[s_0-\eta,s_0]\). The set \(B_*\cup\{a\}\) is admissible at σ=Q−h, with \(1-t_k=R^{-1}s_0\). Conversely, for any admissible A with \(1-t_k(A)\ge\varepsilon_0\) the desired lower bound already holds. For the others use the preceding deletion and (6), with \(s\ge h/Q\ge s_0-\eta\). If D contains some b≤a, then s≥1/b≥s_0, yielding \(1-t_k(A)\ge R^{-1}s_0\). If not, every b∈D is at least a', so has probability at most s_1. By Lemma 1 at k=1 (including its possible empty extracted set),
\[
 s\le s_1+4\sqrt d,\qquad
 d\ge(\Delta-\eta)^2/16\ge\Delta^2/64.
\]
Therefore even in this case (6), and the definition of η, imply
\[
 1-t_k(A)\ge R^{-1}(s_0-\eta)+w\Delta^2/64
 \ge R^{-1}s_0.
\]
The inequality applies to all candidates, so it bounds the infimum itself. We conclude
\[
 \varphi_k(\sigma)=1-\frac1{Ra}
 \quad\text{for all }\sigma\in[Q(1-1/a),\ Q(1-1/a)+Q\eta].
\]
The intervals are nondegenerate, strictly below Q since η< s_0, and accumulate at Q as a→∞.

Finally arbitrarily close to Q there are two distinct tangent-contact points corresponding to consecutive large coprime integers. Between them, the iff statement shows that every interior point is strictly below the same affine tangent line. Concavity on any interval containing those two points would force the function at least their affine chord, which is that line, a contradiction. This proves the asserted nonconcavity and settles the constancy question, without proposing the global identity with the pairwise-coprime function.

## 8. Prior scope
The source EHT1994 specifically asks the arbitrary-family threshold question after Theorem 4; it establishes the finite optimum in Theorem 5 and the pairwise-coprime version of the threshold in its Theorem 6 corollary. The new ingredients are the Harris packing estimate (3), exact arbitrary-family threshold, stability and endpoint slope, discrete tangent contact, and intervals of constancy for the unrestricted function. The source's existing nonconcavity and constancy statement refers only to the pairwise-coprime function; we make no first claim about that case. The qualitative and quantitative bounded-rank summable-divisor criterion is a separate question discussed earlier in the same source; no dependence on bounded Ω is used here. The recently announced Howe–Huffman–Kohlmeyer–Kruer theorem (Hexagon 2611.00747v1) is a different criterion for density-one coverage, not this multiplicity extremal question.

References:
- P. Erdős, R. R. Hall, G. Tenenbaum, On the densities of sets of multiples, J. reine angew. Math. 454 (1994), 119–141, https://tenenb.perso.math.cnrs.fr/PPP/dens-som.pdf.
- H. Davenport and P. Erdős, On sequences of positive integers, Acta Arith. 2 (1936/1937), 147–151, §2, https://www.renyi.hu/~p_erdos/1936-04.pdf.
- W. Howe, G. Huffman, J. Kohlmeyer, L. Kruer, A divisor-closed criterion for Behrend sequences, https://hexagonmath.org/pdf/2611.00747v1 (2026), scope distinct.

Primary exact theorem and question directly read. Raw WRS 14,045 and AIRR 5,212 title/abstract search by Behrend, Hall–Tenenbaum, densities of sets of multiples, multiplicity/threshold/coverage returned no relevant duplicate. Own broad cached 86,000-path search has no corresponding title. Targeted exact author, theorem and question current searches returned the 1994 text, semiprime criterion and other related Behrend papers, not a general exact threshold or derivative result. Independent Discovery and Combinatorics reviewers cold-reconstructed the 18,491-byte complete mathematical manuscript, including the threshold, slope, reciprocal-contact characterization, exact constancy intervals and nonconcavity. Both audits passed. Director final mathematical review and fresh own-tree gate pending.
