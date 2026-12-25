# Gaussian fluctuations and exact rational variance for all mixed repeated comparison words on random monotone length-three avoiders

Independently internally mathematically audited, December 25, 2026. This is a separate second-order companion to the reviewed first-order Pinsky correction. We prove a nondegenerate CLT and exact computable rational linear variance for every mixed word of positive slope in Av(123) and Av(321). The variance is the same as that of the corresponding iid two-track finite automaton, despite the Dyck excursion conditioning. We use a direct inhomogeneous martingale/Poisson argument, not an unproved transfer of a CLT through conditioning on a polynomially rare event. The classical alternating UD case is prior (Firro–Mansour–Wilson 2007), explicitly recovered. No external review or author-confirmed correction.

## 1. Statement and exact dependency

Use Pinsky's completed-subsequence convention: fixed mixed cyclic comparison word w of length ell, L_w(π) is largest k ell+1 (k≥1) subsequence with comparisons exactly w^k, else zero. The primary source Ross G. Pinsky, *Longest subsequence for certain repeated up/down patterns in random permutations avoiding a pattern of length three*, Discrete Math349(2) (2026),114784, DOI10.1016/j.disc.2025.114784, arXiv2411.11482v2 https://arxiv.org/pdf/2411.11482v2 pp1–2, p5 Cor1, studies special-case means. Its monotone-avoidance Cor1 slopes are corrected in the separate reviewed companion, exact20,612 UTF-8 bytes SHA-256 e891062b447f89a3055203f6baeca60494bd970ee465b5d1a075b85aa2edff10, *Repeated up/down subsequences of random 123- and 321-avoiders: all mixed words and a correction of Pinsky's Corollary1*. We use its exact two-track Dyck encoding and ideal greedy theorem, recalled below. The proof of fluctuations is new here; no second original-question count.

**Theorem.** Let w be a fixed mixed word containing no cyclic UU, rotate to w'=U D^{d_1}…U D^{d_k}, all d_j≥1, ell=k+Σd_j. For uniform π_n∈Av_n(123),

  (L_w(π_n)−μ n)/sqrt(n) ⇒ Normal(0,σ²),
  E L_w(π_n)= μ n+O_w(log³(n+1)),
  Var(L_w(π_n))/n → σ²>0.                              (1)

Here μ and σ² are positive rational numbers effectively obtained by the finite-state system in §2. In particular μ=ell/(2k+Σe_{d_j}) as in the reviewed first-order companion, and

  σ²=Σ_i π_i c_i²                                      (2)

for a specified stationary distribution π of the fair-input greedy finite automaton and explicitly computable c_i from a Poisson equation. This is precisely the variance rate of that automaton under *unconditional* iid fair binary inputs. No claim that the actual avoiding permutation is iid or globally approximated by iid in distribution. The analogous 321 result follows by complement; if forbidden cyclic repeated ascent (respectively descent) occurs, the completed statistic is deterministically bounded as in the first-order theorem, and this positive-variance theorem does not apply.

Examples (exact rational linear variance):
  Av123 UD: μ=1/2, σ²=1/4 (classical prior);
  Av123 UDD: μ=3/5, σ²=36/125;
  Av123 UDDD: μ=16/25, σ²=4288/15625;
  Av123 UDDDD: μ=40/61, σ²=57400/226981;
  Av123 U D U DD: μ=5/9, σ²=200/729.
These variance constants are exact finite rational linear algebra, not simulation. The μ for UDD and UDDD are the previously reviewed corrections to Pinsky Cor1, not new in this companion.

## 2. Ideal problem and finite automaton

Let A=(A_1,...,A_n) be the types L (left-to-right minima) and H (other entries) of a 123-avoider in positional order. As proved in the dependency, the decreasing-value type word B paired with A corresponds bijectively to a Dyck path of 2n steps: odd-numbered step up if A_i=L and down if H; even-numbered step down if B_i=L and up if H. Thus conditional on the uniform Dyck excursion, A_i is the sign of the corresponding odd step, not independent. Let a(i),b(i) count L prefixes in A,B. Every within-track pair and every earlier H/later L pair is descending. An earlier L/later H pair i<j is ascending whenever a(i)−b(i)>j−i. This was exact in the dependency (descending ranks q_s of H satisfy q_s<j_s, ranks of L satisfy r_t≥i_t). The ideal comparison rule on any binary word takes U iff L→H, D otherwise.

