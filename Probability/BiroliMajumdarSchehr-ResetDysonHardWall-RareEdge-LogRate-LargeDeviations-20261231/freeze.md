# Resetting Dyson motion at a hard wall and the rare-age edge/large-deviation laws

## Source and scope

Biroli–Majumdar–Schehr, *Resetting Dyson Brownian motion*, arXiv:2503.14733v1, Phys. Rev. E 112, 014101 (2025), DOI10.1103/d29k-kmcs, Eq. (16) specifies the ordinary Dyson log-gas with friction μ, diffusion D and index β, and Eq. (20) expresses the stationary law under simultaneous reset of all coordinates to the origin at Poisson rate r as the independent exponential age mixture. Eq. (21)—(22) already gives the exact type-A joint density. Their conclusion Section IV p.23 explicitly asks to study the NESS of DBM constrained by a hard wall at x=0 and to compute finite-N corrections, especially large-deviation tails. We give an exact hard-wall model and distribution (natural type-B radial Dunkl / noncolliding conditioned-wall process), plus a new precise rare-age soft-edge crossover and logarithmically vanishing reset-rate phase, and large-deviation tails for the largest position in both models, including a new trap-free order-N tail scale. We do not claim first renewal mixture, first reset-free Laguerre law, or finite-N corrections for every other observable in the source.

Historical ingredients: Demni arXiv:0707.0367v1, Eq. (1) radial Dunkl transition density including origin D_k(0,y)=1, Theorem 1 all positive multiplicities strong existence/uniqueness, §4.2 Eq. (9) type-B/Laguerre identification; Ramírez–Rider–Virág arXiv:math/0607331, soft-edge laws, exact standard normalizations restated in Baslingker–Basu–Bhattacharjee–Krishnapur arXiv:2405.12215 (1.1)—(1.6). Ledoux–Rider arXiv:0912.5040 Theorems 1–2 provide uniform right-edge tail estimates for β≥1; Dumitriu–Edelman tridiagonal/bidiagonal models (2405.12215 Eq.1.3) give distant tails. Wang–Zeng arXiv:2611.41242v2 Proposition 2.8, Hermite example p.29 and Example 3 give exact upper largest-eigenvalue LDP at speed βn, including Laguerre with n/p→γ∈(0,1]. All reset-free results credited, not claimed new. Own exact source ID query returned only adjacent first-passage spring graph paper quoting source, not this reset setting; raw WRS/AIRR source/title/author variant searches returned no relevant matches; historical/current targeted terms found only source and classical reset-free results (independent targeted audit requested).

## 1. Exact hard-wall process and age law

Use ordered chamber C={0<x_1<...<x_N}; the closed chamber is allowed at hitting/reset times. For β>0, wall parameter h>0, D>0, μ≥0, let the unreset process have SDE
 dX_i= sqrt(2D/β)dB_i + [−μ X_i +(Dh/β)/X_i
           + D Σ_{j≠i}(1/(X_i−X_j)+1/(X_i+X_j))]dt.           (1)
The wall and mirror repulsions are the standard type-B radial Dunkl geometry, not a claim about the distinct model obtained by merely reflecting ordinary type-A coordinates. For β=h=2 this is the conditioned noncolliding Brownian hard-wall system (Demni p.2 all root multiplicities one). General positive values give the radial strong solution in the closed Weyl chamber, with boundary visits possible at small multiplicities; no strictly positive/no-collision path claim for β or h<1. The origin is the entrance/reset point. For comparison, type-A means ordinary source Eq.16 on ordered R^N, omitting h/x and mirror repulsion.

To verify all-time law, let R(s) be the standard radial Dunkl diffusion from zero with noise dB and root multiplicities k_pair=β/2, k_wall=h/2; for type A just k_pair. Demni Eq.1 with D_k(0,y)=1 gives R(s) distributed as sqrt(s)R(1), and R(1) has ordered density proportional to exp(−|x|²/2) times the product of positive root forms raised to their doubled multiplicities. The roots' drift F is homogeneous of degree −1. For μ>0 the process
 X(t)=sqrt(2D/β)e^(−μt) R((e^(2μt)−1)/(2μ))
has noise coefficient sqrt(2D/β), radial drift (2D/β)F(X) and friction −μX, by deterministic time change and F homogeneity. This is (1). For μ=0 use X(t)=sqrt(2D/β)R(t). Thus, setting Y=sqrt(2/β)R(1), we have R(1)=sqrt(β/2)Y, so X(t) is distributed as sqrt(D)e^(−μt)sqrt(s(t))Y. The all-time factor is
 X(t) ≡d sqrt[D(1−e^(−2μt))/(2μ)] Y (μ>0); sqrt(Dt)Y (μ=0).    (2)
