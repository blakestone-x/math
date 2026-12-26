# Certified scalar optimization for the exact diagonal-ellipsoid entropy constants

26 December 2026. Mathematical companion to the finite-p,q and mixed-infinite-exponent exact entropy asymptotic theorems; no separate named problem count. Standard Gibbs variational principles, finite matrix-game minimax, linear programming, regular variation and elementary numerical analysis receive explicit credit; not a claim to have first invented them. Mathematical and priority audits pending.

## 1. Scalar dual statements and exact attainment

Fix 1≤p,q<∞ and s>0. For a real source P, M_p(P)=E|X|^p, define
\[
F(P)=\inf_{Y|X}\{I(X;Y)+E|X-Y|^q\},\quad
J(s)=\sup_{M_p(P)<\infty}(F(P)-sM_p(P)).
\]
For p=∞, 1≤q<∞, the needed scalar is
\[
G(A)=\sup_{\operatorname{supp}P\subset[-A,A]}F(P),\qquad A>0.
\]
These are the scalar integrands in the preceding exact metric entropy theorems. All logs and information in nats. Define kernels
\[
k(x,y)=e^{-|x-y|^q},\qquad k_s(x,y)=e^{s|x|^p}k(x,y).
\]
For compact I=[-R,R] and either continuous positive kernel K=k or K=k_s put
\[
\rho_I(K)=\max_{Q\in\mathcal P(I)}\min_{x\in I}\int K(x,y)Q(dy)
=\min_{P\in\mathcal P(I)}\max_{y\in I}\int K(x,y)P(dx).
\tag{1}
\]
The equal extrema exist. In particular
\[
G(A)=-\log\rho_{[-A,A]}(k).
\tag{2}
\]
For the weighted scalar J(s), define J_R(s) by restricting its source law support to [-R,R]. Then
\[
J_R(s)=-\log\rho_{[-R,R]}(k_s),\qquad
J(s)=\lim_{R\to\infty}J_R(s).
\tag{3}
\]
Moreover
\[
\boxed{e^{-J(s)}
=\max_{Q\in\mathcal P(\mathbb R)}
\inf_{x\in\mathbb R} \int k_s(x,y)Q(dy)
=\inf_{P\text{ compact support}}\sup_{y\in\mathbb R}\int k_s(x,y)P(dx).}
\tag{4}
\]
The first maximum in (4) is indeed attained even without a tight a priori bound on all maximizing sequences; the second infimum need not be attained by a single compactly supported P. No arbitrary exchange of infinite-dimensional suprema and infima is assumed.

An explicit error bound for compact source exhaustion is
\[
\boxed{0\le J(s)-J_R(s)\le
\log(1+Z_p(s/2)e^{1-s R^p/2}),\qquad
Z_p(u)=\sum_{j\in\mathbb Z}e^{-u|j|^p}.}
\tag{5}
\]
In fact the sharper error has the additional factor e^{-J_R(s)} inside the logarithm. Equations (1)–(5), with finite-grid bounds below, turn the entire scalar integral problem into certified finite linear programs and effective tails, avoiding nonconvex optimization over conditional channels. For q=∞ the separately audited exact shifted-lattice formula gives a still simpler computation (§6). Existing exact p=q=∞ rectangle formula is entirely prior.

## 2. Proof of compact minimax and scalar correspondence

The standard information Gibbs identity (proved here for completeness) is
\[
F(P)=\inf_Q\int -\log\left(\int k(x,y)Q(dy)\right)P(dx).
\tag{6}
\]
Indeed I(X;Y)=inf_Q E D_KL(P_{Y|X}||Q) by chain rule: the KL to any candidate Q decomposes into information plus relative entropy of actual output law to Q. The infimum equals I by choosing output marginal. Interchange the two infima over channels and Q. For each x, the minimum of D_KL(conditional law||Q)+E[|x−Y|^q] is negative log normalizer of k(x,y)Q(dy), attained by its normalized Gibbs tilt. This follows by subtracting the log normalizer to rewrite the objective as relative entropy to the tilted law, which is nonnegative. Positive continuous kernel ensures measurable tilt; extended integrals are legitimate because the summed KL+distortion is nonnegative, and the tilt identity holds pointwise. This gives (6). If P supported on I, clip output to I, which never increases real distance to x∈I and cannot increase information by data processing. Equivalently clipping Q increases k(x,·) for x in I in (6). Thus Q restricted to I without change. For J_R subtract sM_p(P) inside the integral, replacing k by k_s.

