# Short-block killed polynomial endpoint lower and near-wall return (nonreversible)

December 22, 2026. This proves the lower heat estimates needed for the 4318-style strong stationary logmass tail under centered bounded aperiodic skip-free or finite-range tilted laws. It avoids relying on fixed-diffusive exit-density absolute errors at a short-time rare event, or on a KMT coupling uniform under varying tilt. Assumptions: integer centered bounded increments, variance>0, strongly aperiodic (in our application support includes 0,+1), reverse walk as transpose; rough sup norm of increments R<∞. Use independently audited compact-interior target killed LLT (5) from [kernel-flux.md](kernel-flux.md), valid for walk and reverse. Specifically at a local scale ℓ→∞, interval width between cℓ and Cℓ, elapsed integer time r/ℓ² in a fixed positive compact interval, and both start/target at least c'ℓ from its endpoints, killed point probability ≥c''/ℓ uniformly. Indeed (5) gives L^-1 times continuous strictly positive Brownian killed heat density with error o(L^-1); choose L=ℓ, all parameters compact. This LLT is only invoked at interior fixed-diffusive scales; chaining below pays the polynomial rare-event cost multiplicatively.

## 1. Single-block inward escape and interior band lower

Let ℓ large integer, r integer with r/ℓ²∈[c_r,C_r] fixed constants. Actual integer interval (a,H) has width ≥10ℓ. For any interior point x, define z=clamp(x,a+2ℓ,H−2ℓ), and B(z)={integer y: |y−z|≤floor(ℓ/8)}. Then uniformly x and y∈B(z),
 p_r^{a,H}(x,y)≥c/ℓ²,
 and ∑_{y∈B(z)}p_r^{a,H}(x,y)≥c/ℓ.
Same for reversed walk.

Proof: choose ε>0 small fixed depending on R and c_r. If x distance≥εℓ from both walls, place a local integer subinterval inside actual interval containing both x and B(z), with width between cℓ,Cℓ and distances of x and all target sites at least εℓ/4. This is feasible since |x−z|≤2ℓ and band centers at least2ℓ from true walls: take endpoints at least εℓ/4 away, capped at actual walls (which have sufficient margin). Interior LLT gives stronger ≥c/ℓ.

If x within εℓ of a wall, reflect coordinates if that is upper wall, so distance d≥1 to chosen wall. Consider walk in (0,m0), m0=ceil(2εℓ), stop τ on first crossing either endpoint (overshoot≤R). No remote actual wall can be reached inside this interval. Let A be inward exit at ≥m0. Optional centered position at bounded-interval exit yields d=E S_τ≤P(A)(m0+R), since other exit≤0. Hence P(A)≥d/(m0+R). Also quadratic f(v)=v(m0−v) has exact drift −σ² until stop. Exit f≥−R(m0+R), so Eτ≤C(d+1)m0 (use d≥1; integrability from a fixed positive-probability run crossing interval; or truncate and monotone). Thus
 P(A,τ>r/4)≤4 Eτ/r ≤C d m0/r.
Its ratio to d/(m0+R) at most C m0(m0+R)/r ≤C' ε² for large ℓ. Choose ε small enough to make ≤1/2 uniformly r∼ℓ². So P(A,τ≤r/4)≥d/[2(m0+R)]≥c d/ℓ. On this early inward exit position x' at distance m0+O(R) from wall; remaining t=r−τ∈[3r/4,r] is still fixed diffusive at scale ℓ. The local subinterval from chosen wall to inward distance 4ℓ contains x' and all target B(z) centered at distance2ℓ, with normalized positive endpoint margins uniformly at least ε. Its killed LLT gives p_t(x',y)≥c/ℓ. Strong Markov gives p_r(x,y)≥c d/ℓ² ≥c/ℓ²; summing the band gives ≥c d/ℓ≥c/ℓ. Overshoot allowed on both walls, no skip-freeness needed in this lemma. Reverse increments centered with same bounds; identical proof.

## 2. Uniform short-block polynomial lower

Let t range [c_t L²/ln L,C_t L²/ln L] with fixed 0<c_t≤C_t (the old time t0=floor(L²/(B ln L)) and [t0,2t0] fit, B fixed arbitrarily large), width D=H−a∈[c_D L,C_D L]. For any interior integer x,y,
 [
 p_t^{a,H}(x,y)ge L^{-C_*}
 ]