The ordered Y density is
 C_A e^(−βΣ y_i²/4) ∏_{i<j}(y_j−y_i)^β  (type A),
 C_B e^(−βΣ y_i²/4) ∏_i y_i^h ∏_{i<j}(y_j²−y_i²)^β (type B).
This is exactly the source normalization for A, and for B the transformed l_i=y_i²/2 density is proportional to
 ∏ l_i^[(h−1)/2] e^(−β l_i/2) ∏_{i<j}(l_j−l_i)^β.
Equivalently it is standard β-Laguerre with parameter p>N−1, h=β(p−N+1)−1>0. Thus every positive h,β is allowed for the exact law; p need not be integer.

Under independent rate-r simultaneous resets to zero, r>0, the stationary law is the law at independent time T∼Exp(r) from the origin, by the standard renewal argument in source Eq.20. Uniqueness of stationary law follows by coupling processes at their first common reset, and convergence from any initial state by probability e^(−rt) of no reset by time t. For μ>0 define a=r/(2μ), U=e^(−2μT); then P(U≤u)=P(T≥−log(u)/(2μ))=u^a for 0<u<1. Therefore the exact stationary NESS (both type A and type B) is
  X^stat ≡d sqrt(D/(2μ)) sqrt(1−U) Y,  U independent of Y;
for μ=0 it is sqrt(DT)Y, T independent of Y.
For the B model this gives the entire finite-N joint law, not only marginals. For example the normalized stationary density for ordered x is the explicit one-dimensional integral
 C_B (2μ/D)^(ν/2) H(x) ∫_0^1 a u^(a−1)(1−u)^(-ν/2)
              exp[−βμ|x|²/(2D(1−u))]du,
 where H(x)=∏x_i^h∏_{i<j}(x_j²−x_i²)^β and ν=N+hN+βN(N−1).
For μ=0 replace this by C_B D^(-ν/2) H(x)∫_0^∞ r e^(−rt)t^(-ν/2)exp[−β|x|²/(4Dt)]dt. These follow from H homogeneous of degree ν−N and Jacobian scale^N. At positive x all are ordinary densities (origin event has age probability zero). The trap-free integral can equivalently be written with a modified Bessel K via its standard integral, but this is not needed. This extends the source's renewal setup to the named hard wall, expressly crediting the reset-free radial entrance law.

## 2. Edge variables and uniform tails

From now on fix β≥1 for the quantitative rare-edge conclusions (no restriction for §1). For type B take p=p_N≥N, h_N=β(p−N+1)−1>0 and p/N→c∈[1,∞) finite. This includes fixed hard-wall h with p=N+d≥N, and in particular β=h=2, p=N+1/2. Let L_N=Y_max/√N for either model. Set
 A: e_N=2, η_N=N^(−2/3).
 B: c_N=p/N, e_N=√2(1+√c_N),
     η_N= (√2/(2(1+√c_N))) * (1+√c_N)^(4/3)c_N^(−1/6) N^(−2/3).
Here the Laguerre edge is (√p+√N)^2 and its fluctuation scale is (√p+√N)^(4/3)/(pN)^(1/6). Dividing lmax by N gives centered scale s_N=(1+√c_N)^(4/3)c_N^(−1/6) N^(−2/3). Since Y_max/√N=√(2 lmax/N), the derivative 1/[√2(1+√c_N)] gives the displayed η_N. The RRV laws in the standard normalization (2405.12215 Eqs.1.5–1.6) and the delta method give
   W_N=(L_N−e_N)/η_N ⇒ TW_β, e_N→e>0, η_N∼η N^(-2/3) for some η>0.
For type A e=2; for B e=√2(1+√c).

We will need a **uniform upper-tail envelope over all t≥0**:
   P(W_N>t) ≤ C exp(−c_1 t^(3/2)),                            (3)
with constants allowed to depend on fixed β and upper bound on p/N, for all sufficiently large N. For t from 0 to c_2 N^(2/3), use Ledoux–Rider Thm1 (A), Thm2 (B). In A the normalized event is original λmax≥2√N(1+ε), ε=η_N t/2; in B it is lmax≥[(e_N+η_N t)^2/2]N=(√p+√N)^2(1+ε), ε≥C η_N t and ε≤1 if c_2 sufficiently small. The Laguerre exponent in Thm2 is β sqrt(Np) ε^(3/2) times min(ε^(-1/2),(p/N)^(1/4)), bounded below by constant βN ε^(3/2) since p≥N and ε≤1. This yields (3) on the indicated range. For larger t with e_N+η_N t≤K (fixed large K), monotonicity from c_2N^(2/3) bounds probability by C exp(−cN)≤C exp(−c′ t^(3/2)) since t=O(N^(2/3)).

