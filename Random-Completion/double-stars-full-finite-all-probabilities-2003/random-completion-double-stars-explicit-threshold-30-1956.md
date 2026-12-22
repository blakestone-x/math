# Explicit complete all-p double-star theorem for n=a+b≥30; reduction of all remaining sizes to balanced boundary
Dec22. **Candidate major theorem** (cold audit requested): Every double-star with m=n+1≥31 edges, arbitrary imbalance a,b≥1, every graphon, every p∈(0,1), satisfies exact ZWW gain and equality iff optimal regular. This replaces the earlier nonexplicit large-double-star threshold 1641 with the evaluated threshold 31, through a structurally different finite endpoint + boundary optimization proof. For every n≥2, the entire finite arbitrary-imbalance positive-p scalar boundary inequality reduces to the single balanced continuous exponent k=n/2 boundary, even if n odd. Remaining n2..29 finite balanced boundary tests are not yet certified. No claim full arbitrary-size family until those done. Dependencies: audited 1935 strict finite endpoint pair, 1939 exact all-p reduction, universal small-q 1757, primary ZWW arXiv:2612.25514v1.

## 1. Scalar boundary reduction already audited
1939: for q=1−p, r=q^(1/n), c=r^(n+1), h=1−c, f_c(v)=h+cv, J_c(v)=h+c v^(n+1)−f_c(v)^(n+1), pair H_c=J_c(t)/t+J_c(s)/s−cD(t,s)+rD(f_t,f_s).
Fixed t,s derivative of H_c/c = nonpositive by exact 1935 endpoint pair identity, for t,s≤tmax(c)=(1-c)/(r-c). Thus integrate up to c=1 or first degree boundary max(t,s)=tmax(c*), c*≥c (so q*≥q). Only boundary criterion remains:
 B_{a,b,p}(y)=[y(z^a−y^a+z^b−y^b)+p(1−y)z^n]/(1+y)≤Λ_m(p),
 y∈[0,1], z=p+qy. Strict boundary plus strict derivative gives pair strict except t=s=1. For q≤1/(2m) original full conjecture already solved 1757, so only need prove boundary for q≥1/(2m). At y=0, B=p^m<Λ for p,q∈(0,1); at y=1 B=0. At normalized p0 boundary strict from 1935 (and for real balanced exponent from its hyperbolic argument, which uses no integrality of a=b=n/2).

## 2. Reduction of arbitrary imbalance to balanced real exponents
Fix q,p and 0<y<1. Let u=−log y, z=p+qy, θ=−log z/u∈(0,q), λθ=−log θ/(1−θ), L(θ)=(1−θ) θ^(θ/(1−θ)). Fθ(w)=e^(−θw)−e^(−w), max Lθ at λθ; second derivative≤0 on [0,2λθ]. Let τ=tanh(u/2)=(1−y)/(1+y).
Then
 B_{a,b,p}=(1−τ)[Fθ(a u)+Fθ(b u)]/2 + τ p z^n.
If n u≤2λθ, concavity gives upper bound by B_bal=(1−τ)Fθ(nu/2)+τ p z^n, exactly the boundary with a=b=k=n/2 real.
If n u≥2λθ use R(u)=(1−τ)Lθ+τ P(u), P=p z^n. We prove R nonincreasing throughout this tail.

Let s=q e^(−u)/(p+q e^(−u))=q y/z, θ average of s(t) on [0,u]. Then θ'=(s−θ)/u, (log Lθ)'=λθ(θ−s)/(u(1−θ)). Set v=P/Lθ∈[0,1] in tail because z^n≤exp(−2θλθ) and p≤1−θ. Direct derivative:
 R'/[(1−τ)Lθ] = (log Lθ)' − A(1−v)−B v,
 A=(1+τ)/2=1/(1+y), B=n q(1−y)/(2z)=n(q−s)/(2p).
