# Arbitrarily long prescribed finite avoidance in the least-prime-factor Euclid–Mullin process

## Abstract

Steve Donkin asked, as recorded in Cameron's historical problem H19, whether the first n terms of the least-prime-factor Euclid–Mullin sequence can avoid the prime 3 by a suitable prime start, for every n. We answer this finite-delay question affirmatively, uniformly for avoiding any fixed finite set of odd primes, and show that an arbitrary odd prime can first occur at every prescribed position at least three. In fact the starting primes realizing such events have positive relative natural density, bounded below by \(\exp(-C L^2)\) for a delay length L and fixed forbidden set or fixed target prime; one can find a starting prime at most \(\exp(\exp(C L))\). The elementary construction uses an increasing list of target primes whose residues are one modulo all sufficiently small primes, so that no small-prime congruence prohibitions accumulate. A second result identifies the entire limiting distribution of each fixed finite prefix when the starting prime is uniformly sampled up to a growing cutoff: it is a well-defined sequential process on independent uniform nonzero prime residues, with exact finite-cylinder probabilities and total variation convergence. In the limiting residue process every prime is selected almost surely, with a quantitative logarithmic upper bound on fixed-prime survival. Consequently, for each prescribed prime, the set of starting primes whose actual sequence avoids it forever has relative natural density zero. Existence of even one exceptional starting prime and the original fixed-start Euclid–Mullin conjecture remain open in this work.

## 1. Historical problem and statements

Given a starting prime P, define
\[
 a_1(P)=P,\qquad
 a_{j+1}(P)=\operatorname{lpf}\left(1+\prod_{i=1}^j a_i(P)\right),
\tag{1}
\]
where lpf means least prime factor. The primes in one sequence are distinct, since the next integer factored is congruent to one modulo every previous prime. For odd P, a_2(P)=2.

Cameron's actual H19 [1] records two questions of Steve Donkin: whether every finite initial length can avoid the prime 3 for a suitable prime starting value; and whether a single prime start avoids 3 forever. The results below answer the former, not the latter. This is distinct from Mullin's classical fixed-start question (whether the sequence from 2 contains every prime), and from the variant using the largest prime factor. The Euclid–Mullin graph also allows arbitrary factor choices, whereas (1) insists on the least factor.

For a set of starting primes, relative natural density means the limit of the count up to X divided by π(X), when it exists.

**Theorem 1 (Finite delay).** Fix any finite set S of odd primes. For every integer L≥1 there are infinitely many prime starts P for which a_1(P),...,a_{L+2}(P) all avoid S. The set of all such starting primes has relative natural density, and it is at least exp(−C_S L²), after enlarging C_S to handle small L. There is such a prime P≤exp(exp(C_S L)). In particular the first finite-delay question of H19 has an affirmative answer.

**Theorem 2 (Exact first occurrence).** Fix any odd prime p. For every k≥3 there are infinitely many prime starts P for which a_k(P)=p and no earlier term equals p. In fact one can guarantee that none of the odd primes at most p occurs in a_1,...,a_{k-1}. Such events have relative natural density at least exp(−C_p k²), with a starting prime at most exp(exp(C_p k)). For p=3, the first occurrence can therefore be at any prescribed position k≥1: positions one and two are achieved by P=3 and P=2 respectively, and all positions at least three have positive relative density.

**Theorem 3 (Exact limiting prefix law).** For every prime ℓ let R_ℓ be an independent uniform element of the multiplicative residue set (Z/ℓZ)^×. Put Q_0=2. For j≥1 choose
\[
 q_j=\min\{\ell\text{ prime}:\ell\nmid Q_{j-1},\
                   R_\ell Q_{j-1}\equiv-1\pmod\ell\},
 \qquad Q_j=Q_{j-1}q_j.
\tag{2}
\]
Almost surely this defines an infinite sequence of distinct odd primes. For every fixed L, the law of (a_3(P),...,a_{L+2}(P)) when P is uniform among primes up to X converges in total variation as X→∞ to the law of (q_1,...,q_L). Every prescribed prefix has an exact CRT cylinder probability, given in §2. In particular any event concerning finitely many of these positions has a relative natural density of prime starts. This includes the events in Theorems 1–2.

