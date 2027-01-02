# Exact periodic density and exception laws for Erdős–Selfridge's all-but-one binomial divisibility problem

Blake Stone — January 2, 2027

## Abstract
For fixed k≥2, consider n≥2k such that all but one of n,n−1,…,n−k+1 divide binom(n,k), the property in Erdős problem #1063. We characterize all admissible congruence classes, including the unique failed offset, with a finite product of explicit local sets. The common period divides lcm(1,…,k)^2. Uniformly in the prescribed failed offset E, the inverse natural density has the logarithmic expansion, to every fixed order,
\[
-\log P_k(E)=\frac{k}{\log k}\left(\sum_{j=0}^{J}\frac{D_j}{(\log k)^j}+O_J((\log k)^{-J-1})\right),\qquad
D_j=\int_1^\infty\frac{-\log\{u\}(\log u)^j}{u^2}\,du.
\]
The same expansion holds for the density with unrestricted exception. In particular D₀=∑_{m≥1}m⁻¹log(1+1/m), about 1.2577. This is an exact periodic-density theorem, not an asymptotic for the actual least qualifying n.

## 1. Context

The original problem [ES] asks for the least n≥2k satisfying the above property; see the current registry [R]. The upper-bound problem has undergone significant 2026 progress by White [W], Cipollini and LEAP [L]. Our companion manuscript [F] improves LEAP's upper bound by a strict exponential factor through multiband folding. None of those bounds is a lower bound on the actual minimum. Here we use the low/high valuation decomposition explicitly credited to White to obtain an exact finite local condition, then a distinct density law. Our method of integrating prime remainder bands is elementary and closely follows the complementary-digit density calculation in [S]. We make no priority claim for CRT or the local Kummer formula.

For k≥2 and E∈{0,…,k−1}, let A_k(E) be the set of n≥2k such that n−i divides binom(n,k) for every i≠E. We will prove that every such n fails at E. Write P_k(E) for the natural density of A_k(E), and P_k for the density of the union over E.

## 2. Exact finite local sets

Fix a prime p≤k, A=floor(log_p k)≥1 and a residue a (mod p^A). Set
\[
s(a)=\sum_{j=1}^A 1_{\{a\bmod p^j<k\bmod p^j\}},\qquad
S(a)=\{i\in\{0,\ldots,k-1\}:p^{s(a)+1}\mid a-i\}
\]
when s(a)<A. In that case S(a) is nonempty because p^{s(a)+1}≤p^A≤k. For each E put
\[
B_p(E)=\max_{i\ne E}\min\{v_p(E-i),A\}.
\]
Here v_p of a nonzero signed integer is the valuation of its absolute value; the maximum is over a nonempty finite set.

**Theorem 1.** For a given n≡a (mod p^A), the local requirements at p for every i≠E hold if and only if exactly one of the following disjoint cases applies:

1. s(a)=A;
2. s(a)<A and S(a)={E};
3. s(a)<A, |S(a)|≥2, E∈S(a), and
\[
n\equiv E\pmod{p^{A+B_p(E)-s(a)}}. \tag{1}
\]

In case 3 the power e=A+B_p(E)-s(a) is between A+1 and 2A. Thus all requirements are determined modulo p^{2A}. An explicit local density is
\[
q_p(E)=p^{-A}\#\{a\pmod{p^A}:s(a)=A\text{ or }[s(a)<A,S(a)=\{E\}]\}
+1_{\{s_E<A,\ |S(E\bmod p^A)|\ge2\}}p^{-A-B_p(E)+s_E},\tag{2}
\]
where s_E=s(E mod p^A). Terms containing S are evaluated only when s<A.

*Proof.* As in [W,F], the exact valuation is
\[
v_p\binom nk=\sum_{j\ge1}1_{\{n\bmod p^j<k\bmod p^j\}}. \tag{3}
\]
It follows by counting multiples at each power in the numerator interval and comparing with floor(k/p^j). For j>A, the level contributes 1 exactly when some row member is divisible by p^j; since p^j>k, there is at most one such member. If such higher levels occur, they all concern the same offset i₀, with h=v_p(n−i₀)>A, and the valuation in (3) is s(a)+h−A. If none occur it is s(a).

For s(a)=A, all low valuations are at most A, and any high member with valuation h is covered by the extra h−A. Suppose s(a)<A. A high member, if present, necessarily belongs to S(a), and necessarily fails its own local test since s(a)+h−A<h. If S(a)={E}, all other truncated valuations are ≤s(a) and no high member can be other than E; all their tests hold. If S(a) contains any i≠E, then without a high member that offset fails. Thus a high member is necessary and must lie at E. This makes n≡E mod p^{A+1}, and all other valuations equal v_p(E−i)≤A. Their maximum is B_p(E)>s(a). They all pass exactly when s(a)+h−A≥B_p(E), equivalently (1). Conversely this congruence guarantees the high member at E and covers all others. When |S(a)|≥2 and E∈S(a) but a≢E mod p^A, (1) cannot hold; this is already enforced by the congruence. In the density calculation only the one low residue a=E mod p^A can contribute case 3. Formula (2) follows. Finally, if a≡E mod p^A, either case 1 or case 2 holds, or case 3 is ensured by n≡E mod p^{2A}; hence q_p(E)≥p^{-2A}. ∎