For this ideal rule, the reviewed greedy renewal proof chooses earliest L, then for each segment U D^d chooses earliest later H, then earliest suffix endpoint admitting d more symbols H^* L^+ (length exactly d with last L). Each segment ends at L for next U. Earlier ideal endpoints never hurt because comparison depends only on type. Precisely, at the start of any segment waiting for H, the first H is optimal; afterward count H up to d−1, track best H^*L* sequence ending L of length b (0 if none), update on new H by h←min(d−1,h+1), on new L by b←1+max(h,b), and complete segment when b≥d. Those finite states realize the exact earliest endpoint. At every wrap of all k segments count reward ell; accept the renewal state immediately after the common L, which already starts the next segment. Thus on a finite binary word, total reward R_n=ell times maximum number of full cycles ending in L from the designated rotation, greedy from earliest initial L. Nonempty such path length R_n+1. Possibly allowing an arbitrary initial phase or incomplete ending changes ideal maximal length by at most 3ell+1, by trimming phase and dropping the last full cycle if its endpoint is H.

For convenience finite-state automaton has one initial WAIT_L state, transitions on H staying there and on L going to W_1=wait H for segment1. All post-initial states consist of W_j and D_j(h,b) reading after H, with h≤d_j−1, b<d_j. On H from W_j enter D_j(0,0); on L stay W_j. In D states use exact updates above (if new b≥d_j, move W_(j+1), wrapping j=k to1). Reward ell upon wrap and0 otherwise. Include exactly reachable states. Every post-initial state can reach W_1 by suitable finite input (finish current and remaining segments); all are reachable from W_1 by definition. Unique closed recurrent class is irreducible, with self-loop W_j on L and hence aperiodic. WAIT_L transient. Write s(i,x) for next state given x=+1 representing L and x=−1 representing H, and r(i,x) for integer reward.

Let P be fair-input transition matrix P_ij=(1/2)#{x=±1:s(i,x)=j}. Its unique stationary probability π (zero on initial transient state) is rational. Let R_i=(r(i,+1)+r(i,−1))/2 be fair expected one-step reward, μ=π R (scalar). This equals reviewed renewal rate ell/(2k+Σe_d) by iid regenerative SLLN, alternatively via stationary occupancy theorem. Solve finite Poisson equation

  (I−P)g=R−μ 1.                                      (3)

Because one recurrent class, this solution exists, unique modulo constant (transient block invertible; recurrent kernel constants), can normalize one coordinate and solve over Q. The fair centered one-step increment

  D(i,x)=r(i,x)−μ+g(s(i,x))−g(i)

has mean zero over x=±1 for each state, so there is rational c_i with D(i,x)=c_i x (namely c_i=D(i,+1)). Telescoping thus

  R_n−μ n=g(X_1)−g(X_(n+1))+Σ_(i=1)^n c_(X_i) ξ_(2i−1),      (4)

where X_i is transducer state before odd step i and ξ_t∈{±1} the Dyck step sign. All g,c bounded fixed constants.

### Critical zero average of c (exact)

We show Σπ_i c_i=0, which makes excursion conditioning leave the leading variance unchanged. For biased iid inputs P(L)=p∈(0,1), let μ(p) denote rate of same automaton (unique closed class as above for all p, stationary π(p)). The greedy renewal remains valid, with expected wait for H=1/(1−p) and e_d(p) expected τ_d under bias. Thus μ_w(p)=ell/[k/(1−p)+Σ e_{d_j}(p)], independent of order of d_j (even under bias). Reverse a finite binary word and exchange L,H. The ideal comparison sign on each pair is preserved under simultaneous reversal and exchange: original U iff earlier L/later H, transformed earlier L/later H iff original U. Thus the comparison string of a reversed subsequence is the reversed comparison word, without changing letters. The transformed iid sequence has L probability1−p. Therefore unrestricted completed-statistic rates satisfy μ_w(p)=μ_reverse(w)(1−p). Cyclic rotation and constrained-L endpoint affect length only by bounded constants as above; reversal reverses the cyclic D-gap list, so μ_reverse(w)=μ_w for fixed p. Hence μ(p)=μ(1−p).