For either positive continuous K on I×I, write f_Q(x)=∫K(x,y)Q(dy). The bilinear matrix-game minimax on finite grids extends to compact I. Here is the elementary limit justification: grids on I with mesh norm (maximum distance to a grid point)→0 approximate any probability measure weakly by its nearest-grid pushforward; since K uniformly continuous on I×I, this changes every payoff uniformly in the other variable by at most its modulus of continuity at mesh. The maximin and minimax over probability laws therefore differ from the corresponding finite game values by a quantity tending zero. Finite game minimax gives equality (1). Both extrema attained because P(I) compact weakly, and the objective extrema over x or y vary continuously under weak convergence of measures. To see the latter, integrate at finitely many grid points and use K uniform continuity to control all x or y; thus uniform convergence of resulting continuous payoff functions, and min/max are continuous. Positivity gives ρ_I>0 (minimum continuous K on compact is positive, or use point mass zero).

Now for any P supported on I, choose a maximizing Q* of (1). Since f_Q*≥ρ_I throughout I, equation (6) with kernel K gives its integral objective ≤−logρ_I. Conversely choose minimizing row law P* of the second game in (1), so ∫K(x,y)P*(dx)≤ρ_I for every y in I. For every Q, Jensen gives
\[
\int-\log f_Q(x)P^*(dx)\ge-\log\int f_Q(x)P^*(dx)\ge-\log\rho_I.
\]
Taking inf over Q gives ≥. Hence the supremum over P of the Gibbs objective equals −logρ_I exactly. This proves (2) and the first relation (3), without nonlinear minimax or interchange assumptions. In fact the compact source and reproduction marginals attain this scalar min/max formulation.

## 3. Quantified full-space exhaustion and an attained global minimizer

For weighted J(s), previous work bounds 0≤J(s)<∞ by unit-grid entropy: integer round K=trunc(X), |X−K|<1 and |K|≤|X|, so F(P)≤1+log Z_p(u)+u M_p(P) for any u>0. The discrete Gibbs entropy bound follows by KL to probability proportional to e^{-u|k|^p} (finite moment ensures cross-entropy finite), or countable coarse-graining and monotone limit. Choosing u=s gives finite bound.

For explicit exhaustion, split an arbitrary finite-p-moment source at |X|=R. Let b=P(|X|>R), P_c its conditional central law, P_t tail law, omitting either if its probability zero. For each separately choose near-optimal reproduction: central channel optimizing F, and deterministic unit-grid tail rounding. Combine using indicator B, and estimate information by including B in the output (discarding it leaves real-valued reproduction). Its entropy H_b=−b log b−(1−b)log(1−b) accounts for indicator, chain rule adds conditional information weighted by probabilities. Error adds exactly by conditioning. Thus subtracting sM yields
\[
F(P)-sM_p(P)\le H_b+(1-b)J_R(s)+b[1+\log Z_p(s/2)-sR^p/2].
\tag{7}
\]
Indeed tail F−sM ≤1+logZ_p(s/2)−(s/2)M_p(P_t), and tail moment ≥R^p. Define A_R=1+logZ_p(s/2)−sR^p/2. Maximizing over b∈[0,1] gives log(e^{J_R}+e^{A_R}) by two-point Gibbs log-sum identity (nonnegative relative entropy against mass proportional to e^{J_R},e^{A_R}). Since J_R≥0 by zero source, (5) follows. Also J_R↑J directly (increasing support and bound→0). This explicit bound avoids any unsupported *uniform* tail-moment truncation over an entire moment class.