For p>k, the numerator includes the tested row member and p does not divide k!, so there is no restriction. Let
\[
M_k=\prod_{p\le k}p^{2\lfloor\log_p k\rfloor}=\operatorname{lcm}(1,\ldots,k)^2.\tag{4}
\]
By CRT the exact residue density is
\[
P_k(E)=\prod_{p\le k}q_p(E)>0.\tag{5}
\]
For every n≥2k at least one offset fails, as observed in [ES]. Here is a direct proof in this notation. Take p|k; the first term of s(a) is zero and s(a)<A. If a high member exists it fails, by the calculation above. Otherwise S(a) is nonempty and its members fail. Therefore n in A_k(E) has exactly one failing offset, E, and all these sets are disjoint. Consequently
\[
P_k=\sum_{E=0}^{k-1}P_k(E).\tag{6}
\]
Both formulas are exact for each fixed k. If an interval of T consecutive integers lies above 2k, its count in A_k(E) is P_k(E)T+O(M_k P_k(E)): partition into complete M_k periods and one remainder, whose count is between zero and M_kP_k(E). The same relative bound holds for the total set, and on conditioning on the qualifying event its exception law converges to P_k(E)/P_k as T/M_k→∞, uniformly in the initial integer. These statements do not assert a shorter period.

## 3. Large-prime formula and uniform approximation

For p>√k write k=mp+r with 0≤r<p, m≥1. Then A=1, s(a)=1 if a<r and zero otherwise. When a≥r, exactly m row offsets are in S(a). Formula (2) reduces to
\[
q_p(E)=\frac rp+
\begin{cases}
1/p,&m=1,\ E\bmod p\ge r,\\
1/p^2,&m\ge2,\ E\bmod p\ge r,\\
0,&E\bmod p<r.
\end{cases}\tag{7}
\]
Indeed for m=1 the offset E is unique in its residue whenever E mod p≥r, while for m≥2 one has B_p(E)=1 and the extra congruence is modulo p². The case r=0 is included, and at most one prime p>√k divides k.

Set L=log k. For every fixed B>0 and Y=L^B, the number of primes p>√k with 0≤r<Y is at most O(Y√k): each pair (m,r) has m≤√k and determines at most one p. Their individual log-density costs are bounded by 2log k. When r≥Y, (7) shows
\[
0\le\log q_p(E)-\log(r/p)\le\log(1+1/r)\le1/Y.
\]
The p≤√k cost is at most 2√k log k by q_p(E)≥p^{-2A}. Therefore, uniformly in E,
\[
-\log P_k(E)=\sum_{\substack{\sqrt k<p\le k\\k\bmod p\ne0}}-\log\{k/p\}+O_B(k/L^B+\sqrt k L^{B+1}).\tag{8}
\]
No distribution of k modulo primes was assumed in this comparison.

## 4. Uniform all-order expansion
Define D_j as in the abstract. For u∈(m,m+1), put y=u−m; each band integral is O((1+log m)^j/m²) since ∫₀¹−log y dy=1. Thus D_j converges absolutely and is positive.

**Theorem 2.** For every fixed J≥0,
\[
-\log P_k(E)=\frac{k}{L}\left(\sum_{j=0}^{J}\frac{D_j}{L^j}+O_J(L^{-J-1})\right),\tag{9}
\]
uniformly in E. The same statement holds for −log P_k, and
\[
D_0=\sum_{m=1}^\infty\frac1m\log(1+1/m).\tag{10}
\]

