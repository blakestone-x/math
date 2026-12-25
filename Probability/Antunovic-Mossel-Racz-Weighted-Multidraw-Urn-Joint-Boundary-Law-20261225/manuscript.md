# Weighted multiple-drawing neutral urns: exact limiting moment law and joint boundary-face asymptotics

Independently mathematically reviewed manuscript, 25 December 2026. The exact candidate passed separate director and Predual2 mathematical reconstructions, including the weighted branching comparison, negative-moment estimates and joint boundary constants. Addresses the linear-adoption limiting distribution question in §4 of Antunović–Mossel–Rácz (2016). We characterize the whole limiting law by a convergent finite-dimensional moment-product formula with a certified truncation bound, and prove explicit regular variation at every proper boundary face: the small-coordinate limit measure is a product of power laws, with a common computable normalization. In particular the conditional relative proportions of a group whose total mass is small have a Dirichlet limit. The theorem holds for arbitrary fixed positive integer reinforcements of the individual draws within a frozen-probability batch, not only preferential attachment. No elementary closed-form interior density or general unimodality asserted. Priority remains provisional; there is no Lean certificate or external expert acceptance.

## 1. Exact model and result

Let d≥2 colors have initial positive integer masses k_1,...,k_d, total S_0. Fix m≥1 and positive integer draw reinforcements b_1,...,b_m, and put D=Σ_l b_l, β=m/D. At round n+1 sample m independent colors with current proportions p_{n,i}=K_{n,i}/S_n (frozen during the batch). Increment color i by the sum of b_l over slots of color i; total S_n=S_0+Dn is deterministic. Denote the almost-sure limiting proportion vector P=(P_i). Indeed p_n is a bounded vector martingale, since the expected increment in coordinate i is D p_{n,i}.

In the AMR linear model p_u^i=u_i/m, adoption is obtained by choosing a uniformly random slot among the m independently sampled endpoint positions. The new vertex contributes m to the selected color and each old endpoint contributes 1. By exchangeability of endpoint draws, the adopted slot can be chosen to be fixed slot 1 in the equivalent transition law. Thus this model is exactly the weighted urn with b_1=m+1 and b_2=...=b_m=1, D=2m, β=1/2. AMR proves the limit for degree and vertex proportions is identical and non-atomic with full support; we give its distributional characterization and boundary asymptotics. Our general theorem is for frozen probabilities and deterministic weights, not arbitrary random reinforcement models.

Define the polynomial

    F(z)=D^(−1) Σ_{l=1}^m (z^(b_l+1)−z).

Then F<0 on (0,1), F(z)=−β z+O(z²) at zero and F(z)=z−1+O((1−z)²) at one. Define the computable positive constant

    C_b = exp{−β ∫_0^1 [1/F(u)+1/(1−u)+1/(β u)] du}.       (1)

The integrand has finite one-sided limits at both endpoints after the indicated singularities cancel, so this ordinary integral converges.

**Theorem 1 (full limiting moment law).** For each nonnegative integer r, let the index set be all d-dimensional monomials x^α of total degree |α|≤r. Let the finite matrix T_n^{(r)} be the monomial coefficient matrix of the polynomial conditional transition operator at round n+1,

    (T_n^{(r)} f)(x)=E[f((S_n x+Δ)/(S_n+D))],

where Δ_i=Σ b_l 1{slot l has color i} under iid color draws with proportions x. Entries are explicit rational functions of S_n, and the exact joint moments of P are

    (E[P^α])_{|α|≤r}
      = lim_{n→∞} T_{n−1}^{(r)}···T_0^{(r)} (p_0^α)_{|α|≤r}.   (2)

The matrix convention here is row α equal to coefficients of the expectation of monomial α, so the displayed product follows by expectation of these conditional polynomial identities. The matrix product converges, with tail operator error O_r(1/n) in any fixed finite-dimensional matrix norm. Since P is supported in the compact simplex these moments determine its law uniquely. This gives an exact convergent, finite-dimensional-for-each-degree characterization of the original AMR law, not only a finite-time simulation or a few moments.

**Theorem 2 (joint boundary faces).** Let I be any nonempty proper subset of colors, k=Σ_{i∈I}k_i, a_i=β k_i and a=Σ a_i=β k. Put

    c_I=[Γ(S_0/D)/Γ((S_0−k)/D)]^m.

