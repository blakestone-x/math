# Every binomial-multiplier binary polynomial Collatz map of degree ≥2 has explicit infinite affine families of divergent orbits

Candidate partial answer to Daniel Nichols's exact existence question, broad all odd/even binomial multipliers (not all odd polynomials). Two independent mathematical/source audits passed. No claim about integer Collatz.

## 1. Primary source, scope, prior

Daniel Nichols, *Analogues of the 3x+1 Problem in Polynomial Rings of Characteristic 2*, Experimental Mathematics (2016), arXiv:1610.02545 https://arxiv.org/pdf/1610.02545, §2 Questions 1–2 immediately before §2.1, PDF lines177–192 explicitly asks (Q1) whether divergent mx+1 trajectories exist and their density, and (Q2) cyclic trajectories. He defines T_m on F2[t] for odd m(0)=1 by T_m(f)=f/t if f(0)=0, else (m f+1)/t. Divergence means deg T^k(f)→∞, not merely never descending below starting degree. Nichols explicitly credits Matthews–Leigh 1987 for multiplier 1+t² and observes their construction extends to all m=1+t^d for EVEN d≥2 (PDF lines180–185). Those cases are prior; we do not claim first divergent examples there. Matthews–Leigh, J. Number Theory25 (1987) 274–278 DOI10.1016/0022-314X(87)90032-1 abstract reports two divergent trajectories, direct GAP RCWA examples §7.9 https://gap-packages.github.io/rcwa/doc/chap7_mj.html identifies the multipliers (1+t)^2 and (1+t)^3. Publisher full text inaccessible through current lookup; no claim exhaustive contents beyond source descriptions. Their exact square-multiplier orbit and recent direct rStation #198 v2 (Nov24 2026) https://rstation.ai/problems/collatz/papers/198/v2 give Frobenius parity-block structure for (1+t)^2 and a separate varying-multiplier table from rStation #80. These prior proofs are distinct from our fixed-d binomial block conjugation; credited. Alon–Behajaina–Paran 2024 and Behajaina–Paran 2023 concern standard 1+t multiplier/convergence, not these odd binomial cases.

Nichols Figure2.4/2.5 explicitly experiments with m=t³+1 and reports very long trajectories; p3 cautions infinite stopping time need not imply actual divergence. We prove positive existence for **every odd d≥3** as well as a new simpler proof and entire explicit affine families for all binomial degrees, bypassing the stochastic stopping-time argument. The full Q1 across arbitrary odd polynomial multipliers and densities remains open; no claim for arbitrary m of degree≥2, especially m=t²+t+1, or algebraic curves/nonbinary integers.

Direct current conventional searches Nichols odd-degree binomial multiplier, t³+1 divergent, Matthews–Leigh generalized Syracuse, rStation #198/#80 and indexed Diderot/WRS/Hexagon/AIProofWatch/LeftToSolve, found above sources but no matching all-odd-degree binomial family. Live repository exact arXiv1610.02545 and broad Nichols polynomial Collatz/Matthews–Leigh queries all zero. Direct LIVE Project Diderot public search 325-paper list on Dec27: "Collatz" yielded four unrelated integer/CPE notes; "Nichols" and "1610.02545" no matches. Priority provisional; explicit attribution to earlier even cases and related block approaches mandatory.

## 2. Explicit theorem

Fix integer d≥2. Put in F2[t]
 m=1+t^d,
 D=m+t=1+t+t^d,
 L=D t+1=1+t+t²+t^(d+1).
Use a second formal variable y, and define
 Q_d(y)=(1+y)^d+y.
For every nonzero S∈F2[y], set R_0(y)=1+Q_d(y)S(y), and
   f_S(t)=[L(t) R_0(t^d)+1]/D(t).                         (1)
Then f_S is a polynomial, and its actual full trajectory under T_m diverges: deg T_m^k(f_S)→∞ as k→∞. More precisely for each S there is c_d>0 and C_{d,S}<∞ such that
   deg T_m^k(f_S) ≥ c_d √k−C_{d,S}       for every k≥0.   (2)
This yields an explicit single start degree d²+1 by taking S=1; no search for multiplicative orders, roots or long trajectories. For every integer N≥d²+1 there are at least 2^floor((N−d²−1)/d) distinct divergent polynomials of exact degree N (prepend bounded number of even divisions if needed). This is an exponential lower bound on a divergent subset, not positive asymptotic density relative to all 2^N degree-N polynomials. The one exceptional S=0 maps to f=t on the trivial d-cycle.

More structurally, the time-d iterate on this entire affine family is exactly conjugate to the following simple two-branch polynomial map on R:
 B_d(R)=
   ((1+y)^d R)/y,         R(0)=0;
   ((1+y) R+1)/y,         R(0)=1.                       (3)
The conjugacy preserves the congruence R≡1 mod Q_d and makes degree nondecreasing with an increment d−1 at every even R. We prove every nonconstant polynomial R under this block map diverges, without stochastic modeling.

## 3. Polynomiality and affine set