*Proof.* Fix J and a sufficiently large constant B (e.g. B=2J+20). By (8) we can work with the prime sum there. Primes ≤k/L^B cost O(k L^{1-B}), since r is a nonzero integer and −log(r/p)≤log k. On x∈[k/L^B,k], define the clipped weight
\[
f_k(x)=\min\{L,-\log\{k/x\}\},
\]
with value L when k/x is integral. For all primes in this interval that do not divide k, its value agrees exactly with the prime sum because r/p≥1/p≥1/k. The omitted divisors of k contribute O(L²) (indeed only one is large). On each band k/(m+1)<x<k/m the function is monotone with variation at most L, and the seams contribute at most L each, so its total variation is O(L^{B+1}). The classical strong prime number theorem π(t)=li(t)+O(t exp(−c√log t)) uniformly for t≥k/L^B, and partial summation with the bounded variation weight, give
\[
\sum_{k/L^B<p\le k}f_k(p)
=\int_{k/L^B}^k\frac{f_k(x)}{\log x}\,dx+O_B(k L^{B+1}e^{-c'\sqrt L}).
\]
At a seam the integrable uncut logarithm may be infinite; it does not affect this integral. Under u=k/x, clipping removes at most
\[
\frac{k}{L-B\log L}\sum_{m\ge1}m^{-2}\int_0^{1/k}(-\log y-L)\,dy=O(1/L).
\]
The integral thus equals, within negligible error,
\[
k\int_1^{L^B}\frac{-\log\{u\}}{u^2(L-\log u)}\,du.
\]
Since log u≤B log L≤L/2 eventually, the expansion (L−log u)⁻¹=L⁻¹∑_{j=0}^J(log u/L)^j+O_J((log u)^{J+1}/L^{J+2}) applies uniformly, with integrable moment remainder. The tails of the extended coefficient integrals are O_J((1+log L)^J/L^B), negligible. This proves (9). Equation (6) changes the common log-density scale by at most log k plus the uniform remainder in (9), so the same result follows for the union. Finally integration by parts on y∈(0,1) using primitive y/[m(m+y)] for 1/(m+y)^2 gives
\[
\int_0^1\frac{-\log y}{(m+y)^2}\,dy
=\frac1m\int_0^1\frac{dy}{m+y}
=\frac1m\log(1+1/m).
\]
Summing proves (10). ∎

## 5. Scope and reproducibility
The exact congruence theorem makes the entire exception distribution computable without factoring the row members or evaluating binomial coefficients. Equation (9) establishes common logarithmic asymptotics, not uniform ratios P_k(E)/P_k(E′)→1: the latter is much finer and not implied. In particular the existence of a positive full-period density of size exp(−(D₀+o(1))k/log k) does not prove that the first hit has that order. The period in (4) has log M_k∼2k, and the discrepancy bound in §2 is only useful for T≫M_k. The actual upper bound of [F] and its historical gap remain separate.

## References
[ES] P. Erdős and J. Selfridge, original 1983 problem, as identified by [R].
[R] Current exact problem statement and prior results, https://erdosproblems.com/1063 and https://erdosproblems.ai/problems/1063 .
[W] P. White, *Upper bound for Erdős problem #1063*, July 25, 2026, actual repository https://github.com/pw/erdos1063-upper-bound/blob/a28481f5b4bda374086533397269c5b550c759b8/README.md .
[L] LEAP formal proof October 1, 2026, linked in actual registry https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/ErdosProblems/1063.lean ; exact truncated anchor and twofold prior explicitly credited in [F].
[F] B. Stone, *A sharper actual upper bound in Erdős–Selfridge's all-but-one binomial divisibility problem*, Jan 2 2027, https://github.com/blakestone-x/math/blob/fb13df05fef8f48f79c2be5d0bc9270ed4f34416/Number-Theory/ErdosSelfridgeLEAP-BinomialAllButOneDivisibility-MultibandFoldedPigeonhole-ThirdTerm013-1063-20270102/proof.md .
[S] B. Stone, *The exact logarithmic expansion of the Erdős–Selfridge density surrogate*, Jan 2 2027, https://github.com/blakestone-x/math/blob/e959c5eba2f4885c2d358b7b4e8542a799e583b1/Number-Theory/EcklundErdosSelfridge-SorensonWebster-BinomialGoodPrimeFactors-ExactDensitySurrogateAllLogOrders-1095-20270102/proof.md . Complementary digit and integral method, not the same divisibility property. 

## Verification receipts
Comb independent cold HARD (core11,209 bytes): all local valuation cases and p-power exact periods, uniqueness, large-prime estimate and PNT integral reconstructed. Independent finite JS regression checked 10,296,640 local exception predicates at 290,014 (k,p,n) triples for 2≤k≤45 and each n in the two full p^{2A} periods starting at 2k; direct full Legendre valuation and individual row valuations agreed exactly. This is regression, not proof. Director own canonical gate current main found only the new distinct actual upper paper [F]. Direct targeted current search found the actual formal/registry upper-bound results and separate #1095 density surrogate, not a #1063 exception law. Discovery independent cold HARD (same core): unique high offset, S(a) cases and B_p threshold, exact p^{2A} local period, large prime correction and all log-order expansion reconstructed. Director root cold HARD exact 12,140-byte pre-receipt draft including §2–4, no gap. Fresh live direct WRS index HTTP 200 (14,045 records, 5,935,640 bytes) and AIRR catalog HTTP 200 (5,359 records, 27,816,331 bytes), 07:14 UTC January 2; broad ID/period/density/exception scan yielded only unrelated queueing and Heisenberg curvature records. Scoped current/raw GREEN, not proof of priority. The supplementary JS regression source is provided alongside the manuscript.