For every bounded continuity set A⊂[0,∞)^|I| of the locally finite measure on the right, as ε↓0,

    ε^(−a) P{(P_i/ε)_{i∈I}∈A}
      → c_I D^a C_b^k ∫_A ∏_{i∈I} [z_i^(a_i−1)/Γ(a_i)] dz_i.    (3)

Here the limiting measure is absolutely continuous in the rescaled rare coordinates; this assertion does not require or establish that the full law of P has a density everywhere. In particular

    P{Σ_{i∈I} P_i≤ε} ∼ [c_I D^a C_b^k/Γ(a+1)] ε^a.             (4)

Conditional on this event, the normalized relative proportions (P_i/Σ_{j∈I}P_j)_{i∈I} and the radial variable (Σ_{i∈I}P_i)/ε converge jointly to independent Dirichlet(a_i:i∈I) and Beta(a,1). This follows from (3) on the unit simplex of rare coordinates and elementary radial change of variables. For I consisting of one color, (4) is its exact lower-end tail; apply I=complement to obtain the upper-end tail. In the ordinary one-draw urn b_1=D, (1) gives C_b=D^(−1/D), and (4) agrees with classical Beta/Dirichlet tails. For AMR b=(m+1,1,...,1) the boundary exponents are the initial color degrees divided by two, independent of number of endpoints m, while the constants retain nontrivial m-dependence.

## 2. Exact moments and uniform error

Write u_l for the categorical coordinate vector of slot l. For every multi-index α, conditional expectation of ((S_n x+Σ b_l u_l)/(S_n+D))^α is a polynomial of degree at most |α|. To see this, expand the coordinate product into terms using powers of x and slot indicators. Within any given slot, indicators of distinct colors have zero product, and repeated indicators of the same color collapse to one. Independence of the slots makes each surviving indicator factor contribute one coordinate of x. Thus the resulting degree never exceeds number of original factors. This expansion specifies all coefficients in (2) by finite sums over at most r factors assigned to deterministic x or to one of m slots; no integration is left unresolved.

For coefficient-norm convergence, expand a monomial around x with

    H=(Δ−D x)/(S_n+D).

The first-order term averages zero exactly by neutrality, and higher terms through order r have polynomial coefficients bounded uniformly in n by constants times (S_n+D)^−2, since Δ is a sum of fixed bounded integer weights and E[polynomial in indicators] expands as above. Hence ||T_n^{(r)}−I||≤C_r/(S_n+D)^2. The finite-dimensional products are uniformly bounded by ∏(1+C_r/(S_n+D)^2)<∞. The tail from N to infinity differs from I by O_r(1/N) by telescoping products and summing the same bounds. Iterating conditional expectations gives (2), and moment convergence also follows from bounded martingale convergence. Uniqueness of the law follows because polynomials are uniformly dense in continuous functions on the compact simplex by Stone–Weierstrass. This is a computable exact law, with truncation errors, for every finite set of moments.

For illustration, put B_2=Σ b_l² and B_3=Σ b_l³ (here B_j scalar). For any one color x, its increment centered by D x has variance B_2 x(1−x) and third central moment B_3 x(1−x)(1−2x), by independence of slots. Thus the quadratic H_2(x)=x(1−x) and cubic H_3(x)=x(1−x)(1−2x) satisfy the exact product laws

    E H_2(P_i)=H_2(p_0,i)∏_{n≥0}(1−B_2/(S_n+D)^2),
    E H_3(P_i)=H_3(p_0,i)∏_{n≥0}(1−3B_2/(S_n+D)^2+2B_3/(S_n+D)^3).