There is also an explicit dual construction for this same inequality. Let ρ_R=e^{-J_R}. For any compact maximizing Q_R in (1) with K=k_s, its kernel mass on |x|≤R ≥ρ_R. Let Q_tail be the probability on integers j with masses e^{-(s/2)|j|^p}/Z_p(s/2). For every |x|>R, using just j=trunc(x) gives
\[
\int k_s(x,y)Q_{\rm tail}(dy)
\ge \frac{\exp(s|x|^p-1-(s/2)|j|^p)}{Z_p(s/2)}
\ge e^{-A_R}.
\]
Therefore the mixture wQ_R+(1−w)Q_tail has all-space minimum at least min(wρ_R,(1−w)e^{-A_R}). Equalizing the two positive terms gives
\[
\inf_x\int k_s(x,y)Q_{\rm mix}(dy)\ge
\frac{1}{\rho_R^{-1}+e^{A_R}}.
\tag{8}
\]
It follows that the robust all-space maximin is ≥lim_R ρ_R=e^{-J}. In reverse, for any Q on R clip to [-R,R], increasing k_s(x,y) for each |x|≤R. Thus its full minimum ≤ its minimum on compact I ≤ρ_R. Let R→∞ to obtain first equality in (4) in supremum form. This also supplies constructive near-optimizers Q_mix, including explicit tail.

To show maximum attainment, choose R_n→∞ and compact maximizing Q_{R_n}; regard them as probability laws on the one-point compactification \widehat R=R∪{∞}, a compact metrizable space. Extract weakly convergent subsequence to a probability \widehat Q, possibly with mass at ∞. For each fixed x, y↦k_s(x,y) extends continuously to ∞ with value zero because fixed x,s and q>0 imply exponential decay as |y|→∞. Eventually |x|≤R_n, so ∫k_s Q_{R_n}≥ρ_{R_n}. Weak convergence gives ∫_R k_s d\widehat Q≥e^{-J} for every x (same subsequence, as weak convergence tests all fixed continuous functions). Add any escaped mass \widehat Q({∞}) at zero to obtain an actual probability Q on R. Since kernel nonnegative, this can only increase every integral, giving robust min≥e^{-J}. Reverse bound already proved, so maximum attained. This handles escaped mass explicitly; no unsupported tightness argument.

For second equality in (4), on compact source I, clipping y outside I increases kernel pointwise for x∈I; hence max_{y∈I}∫K P =sup_{y∈R}∫K P. The minimum over P supported on I equals ρ_I from (1); taking decreasing inf over expanding I yields e^{-J} by (3). This is the exact dual over compact source laws. No claim of compact-support attainment of that final infimum.

## 4. Rigorous finite-grid certificates

Take compact I=[-R,R], grids X_g,Y_g ⊂ I of mesh norms h_x,h_y (e.g. include endpoints, spacing at most 2h); define payoff matrix M_ij=K(x_i,y_j). For the kernel k=e^{-|x−y|^q}, global separate Lipschitz bound
\[
L_q=\begin{cases}1,&q=1,\\
q((q-1)/q)^{(q-1)/q}\exp(-(q-1)/q), &q>1.
\end{cases}
\]
This is max_{t≥0} q t^{q−1}e^{-t^q} by differentiation; at q=1 use Lipschitz absolute value and exp derivative, at q>1 extends at zero. The branch-free upper bound L_q≤q is valid throughout q≥1, and it may be used in every certificate instead of the sharper expression. Thus no equality test at q=1 is required. For K=k_s on I, product rule (or Lipschitz sum) gives separate Lipschitz constants
\[
L_y=e^{sR^p}L_q,\qquad
L_x=e^{sR^p}(s p R^{p-1}+L_q).
\tag{9}
\]
At p=1 the weight is Lipschitz even at zero by absolute value, same bound. For unweighted k use L_x=L_y=L_q.

Let ρ_g be the finite matrix game value
\[
\rho_g=\max_{\mathbf q\ge0,\sum q_j=1}\min_i\sum_j M_{ij}q_j
=\min_{\mathbf p\ge0,\sum p_i=1}\max_j\sum_i p_i M_{ij}.
\]
This is the pair of ordinary linear programs: maximize t subject to Σ_j M_{ij}q_j≥t for all i, and minimize u subject to Σ_i p_i M_{ij}≤u for all j; probability simplex constraints. Then
\[
\rho_g-L_x h_x\le \rho_I(K)\le\rho_g+L_y h_y.
\tag{10}
\]
Indeed optimal grid output strategy q is admissible on I, and every x has a nearest-grid point, cost difference bounded L_x h_x. For upper use optimal grid row strategy p on I and approximate arbitrary y by nearest y-grid, difference L_y h_y, giving bound by dual in (1).