In the quotient A=F2[t]/(D), t^d≡1+t and hence y=t^d satisfies Q_d(y)=0. Conversely define map from F2[t]/D to F2[y]/Q_d by t↦1+y; relation D goes to 1+(1+y)+(1+y)^d=y+(1+y)^d=Q_d=0. The maps are inverse because t=1+y modulo D and y=(1+t) modulo Q_d, or directly compare generators. Therefore kernel of substitution R(y)↦R(t^d) mod D is exactly ideal (Q_d). Since L≡1 mod D, numerator L R(t^d)+1 divisible D iff R≡1 mod Q_d. This proves (1) and characterizes all polynomial members of this affine representation. No irreducibility of D or Q_d required. Q_d monic degree d for d≥2. For nonzero S of degree j≥0, deg R=d+j; consequently deg f_S= (d+1)+d(d+j)−d=d²+dj+1, exactly (leading coefficients1, positive degree so "+1" cannot change). The mapping S↦f_S injective since polynomial integral domain. S=0 gives R=1 and f=t.

## 4. Exact block conjugation

For any state f define N=Df+1. Since D(0)=1, f is odd iff N(0)=0. Direct calculation of transformed numerator:
 - odd f: D T_m(f)+1 = [m(Df)+D+t]/t = [m(N+1)+D+t]/t = m N/t since m+D+t=0;
 - even f: D T_m(f)+1 = [(N+1)+t]/t = (N+1+t)/t.
The difference between two numerator states subjected to the same parity branch is multiplied by m/t for an odd step or 1/t for an even step; affine constant cancels. These identities are exact even for intermediate rational expressions with division cleared by parity, and actual polynomial states remain polynomial.

The original f=t lies on a cycle of length d:
 t→1→t^(d−1)→t^(d−2)→…→t,
because T_m(1)=t^(d−1). Exactly one odd step in this cycle, all other d−1 even, also for d=2. Its numerator L has L(0)=1 (f=t even). Suppose N=L R(t^d) at a block boundary.

Case R(0)=0: N divisible t^d. For the next d steps N has t-valuation at least d−k after k odd steps (m(0)=1), so f is indeed odd at each of those d steps (before step k+1 for k<d). End numerator N'=m^d N/t^d=L[((1+y)^d R)/y]_(y=t^d). This proves first branch with exact count of d odd slots, regardless of larger valuation.

Case R(0)=1: Write N=L+H, H=L(R(t^d)+1). H divisible t^d. For the first d steps, parities agree with the known low cycle f=t because at each intermediate k<d, H transformed linearly by previous branches has valuation at least d−k>0 (unless H=0, in which case trivially same cycle); m is unit modulo t. Inductively this justifies use of common branch each slot, never assumes future parity. Low numerator returns to L after d slots, with one odd multiplier and d total t divisions. Hence H'=m H/t^d, so
 N'=L[1+(1+y)(R+1)/y]_(y=t^d)
    =L[((1+y)R+1)/y]_(y=t^d)
in characteristic2. This proves second branch. Both B_d formulas are polynomial in their stated parity class (numerator constant zero). Since resulting original state is polynomial, previous exact characterization implies R'≡1 mod Q_d whenever R≡1 mod Q_d. Thus this is an invariant affine family and exact conjugacy T_m^d f_R=f_(B_d R). No unproved parity/stopping heuristic used.

## 5. Divergence of block map and counting

For nonconstant R of degree D_R≥1, even branch of (3) has degree D_R+d−1; odd branch degree D_R since leading yR term of (1+y)R cannot be canceled by "+1" then divide by y. Degrees never decrease, R never becomes constant. Whenever R is odd, set E=R+1 ≠0 even. Under odd branch
 B_d(R)+1=(1+y)(R+1)/y=(1+y)E/y.
Because 1+y is unit mod y, its valuation decreases by exactly one until after finitely many such steps E becomes odd, making R=E+1 even. Therefore there are infinitely many even branches, and each increases degree by d−1≥1. This proves deg R_k→∞.

Quantitative crude lower: if current degree is D, the maximum number of consecutive odd blocks before next even is ≤D (valuation of nonzero R+1). Between j-th and (j+1)-st even block the degree is D_0+j(d−1); hence the time of j+1 even blocks is at most Σ_(i=0)^j [1+D_0+i(d−1)] =O_{d,D0}((j+1)²). Conversely if J_k counts even blocks among first k, then k≤(J_k+1)(D_0+1)+(d−1)J_k(J_k+1)/2, allowing final partial odd run. Thus J_k≥c'_d √k−C'_{d,D0}. Degree D_0+(d−1)J_k obeys same lower order. Original f at block boundaries has degree d deg R+1 (as numerator L times substitution divided by D), and each intermediate original slot decreases degree by at most1 (odd step increases by d−1, even step decreases1 for nonzero state). Hence all original times diverge and (2) holds.

For exact large degree N=d²+1+d j+r, 0≤r<d, j≥0, choose each monic degree-j S (2^j choices), yielding distinct f_S of degree d²+1+dj. Multiply each by t^r: earliest r steps all even divisions recover f_S, so divergent; multiplication injective and exact degree N. Gives claimed lower bound. In particular degree d³ is unnecessary; explicit S=1 construction has degree d²+1 and all d odd allowed.

## 6. Finite exact arithmetic sanity check (not proof)

A separate JS checker independently verifies direct iteration against exact abstract block formula for d=2,...,15, all S bit polynomials 0..31 and 20 blocks, including S=0 cycle: 448 starts, 8960 block identities. For S=1 starting f in hex binary coefficients: d2 0x2f, d3 0x4d7, d4 0x2137f, d5 0x431195f, d6 0x204110e5ff, d7 0x40c005146d57f. These calculations illustrate only, full proof §§3–5. The d=3 exact explicit polynomial 1+t+t²+t⁴+t⁶+t⁷+t¹⁰ has diverging trajectory by theorem, not merely experiment.

No external submissions/contact. Preserve prior distinction and unproved general multiplier/density scope.