Bound (log Lθ)'≤A: write v0(t)=s(t)(1−s(t)), θ−s(u)=u⁻¹ ∫_0^u t v0(t)dt. Log derivative of v0≤1: the weighted t-mean under v0 on [0,u] is at most that under e^t, namely u ψ(u), ψ(u)=e^u/(e^u−1)−1/u, by monotone likelihood-ratio order (or Chebyshev with decreasing density ratio). Average v0≤θ(1−θ) by concavity. Therefore derivative log Lθ≤[θ(−logθ)/(1−θ)]ψ(u)≤ψ(u)≤1/(1+e^(−u))=A; last equivalent to 1/u≥1/sinh u.
Also tail λθ/u≤n/2 gives (log Lθ)'≤(n/2)(θ−s)/(1−θ)≤n(q−s)/(2p)=B. Thus R'≤0.

The ratio nu/λθ strictly increases from0 to∞. Indeed log derivative of λθ in log u is (1−s/θ)[1/(−logθ)−θ/(1−θ)]∈[0,1), since −logθ≥1−θ and <(1−θ)/θ, with strict factors. As u→∞, θ∼−log p/u so λθ=O(log u). Hence unique transition u0 with nu0=2λθ(u0). In tail B≤R(u)≤R(u0)=B_bal(u0). In head B≤B_bal(u). Consequently to prove entire boundary for arbitrary a,b it suffices prove B_bal≤Λ at all y, where a=b=n/2 real. No assumption that maximum actual imbalance is balanced at each y in tail; transition comparison suffices.

## 3. Necessary conditions at hypothetical balanced maximum exceeding scalar optimum
For fixed n≥30, optimize B_bal/Λ across p∈[0,1−1/(2m)] and y∈[0,1]. At p=0 interpret normalized endpoint ratio, continuous by integral difference quotient for real k≥1 and scalar formula; strictly <1 all y from boundary p0 pair inequality (first degree=1 differs ρ0), including y=0 and1. At y=0 p>0, B=p^m<Λ; at y=1 B=0. Thus if maximum >1, it occurs p>0, 0<y<1, y derivative zero, p derivative ≥0 (if p is right endpoint, inward derivative implies slope from left nonnegative, else zero).

Write k=n/2, N=(1+y)B=2y(z^k−y^k)+(z−y)z^n, W_n=(z−y)z^n/N. For partial derivatives treating y,z independent, fixed-p condition is B_y+q B_z=0. Euler homogeneity on the two summands of N (degrees k+1 and n+1=m) gives
 p B_z/B=m−k(1−W_n)−y/(1+y).
Scalar derivative Λ'=m(1−ρ) z_*^n, Λ=p z_*^n, ρ=r z_*, z_*=p/(1−qr). Nonnegative p derivative of ratio gives
 m(ρ−y)≥(1−y)[k(1−W_n)+y/(1+y)]>0.
So y<ρ. Since B>Λ and z<z_*,
 W_n=(z−y) z^n/[(1+y)B] < (1−y)/(1+y)=τ.
Substituting k=n/2 yields ρ−y > y(1−y)/(1+y), equivalently 2y/(1+y)<ρ and y<y_b=ρ/(2−ρ).

Let Λ_k denote same scalar maximum for real exponent k>1. Then h_k(y)=z^k−y^k≤Λ_k, and Λ_k≥Λ_m (derivative below establishes monotonicity). Also z≤z_b=p+qρ/(2−ρ)<z_*.
Since B =w h_k(y)+(1−w)p z^n, w=2y/(1+y)<ρ, and p z_b^n≤Λ_m≤Λ_k, we get the necessary upper
 B≤ρ Λ_k+(1−ρ)p z_b^n.
Thus it suffices show this is ≤Λ_m for all n≥30, q≥1/(2m).

## 4. Explicit inequality for n≥30
Set ℓ=−log q, w=ℓ/n, r=e^(−w), c=qr, U=1−ρ=(1−r)/(1−qr), λ=ℓ/p, R=Λ_k/Λ_m. Then
 z_b/z_*=(1-c)+c/(1+U)=1−cU/(1+U).
