# Haynes–Vaaler’s intermediate-convergent denominator conjecture is false: exact Farey first-hit formula and the sharp universal multiplier threshold

Blake Stone · January 1, 2027

## Abstract

In 2009 Haynes and Vaaler conjectured that the set of denominators of principal and intermediate convergents of almost every irrational meets a prescribed set Q infinitely often if and only if the sum of φ(q) log(q)/q² over Q diverges. We disprove the sufficiency implication using an exact first-hit formula for a contiguous block of denominators. In fact, for every nondecreasing unbounded positive function w, there is an explicit union of widely separated contiguous blocks Q for which the sum of w(q)φ(q)/q² diverges, whereas almost every irrational has only finitely many principal or intermediate convergents with denominator in Q. Thus, within the class of nondecreasing multipliers of the principal-convergent metric criterion, no unbounded improvement is uniformly valid. The original logarithmic multiplier is particularly simple. The exact finite block formula also gives its first-order narrow-block asymptotic under mild scale separation.

## 1. Historical question and statement

Let x ∈ (0,1) be irrational, with simple continued fraction [0;a₁,a₂,…] and principal convergents p_n/q_n, where p_{−1}=1, p_0=0, q_{−1}=0, q_0=1. Put

D(x) = {m q_{n−1} + q_{n−2}: n≥1, 1≤m≤a_n}.

This set includes principal and intermediate convergent denominators. Haynes and Vaaler [1], §3, equations (41)–(47), Conjecture 1 (preprint p.16), explicitly assert the equivalence between almost-everywhere infinitude of D(x)∩Q and divergence of Σ_{q∈Q} φ(q) log(q)/q². Haynes [2], p.6, equations (13)–(14), repeats the problem. In [2], the terminology in the question includes principal convergents by its indicator convention, consistently with [1]. We use exactly this larger set, so the negative result also holds for proper intermediate convergents alone. We do not claim the converse of Erdős’s principal-convergent theorem is new.

**Theorem 1.** For integers N≥3 and 0≤H≤N−2, let
E(N,H)={x irrational in (0,1): \(D(x)\cap[N,N+H]\ne\varnothing\)}.
Its Lebesgue measure is exactly

(1)   μ(E(N,H)) = Σ_{j=0}^H Σ_{j+1≤r≤N−1, gcd(r,N+j)=1} 1/[r(N+j−r)].

In particular, with L=H+1,

(2)   μ(E(N,H)) ≤ C (L/N)(1+log(N/L)),

for an absolute C. Uniformly for H=o(N) and H\(\gg\)log³N,

(3)   μ(E(N,H)) = (12/π²)(L/N) log(N/L)(1+o(1)).

A more precise bound valid for all 0≤H≤N−2 is

(4)   μ(E(N,H)) = (12/π²)(L/N) log(N/L) + O(L/N + log²(2N)/N).

**Theorem 2.** There is a set Q of positive integers such that Σ_{q∈Q} φ(q)log(q)/q²=∞ but D(x)∩Q is finite for Lebesgue-almost every x. One explicit choice is

(5)   \(N_i=2^{2^i}\), H_i=⌊N_i/2^i⌋, \(Q=\bigcup_{i\ge2}([N_i,N_i+H_i]\cap\mathbb N)\).

In particular [1], Conjecture 1, is false, and the answer to [2], equations (13)–(14), is negative.

**Theorem 3 (universal weight threshold).** Let w:ℕ→(0,∞) be nondecreasing. The implication
Σ_{q∈Q} w(q)φ(q)/q²=∞ ⇒ |D(x)∩Q|=∞ for almost every x, for every Q⊂ℕ,
holds if and only if w is bounded. The bounded case follows from the classical principal-convergent theorem of Erdős [3], cited by [1] right after Conjecture 1. For every unbounded w, the counterexample has finite D(x)∩Q almost surely, not merely failure on a positive-measure set.

## 2. Exact first hit of a denominator block

Use the usual Farey sequence on [0,1], with endpoints 0/1 and 1/1. Adjacent fractions a/r<b/s in F_{N−1} satisfy

(6)   br−as=1, 1≤r,s≤N−1, r+s≥N.