No exact oracle for transcendental matrix entries is needed. Suppose rational lower/upper entries M^-_{ij}≤M_{ij}≤M^+_{ij} are certified by interval arithmetic, and any rational probability strategies q,p are produced by an approximate LP or other algorithm. Then
\[
L=\max\left(e^{-R^q},\,\min_i\sum_j M^-_{ij}q_j-L_x h_x\right),\quad
U=\min\left(1,\,\max_j\sum_i p_iM^+_{ij}+L_y h_y\right)
\tag{11}
\]
are genuine bounds L≤ρ_I≤U. The simple lower e^{-R^q} follows from Q point mass at 0 for either kernel; upper 1 from x=0, K(0,y)≤1. In a machine certificate use outward rounded lower for e^{-R^q}, upper for Lipschitz constants, positive lower L. Arbitrary rational probability vectors feasible (round and normalize a numerical strategy if needed). Since exact positive finite matrix game has optimal simplex vectors, rational approximations arbitrarily close exist. In computational practice solve rational lower/upper matrices or search rational simplex points to arbitrarily small gap. As mesh→0 and numerical error→0, these bounds can be made arbitrarily close by (10) and finite LP density of rational probabilities. This is an effective existence/convergence statement, not a polynomial-time or practical large-R complexity estimate. All inputs p,q,s,R assumed computable real numbers for the numerical claim; mathematical identities hold for arbitrary real parameters in range.

For G(A), use R=A,K=k. Then certified
\[
-\log U\le G(A)\le -\log L.
\tag{12}
\]
For J(s), use K=k_s and choose R large according to (5); then
\[
-\log U\le J(s)\le
\log\left(L^{-1}+Z_p(s/2)e^{1-sR^p/2}\right).
\tag{13}
\]
These combine exact compact bounds and explicit full-space tail; increasing R first makes the additional term arbitrarily small, then grids and numerical precision chosen. No unknown optimizer, no unproved uniform rate, no weak duality-only numerical estimate. Z_p(u) can itself be bounded by finite integer sum plus tail: for |j|≥1, |j|^p≥|j|, so two-sided omitted terms after |j|≤M are ≤2e^{-u(M+1)}/(1−e^{-u}); arbitrarily small for u>0. All elementary exponentials, powers, logarithms admit outward rational enclosures for computable parameters (including 0^p=0 by convention).

## 5. Certified integrals and all finite-q entropy coefficients

Finite p,q, with m>0 and m*=m+1/p−1/q>0, previous theorem's integral
\[
C=\int_0^\infty J(t^{mp})\,dt
\]
has a decreasing nonnegative integrand (J convex nonincreasing as supremum of affine penalties, finite). Thus on [δ,T] ordinary left/right Riemann sums on mesh h give upper/lower estimates with gap ≤h(f(δ)−f(T)) for f(t)=J(t^{mp}); using certified point bounds (13) adds arbitrarily small extra error ≤(T−δ) times max pointwise width. Both tail contributions can be bounded explicitly as follows, no unresolved improper-integral precision.

For 0<s≤1 the unit-grid bound in §3 with u=s gives J(s)≤1+log Z_p(s). Since Z_p(s)≤1+2∑_{j≥1}e^{-sj}≤3/s, for 0<t≤1
\[
0\le J(t^{mp})\le1+\log3+mp\log(1/t).
\]
Hence integral over (0,δ] bounded by δ[1+log3+mp(1+\log(1/δ))], explicit→0.

For large t, a single explicit bound works without testing whether p=q, p>q, or p<q. This is needed for general computable-real parameters, where an equality test is not necessarily decidable. Strict compactness m+1/p−1/q>0 is equivalent to 1/(1+mp)<q/p. Choose a rational
\[
\frac{1}{1+mp}<\theta<\min(1,q/p);
\]
such θ exists, and strict inequalities allow it to be found by enumerating rationals and refining enclosures of the computable parameters.