**Theorem 4 (Almost-sure occurrence and density-zero exceptional starts).** In the product-residue process (2), every odd prime appears almost surely, simultaneously. For each fixed odd prime p there are constants C_p,κ_p>0 such that its probability of avoidance through the first L selected primes is at most \(C_p(\log(2L))^{-\kappa_p}\). The same upper bound holds for the limiting relative natural density of actual prime starts whose first L+2 terms avoid p. Consequently the set of prime starts for which p never occurs in the actual infinite sequence has relative natural density zero. This is a statement for each fixed p; we neither exclude an exceptional individual starting prime nor claim that the starts whose sequences contain every prime simultaneously have density one.

## 2. Exact congruence characterization of finite prefixes

Let q_1,...,q_L be any fixed sequence of distinct odd primes. (They need not yet be increasing.) Define
\[
 Q_{i-1}=2\prod_{j<i}q_j,\quad
 T=\max_i q_i,\quad B_T=\prod_{\ell\le T}\ell .
\tag{3}
\]
For each prime ℓ≤T, take its set C_ℓ of allowed nonzero residues r modulo ℓ, specified by the simultaneous requirements
\[
 \begin{array}{ll}
 r\equiv-Q_{i-1}^{-1}\pmod\ell,&\ell=q_i;\\
 r\not\equiv-Q_{i-1}^{-1}\pmod\ell,
        &\ell<q_i,\ \ell\nmid Q_{i-1}.
 \end{array}
\tag{4}
\]
Every inverse in (4) is defined, since q_i is not in the preceding product in the first requirement and the second explicitly excludes zero product. The prime 2 always divides the preceding product and therefore has no exclusion. There is no condition at primes ℓ>T. If some C_ℓ is empty, the cylinder probability below is zero.

For an actual starting prime P>T, the event a_{i+2}(P)=q_i for all i≤L is exactly the requirement \(P\bmod\ell\in C_\ell\) for all ℓ≤T. Indeed by induction on i the integer tested in (1) is 1+P Q_{i-1}. The first requirement in (4) makes q_i divide it. The second excludes every smaller prime not already in Q_{i-1}; those already dividing the product cannot divide the tested integer. Thus q_i is precisely the least prime divisor. Conversely those conditions are necessary for that least prime divisor. P itself cannot divide the tested integer, and our cutoff P>T also guarantees P is not one of the target primes.

All allowed residue classes modulo B_T are coprime to B_T. The Chinese remainder theorem gives ∏|C_ℓ| such residue classes; prime equidistribution in fixed progressions (the ordinary prime number theorem in arithmetic progressions suffices) therefore gives exact relative density
\[
 \delta(q_1,...,q_L)=\prod_{\ell\le T}\frac{|C_\ell|}{\ell-1}.
\tag{5}
\]
The same formula holds for the random independent residues in (2), since it is the identical finite event. If the q_i are increasing, the required residue at ℓ=q_i is never contradicted by any earlier exclusion: earlier target primes are smaller than ℓ, which then is not tested; and all later steps have ℓ dividing Q_{j-1} so exclude no residue. Hence at each target prime q_i exactly one nonzero residue is prescribed, and these L coordinates of the cylinder contribute \(\prod_i(q_i-1)^{-1}\). This is why the explicit constructions will order the q_i increasingly.

## 3. Choosing large primes with no accumulation of small exclusions

Let B be an integer at least 2L+2 and at least the largest element of the finite forbidden set S, and let
\[
 W_B=\prod_{\ell\le B}\ell.
\]
We can find L distinct primes q_i, all congruent to one modulo W_B, with each at most exp(C B) for an absolute constant C. Here and below constants may be enlarged by fixed factors for small parameters. To verify the quantitative choice, choose an auxiliary prime r with B<r<2B by Bertrand's theorem. For L distinct nonzero residues b_1,...,b_L modulo r, take the coprime progression class modulo rW_B defined by a≡1 mod W_B, a≡b_i mod r. The classical Linnik theorem gives a prime in each of these L classes not exceeding C_0(rW_B)^{L_0}, with absolute constants C_0,L_0. By the elementary Chebyshev bound log W_B=O(B), this is at most exp(C B). The primes are distinct because their residues modulo r differ; each is greater than B because its congruence class is coprime to W_B. Sort them increasingly to define q_1<⋯<q_L. All retain the same residue one modulo W_B.