Conversely these conditions characterize adjacency. For any reduced fraction u/v strictly between them, the positive integers A=bv−su and B=ru−av satisfy
(u,v)=A(a,r)+B(b,s).
Hence v=Ar+Bs≥r+s, and equality is achieved only by A=B=1, the mediant (a+b)/(r+s). It is reduced by (6). Both old endpoints remain consecutive to the mediant in the Farey sequence of order r+s, because each subinterval has new endpoint denominator sums greater than r+s. Thus, by the exact indicator identity in Haynes–Vaaler [1], Theorem 5, also [2] equation (1), the mediant is a principal or intermediate convergent of every irrational x in this open gap.

No fraction of denominator q between N and r+s−1 strictly inside the gap exists. Moreover no fraction outside the gap with denominator≥N can be a principal or intermediate convergent to such x: its parent gap in the Farey sequence at its own height must contain x, and it cannot extend past either old endpoint, since both old endpoints are present at all orders≥N and a Farey parent gap contains no other points of that sequence except the given fraction. Explicitly, if x and the candidate fraction were separated by an old endpoint, that endpoint would lie strictly between the fraction and x, inconsistent with x lying between the candidate’s adjacent neighbors. Therefore the least element of D(x) that is at least N is exactly r+s. Endpoints and all rational x have measure zero; thus the desired block-hit probability is the sum of lengths 1/(rs) for precisely those gaps of F_{N−1} satisfying N≤r+s≤N+H.

For each coprime ordered pair (r,s) satisfying (6) there is exactly one such gap in F_{N−1}. To see this, choose unique a∈{0,…,r−1} with as≡−1 mod r, set b=(1+as)/r. Then 1≤b≤s, and both fractions lie in [0,1]; if r=1 this gives a=0, b=1. The determinant equals 1, so the fractions are reduced and adjacent. Conversely a given ordered pair has this unique solution. Taking q=r+s=N+j, the restrictions on r are j+1≤r≤N−1, and gcd(r,s)=gcd(r,q). This proves (1).

By symmetry and 1/[r(q−r)]=(1/q)(1/r+1/(q−r)),

(7)   μ(E(N,H)) = 2 Σ_{j=0}^H 1/(N+j) Σ_{r=j+1}^{N−1} 1_{gcd(r,N+j)=1}/r.

Disregarding the coprimality restriction, bounding 1/(N+j)≤1/N, and reversing the finite summation gives

μ(E(N,H))≤(2/N) Σ_{r=1}^{N−1} min(L,r)/r
≤ (2L/N)(1+log(N/L)).

Here Σ_{r=L+1}^{N−1}1/r≤log((N−1)/L); L≤N−1. This even proves (2) with C=2.

## 3. Sharp narrow-block asymptotic

Set
S = Σ_{j=0}^H Σ_{r=j+1}^{N−1} 1_{gcd(r,N+j)=1}/r.

The contribution of r≤L is ≤L, so we can replace the inner sum by the common interval L<r≤N−1 with additive O(L). For each r in this interval, Möbius inversion gives

Σ_{j=0}^H 1_{gcd(r,N+j)=1} = L φ(r)/r + O(τ(r)).

The discrepancy follows from counting multiples of each d|r in L consecutive integers with error at most one. Therefore

(8)   S = L Σ_{L<r≤N−1} φ(r)/r² + O(L + log²(2N)).

Indeed Σ_{r<N}τ(r)/r ≤ (Σ_{d<N}1/d)^2. The familiar totient estimate Σ_{r≤u}φ(r) = 3u²/π² + O(u log(2u)) follows by writing φ(r)=r Σ_{d|r} μ(d)/d and summing the arithmetic progressions. Partial summation gives Σ_{r≤u}φ(r)/r² = (6/π²)log u+C₀+O(log(2u)/u), where C₀ is absolute (the error integral converges). Thus

(9)   S = (6/π²)L log(N/L)+O(L+log²(2N)).

The error from replacing 1/(N+j) by 1/N in (7) is bounded without any asymptotics by (2H/N²)S ≤ 2 HL/N² (1+log(N/L)), which is O(L/N) because (H/N)(1+log(N/L)) is uniformly bounded. Inserting (9) proves (4). If H\(\gg\)log³N and H=o(N), log(N/L)→∞ and each error is o((L/N) log(N/L)), proving (3).

Identity (1) is a finite disjoint-gap sum, not the sum of the measures of all individual rational approximation events in the block. Its leading order illustrates exactly why the expectation criterion in [1] is too large: the count of actual hits can be very large on a small common event. We do not assert independence between blocks.