The first formula follows directly from zero mean and variance; the second from H_3''=−6(1−2x), H_3'''=12 and the exact cubic Taylor expansion. In particular

    E H_2(P_i)/H_2(p_0,i)
      = Γ(s+1)^2/[Γ(s+1−√v)Γ(s+1+√v)],

where s=S_0/D and v=B_2/D²≤1. The gamma product follows by factoring each denominator into linear factors, using finite products of Gamma ratios and their asymptotic powers; all arguments positive because s>0 and √v≤1. We do not rely on these special moments for boundary estimates; they show explicit law parameters beyond mean.

## 3. Auxiliary pure-birth branching process

Time evolution of a rare color started late in the original urn will converge on logarithmic time to a Markov branching process. First develop the latter exactly. For integer k≥1 let Z_u be the continuous-time process starting at k such that, for each individual independently, events of type l occur at rate 1/D and add b_l new individuals (the parent remains). The total birth generator is

    (A g)(k) = (k/D)Σ_l [g(k+b_l)−g(k)].                     (5)

It is nonexplosive, since expected population solves E Z_u=k e^u (one may first stop at threshold L and use Gronwall, then let L→∞). Each individual's mean growth rate Σ b_l/D=1. The martingale e^−u Z_u is square integrable with bounded second moment uniformly in u: generator of z² gives

    A z² = 2z² + (B_2/D) z,

so by the martingale quadratic variation or stopped moment equation,

    E[(e^−u Z_u)^2]=k²+(B_2/D)k(1−e^−u).

This also follows by the direct branching property and elementary linear ODEs, with stopping/nonexplosion justifying the equations. Therefore e^−u Z_u→W_k a.s. and in L², E W_k=k. W_k=sum of k iid copies of W_1 by independent descendant trees. W_1 is strictly positive a.s.: put p=P(W_1=0), then branching at any fixed h>0 gives p=E[p^{Z_h} | Z_0=1]. Since Z_h≥1 and P(Z_h>1)>0, p in (0,1) cannot satisfy this identity; p=1 is excluded by E W_1=1.

Write φ(λ)=E e^(−λ W_1). The branching property at time h gives

    φ(λ)=E[φ(λe^−h)^{Z_h}| Z_0=1].

Differentiate at h=0, using finite first-event rates and the positive differentiable Laplace transform, to obtain

    λ φ'(λ)=F(φ(λ)).                                        (6)

More explicitly, with probability 1−β h+O(h²) no birth, with probability h/D+O(h²) a particular birth type l yields population b_l+1, and event of ≥2 births has O(h²) probability by bounded jump sizes and finite starting size. This proves (6) without any delicate differentiation under an unbounded population. We have φ(0)=1, φ'(0)=−1, φ(λ)→0 as λ→∞, φ strictly decreasing. Thus λ(z), its inverse on z∈(0,1), solves d log λ/dz=1/F(z), and the initial derivative gives λ(z)/(1−z)→1 as z↑1. Integrating,

    log λ(z)+(1/β)log z
      = log(1−z)+∫_1^z [1/F(u)+1/(1−u)+1/(β u)]du.

Let z↓0, giving exactly

    φ(λ)∼ C_b λ^(−β)  as λ→∞.                              (7)

The sign and normalization in (1) follow by multiplying the limit of the displayed equation by β and exponentiating. For m=1,b_1=D, equation (6) has exact solution φ(λ)=(1+Dλ)^−1/D, giving the classical check C_b=D^−1/D.

For q>0 and integer k with βk>q, define

    g_q(k)=E W_k^(−q)
          = 1/Γ(q) ∫_0^∞ λ^(q−1) φ(λ)^k dλ.                (8)

The Mellin identity follows from the Gamma integral and Tonelli, and the condition is exact by (7). For all k above any fixed k_min with β k_min>q, g_q(k) is finite and

    k^(−q) ≤ g_q(k) ≤ C_q k^(−q).                            (9)

Jensen gives the lower bound from E W_k=k. For the upper bound, choose a small λ_0>0 so φ(λ)≤e^(-cλ) on [0,λ_0] using φ'(0)=−1. Its integral there is ≤C k^(−q). On [λ_0,∞) take one fixed integer k_* with βk_*>q, then for k≥k_* factor φ(λ)^(k−k_*)≤φ(λ_0)^(k−k_*), and use the finite integral for k_*. This exponential bound plus finitely many small k proves (9). The same argument gives real k analogues whenever finite, though only integers are needed.

The eigenfunction relation is exact:

    A g_q(k)=−q g_q(k).                                      (10)

One can see this from (E[W_k^{-q}|mathcal F_h]=e^{qh}g_q(Z_h)) by branching and the martingale limit, then E g_q(Z_h)=e^−qh g_q(k), differentiate at h=0 (g_q decreases with k, bounded by g_q(k), and ≥2 birth probability O(h²)). Equivalently integrate λ derivative using (6) and the endpoint bounds in (8). Both give (10).

W_k has a continuous distribution on (0,∞): condition on the first exponential(β k) event time, its birth type and independent descendant limits from the post-event k+b_l individuals. Then W_k=e^(−τ) W_{k+b_l}' with τ independent of the strictly positive latter limit, and e^(−τ) continuously distributed. This observation suffices for rectangle convergence in the multivariate boundary argument.

## 4. Late-start rare colors: scaling and uniform negative moments

Fix a proper set of rare colors I; consider the urn restarted at deterministic late time t with fixed positive integer rare counts y_i (i∈I), total y=Σ y_i independent of t; all complementary mass S_t−y is irrelevant to the rare vector transitions. Denote its limit under this restart by P^{(t,y)} restricted to I.

**Lemma.** As t→∞,

    S_t (P_i^{(t,y)})_{i∈I} ⇒ (W_{y_i})_{i∈I},             (11)

with independent W variables. For every q<β y, uniformly over admissible t (and any fixed rare count vector of total y),

    E[(S_t Σ_{i∈I} P_i^{(t,y)})^(−q)] ≤ C_{q,y}<∞.          (12)

### 4.1. Finite logarithmic time limit

On rare-count states of total ≤L, a single rare draw at slot l of color i has probability

    (y_i/S_n)(1−y/S_n)^(m−1) = y_i/S_n+O_L(S_n^−2).

The probability of ≥2 rare draws is O_L(S_n^−2), uniformly on this finite set. The corresponding single draw increments that color by b_l. At logarithmic time u≈log(n/t), one interval has length log((n+1)/n)=1/n+O(n^−2), and n/S_n→1/D uniformly for n≥t. Thus on a fixed finite rare-state set, the transition matrices equal I+(log((n+1)/n)) A+O_L(n^−2), including a single absorbing overflow state. Here A is the generator of independent processes (5) on the colors, stopped upon overflow. Matrix exponential product convergence on every interval [0,u] follows by telescoping against e^{A log((n+1)/n)}: sum O_L(n^−2)=O_L(1/t), all stochastic matrices bounded in a fixed norm (or uniform exp-bound). Thus the stopped rare vector at n=⌊t e^u⌋ converges to the stopped independent branching vector at time u. Removing the bound L is justified uniformly: rare counts are nondecreasing, their expected total at that time equals (S_n/S_t)y by martingale expectation, bounded ≤C_u y; overflow probability ≤C_u y/L. The branching analogue obeys mean y e^u and the same Markov bound. Hence actual rare vector converges in law at every fixed u to the independent branching vector.

### 4.2. Tail variance and interchange with infinite time

For each color the variance of its proportion increment conditional on the state is B_2 p_{n,i}(1−p_{n,i})/(S_n+D)^2. Since the restart martingale mean is y_i/S_t, orthogonality of the centered increments and deterministic S_n yield

    E[ ( S_t(P_i^{(t,y)}−p_{n,i}) )² ]
        ≤ C S_t y_i Σ_{j≥n} S_j^−2
        ≤ C' y_i S_t/S_n.                                  (13)

For n=⌊t e^u⌋ and t large, S_t/S_n→e^−u. The scaled finite time proportion S_t p_{n,i} converges in law to e^−u Z_u^{(i)} by §4.1. These processes converge in L² as u→∞ to W_{y_i}, independently. Sum (13) over the finite rare set and use bounded-Lipschitz test functions or the converging-together criterion, first t→∞ then u→∞, to obtain (11). This proof uses the exact discrete update, not a heuristic branching approximation at a single finite time.

### 4.3. Uniform negative moments by the branching eigenfunction

Let Y_n=Σ_{i∈I}K_{n,i}. Its transitions are the two-color aggregate urn with Δ=Σ b_l B_l and independent Bernoulli(y/S_n) indicators at each slot. For q<β y_restart all states reached satisfy β Y_n>q and g_q defined. At Y_n=j and x=j/S_n, formula (8) yields

    E[g_q(j+Δ)|Y_n=j]
      = (1/Γ(q))∫ λ^(q−1) φ(λ)^j
                         ∏_l[1−x(1−φ(λ)^{b_l})]dλ.         (14)

For b_l≥1 and z=φ∈[0,1], 0≤1−z^{b_l}≤b_l(1−z). Bonferroni for product of numbers in [0,1] bounds that product above by

    1−x Σ_l(1−z^{b_l}) + (x²/2)(Σ_l(1−z^{b_l}))².

The integrated linear term is

    x Σ_l [g_q(j+b_l)−g_q(j)]
      = (D/S_n) A g_q(j)=−(Dq/S_n)g_q(j)

by (10). The quadratic remainder is ≤C x² times the integral (I_j=(1/Γ(q))∫ λ^{q−1}φ^j(1−φ)^2dλ). Uniformly for j≥y_restart,

    j² I_j≤C g_q(j).                                        (15)

For large j, the elementary bound j² z^(j/2)(1−z)^2≤C for all z∈[0,1] gives j² I_j≤C g_q(j/2)≤C' g_q(j) by (9) (with floor(j/2) if desired and monotonicity). For finitely many smaller j≥y_restart, I_j≤g_q(j), so absorb j² into the constant. Here all integrals finite by β y_restart>q.

Consequently (14) gives

    E[g_q(Y_{n+1})|Y_n=j]
       ≤ (1−Dq/S_n+C/S_n²) g_q(j).                         (16)

Enlarge C to make the multiplier positive for all S_n>0 (e.g. C≥D²q²). Iteration, log(1+v)≤v and integral comparison imply

    E g_q(Y_n) ≤ C' g_q(y_restart) (S_t/S_n)^q.

Indeed Σ_{j=t}^{n−1} D/S_j ≥ log(S_n/S_t), and quadratic sum from t to infinity is bounded uniformly. Jensen part of (9) gives Y_n^−q≤g_q(Y_n). Multiplying by (S_n/S_t)^q, applying Fatou to the almost surely convergent aggregate proportion proves (12). This also implies that every proper nonempty aggregate limiting proportion is strictly positive almost surely. Uniformity in t and all finitely many post-first-event rare counts below is established, not assumed.

## 5. Exact boundary measure by first rare draw

Let initial rare set I have counts k_i, total k>0, a=βk. Define T to be the first positive round with at least one rare draw in any slot. Before T all rare counts unchanged. Then

    P(T>n)=∏_{j=0}^{n−1}(1−k/S_j)^m
          =[Γ(n+(S_0−k)/D)Γ(S_0/D) /
            (Γ((S_0−k)/D)Γ(n+S_0/D))]^m
          ∼ c_I n^(−a).                                    (17)

All gamma arguments positive since I proper and all initial masses positive. Thus T finite almost surely. On T=t, a particular unique rare draw of color i in slot l has probability

    w_{t,i,l}=P(T>t−1)(k_i/S_{t−1})(1−k/S_{t−1})^(m−1)
             ∼ (c_I k_i/D)t^(−a−1).                       (18)

The resulting rare vector of counts is y^{i,l}=k_vector+b_l e_i. The probability of T=t with two or more rare draws is O(t^(−a−2)) uniformly, since conditional on T>t−1 the number is binomial(m,k/S_{t−1}). Any resulting rare total ≥k+min b_l, and the possible post-event states form a finite set. The future rare-coordinate limit has exactly the restarted law of §4 because the total mass S_t deterministic and transition depends solely on these rare counts.

Take q such that a<q<a+β min b_l, also q−a<1. For any compact rectangular target A=∏_{i∈I}[0,L_i] with finite L_i>0, equation (12) bounds the conditional event (P^{(t,y)}/ε ∈ A) by

    C (S_t ε Σ_i L_i)^q ≤ C_A (tε)^q                       (19)

for every possible post-event state y and t≥1. Here the event forces the sum of rare proportions ≤ε ΣL_i and Markov on the inverse power gives the bound. All constants uniform because the finite state possibilities have β|y|≥a+β min b_l>q. Also probability always ≤1.

Write (ε^{-a}P(P_I/ε∈A)) as the sum over t and post-event outcomes using the first rare event. Rounds t≤η/ε contribute at most C_A η^{q−a} for 0<η<1: combine (19) with w_t≤C t^−a−1 and compare Σ_{t≤η/ε} t^{q−a−1} to (η/ε)^{q−a}. Rounds t>M/ε contribute at most C M^−a by (17), M>1. The total contribution of multiple rare draws over all t is negligible: for t≤1/ε use ε^{q−a}Σ_{t≤1/ε} t^{q−a−2}=O(ε^{q−a}) since q−a<1; for t>1/ε use ε^−a Σ t^−a−2=O(ε). Thus only unique draws and macroscopic scaled times η≤ε t≤M matter.

At such times, (11) implies convergence of the conditional distribution of rare limit scaled by ε:
when ε t→s>0, S_t ε→D s, and the restarted rare law (P^{(t,y)}/ε=(S_t P^{(t,y)})/(S_t ε)) tends in law to W_vector^{y}/(D s). Independent W_i have continuous distributions by §3; rectangles A have no boundary probability under positive scaling. Consequently the corresponding conditional probabilities converge uniformly for η≤ε t≤M to (P(W^{y}/(D ε t)∈ A)): if not, a sequence violating uniform convergence has scaled times in a compact interval and a further convergent subsequence, contradicting the preceding moving-scale weak convergence and continuity in s. The function of s is continuous. Also (18) asymptotic relative uniformly across these t as their minimum tends to infinity. Therefore the Riemann sum converges to

    c_I Σ_{i∈I}Σ_l (k_i/D)
       ∫_η^M s^(−a−1) P(W^{y^{i,l}}/(D s)∈ A) ds.

Send η↓0 and M→∞ using the uniform bounds just proved to obtain a locally finite limit measure

    Λ(A) = c_I a ∫_0^∞ s^(−a−1)
                    Σ_{i,l} [k_i/(m k)]
                      P(W^{y^{i,l}}/(D s)∈A) ds.           (20)

Here weights k_i/(m k) sum one and a=m k/D. The same formula defines a measure by a positive integral; bounded rectangles finite by the branching negative moments (or the preceding estimates). It has no mass on coordinate faces because every W component positive. We now determine this measure exactly, rather than leaving the time/branching mixture as an unspecified law.

## 6. Laplace transform cancellation and explicit face law

For arbitrary λ_i>0, let

    H(u)=∏_{i∈I} φ(λ_i u)^{k_i},
    J(u)=Σ_{i,l} [k_i/(m k)] φ(λ_i u)^{b_l}.

By independence of limiting rare branching components, the Laplace transform of W^{y^{i,l}} at argument (λ_i u) is H(u) φ(λ_i u)^{b_l}. In (20), substitute u=1/(D s); nonnegative integrals and Tonelli give

    ∫ exp(−Σ λ_i z_i) dΛ(z)
       = c_I a D^a ∫_0^∞ u^(a−1) H(u) J(u) du.            (21)

Using (6),

    u H'(u)/H(u)
       = Σ_i k_i F(φ(λ_i u))/φ(λ_i u)
       = (1/D) Σ_{i,l} k_i [φ(λ_i u)^{b_l}−1]
       = a[J(u)−1].

Thus (a u^{a-1}H J = (u^a H)') exactly. It is nonnegative, as it equals the integrand in (21). Integrating the derivative and using H(0)=1,a>0 and (7),

    ∫ exp(−Σ λ_i z_i) dΛ(z)
       = c_I D^a [u^a H(u)]_0^∞
       = c_I D^a C_b^k ∏_{i∈I} λ_i^(−a_i).                (22)

This finite transform identifies the locally finite measure uniquely: multiply either measure by e^(−Σ z_i) to obtain a finite measure, and use ordinary uniqueness of multivariate Laplace transforms (or push coordinates through e^−z and use polynomial density on the compact cube). The transform in (22) is exactly that of

    c_I D^a C_b^k ∏_{i∈I} z_i^(a_i−1)/Γ(a_i) dz_i

by the Gamma integral in each coordinate. Equality proves the asserted density of the limit measure. The scalar factors are characterized by the explicit integral (1); no uncomputed branching moment remains in the formula.

The convergence proved for all compact rectangles with positive sides, together with their finite mass limits and absence of mass on rectangle boundaries, implies convergence on every bounded continuity set as in (3). For example restrict to a slightly larger compact box whose boundary has zero measure; normalized finite restrictions converge weakly by their joint distribution functions and total mass convergence. Then the Portmanteau continuity-set conclusion gives (3). The limiting measure is absolutely continuous, including no atoms on coordinate hyperplanes.

Finally use sum-coordinate radial substitution z_i=s θ_i, s∈(0,1], θ in unit simplex (last coordinate removed). Its Jacobian is s^{|I|−1}. The product powers become s^{a−1} times ∏ θ_i^(a_i−1); the simplex integral of the latter is ∏Γ(a_i)/Γ(a) by the Dirichlet normalization. Hence total mass over Σz_i≤1 equals c_I D^a C_b^k/(aΓ(a)), establishing (4). After dividing by this mass, joint law of s and θ factorizes into density a s^{a−1} and Dirichlet(a_i). The mapping to θ is continuous except at total zero, which has no limiting mass and P rare total>0 a.s. by (12) (or apply with restart t=0). This proves conditional joint convergence and independence asserted in Theorem2.

## 7. Sources, scope and novelty

[1] T. Antunović, E. Mossel, M. Z. Rácz, *Coexistence in preferential attachment networks*, Combinatorics, Probability and Computing 25 (2016), 797–822, arXiv:1307.2893v2. Direct primary §4 first open problem (PDF physical p16, publisher p820): linear-model limiting distribution for m>1 not identified, simulations may be bimodal. Theorems1.1/3.1 already show martingale convergence, full support and absence of atoms. We credit these earlier qualitative results. The weighted urn representation follows their exact multinomial endpoints and subsequent adoption, not sequential within-birth reinforcement. The present all-moment matrix formula with error uniquely specifies the whole law; the new explicit joint boundary characterization gives more than a moment existence statement. We do not claim a simple closed density or prove their numerical bimodality observation.

[2] K. Kuba and H. Mahmoud, work on balanced affine multiple-drawing two-color urns (2015–2017), and K. Kuba and H. Sulzbach, urn martingale tails. Their deterministic reinforcement based on count affine rules includes ordinary equal-slot weights; existing moments, limit existence and CLT/martingale-tail results are adjacent and credited. The AMR unequal special-slot random count-based addition is naturally a deterministic weighted-slot batch as here. L. Lasmar, C. Mailler and O. Selmi, *Multiple drawing multi-colour urns by stochastic approximation*, Journal of Applied Probability 55 (2018), and I. Crimaldi et al., *An urn model with random multiple drawing and random addition*, SPA147 (2022), 270–299, provide broader model convergence and fluctuation results. The latter explicitly describes limit proportions whose distributions are generally unknown. No novelty on general urn martingale convergence, the branching property, Gamma products in ordinary Pólya urns, or polynomial moment determinacy. Exact joint face exponents/constants and weighted negative-moment/first-event cancellation are the additional content.

Conventional targeted primary search on AMR linear limiting distributions, multiple drawing reinforced urn and boundary moments found these adjacent works, no matching exact boundary-face theorem. Earlier WRS exact AMR source ID 1307.2893 direct search returned zero; direct targeted WRS title/summary and fulltext phrases 'preferential attachment linear adoption multi drawing urn', 'linear adoption competing types', 'multi-drawing urn preferential attachment' returned zero matching works. The direct WRS supplemental full-text/title search of its 12,447-work index for 'multiple draw Polya urn boundary tail exponent', 'weighted multiple drawing urn boundary face regular variation', and 'neutral urn limiting Dirichlet boundary face' also returned zero. Direct inspection of the Reduction Research open-question catalog at https://codingthrust.github.io/problem-reductions/open-questions/index.html (76 problems, all algorithmic reduction questions) found no matching problem; indexed Reduction Research exact-source and topic searches were also empty. Internal GitHub search for the exact weighted-multiple-drawing title returned zero, and the exact original source identifier returned only our existing distinct nonlinear phase-diagram papers. No equivalent earlier weighted boundary-face result was identified in these screens. No external review or Lean certification. Priority remains provisional, and if earlier exact general weighted boundary formula exists, it must be credited and any claim narrowed accordingly.