Set K=trunc(X), M=E|X|^p. Since |X−K|≤min(|X|,1), and pθ<q, we have |X−K|^q≤|X|^{pθ} for every real X (if |X|≤1 use q≥pθ, if |X|>1 use 1≤|X|^{pθ}). Concavity of the θ-power gives E|X−K|^q≤M^θ. The Gibbs bound
\[
H(K)\le\log Z_p(s/2)+(s/2) M
\]
therefore yields
\[
\begin{split}
J(s)&\le\log Z_p(s/2)+\sup_{M\ge0}\{M^\theta-(s/2)M\}\\
&=\log Z_p(s/2)+(1-\theta)(2\theta/s)^{\theta/(1-\theta)}.
\end{split}
\tag{14}
\]
The maximizer is M=(2θ/s)^{1/(1−θ)}, obtained by differentiation, including zero by continuity. For s=t^{mp}≥2 we have log Z_p(s/2)≤2e^{-s/2}/(1−e^{-1}). Choose rational a_0>1/(mp), and use x^{a_0}e^{-x}≤(a_0/e)^{a_0} with x=s/2. Writing ν=mpθ/(1−θ)>1, the integral over [T,∞) with T^{mp}≥2 is explicitly bounded by
\[
\frac{2^{1+a_0}(a_0/e)^{a_0}}{1-e^{-1}}\,
 \frac{T^{1-a_0mp}}{a_0mp-1}
+(1-\theta)(2\theta)^{\theta/(1-\theta)}
 \frac{T^{1-\nu}}{\nu-1}.
\tag{15}
\]
Both terms tend to zero and require only comparisons with strictly positive margins, so T can be chosen effectively for computable p,q,m satisfying the hypotheses. This branch-free bound is deliberately not always the sharpest possible tail envelope. Where cases are known in advance, the optional sharper elementary estimates are J(s)=0 for p=q,s≥1, J(s)≤(1−b)(b/s)^{b/(1−b)} for p>q,b=q/p, and J(s)≤log Z_p(s−1) for p<q,s≥2. The universal bound (15) alone suffices for all certified computations.

Thus choose δ small,T large to make total omitted upper bound arbitrarily small, taking lower omitted contributions zero. Then finite-grid LP certificates and monotone Riemann sums give arbitrarily narrow intervals for C. The exact entropy coefficient K is explicit increasing continuous function of positive C (from earlier finite-p,q theorem):
\[
k=mp,\ \beta=\frac{p/q}{k+1}\in(0,1),\
B=(k+1)(C/k)^{k/(k+1)},\quad K=(1-\beta)B(\beta B)^{\beta/(1-\beta)}.
\]
Hence interval propagation gives certificate for K to arbitrary precision (positive C established in parent theorem, or choose a finite interval with strict positive lower estimate).

For box input p=∞, q finite, m q>1, integrand f(t)=G(t^{-m}) nonincreasing since G nondecreasing in A, nonnegative. Use (12) for compact [δ,T], Riemann bracketing as above. For t≤1, deterministic unit quantization has F≤1+log(2A+3)≤1+log5+log A, A=t^{-m}≥1. Thus near zero tail ≤δ[1+log5+m(1+log(1/δ))]. For t≥1, zero reproduction gives G(A)≤A^q=t^{-mq}, integral tail≤T^{1-mq}/(mq−1). Both explicit. K=(1−β) C(β C)^{β/(1−β)} with β=1/(mq), again positive monotone continuous. This gives all finite-q strict-regime leading constants, for both finite and infinite input.

## 6. Hard-error supremum output and prior rectangle numerical evaluation