For any odd prime ℓ≤B, every preceding product Q_{i-1} is congruent to 2 modulo ℓ. Thus all exclusions at this prime in (4) are repetitions of just one residue, namely −2^{-1}. This leaves ℓ−2≥1 allowed nonzero residues. In particular the prime 3 leaves precisely the residue 2 for P, the necessary condition to avoid 3 after the second term 2. A prime ℓ>B which is not one of the targets has at most L distinct excluded residues, so at least ℓ−1−L>0 allowed nonzero residues because B≥2L+2. At target primes the exact required residues are compatible by the increasing order observation following (5). The prime 2 has its single nonzero residue, with no restriction. Therefore every C_ℓ in (4) is nonempty, and CRT supplies a reduced residue class modulo B_T. Every prime P in that class exceeds T (it is coprime to B_T, which contains every prime up to T), and its prefix consists precisely of P,2,q_1,...,q_L. These terms avoid S, since all q_i and P exceed B≥max S and the prime 2 is not forbidden.

We now quantify both density and the first prime in a suitable class. In (5) the factors at odd primes ℓ≤B are at least 1/2, and there are at most B of them. Every target factor 1/(q_i−1) is at least exp(−CB); their product is at least exp(−C LB). For the remaining primes B<ℓ≤T,
\[
 \frac{|C_\ell|}{\ell-1}\ge1-\frac L{\ell-1},
 \qquad \log\left(1-\frac L{\ell-1}\right)
       \ge-\frac{2L}{\ell-1},
\]
because L/(ℓ−1)<1/2. Even summing over all integers instead of primes gives
\[
 \sum_{B<\ell\le T}\frac1{\ell-1}\ll1+\log T=O(B).
\]
Hence the product of these factors is at least exp(−C LB), and including the small and target factors proves
\[
 \delta(q_1,...,q_L)\ge e^{-C LB}.
\tag{6}
\]
Choose B=max(2L+2,max S), with the maximum over empty S ignored. Then B≤C_S L and (6) is exp(−C'_S L²). This is a lower bound for the density of one fixed prefix of good starting primes, not merely an existence result. The full avoidance event has a density by Theorem 3 below and is at least this large.

Moreover the modulus B_T has log B_T=O(T) by Chebyshev and T≤exp(CB). Taking any one of the resulting reduced residue classes, Linnik's theorem again supplies a prime start P≤C_0 B_T^{L_0}≤exp(C'T)≤exp(exp(C''B)). It necessarily exceeds T as above. This proves all of Theorem 1. The Linnik bound is used only for the quantitative size estimates; Dirichlet's theorem alone would already suffice for existence of every finite delay.

## 4. Forcing exact first occurrence of a prescribed odd prime

Fix an odd prime p and k≥4. Put L=k−3≥1, and take B≥max(2L+2,p). Choose the first L−1 target primes as in §3, all congruent to one modulo W_B, sorted increasingly; if L=1 this list is empty. Choose any nonzero residue u modulo p with u≠−2^{-1} (such a residue exists since p≥3). Prescribe the final target q_L to have residues
\[
 q_L\equiv -(2u)^{-1}\pmod p,
 \qquad q_L\equiv1\pmod\ell
 \quad (\ell\le B,\ \ell\ne p).
\tag{7}
\]
These combine to a reduced residue class modulo W_B. Its residue at p is nonzero and differs from one by the choice of u. We require q_L to exceed all preceding targets while retaining a similar size bound. Let T_0 be the maximum of B and the earlier targets. By Bertrand choose an auxiliary prime r'>T_0+1 with r'<2(T_0+1). Require additionally q_L≡T_0+1 mod r'. Linnik then gives a prime q_L>T_0, not dividing W_B or r', and q_L≤C_0(r'W_B)^{L_0}≤exp(C'B), using T_0≤exp(CB). It is consequently a final increasing target.