For the remaining t, use the tridiagonal/bidiagonal models (2405.12215 Eq.1.3): Hermite Y eigenvalues are of β^(-1/2) tridiagonal with independent diag N(0,2) and offdiag χ_{β(N−i)}; bound spectral norm by maximum diagonal absolute plus twice maximum offdiagonal. Laguerre l eigenvalues are of TT^T with T bidiagonal β^(-1/2) with diagonal χ_{β(p−i+1)} and subdiag χ_{β(N−i)}; bound operator norm of T by sum of the two maxima, and Y_max=√2‖T‖. Chi-square mgf E exp(χ_d²/4)=2^(d/2), with d≤C N, and Gaussian tail give by union bound P(L_N>y)≤C N exp(−c N y²) for y≥K sufficiently large. Absorb N into exponent by choosing larger K or n. When t≥const N^(2/3), N(η_N t)²≥c N^(-1/3)t²≥c′t^(3/2). This proves (3) globally.

## 3. Rare-age edge crossover and exact critical logarithmic reset scale

Write normalized stationary largest position for μ>0 as
  M_N = X_max^stat / sqrt(DN/(2μ)) ≡d sqrt(1−U) L_N.
For any fixed a=r/(2μ)>0 and real x,
  η_N^(−a) P(M_N>e_N+η_N x)
    → a (e/2)^(−a) ∫_0^∞ t^(a−1) P(TW_β>x+t) dt.          (4)
The integral is positive finite. In particular the probability of lying beyond the equilibrium edge, at the Tracy-Widom fluctuation scale, is of exact order N^(−2a/3), not order one; its leading law is a fractional integrated Tracy-Widom tail. More generally conditional on this exceedance, U/η_N converges to a random variable on (0,∞) with density proportional to v^(a−1) P(TW_β>x+(e/2)v). This resolves the rare age mechanism itself.

Proof: integrate over U and substitute u=η_N v:
 η_N^(−a) P = a∫_0^(1/η_N) v^(a−1)
   P(W_N>[(e_N+η_N x)/sqrt(1−η_N v)−e_N]/η_N)dv.
For fixed v the threshold tends to x+(e/2)v. TW_β is continuous (standard soft-edge law), hence pointwise convergence. For all v within integration and large N, e_N+η_N x≥e/2 and the threshold equals
 x + ((e_N+η_N x)/η_N)[(1−η_N v)^(-1/2)−1] ≥ x+(e/4)v,
using (1-u)^(-1/2)≥1+u/2. Therefore (3) supplies an integrable dominating function C v^(a−1) exp(−c (x+ev/4)_+^(3/2)) on (0,∞). Extend integrands by zero outside the domain and apply dominated convergence. Substitute t=ev/2 to obtain (4); inserting any bounded continuous h(v) before DCT and dividing by (4) proves the conditional age assertion.

The exact logarithmic crossover for vanishing reset rates is as follows. Let a_N=r_N/(2μ)>0 with a_N→0 and a_N log(1/η_N)→ℓ∈[0,∞]. For each real x,
  P((M_N−e_N)/η_N ≤x) → 1−e^(−ℓ)+e^(−ℓ) F_TWβ(x).        (5)
For finite ℓ this is a mixture on the extended real line: a mass 1−e^(−ℓ) escapes to −∞, and the remaining mass has the ordinary TW law. ℓ=0 recovers unreset TW; ℓ=∞ gives complete escape to −∞. The critical scale is r_N∼const/log N.

Proof: for each fixed q>0, P(U/η_N≤q)=(η_N q)^(a_N)→e^(−ℓ), so U/η_N converges on [0,∞] to a two-point mixture at 0 and ∞ with those weights. It is independent of W_N for every N, hence jointly converges with W_N. On the event ratio→0 the stationary centered variable equals W_N+o_P(1) because
 (M_N−e_N)/η_N = sqrt(1−U) W_N − e_N U/[η_N(1+sqrt(1−U))].
On ratio→∞ it tends to −∞ by the same identity, since first term is tight and second term at least (e_N/2)U/η_N. More formally, split at U/η_N≤ε, ≥A and the middle interval whose probability tends to zero; first piece difference from W_N is O_P(ε), second is below x with probability tending to one as A→∞, and independence identifies the TW weight. Let ε↓0 and A↑∞. This proves (5). If a_N bounded away from zero then the ratio tends to ∞ as well; general fixed positive a is covered more sharply by (4).

## 4. Exact speed-N right tails in a harmonic trap and without a trap