The desired bound is equivalent to
 (1−U)(R−1)≤ U[1−(1−cU/(1+U))^n].
Put X=c n U/(1+U)≤q λ≤1; since qλ=ℓ/(exp ℓ−1), actually X≤β(ℓ)=ℓ/(e^ℓ−1). The RHS ≥ U(1−e^−X).

Quantify scalar ratio: For real s>0, log Λ_{s+1}=log p−s h(ℓ/s), h(t)=log[(1−q e^−t)/p]. Then −derivative in s = h−t h' = ∫_0^t z q e^−z/(1−q e^−z)^2 dz ≥0 (monotonicity in exponent) and ≤ (q/p²)t²/2. Integrate s∈[k−1,n]:
 log R ≤ [qℓ²/(2p²)](1/(k−1)−1/n) = q λ² (n+2)/(2n(n−2)).
Since √q λ=ℓ/[2sinh(ℓ/2)]≤1, logR≤(n+2)/(2n(n−2)), and R−1≤e^{logR}logR.
Also λ/n=U[w/(1−r)]/(1−qU), qu≤qλ/n≤1/n, w/(1−r)≤e^{w/2}.
Thus (using 1−U²≤1)
 (1−U)(R−1)/(U X)
 ≤ K_n exp(2ℓ/n),
 K_n=(1/2)(1−1/n)^−2 (n+2)/(n−2) exp((n+2)/(2n(n−2))).
By q≥1/(2m), ℓ≤log(2(n+1)). K_n decreases in n and log(2(n+1))/n decreases. For n≥30, compare partition:
 ℓ∈[0,1/5]: upper≤K_30 exp(2/150)<.6317, lower (1−e^−β)/β≥1−e^−1>.6321.
 ℓ∈[1/5,4/5]: upper≤K_30 exp(8/150)<.6575, lower≥(1−e^−β(.2))/β(.2)>.6584.
 ℓ∈[4/5,2]: upper≤K_30 exp(4/30)<.7122, lower≥(1−e^−β(.8))/β(.8)>.7344.
 ℓ≥2: upper≤K_30 exp(2log62/30)<.8207, lower≥(1−e^−β(2))/β(2)>.8586.
All decimal inequalities have slack and can be checked by rational Taylor estimates for exp/log (or interval arithmetic). β decreasing, (1−e^-x)/x decreasing, so bounds valid. Hence
 (1−U)(R−1)< U X(1−e^−X)/X=U(1−e^−X)
for every q in regime. Contradicts necessary maximum >Λ. Thus B_bal≤Λ for all y,n≥30,q≥1/(2m). The same argument rules out equality at y interior positive p: if B/Λ=1 is a maximum, w_n<τ still strict (y<ρ), and final strict bound contradicts. At p0 strict separately. Therefore strict boundary.

Combine balanced reduction, all-p derivative reduction and universal q≤1/(2m): exact ZWW for every finite double-star m≥31, all p and arbitrary W, strict irregular and equality iff optimal-degree regular. This is explicit constant, no asymptotic subsequences.

## 5. Finite residual
For n=2..29 (and q≥1/[2(n+1)]), suffice certify single balanced real exponent k=n/2 boundary:
 (1+y) p^(n+1) − (1−r^(n+1))^n [2y(z^(n/2)−y^(n/2))+(z−y)z^n] ≥0
with r=q^(1/n), p=1−r^n, z=p+r^n y, y∈[0,1], r∈[(2m)^−1/n,1], p>0. For even n polynomial; for odd n set y=x², z=v² and eliminate via v²=1−r^n+r^n x², v≥0. Exact QE or rational Bernstein/SOS certificates suffice. Need strict except trivial r=1 endpoint polynomial and y boundaries if required (original normalized endpoint strict known). Numerical tests not proof. This is a finite 28-test family, much smaller range than arbitrary eventual m0. Cold audit requested of all above, especially global maximum derivative, strictness and n30 comparison table.