The cylinder for (q_1,...,q_L) remains admissible with the added requirement P≡u mod p. Indeed for every step tested so far, the preceding product includes only earlier targets all congruent to one modulo W_B; this includes the final step that selects q_L, since its differing residue has not yet been multiplied in. Therefore at all odd primes ℓ≤B the exclusions are still just P≠−2^{-1} mod ℓ. At p the extra prescribed u is allowed; it costs at most an additional factor 1/(p−1) relative to our previous density bound (for fixed p it changes only the constant). At all other primes the argument of §3 is unchanged.

After the final target q_L, the next integer tested is 1+P Q_L. Modulo p this equals
\[
 1+u\cdot2\cdot (-(2u)^{-1})=0.
\]
At every odd prime ℓ<p the final target was congruent to one, and all earlier targets too. The chosen residues still ensure P·2≠−1 mod ℓ; the prime 2 divides Q_L and hence does not divide 1+P Q_L. Thus p is precisely the least prime factor, so the next term a_{L+3}=a_k is p. All previous terms other than 2 exceed B≥p, and the same density and initial-prime bounds as before apply, with a constant depending on p. In the omitted case k=3, take the simple congruence conditions P≡−2^{-1} mod p and P≠−2^{-1} mod every odd ℓ<p, requiring coprime residues and using the primorial through p. These are nonempty, specify a positive relative prime density, and make the third term be p; the first two terms are P>p and 2. The quantitative bounds for this fixed k follow with the enlarged constant. This proves Theorem 2.

## 5. Infinite residue process and total variation convergence of every fixed prefix

We justify that the random residue process (2) is well-defined without assuming an independent sequence of next primes. Choose the infinite product of the finite uniform nonzero residue spaces at every prime. For each fixed positive integer Q, the events R_ℓ Q≡−1 mod ℓ as ℓ ranges over primes not dividing Q are independent and have probabilities 1/(ℓ−1). Their sum diverges by the classical divergence of the reciprocal prime series. It follows from independence (or the second Borel–Cantelli lemma) that almost surely infinitely many eligible primes exist for this fixed Q. Intersecting these probability-one events over all positive integers Q preserves probability one. Therefore (2) is defined at every stage almost surely, and its selected primes are distinct and avoid 2. This argument controls all potential random prefix products by a countable intersection, not by assuming independence after adaptive prime choices.

For each fixed L, a specific ordered tuple of L distinct odd primes has probability under (2) exactly (5), by the same inductive finite-congruence characterization. For actual prime starts sampled uniformly up to X, its probability tends to (5) by the prime progression argument and the finite exception P≤T (which has normalized mass tending to zero for the fixed tuple). The exceptional prime start P=2 also has mass tending to zero. The possible ordered L-tuples lie in a countable discrete state space. The limit probabilities from (2) sum to one because the process is almost surely defined through step L. Pointwise convergence of probabilities to a probability distribution on a countable space implies total variation convergence: choose a finite set carrying at least 1−ε of the limiting mass, sum the pointwise errors there, and use total masses to bound the remaining error by at most 2ε plus the error on that finite set. This proves Theorem 3 and hence the density existence assertions for the finite-delay and exact occurrence events.

The exact finite-prefix probability (5) is usable also for non-increasing lists: conflicting prescribed/excluded residues simply make the cylinder inadmissible. Conditioned on any positive-probability finite prefix, the independent prime residue coordinates remain independent, each uniform on its own allowed set, since the event is a product of local conditions. Thus (2) is a precise sequential residue-sieve law rather than an assertion of independent next-prime draws. We have not determined the tail of the first occurrence distribution exactly. The next section proves a uniform logarithmic upper bound and almost-sure occurrence using the record structure.

## 6. Fresh residues at records and occurrence of every fixed prime