## 4. Counterexample and the exact multiplier threshold

In (5), N_i→∞ and the intervals are disjoint, since N_{i+1}=N_i² and H_i≤N_i/4. Formula (2) implies

Σ_i μ(E(N_i,H_i)) ≤ C' Σ_i(1+i)2^{-i}<∞.

Here L_i/N_i is between 2^{-i} and 2^{-i}+1/N_i, so the displayed estimate follows directly. By the first Borel–Cantelli lemma almost every x lies in only finitely many E(N_i,H_i). Each block is finite, thus |D(x)∩Q|<∞ almost surely.

On the other hand, subtracting the summatory totient formula at the two endpoints N_i+H_i and N_i−1 gives Σ_{q=N_i}^{N_i+H_i} φ(q) \(\gg\) N_i H_i, as H_i\(\gg\)log N_i. For such q, log q≥log N_i and q²≤4N_i². Consequently

Σ_{q=N_i}^{N_i+H_i} φ(q)log(q)/q² \(\gg\) (H_i/N_i) log N_i \(\gg\)1.

Summing over all i proves divergence and Theorem 2.

For unbounded nondecreasing w put W(N)=min(w(N),√N), which increases to infinity. Choose recursively integers N_i so that W(N_i)≥2^i, N_i≥N_{i−1}², and N_i is large enough for the absolute totient estimate. Take H_i=⌊N_i/W(N_i)⌋. Then √N_i−1≤H_i≤N_i/2^i, L_i/N_i≤2/W(N_i) and L_i/N_i≥1/W(N_i). From (2), the hit probabilities are summable because (1+log t)/t decreases for t≥1 and W(N_i)≥2^i. Borel–Cantelli again proves finite intersection almost surely. Yet the weighted contribution per block is ≥c w(N_i)H_i/N_i≥c′ by monotonicity, the totient estimate, and w(N_i)≥W(N_i). Thus the weighted sum diverges. If w bounded above by finite M, divergence of the weighted sum implies divergence of Σ φ(q)/q² over Q. Classical Erdős [3] then guarantees infinitely many principal convergents alone almost surely. This proves the claimed iff, with no claim that a simple series criterion characterizes all possible sets Q for semiconvergents.

## 5. Sources and verification scope

[1] A. K. Haynes and J. D. Vaaler, *Martingale differences and the metric theory of continued fractions*, arXiv:0906.5428v1, June 30, 2009, https://arxiv.org/pdf/0906.5428. Actual Theorem 5 is the Farey indicator characterization; Lemma 6 gives the expectation; Conjecture 1 after (47) is the exact target.

[2] A. K. Haynes, *Intermediate convergents and a metric theorem of Khinchin*, arXiv:0907.0161v1, July 1, 2009, https://arxiv.org/pdf/0907.0161. Actual equation (1) is the same Farey indicator identity; equation (6) gives expected value 1/(rs); page 6, equations (13)–(14) repeat the same open conjecture. Their classical Farey identities and indicator theorem are explicitly credited; the counterexample uses a union/first-hit calculation.

[3] P. Erdős, *On the distribution of convergents of almost all real numbers*, J. Number Theory 2 (1970), 425–441. This is the classical principal-convergent denominator criterion quoted explicitly at the end of [1]'s Conjecture 1 and [2]'s open question. We invoke the theorem only for the sufficiency of bounded multipliers; the negative results do not require it.

Prior search: directly inspected both 2009 source PDFs and their exact target. Current semantic searches for Haynes–Vaaler intermediate-convergent denominator conjecture, counterexamples, divergent series, and semiconvergents found no matching subsequent proof; the primary author publication list was also checked. Raw WRS (14,045) and locally cached AIRR (5,181) records searched with both author names, arXiv identifiers, intermediate convergents and semiconvergents returned zero exact matches. Current own GitHub recursive tree (48,140 paths) checked both authors and broad semiconvergent/Farey terms; hits concern unrelated interval-exchange dynamics and lattice spanners, not the metric denominator problem. Independent cold reviews by two separate auditors (including root) reconstructed the complete proof and found no gap. The standalone exact Python standard-library diagnostic HaynesVaalerFareyFirstHitDiagnostic.py passed 989 comparisons of the disjoint-gap first-hit formula against direct continued-fraction denominator enumeration on every final Farey gap, for 3≤N≤45 and 0≤H≤N−2. No formal-priority assertion beyond these scoped checks.