for large L, constant model/parameters dependent.

Partition t into m=ceil(A ln L) consecutive blocks of integer lengths floor(t/m) or ceil(t/m), A fixed positive; all r∼L²/(ln L)². Choose common ℓ=floor(sqrt(t/m)), so every block r/ℓ²∈[1/2,2] eventually and D≫ℓ. Choose m−1 integer band centers z_1=clamp(x,a+2ℓ,H−2ℓ), z_{m−1}=clamp(y,a+2ℓ,H−2ℓ), intermediate centers by integer-rounded linear interpolation. All stay [a+2ℓ,H−2ℓ]; adjacent separations ≤D/(m−2)+2≤Cℓ because D/sqrt(mt) bounded. Let B_i=B(z_i).

First block by §1 lands in B_1 with probability ≥c/ℓ. Each middle block from any point in B_i to every site in B_{i+1} has killed transition ≥c/ℓ: enclose the two bands in a local subinterval from the smaller center minus ℓ to the larger plus ℓ (integer rounded), width ∈[2ℓ,Cℓ] entirely inside actual interval with both band margins≥cℓ. Interior LLT applies r∼ℓ². Sum over B_{i+1} to get per-block probability ≥c. Last block from any point of B_{m−1} to exact y has point probability ≥c/ℓ² by applying §1 to reverse walk started at y, because killed transition matrices transpose. Compose via Markov property:
 p_t(x,y)≥(c/ℓ)c^{m−2}(c/ℓ²)=c^m ℓ^-3≥L^{-C_*},
absorbing tiny fixed c and m≤A ln L+1. This is a genuine multiplicative lower at a rare short block, uniform both near-wall and bulk x,y. No subtraction of a fixed-diffusive LLT absolute error relative to L^-C_*.

## 3. Fixed-distance near-upper return on all needed residual times

Let t∈[C log L,2t0] with t0 as above, and width D≥c_D L. Start x=H-j and target y=H-d for fixed positive integers j,d in a fixed finite range (e.g. j=d=2, or j,d∈{1,2,3}). Split t into three durations r1,r2,r3∼t/3, let ℓ=floor(sqrt(t/3)). Then D≫ℓ uniformly as L→∞ and ℓ→∞ even at t=C log L. Common band B centered at H−2ℓ, width ℓ/8 lies away from both walls. From x forward and y reverse, the boundary escape proof in §1 (retain factor j or d) gives
 ∑_{z∈B}p_{r1}(x,z)≥c j/ℓ,   ∑_{z'∈B}p^*_{r3}(y,z')≥c d/ℓ.
Middle block for any z,z'∈B has killed transition ≥c/ℓ by local interior LLT in interval around band wholly inside true strip, times r2∼ℓ². Thus
 [
 p_t^{a,H}(H-j,H-d)
 ge rac{c}{ell}left(sum_{zin B}p_{r1}(x,z)ight)
         left(sum_{z'in B}p_{r3}(z',y)ight)
 ge c j d (t+1)^{-3/2}.
 ]
No parity restriction (aperiodic LLT), and remote lower wall incurs no additional error because entire construction uses near-upper subinterval of size O(√t) except the first stopped escape also there. This is the summable endpoint lower for amplified top descendants in 4318.

## 4. Consequence for strong logmass tail

Old 4318 high-mass short-block argument needs only endpoint expectation β^{x-y} times polynomial killed kernel lower to fixed target one below upper wall, with D∼L,t0∼L²/(B ln L); §2 supplies it. MRCA second moment summable or even O(t0) times first moment relies on bounded offspring and endpoint expected suffix ≤β^{child−target} bounded if child below upper wall. It holds for upward skip-free +1 (and bounded overshoot if wall-target fixed). Thinned high-mass seed union probability gain exponential in initial logmass as before; choose initial threshold A l large enough to dominate new polynomial constants. Uniform top amplification (positive growth, nonempty) and §3 near-wall return for independent heirs over residual r∈[C log L,2t0] give all-start front lower with polynomially high probability. Cap safety uses additive martingale as before, with max negative step R times log growth stage, still O(logL). Thus the existing strong stationary mass block contraction and front confinement can use these exact lower estimates. No uniform constants across changing λ/step law assumed.

The proof is independent of special parity/nonreversible spectral expansions and only uses local compact-interior killed LLT at scales ~√single-block time (not the rare entire short endpoint). Independent cold audit passed.