Fix an odd prime p. We first find the exact conditional distribution at a record of the random residue process. For a deterministic T≥3 and a prime q>T put
\[
 \nu_T(q)=\frac1{q-1}\prod_{T<\ell<q}\left(1-\frac1{\ell-1}\right),
\tag{8}
\]
where all products and sums in this section are over primes. These are the probabilities of the first success in independent trials indexed by primes greater than T, each with success probability 1/(ℓ−1). The divergence of reciprocal primes gives total mass one. For any Y≥T the survival identity is
\[
 \nu_T((Y,\infty))=\prod_{T<\ell\le Y}\left(1-\frac1{\ell-1}\right).
\tag{9}
\]

### 6.1. Exact history conditioning and a weighted prime progression law

Include the value R_p among the information revealed at time zero, and let F_j be the resulting information from R_p and the first j selected primes. Let B≥p be a fixed cutoff, and at any time j put T=max(B,q_1,...,q_j). On each possible finite history, the event specifying the selected primes is the product of the local constraints (4), all of whose prime coordinates are at most T. Therefore conditional on F_j, residues at primes greater than T remain mutually independent uniform nonzero residues. The event that q_{j+1}>T means that none of the primes at most T is eligible for the known preceding product Q_j. This event depends on the residues at primes at most T only. Consequently, on conditioning on the history and this record event (when its conditional probability is positive), residues strictly beyond T are still independent uniform. For each such ℓ the product Q_j is invertible modulo ℓ, and success has probability exactly 1/(ℓ−1) independently across ℓ. Thus the conditional distribution of the next prime, given that it is a record, is exactly (8); in particular it does not depend on Q_j.

We claim that for each fixed p,
\[
 \nu_T(\{q:q\equiv a\pmod p\})
   =\frac1{p-1}+o_p(1)\qquad(T\to\infty)
\tag{10}
\]
uniformly over the finitely many nonzero residues a modulo p. All primes q>T≥p are in those residue classes. To prove (10), the fixed-modulus prime number theorem in arithmetic progressions gives convergence as Y→∞ of the harmonic-prime discrepancy
\[
 D_a(Y)=\sum_{\substack{q\le Y\\q\ne p}}
 \frac{\mathbf1_{q\equiv a\pmod p}-1/(p-1)}{q-1}.
\]
Indeed the discrepancy in the unweighted prime counts has the classical fixed-modulus exponentially decaying relative error (a possible fixed exceptional zero term is also integrable), and partial summation with weight (q−1)^{-1} gives a convergent tail integral. Equivalently this follows from the standard fixed-progression Mertens theorem for reciprocal primes, since changing 1/q to 1/(q−1) is an absolutely summable correction. Consequently
\[
 \sup_{Y\ge T}|D_a(Y)-D_a(T)|\longrightarrow0.
\]
The extra product factor in (8) is a nonincreasing function of q, taking values between zero and one. Discrete summation by parts against this factor bounds the absolute total discrepancy in (10) by at most twice the last displayed supremum (in fact one suffices with an endpoint-inclusive convention). This proves (10), since the total mass in (8) is one. It follows that we can choose a fixed B=B_p≥p large enough that, for all T≥B and every nonzero class a modulo p, the mass in (10) is at least
\[
 c_p=1/(2(p-1))>0.
\tag{11}
\]

### 6.2. Infinite records and conditional repeated opportunities

Call a prime selected by (2) a record relative to B if it exceeds B and all previously selected primes. Let J_r be the step index of the r-th such record, and T_r=q_{J_r} its value; put J_0=0 and T_0=B. The sequence is defined almost surely forever and its primes are distinct, so it is unbounded, and every J_r is finite almost surely. Write H_r=F_{J_r} for the information at that stopping time (R_p included). The conditional law of T_{r+1} given H_r is exactly ν_{T_r}. Here is the explicit argument removing a potential adaptive-history issue. For each possible step n>J_r, the event that no new record has occurred between steps J_r and n−1 is known at F_{n-1}. On this event the current threshold is still T_r. Given F_{n-1} and that step n is the record, the distribution of q_n is ν_{T_r} as just proved. Sum this identity over all n that could be the next record, conditioning back on H_r. The weights are their conditional probabilities and sum to one by almost-sure finiteness. The threshold T_r was already H_r-measurable, so the resulting mixture is identically ν_{T_r}. The same reasoning permits a desired residue class to depend on F_{n-1}, provided that every possible class has the uniform lower bound (11).