The separate scalar companion (independently reconstructed via weighted interval hitting and lattice compression) proves for finite 1≤p<∞
\[
J_p^{\rm hard}(s)=\log\max_{a\in[0,2]}\Theta_{p,s}(a),\qquad
\Theta_{p,s}(a)=\sum_{j\in\mathbb Z}e^{-s|2j+a|^p}.
\tag{16}
\]
Its full proof is supplied in that companion, not assumed from standard graph entropy. Here is an explicit numerical bound. Truncate sum to |j|≤M≥2; for every a∈[0,2], omitted tail ≤2∑_{j>M}e^{-s(2j−2)}=2e^{-2sM}/(1−e^{-2s}), since |2j+a|≥2|j|−2≥1 and p≥1. Each included term is Lipschitz in a with constant
\[
L_{p,s}=\begin{cases}s,&p=1,\\
p s^{1/p}((p-1)/p)^{(p-1)/p}e^{-(p-1)/p},&p>1,
\end{cases}
\]
again differentiating maximum of s p t^{p−1} e^{-s t^p}. The branch-free bound L_{p,s}≤p s^{1/p} holds for every p≥1 and suffices for certificates without testing p=1. Thus truncated periodized sum has Lipschitz constant (2M+1)L_{p,s}. On a finite a-grid of mesh norm h, lower estimate max of finite truncated sum lower rational enclosures, and upper max of upper enclosures plus (2M+1)L_{p,s}h plus tail bound. Both converge to exact maximum with M→∞ followed by h→0 and precision increase. Taking logarithms gives certified J_p^{hard}(s). For fixed p,m>0, its integral C=∫ J_p^{hard}(t^{mp})dt decreases in integrand t (larger s decreases every summand or via penalty definition). Unit hard rounding gives J_p^{hard}(s)≤log Z_p(s), so small-t integral bounded by the same finite-p upper above, large-t integral by log Z_p(s)≤2e^{-s}/(1−e^{-s}) for s≥1, using power envelope as in §5. Thus certified complete C and K=(mp+1)(C/(mp))^{mp/(mp+1)}.

For p=1, the companion has exact C_1(m)=2^{1-1/m}Γ(1+1/m)(1-2^{-(1+1/m)})ζ(1+1/m). As a simple concrete example, m=1 gives C=π²/8, K=2√C=π/√2; projected-volume baseline Kvol=2. For p=q=∞ the prior Allard–Bölcskei Theorem18 exact formula yields K=Σ_{j≥1} log(1+1/j) j^{-1/m}, whose partial sums lower and omitted tail ≤Σ_{j>M} j^{-1-1/m}≤m M^{-1/m}. This is already their entirely prior numerical coefficient mechanism; no new proof claim.

The critical slowly varying tail exact constant 1 from the separate entropy-number theorem needs no numerical optimization. If axes not effectively specified, identities remain mathematical but computational evaluation of their normalization cannot be promised. No claim of efficient runtime for arbitrary large precision or close-to-critical m*. These are rigorous explicit error prescriptions, not a claimed implementation benchmark.

## 7. Literature and scope

The underlying scalar Gibbs identity and finite rate-distortion optimization are standard (Csiszár–Körner *Information Theory: Coding Theorems for Discrete Memoryless Systems*, second edition 2011; Polyanskiy–Wu *Information Theory: From Coding to Learning*, 2025). Compact adversarial kernel games are standard finite-game minimax limits. Hard-error weighted interval context and graph entropy credited in its companion. The connection of entropy and minimax coding is historically explicit in Donoho, Stanford technical report 2000-38, §8.2. Allard–Bölcskei JFA2026 arXiv2504.18321v2 and older Carl/Kühn diagonal entropy order estimates credited by the associated manuscripts. This companion does not claim novelty of LP, scalar information duality, matrix minimax, positive-definite Fourier methods, or the zeta series. It supplies explicit exact kernel characterization with all-space attainment and quantified truncation and elementary grid errors for the specific scalar integrals in the diagonal entropy theorem. No external priority search establishes first originality. No complex spaces, q<1, arbitrary noncomputable-parameter numerical algorithm, or formal verification claim.

The universal tail estimate was independently supplied and checked in the prior-lane audit; it is included here as a proof to avoid relying on a hidden computational branch. Independent review should especially check the compact min/max orientation, the Jensen direction, lossless escaped-mass repair, explicit truncation cost sign and tail Q mixture, matrix-grid certification under outward rounding, and all integral exponents/endpoint cases. The associated exact entropy theorems require their own audits; this scalar proof alone does not establish worst-case covering asymptotics without them.