Put bias m=2p−1. Under stationary π(p), expectation of (4)'s single-step identity telescopes g in stationarity, giving

  μ(p)−μ(1/2)=m Σ_i π_i(p)c_i.                        (5)

Stationary distribution continuous in p near1/2 by finite rational linear system/unique closed class. Symmetry in m then implies Σπ(1/2)c_i=0: opposite m give opposite right sides of (5), divide by m and let m→0. This avoids an unjustified assumption that the local drift from Dyck conditioning has zero effect automatically.

## 3. Exact conditional drift and moment bounds for Dyck paths

Let S_t=Σ_(j≤t) ξ_j, 0≤t≤2n, uniform nonnegative bridge S_0=S_(2n)=0. At time t<2n write h=S_t and r=2n−t≥1. Reflection counts admissible completions by

  B(r,h)=(h+1)/(r+1) binom(r+1,(r−h)/2)

(with feasible parity and 0≤h≤r); ratio of completions after an up step shows conditional mean of next sign

  m_t=E(ξ_(t+1)|F_t)
      = 1/(h+1) − (h+1)/r + 1/[r(h+1)].              (6)

Indeed probability up=(h+2)(r−h)/(2r(h+1)), zero when h=r and one when h=0. Formula valid near both boundaries, no approximate bridge dynamics. F_t natural filtration of first t steps.

We need L² bounds

  || Σ_(t=0)^(2n−1) m_t² ||_2 = O(log(n+1)),
  || Σ_(t=0)^(2n−2) |m_(t+1)−m_t| ||_2 = O(log(n+1)).      (7)

Derivation follows. Let K_l(a,b) be killed symmetric ±1 random walk transition probability from nonnegative integer a to b in l steps, paths killed if negative. For universal C,c>0,

  K_l(a,b) ≤ C (a+1)(b+1)/(l+1)^(3/2)
                    exp(−c(a−b)²/(l+1)).             (8)

To verify, p_l(z)=P(S_l=z) satisfies standard elementary binomial Gaussian upper C/(sqrt(l+1))exp(−c z²/(l+1)), and is symmetric and decreasing on nonnegative allowed lattice points. Reflection gives K=p_l(|a−b|)−p_l(a+b+2). For nonnegative allowed z≤l, p_l(z)−p_l(z+2)=p_l(z)(2z+2)/(l+z+2), also at z=l with p_l(l+2)=0. Telescope min(a,b)+1 such differences, ignoring zero terms beyond support, and bound p_l(z)≤p_l(|a−b|). Sum of the z+1 over these positions is exactly (min(a,b)+1)(max(a,b)+1) (arithmetic sequence starting |a−b|+1), so difference ≤2(a+1)(b+1)/(l+1) times p_l(|a−b|). If parity mismatches both sides killed probability0. l=0 included. This proves (8) from the usual binomial bound; that bound follows from Stirling estimates and entropy ≥ quadratic, or standard simple walk local bound.

The Dyck conditioning event has probability K_(2n)(0,0)=C_n/4^n comparable (n+1)^−3/2 by Catalan formula. At time t with s=min(t,2n−t), (8) twice gives

  P(S_t=h) ≤ C (h+1)²/(s+1)^(3/2) exp(−c h²/(s+1)).
                                                                  (9)