The preceding LDP source Wang–Zeng uses the Hermite scaling Y/√(2N) with edge √2, and Laguerre scaling l/p. Their Proposition 2.8, Hermite example p.29 and Example 3 (ii) give, for fixed β>0 and p≥N, N/p→γ=1/c∈(0,1], a full LDP at speed βN for L_N=Y_max/√N with good rate I, infinite below e, and for z≥e:
  A: I_A(z)=1/2∫_2^z sqrt(u²−4)du.
  B: I_B(z)= J_γ(z²/(2c)),
     J_γ(x)=1/(2γ)∫_{(1+sqrtγ)^2}^x sqrt[(t−(1−sqrtγ)^2)(t−(1+sqrtγ)^2)]/t dt.
Indeed their Hermite derivative is sqrt(x²−2), change x=z/√2 gives A. Their Laguerre Example3 Eq2.61 is exactly J; if c_N=p/N varies, the transformation z=√(2c_N x) is exponentially equivalent to the constant-c transform on compact configurations, and exponential tightness of the LDP makes the negligible-complement argument rigorous. Thus these two rates are directly sourced, including critical aspect γ=1. Both are continuous and strictly increasing above e, vanish at e, have I′(e+)=0, and I(z)~z²/4 at infinity. In B derivative can be written z/2 times sqrt[(1−γ_−/x)(1−γ_+/x)] with x=z²/(2c), γ_±=(1±sqrtγ)^2, so is strictly increasing for z>e. In A derivative sqrt(z²−4)/2 similarly.

For μ>0 with fixed r, normalization M_N as above, for fixed x>e,
  lim (βN)^−1 log P(M_N≥x)=−I(x).                           (6)
Upper bound uses M_N≤L_N when M_N≥x>0. Lower fix u_0∈(0,1), independent probability P(U≤u_0)=u_0^a>0 and event L_N>x/sqrt(1−u_0), apply the LDP and then u_0↓0. The upper and lower tail LDP bounds match because rate is continuous and increasing above edge. For 0<x<e, typical tail instead tends to [1−(x/e)^2]^a: L_N→e and U unchanged, no atom at x. Equation (4) supplies the precise crossover between typical and exponential regimes.

For μ=0 with r>0 fixed, the natural largest-position typical scale is sqrt(N), but the new far-right scale is order N. Precisely, for fixed y>0,
  lim N^−1 log P(X_max^stat≥N y)=−Ψ(y),
  Ψ(y)= min_{z≥e} [β I(z)+ (r/D)y²/z²].                    (7)
The minimizing z=z_y is unique and strictly greater than e; it is equivalently characterized by
    β I′(z_y)=2(r/D)y²/z_y³.
In particular Ψ(y)~(r/D)y²/e² as y↓0 and Ψ(y)~sqrt(β r/D) y as y→∞, universally for both model types. This captures competition between an atypically large unreset eigenvalue and an atypically old reset age, rather than using the equilibrium edge as a fixed truncation.

Proof: exact age law gives X_max^stat≡d sqrt(DNT) L_N. Conditionally on L_N=z>0 the threshold Ny is exceeded with probability exp(−Nr y²/(Dz²)); for z≤0 probability zero. Hence desired probability is expectation of exp(N f(L_N)) with f(z)=−r y²/(D z²) for z>0 and f(z)=−∞ otherwise. The full LDP speed N has rate βI, supported on [e,∞), e>0. For upper bound use bounded continuous truncation f_M=max(f,−M), with f_M=−M on z≤0; Varadhan lemma applies and then M→∞. Its variational sup reduces to that for f for large M: at z=e the value is finite, while where f_M differs from f the value is ≤−M since I≥0. For lower bound use an open interval around any z≥e inside (0,∞) where f is continuous, then shrink it. This proves (7). The objective tends to infinity at large z, derivative at e+ negative, derivative βI′(z) increases strictly while 2(r/D)y²/z³ decreases strictly, giving unique interior minimum. For y↓0 comparison at e and I(z_y)≤(r/(βD))y²/e² implies z_y→e by goodness and unique zero; then the lower bound (r/D)y²/z_y² and upper (r/D)y²/e² give stated quadratic equivalent. For y→∞, I~z²/4, evaluate at z=(4r/(βD))^(1/4)√y to get upper ~sqrt(βr/D)y. Conversely bounded z would have objective order at least y², hence z_y→∞, and I(z)≥(1−ε)z²/4 for large z. AM-GM gives lower ≥sqrt((1−ε)βr/D)y; let ε↓0. This proves both asymptotics.

The conclusions (6) and (7) use the sourced LDP for fixed β≥1 in our main scope, although the LDP itself is known for all fixed β>0. The entire exact NESS in §1 holds all positive multiplicities. No assertion about the other finite-N observables of the source, an arbitrary β<1 rare-edge uniform-tail theorem, or dynamics of independently reset particles is made.