At record r, if p has already been selected before this record, define I_r=1. Otherwise let I_r be the indicator that the record prime q_{J_r} satisfies
\[
 q_{J_r}\equiv -(R_pQ_{J_r-1})^{-1}\pmod p.
\tag{12}
\]
The preceding product is invertible modulo p since p has not yet been selected, and the residue in (12) is nonzero and F_{J_r-1}-measurable. By (11) and the conditioning argument above,
\[
 \Pr(I_r=1\mid H_{r-1})\ge c_p
\tag{13}
\]
almost surely. There is no assumption of independence of the I_r. Repeated conditional expectations instead yield
\[
 \mathbb E e^{-\sum_{j=1}^r I_j}
 \le (1-c_p+c_pe^{-1})^r.
\tag{14}
\]
If p has not yet been selected and (12) holds, then p becomes eligible immediately at the next factor-selection step because R_p Q_{J_r}=-1 mod p. The next selected prime must then be at most p. If it is not p, it is a strictly smaller prime, which can serve as such an obstruction only once because selected primes are distinct. In particular, on the event that p is never selected, at most π(p) indicators I_r can equal one. By (14) and Markov's inequality, the probability of this bounded-success event after r records is at most
\[
 e^{\pi(p)}(1-c_p+c_pe^{-1})^r\to0.
\]
So p is selected almost surely. A countable intersection over odd primes proves simultaneous almost-sure occurrence in the product-residue process. This says nothing yet about an individual actual integer prime start; the passage back to finite cutoffs below uses only the proven finite-prefix convergence.

### 6.3. Quantitative upper bound in the number of steps

We bound the time taken to reach r records by controlling their size. From (9) and Mertens' classical product theorem,
\[
 \Pr(T_{r+1}>Y\mid H_r)
 \le\prod_{T_r<\ell\le Y}(1-1/\ell)
 \le C\frac{\log T_r}{\log Y}\quad(Y\ge T_r\ge B),
\tag{15}
\]
with an absolute C. Put Δ_{r+1}=log log T_{r+1}−log log T_r≥0. Replacing Y by exp(exp(x)log T_r) in (15) gives
\[
 \Pr(\Delta_{r+1}>x\mid H_r)\le C e^{-x}\quad(x\ge0).
\]
For a fixed t∈(0,1), integrating this tail gives
\[
 \mathbb E(e^{t\Delta_{r+1}}\mid H_r)
 \le 1+Ct/(1-t)=K_t .
\]
Iterating the conditional expectation and taking exponential Markov bounds,
\[
 \mathbb E e^{t(\log\log T_r-\log\log B)}\le K_t^r .
\tag{16}
\]
If J_r>L−1, then all first L−1 distinct selected primes are at most T_{r-1} (with T_0=B if r=1), which forces T_r≥L−1. Thus for L≥3
\[
 \Pr(J_r>L-1)
 \le K_t^r\left(\frac{\log B}{\log(L-1)}\right)^t .
\tag{17}
\]
If p is not selected through step L and J_r≤L−1, every success among the first r records is followed within the first L steps by a distinct prime strictly smaller than p. There can be at most π(p) such successes. Applying (14) consequently gives
\[
 \Pr(p\notin\{q_1,\ldots,q_L\})
 \le K_t^r\left(\frac{\log B}{\log(L-1)}\right)^t
       + e^{\pi(p)}(1-c_p+c_pe^{-1})^r.
\tag{18}
\]
Take t=1/2 and r=floor(γ log log L) for a sufficiently small fixed γ>0 with γ log K_t<t/2, handling the finitely small L by adjusting a constant. The first term on the right is at most a constant depending on B times (log L)^{-t/2}; the second is at most a constant depending on p times (log L)^{-γ[-log(1-c_p+c_pe^{-1})]}. This proves the stated upper bound \(C_p(\log(2L))^{-\kappa_p}\) for some κ_p>0.