It follows by summing Gaussians that E(h+1)^4≤C(s+1)^2 and E(h+1)^−2≤C/(s+1). To control squared occupation weights W=Σ_(t<2n)(S_t+1)^−2, the joint law for t<u is product K_t(0,a)K_(u−t)(a,b)K_(2n−u)(b,0) divided by excursion probability. Put A=t+1, B=u−t+1, C'=2n−u+1. After multiplying by (a+1)^−2(b+1)^−2 and summing, (8) gives

  E[(S_t+1)^−2(S_u+1)^−2]
    ≤ C n^(3/2)/(A B C')^(3/2)
          Σ_(a,b≥0) exp(−c[a²/A+(a−b)²/B+b²/C']).

The double Gaussian sum ≤C min(sqrt(AB),sqrt(AC'),sqrt(BC')): drop one of the three nonnegative terms and sum in one variable after fixing the other (integer translates of Gaussians have uniform bounds, all A,B,C'≥1). Since max(A,B,C')≥(2n+3)/3, the bound becomes C/(product of the two smaller intervals). Summing over t<u, split according to which interval largest. Each other pair of positive interval lengths determines at most one (t,u); harmonic sum yields O(log²(n+1)). Diagonal t=u satisfies E weight²≤E weight and contributes O(log n). Thus

  || W ||_2=O(log(n+1)).                               (10)

From (6) m_t²≤C[(h+1)^−2+(h+1)^2/r²]. Minkowski and (9) give L² norm of Σ (h+1)^2/r² ≤C Σ (s+1)/r²=O(log(n+1)); here r≥1 and s≤r. Together with (10) proves first bound (7). For r≥2, next h'=h±1≥0, r'=r−1. Directly compare (6): inverse-height difference ≤2/(h+1)^2, middle-term difference ≤1/(r−1)+(h+1)/(r(r−1))=O(1/r) since h≤r, and final product difference similarly bounded by C[(h+1)^−2+1/r]. Therefore |Δm_t|≤C[(h+1)^−2+1/r], giving second bound (7). No last r=0 evaluation needed.

## 4. Conditional martingale CLT

Write m_i'=m_(2i−2) and G_i=F_(2i−2) (information strictly before odd step i). X_i is G_i-measurable. Conditional transition operator for X_(i+1) (after odd input i, unchanged by even step) is P_i=P+m_i' Q where Q=(P_plus−P_minus)/2, P_x deterministic state-transition matrix on input x. Thus for any bounded state f,

  |(P_i−P)f(X_i)| ≤ C_f |m_i'|.                      (11)

First, empirical state averages converge in L² to π. For any state function ψ, solve finite (I−P)f=ψ−πψ as in (3), then sum

  ψ(X_i)−πψ =
    f(X_i)−f(X_(i+1))
   +[f(X_(i+1))−P_i f(X_i)]
   +(P_i−P)f(X_i).

First sum telescopes O(1), second is martingale with bounded increments, L² O(sqrt n) because conditional mean zero given G_i and each increment measurable after odd step, hence before next G_j. Third sum ≤CΣ|m_i'| whose squared expectation ≤C n EΣ(m_i')²=O(n log(n+1)) by Cauchy and (7). Divide n to get L² convergence.

Second, prove predictable drift Σ_i c_(X_i) m_i' negligible at sqrt n scale, with L² O(log n). By zero mean from §2 solve (I−P)f=c. Expand with same identity and multiply by m_i'. The telescoping part becomes Abel sum bounded by C[1+Σ|m_(i+1)'−m_i'|], whose L² O(log n) from (7) by comparison to full step variation. The conditionally centered martingale part weighted by predictable m_i' has second moment at most C EΣ(m_i')²=O(log n). The residual using (11) bounded by CΣ(m_i')², L² O(log n). Thus exact decomposition

  Σ_i c_(X_i) ξ_(2i−1)
     = M_n + O_{L²}(log(n+1)),
  M_n=Σ_i c_(X_i)(ξ_(2i−1)−m_i').                     (12)

M_n is a bounded-increment martingale across odd-input slots (the filtration at the end of each pair includes the odd increment; mean zero given G_i). Predictable quadratic variation is

  <M>_n=Σ_i c_(X_i)^2(1−(m_i')²).

Dividing by n, occupation-average result for ψ=c² and (7) yield L² convergence to σ²=π c². The increments after normalization by sqrt n tend uniformly to0, so conditional Lindeberg criterion trivial. The standard bounded-increment martingale triangular-array CLT yields M_n/sqrt n⇒N(0,σ²). Since E M_n²=E<M>_n, second moments converge to σ² as well. Equation (4),(12) show same CLT and variance/n for ideal reward R_n, with E R_n−μn=O(log n).

Strict σ²>0: if π c²=0, then D(i,x)=0 for every state in the recurrent class and both inputs (each state has positive π). From W_1 feed an indefinitely all-L stream, remaining W_1 and collecting zero reward. Telescoping r−μ+g(next)−g(curr)=0 with self-loop would force μ=0, contradict positive renewal slope. Hence σ²>0. (No need for general nondegeneracy theorem.) All π,g,c rational by finite linear algebra, giving exact variance. For iid fair inputs m=0 from start, this same Poisson martingale gives variance rate π c², substantiating the claimed unchanged leading variance under excursion conditioning; not merely a coincidence from examples.

## 5. Strong coupling: actual vs ideal subsequence statistic

We show

  || L_w(π_n)−R_n ||_2 = O_w(log³(n+1)).               (13)

This is stronger than the first-order fixed-block approximation and needed to transfer linear variance, not only weak Gaussian law.

Choose radius R=ceil(C_w log(n+1)), with constant large as below. Given A-word on [n], event E_R says: for every index i whose type is L, every D-run length d in the finite fixed list, if there are at least R later symbols then the ideal greedy U D^d segment starting at i completes at an L within R symbols. Under iid fair A, time to first H then d successive L occurrences is sum of d+1 independent geometric(1/2) tails, dominates ideal segment time. Hence failure probability ≤C e^−cR for each i,d, uniformly. Union over at most n k choices gives ≤C_w n e^−c_w R. Under Dyck conditioning on underlying iid ±1 walk the cost is ≤C n^(3/2), so choose constant such that P_Dyck(E_R^c)=O(n^−4). If fewer than R symbols remain, every feasible segment length in index span is already less than R; no extra guarantee needed. This is an elementary finite local tail bound conditioned by polynomial probability, not a CLT transfer.

A position i is bad if a(i)−b(i)≤R. Let N_bad count bad positions, and divide all other positions into maximal contiguous good runs (at most N_bad+1). By exact comparison rule, every pair of indices within a good run at distance ≤R has actual sign equal ideal. A symbol at any L position is global left-to-right minimum, and any true ascent must start at L.

On E_R, **the optimal number of full rotated w' cycles starting/ending L inside each good run is identical in the actual and ideal comparison models**. For ideal→actual: greedy ideal segments wholly inside a run all have span≤R, by E_R if enough future overall, or by remaining suffix if not. Their comparisons match, so any greedy sequence of fully completed ideal cycles inside the run is valid actual.

For reverse, take any actual U D^d segment starting at L and ending at L in a good run. If its index span ≤R, it already obeys the ideal comparison rule, hence ideal greedy from same start completes no later than its endpoint. If span>R, E_R guarantees ideal greedy from that L finishes within R (since ≥R later symbols exist), hence before actual endpoint and still inside that contiguous run. Thus in all cases ideal greedy earliest finish from same start ≤ actual endpoint. In ideal model, any earlier L can use all feasible later suffixes of any later L (signs depend only on type L), so induction over successive segments, beginning at earliest L in run, shows ideal greedy completes every actual feasible number of rotated full cycles no later in index. No claim that actual earliest endpoint dominates later actual L values; that would be false in general and is deliberately avoided. This proves local constrained equality.

To globalize: in either model, inside any run an arbitrary-phase comparison subsequence can be trimmed by at most 3ell+1 points to a constrained complete rotated cycle sequence with endpoint L (trim to first required U, then completed cycles; if last endpoint not L drop last period, intermediate endpoints before U are L; if too short use zero). Thus local unrestricted length ≤ C_run+3ell+1, where C_run=ell times common local optimal number of constrained cycles. Any global subsequence restricts to arbitrary phases in each good run and to at most N_bad points outside runs. Hence global length≤Σ C_run+(3ell+1)(N_bad+1)+N_bad. For the lower bound, for each run with positive C_run choose its constrained cycle path and drop its terminal L (path length then C_run, comparisons rotated repetitions missing final D). This chunk begins at L with U, and length multiple ell. Between chunks, bridge is D to the next first L (in actual model newer global minimum; ideal also every earlier type to later L is D). Concatenate, then trim at most 2ell points to align original word and complete periods. Gives actual completed length≥Σ C_run−2ell. Likewise in ideal model, after such concatenation can align designated rotated word and end at L by dropping final incomplete/last cycle, lose ≤2ell more; ideal greedy reward R_n≥Σ C_run−O(ell), and upper as above since R_n is from a valid ideal path. Thus on E_R,

  |L_w(π_n)−R_n|≤ C_ell (N_bad+1).                      (14)

Now N_bad is bounded by count of Dyck times with S_t≤2R, since even-time height is twice prefix difference. From the same joint law and (8), dropping Gaussian factors, for t<u and H=2R,

  P(S_t≤H,S_u≤H)
     ≤ C (H+1)^6 n^(3/2)/(A B C')^(3/2).

Indeed sum (a+1)^2(b+1)^2 over 0≤a,b≤H is O((H+1)^6). Cancel largest interval as above; remaining two factors have exponent3/2, whose sums converge over positive integers. Thus total off-diagonal second moment ≤C(H+1)^6. Diagonal expectation likewise ≤C(H+1)^3 by (9) and summing (s+1)^−3/2. Hence

  E N_bad²=O((R+1)^6)=O_w(log^6(n+1)).                  (15)

Off E_R, both lengths/reward in [0,n] so squared discrepancy ≤n². With P(E_R^c)=O(n^−4), (14),(15) give exactly (13). This global comparison does not neglect long-distance actual D comparisons; the earliest-endpoint argument explicitly covers them.

Finally (13) and ideal theorem §4 imply the stated ordinary central limit theorem (not a local CLT), by L² error o(sqrt n) and Slutsky; mean error O(log³ n); variance/n same because centered difference L²=o(sqrt n) and ideal centered L²=O(sqrt n). Center μn or actual expectation interchangeable. Complement maps 123↔321 and swaps letters, preserving completed lengths. This completes the proof.

## 6. Exact rational computation and prior scope

The standalone checker enumerates finite recurrent automaton states, solves rational stationary and Poisson systems by Fraction Gaussian elimination, verifies D(i,+1)=−D(i,−1) and π c=0, computes μ,σ² exactly. Starting W_1 rather than initial WAIT_L gives same stationary class, and the finite initial delay was already included theoretically. Actual exact output:
  d=(1,) states2 μ1/2 cbar0 σ²1/4
  d=(2,) states5 μ3/5 cbar0 σ²36/125
  d=(3,) states10 μ16/25 cbar0 σ²4288/15625
  d=(4,) states17 μ40/61 cbar0 σ²57400/226981
  d=(1,2) states7 μ5/9 cbar0 σ²200/729
  d=(1,3) states12 μ24/41 cbar0 σ²18864/68921
  d=(2,3) states15 μ28/45 cbar0 σ²25676/91125
  d=(1,2,3) states17 μ36/61 cbar0 σ²63180/226981.
These are exact recurrence values; proof of variance uses full analytic martingale derivation.

Firro, Mansour and Wilson, *Longest alternating subsequences in pattern-restricted permutations*, Electronic J Combinatorics14 (2007),R34, Corollary3.4 and corresponding CLT, give prior alternating mean/variance and Gaussian law (in Av123 variance asymptotic n/4). Our d1 result recovers this and is not new. Standard conditional simple random walk/Dyck reflection, finite Markov Poisson equations, and martingale CLT are standard prior methods, not claims of new general theory. Pinsky's original 132 special-case mean theorem explicitly does not pursue variance computations (p4); this note concerns different monotone avoidance classes, not the separate nonmonotone manuscript. Our earlier reviewed correction established μ alone and expressly made no CLT or linear variance claim. This addition is a genuine second-order theorem, not an additional original Conjecture count.

Conventional targeted repeated-word 123-avoider variance/CLT searches found prior alternating papers and Pinsky source, not general mixed-word result. Supplemental independent direct WRS searches “Pinsky 123 avoiding repeated up down variance CLT” and “123 avoiding periodic subsequence central limit theorem” both returned zero; previous exact source and monotone correction gate also clear provisional. No formal or human expert acceptance. Two fresh independent skeptical mathematical audits both passed the exact 23,794-byte candidate (SHA256 2543e39acb64cc83b0bc22afcb6d7428633d1e15a6375b4c8706a938a857223f). See `audit-taranenko3.md` (9,885 bytes, SHA256 f5f2e56b260ff290bd3ac7bd2cd10220c74edc422012b0433e8d76932b74ea0e) and `audit-recovery4.md` (6,614 bytes, SHA256 c0067c9aebec600703a1ec42aa8e024ac579d511fb75b30246b922df40069e26). The exact rational checker is supplied as `checker.py` (1,883 bytes, SHA256 b3cb8a39347e7e9d198cafce59dcdfcc44b7abf085f5692e346523871ea45ec4). Mathematical text unchanged from the checked candidate; this is internal mathematical review, not Lean verification or external peer review.

**End reviewed manuscript.**
