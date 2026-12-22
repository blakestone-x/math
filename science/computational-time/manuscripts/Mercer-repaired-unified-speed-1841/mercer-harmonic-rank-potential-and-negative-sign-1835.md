# Harmonic-rank potential criterion and strict negative speeds for Mercer counterexamples
Dec22 18:35 UTC. Separate optional strengthening of audited manuscript 1830. Main counterexamples only need upper speed→nonpositive. Here show negative sign for large N, and continuum harmonic potential sufficient obstruction. Fresh audit required; no changes to main published manuscript, 

## 1. General finite-N harmonic bounds and a negative drift witness
Use notation of 1830: harmonic w_i>0 normalize sum1, w_{i+1}/w_i=((N−i)F_i)/(i(1−F_i)), f=Σw rank, jump conditional drift zero. Brownian decomposition f=w1Σy+ΣΔw_i T_i (top N−i sum). T_i convex, conditional Brownian expected increment nonnegative bounded above by CN√d over interval duration d. Thus v≤C N^{3/2}S_+, S_+=Σ(Δw_i)_+; by reflection v≥−C N^{3/2}S_−.
For either explicit counterexample of 1830, choose ρ=4ε for Conj12 or ρ=ε for Conj14. Lower n0 ratios≤ρ, upper weights≤C_ε w1 e^-2N (bound BEFORE normalizing w1, established via ratios). Hence 1=Σw_i≤w1[(1−ρ)^−1+C_ε N e^-2N] and w1≥(1−ρ)/2 for N large, w1−w2≥(1−ρ)^2/2. Also S_+≤C_ε N e^-2N. 
Now use min tie after rank event. Each event parent rank1 and victim rank J≠1 with conditional probability (1−p1)/N, where p1=F(1/N)≤4ε/N for large N. On that event there are at least two particles tied at the minimum (old min label remains and its clone takes victim). Over the next Brownian interval length d, conditional min increment has expectation ≤E min(B1(d),B2(d))=−√(d/π), by considering just those two independent Brownian paths; no assumption on other particles. Therefore the expected increment of T_1=Σpositions−min is at least √(d/π). Its negative coefficient w2−w1 is bounded ≤−c fixed. All other negative coefficients can be discarded in upper bound. 
Condition full Poisson schedule through horizon t, independent Brownian and rank marks. Each Brownian interval following an event has probability (1−p1)/N of this min tie, conditional on past schedule and state before preceding replacement. At initial interval no tie required. Consequently
 E f(t)−f(0)≤CN S_+ E∑all intervals √d − [(w1−w2)(1−p1)/(N√π)] E ∑post-event intervals √d.
For the second sum it suffices to count complete interevent intervals with length in [1/N,2/N] and starting event time ≤t−2/N. By Poisson independent future after a point (or Campbell), expected number is N(t−2/N)_+ (e^-1−e^-2), each contributes ≥1/√N. No overlapping-independence assumption needed; linear expectation. Thus after divide t and t→∞, v≤C N^{3/2} S_+−c (w1−w2)(1−p1)/√N. Using weight bounds,
 v_N≤−c'/√N for all sufficiently large N.
This is a strict negative sign, not a nonzero negative limiting speed. It further supports refutations and does not affect their proof.

## 2. Continuum harmonic potential criterion
Assume continuous density ψ with F(x)∈(0,1) for x∈(0,1), and positive leftmost victim probability at each fixed N (sufficient for speed existence 1830). Suppose the logarithm of
 R(x)=(1−x)F(x)/(x(1−F(x)))
has at most logarithmic absolute growth near endpoints, e.g. two-sided polynomial bounds on F(x) near0, 1−F(x) near1. Define continuous potential
 A(x)=∫₀ˣ ln R(u)du, A_*=max_{x∈[0,1]}A(x).
Then uniformly over grid indices j,
 (1/N) ln(w_j/w_1)−A(j/N)→0.
Proof: on compact interior ln R continuous ⇒ uniform cumulative Riemann sums. Near endpoints bound each absolute term by C(1+|ln(i/N)|+|ln(1−i/N)|); factorial estimates give uniform endpoint mesh sum O(η(1+|lnη|)+lnN/N), same endpoint integral. Send η→0. Normalization gives (ln w_1)/N→−A_* by max plus logN envelope. Hence uniformly (ln w_j)/N→A(j/N)−A_*.
Positive differences are possible only at i/N with F(i/N)>i/N, equivalently R>1. If
 sup_{x∈ closure{F(x)>x}} A(x)<A_*,
then S_+≤N exp(−cN), and v≤C N^{5/2} exp(−cN) by harmonic bound. Empty set gives S_+=0 and v≤0 exactly. Reflected version with F<x yields lower bound −exp small if sup of potential there below maximum; reflection sends w_i to reversed weights. These are sufficient global potential conditions; no necessity or full magnitude classification claimed.

As an illustrative single-crossing case, suppose F<x on (0,a), F>x on (a,1), with ψ(0)<1 strictly, ψ positive on each endpoint neighborhood except possible zeros at the endpoint itself, and polynomial tail sizes. Then A decreases to a and increases after a. If A(1)<0, maximum A*=A(0)=0 and the positive-ratio region [a,1] has max A(1)<0, so limsup v≤0; also ψ(0)<1 gives lower ratios ≤ρ<1 on a fixed bottom interval, while all remaining weights exponentially small relative to w1 (potential strictly below zero). Therefore w1−w2≥c as above and strict negative sign v_N≤−c/√N follows. If A(1)>0, reflect and under corresponding strict ψ(1)<1 with reflected endpoint polynomial conditions obtain strict positive sign v_N≥c/√N. Note a zero endpoint still allows positive probability to kill the leftmost rank bin if density positive right of it, so fixed-N reset theorem valid. These sign bounds do not determine limiting velocity magnitude and do not apply when potential maxima tie or occur at interior increasing/decreasing transition. Main explicit attenuation proof is independent of this potential asymptotic. 