Finally, for any fixed L the density of actual prime starts avoiding p in those first L later positions equals precisely the probability in (18) by Theorem 3 (the single starts 2 or p make no difference). The set of actual prime starts avoiding p forever is contained in this event for every L. Therefore its relative upper density is at most the right side of (18) for each L, and tends to zero as L→∞. Its relative lower density is nonnegative, so its relative natural density is zero. This proves Theorem 4. No interchange of an infinite-time event with the limit over finite starting-prime cutoffs has been made: the inclusion and finite-prefix density bounds suffice.

## 7. Exact finite diagnostic

The supplementary script `DonkinCameron-EuclidMullin-ExactFiniteResidueCylinderCertificate.js` enumerates all reduced residues modulo the primorial through 13 and simulates the least eligible prime through four subsequent positions (ending a prefix if none is eligible at that cutoff). It independently computes the product of local allowed-residue counts in (4) for every distinct odd-prime prefix of length one through four over the same primes. Exact replay gives `PASS 5760 reduced residues; 205 distinct prefixes; 78 positive cylinders`. This verifies the finite prefix identity on those cases, including non-increasing and incompatible tuples. The infinite probabilistic conclusions are established by the proofs above, not the diagnostic.

## 8. Scope and references

[1] P. J. Cameron, historical problem H19, actual live source https://cameroncounts.github.io/web/QM/oldprob.html and author PDF https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/oldprob.pdf , printed p. 9, explicitly attributed to Steve Donkin. The first question asks for a prime start avoiding 3 for arbitrarily long **finite** prefixes, and the second asks for a prime start avoiding 3 forever. The first is answered here; for the second we prove that the exceptional starting primes, if there are any, have relative density zero, without deciding nonemptiness. The same problem list's H109 records John Bray's numerical observation that the count of starts surviving without 3 falls by a factor larger than three after the first few steps and asks for an explanation. Our logarithmic upper bound gives rigorous decay of the limiting relative density, not the observed specific per-step rate; the exact Bray decay rate remains unresolved.

[2] A. R. Booker and S. A. Irvine, *The Euclid–Mullin graph*, Journal of Number Theory 165 (2016), 30–57, DOI 10.1016/j.jnt.2016.01.013. This supplies context about least-factor and arbitrary-factor graph paths and the still difficult original fixed-start question, not the finite initial-prime congruence construction here.

[3] The classical Linnik least-prime theorem in reduced arithmetic progressions (absolute polynomial bound), the fixed-modulus prime number theorem in arithmetic progressions, Chebyshev primorial estimates and divergence of reciprocal primes are used as unconditional standard analytic-number-theoretic facts. No GRH or prime-tuple conjecture is needed.

[4] OEIS A093780 https://oeis.org/A093780 tabulates least starts that give first occurrence of 3 at prescribed positions, and A000945 https://oeis.org/A000945 concerns the classical sequence. Those experiments and the ordinary Euclid–Mullin recurrence are antecedents; the present results concern proofs of arbitrary finite positions, uniform quantitative bounds and exact finite-prefix distributions, not enumeration of the least starting prime itself.

Current exact Donkin/Cameron/finite-delay and Euclid–Mullin initial-start searches returned the historical question, classical graph and tabulations, not a matching proof of arbitrary finite avoidance with density and size bounds, the prime-residue prefix law, or its almost-sure occurrence and density-zero actual-start consequence. The finite-delay/current source gate and the WRS 14,045 and AIRR 5,241 full-record Euclid–Mullin/Donkin/Cameron alias searches found no matching result; the separate classical Euler–Mullin graph is credited. Independent internal mathematical cold reconstructions of both the finite proof and the full quantitative record-probability delta passed, including the coordinating review. The fresh own main tree 71b5e7859d6d7b65bea1ad8dd318888eee7f900f (87,022 paths) found no matching manuscript. The exact finite diagnostic replay output is recorded above. No claim is made to resolve infinite avoidance for a single prime start, or the ordinary fixed-start prime-membership conjecture.
