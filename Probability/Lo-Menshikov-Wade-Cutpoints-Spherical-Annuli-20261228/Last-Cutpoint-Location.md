# The last cutpoint in the finite phase: sharp tail order and exact loglog moments

Internally audited theorem, 28 December 2026, same Lo–Menshikov–Wade program, distinct distributional corollary of Problem1.6 candidate, not another named solve. Source ALEA19(2022)493–510, https://discovery.ucl.ac.uk/id/eprint/10183767/2/Lo_19-19.pdf, pp496–497 nearest-neighbor prior and Problem1.6; Csáki–Földes–Révész Theorem5.1 threshold credited. Main parent [Problem 1.6 theorem](Near-Critical-Integral-Phase.md). Uses that proof's weighted conditional second moment and finite-side clustering; all source strategy credit as parent. No priority claim for nearest-neighbor phase or new general second-moment inequality. Prior searches documented in parent, distinct tail order provisional; external priority provisional.

## Theorem and scope

Assume all conditions of Problem1.6 parent (A) two-sided positive comparison gap, plus source Markov condition (M), and finite integral
```
 J_L=∫^∞ ds/[s log s L(s)]<∞,
 L(x)=l(log x), l≥1 C¹ nondecreasing, l'→0.
```
Fix deterministic initial state X0. Let R_* = sup(C∪{0}) be last ordinary cutpoint location and R_s = sup(C_s∪{0}) last strong cutpoint location, finite almost surely. Then for all sufficiently large r,
```
 c ∫_r^∞ ds/[s log s L(s)] ≤ P(R_s>r)
 ≤ P(R_*>r) ≤ C ∫_r^∞ ds/[s log s L(s)].          (1)
```
Constants independent r and initial state once r>2X0 and r is beyond a deterministic threshold; conditional form given F0 valid on that event for arbitrary random initial state. No unconditional upper for random initial state with very heavy tail is asserted for the last location.

In particular L(x)=(log log x)^γ, γ>1, yields exact **two-sided order**
```
 P(R_*>r), P(R_s>r) ≍ (log log r)^{1−γ}.
```
For either R, define Y=log log(e^e+R). Then at fixed initial state E[Y^β]<∞ iff 0<β<γ−1; in particular the equality moment diverges. No exact leading constant is claimed. Separately the total number C=#C (a.s. finite) obeys the upper tail
```
 P(C≥t | F0) ≤ C' /(log(2+t))^{γ−1}, t≥1,
```
uniformly even for arbitrary random initial state, giving E[(log(2+C))^β]<∞ for 0<β<γ−1. This is **upper only** for count; no matching lower or exact count moment threshold claimed.

## Proof

Use parent phase proof notation A_{n,qi} the certified cut interval of at least one interior strong cutpoint, e_i=1/[i L(i)], weight 1/log i, J_n previous-radius threshold. At n=0 choose integer J big enough that qJ>r and J≥J_0; for r>2X0 large this can be J=ceil((r+1)/q) adjusted by at most a fixed additive constant. For finite N≥J let Z=Σ_{i=J}^N 1_{A_{0,qi}}/log i, S=Σ_{i=J}^N 1/[i log i L(i)]. Parent proves E[Z|F0]≥cS and second moment components: diagonal plus near pairs O(S), far pairs beyond log-gap L(i) O(S²), intermediate strip bounded by sum
```
 C Σ_{i=J}^N (1+log L(i))/[i L(i)(log i)^2].
```
Important refinement: this last sum is O(S), not merely O(1), since (1+log L(i))/log i bounded uniformly for large i (l'=o(1) implies l(s)=o(s) or bounded, hence log L(i)=O(log log i)). Thus
```
 E[Z²|F0]≤ C(S+S²).
```
Conditional Cauchy–Schwarz P(Z>0|F0)≥c² S/(C(1+S)). Let N→∞, and since tail sum S∞→0 as J→∞, the probability of at least one certified interval on the tail is ≥c' S∞. Every such annulus here is ordinary radial interval, contains at least one strictly interior strong cutpoint with x=q i>r, by parent interior-safe choice ℓε>B(k+1). Hence lower (1). Integral test compares S∞ to ∫_J∞ dx/(x log x L(x)); replacing J≈r/q by r changes tail by at most constant factor: integrand monotone and a fixed factor shift of x changes L by bounded ratio (indeed ratio→1), and change variable x↦q x shows the two tails comparable. All bounds used conditional on F0, independent initial on r>2X0.

For upper, if R_*>r then some dyadic shell [2^k,2^{k+1}] with k≥floor(log_2 r) contains a cutpoint. For r>4X0 and sufficiently large, parent finite-side bound gives event probability ≤C/[k L(2^k)] and union bound gives sum over k≥floor(log_2 r), comparable to the same J_L tail by monotone integral test with s=log x. If only r>2X0, the one or two boundary shells for which 2^k≤2X0 can be bounded by pointwise first moment ≤C/L(2^k); this would not give the required tail order uniformly near such initial states. Instead cover radii≥r by shells [r 2^j, r 2^{j+1}], j≥0, using the clustering proof's real x version (integer x is inessential, use y regularly spaced integers as in strict-overshoot reconstruction; for large r, x>2X0 holds in every shell). Their sum ≤C∑_{j≥0} [log(r2^j) L(r2^j)]^-1, comparable to J_L tail even including the first term. Indeed l' bounded and l≥1 give l(s+log2)≤C l(s) and (s+log2)≤C s, so each summand comparable to integral over [s,s+log2]. This proves uniform conditional upper on {r>2X0}. The last point is included as usual with convention 0 if C empty. For γ>1, substitution s=log x then u=log s evaluates exactly ∫_r∞ dx/[x log x(log log x)^γ]=(log log r)^{1−γ}/(γ−1). Tail integration gives the claimed loglog moment phase for each fixed initial state.

Count upper γ>1: let C_k count cutpoints in half-open dyadic shell. Pointwise upper escape bound C/(x L(x)) and uniformly locally finite X imply E[C_k|F0]≤C/L(2^k) for all sufficiently large k, independent X0 (no cutpoints below X0). For k large with 2^k>2X0, parent occurrence bound P(C_k>0|F0)≤C/[k L(2^k)]. For others at most two potentially occupied shells intersect [X0,∞) with 2^k≤2X0. For threshold K≥3, first-group expected count up to shell K is ≤C[1+Σ_{k≤K}(log k)^−γ]≤C K/(log K)^γ, by splitting k≤sqrt K and k>sqrt K (finitely many small k absorbed). Late-shell occupancy probability ≤CΣ_{k>K} [k(log k)^γ]^-1 ≤C(log K)^{1−γ}, plus at most two exceptional late shells bounded by E C_k≤C/(log K)^γ. Conditional Markov on first-group count and union bound for existence in late group give P(C≥t|F0)≤C K/[t(log K)^γ]+C(log K)^{1−γ}. Choose K=ceil t (enlarge small t constants). Integrate logarithmic tail for moment statement. No comparison between last radius and number of cutpoints used for a lower count bound.

This companion depends fully on parent phase proof plus source cutpoint mechanism; two independent mathematical audits of both parent and companion passed. No new exact leading constant or unbounded-increment claim.