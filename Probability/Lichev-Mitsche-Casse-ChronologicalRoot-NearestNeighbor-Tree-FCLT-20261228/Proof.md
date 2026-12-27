# Chronological-root degree fluctuations in Euclidean online nearest-neighbor trees

**Candidate for independent mathematical and priority review.** Exact all-fixed-dimension logarithmic variance, strict positivity, functional central limit theorem, one-dimensional coefficient and high-dimensional limit. No public edit. This is a different statistic from the typical Palm degree.

## 1. Source and scope

Lyuben Lichev and Dieter Mitsche, *New results for the random nearest neighbor tree*, arXiv:2108.13014v3 (2023), direct https://arxiv.org/pdf/2108.13014, §1.1–1.3 define iid uniform positions on the flat d-dimensional torus of volume n, inserted chronologically, each joining its nearest predecessor. Their degree sequence, maximum degree, height and diameter results are known. Their printed p6 Question 1.11 asks for a dimension-dependent nonlocal graph property not obtainable from the usual local limit G∞. Their immediately preceding discussion emphasizes the dimension-independent leading terms of height and diameter. We identify a new dimension-dependent second-order statistic at the **chronologically first, distinguished root**. This is a rooted/chronologically labelled graph statistic requiring no spatial coordinates, but is not asserted to identify the root in an unlabelled tree, to distinguish every pair of dimensions, or to resolve the literal stronger Question 1.11 in every interpretation. In fact, the marked Palm star conditioned on an arbitrarily early arrival determines our pair kernel, so no claim that this statistic is inaccessible from all possible marked local limit data.

Jérôme Casse, *Siblings in d-dimensional nearest neighbour trees*, Bernoulli 31 (2025), 1300–1324, DOI10.3150/24-BEJ1771, arXiv:2302.10795, direct https://arxiv.org/pdf/2302.10795, already proves dimension-dependence of the mean sibling count of a typical vertex, S_1=1+log2, S_d→2 with explicit integral and high-dimensional asymptotics. Also explicitly notes the mean chronological root degree H_(n−1). Our result concerns the fluctuations of that chronological root, not the known mean or typical sibling count. In §8 we show the corresponding pair kernel recovers Casse's known formula with a different time weighting. His overlapping-ball geometry is credited prior. The repo's December24/26 Lichev–Mitsche papers already prove typical marked-Palm root star, geometric degree/leaf laws and full finite-radius high-d limits; those are not duplicated.

Live repository searches in blakestone-x/math for 2108.13014, Lichev Mitsche root degree variance, nearest-neighbor root degree CLT, and chronological root variations found those typical Palm papers and known one-dimensional degree/leaf/max paper, but no chronological root fluctuation result. Conventional indexed searches using exact titles and root degree CLT/variance, plus specialist-indexed WRS, Hexagon, alphaXiv, AIProofWatch, found source, Casse, and power-weighted total edge-length CLT papers, no exact root degree logarithmic variance/functional CLT. This remains provisional priority, not novelty certification.

## 2. Theorem

Take one infinite sequence of iid uniform points on the unit flat torus in R^d/Z^d, attach each point after the first to its nearest earlier point, and let D_d(m) be the degree of the first point after m arrivals, D_d(1)=0. This is exactly the source graph law after rescaling its volume-n torus; the infinite coupling across m uses unit torus merely to put all n on a common space. For each fixed integer d≥1 there is a deterministic constant σ_d²∈(0,∞) such that

    E D_d(n) = H_(n−1),
    Var D_d(n) / log n → σ_d²,                            (1)

and, as a process in the Skorokhod J1 space on any fixed compact interval 0≤t≤A,

    [D_d(max(1, floor(n^t))) − t log n]/sqrt(log n)
           ⇒ σ_d standard Brownian motion at time t.     (2)

In particular the centered degree has nondegenerate Gaussian limit at scale sqrt(log n). All limits in n are for a fixed d; no uniform joint growing-dimension theorem claimed.

The exact variance constant is a one-dimensional ratio integral of an explicit geometric pair kernel. Let v_d be Euclidean unit ball volume, V(x)=v_d |x|^d, C_x=B(x,|x|), and I(x,y)=|C_x∩C_y|. Define for u≥1

    k_d(u)= u ∫_(R^d) ∫_(R^d)
             1_{x∉C_y} exp{−V(x)−u V(y)+I(x,y)} dx dy.   (3)

Boundary ties have measure zero, so open or closed balls give the same integral. Then

    σ_d² = 1+2∫_1^∞ [k_d(u)−1] du/u.                     (4)

The integral is absolutely convergent. Moreover

    σ_1²=1−log2,      lim_(d→∞) σ_d²=1.                  (5)

Thus the chronological root has a strictly dimension-dependent fluctuation law (e.g. dimension one versus every sufficiently large fixed dimension), though its leading mean is dimension-independent. We do not claim monotonicity in d.

## 3. Stationary logarithmic-time point process

Let Π be a Lebesgue intensity-one Poisson process on R^d×(0,∞); insert a deterministic root at (0,0). A Poisson point (x,t) attaches to the origin precisely when Π has no earlier point in C_x. The infinite process has infinitely many points globally at each bounded time interval, but candidate root child events on every compact time interval bounded away from zero have finite mean, hence are locally finite almost surely. The other tree edges need not be constructed.

Let N(a,b] count those root children at times a<t≤b, 0<a<b. By the Mecke identity (a single forced point), the child rate is

    ∫ exp(−t V(x)) dx = 1/t,

because under Lebesgue measure the radial variable V(x) pushes forward to ordinary Lebesgue measure on (0,∞), with independent uniform direction. Thus E N(a,b]=log(b/a). The map (x,t)↦(e^(−h/d)x,e^h t) preserves space-time volume, origin, balls and earlier relation. Consequently the child point process under time coordinate log t is stationary.

For two forced points (x,t), (y,s), t<s, the earlier x must not lie in C_y; the earlier void cylinder has volume t V(x), the later one s V(y), and overlap t I(x,y). The joint intensity at t,s is therefore

    ∫∫1_{x∉C_y} exp{−t V(x)−s V(y)+t I(x,y)} dxdy
         = [1/(ts)] k_d(s/t),                            (6)

by scaling both spatial variables by t^(1/d). This is ordinary two-fold Mecke; the forced earlier point obstruction is essential. In particular, with L=log T≥0,

    Var N(1,T] = L + 2∫_1^T (L−log u)[k_d(u)−1] du/u.    (7)

The diagonal contribution is L, all distinct ordered pairs have density (6), and the product mean density is 1/(ts). This integral identity follows by first integrating t∈[1,T/u].

### Absolute convergence

For each u≥1, choose independent exponential mean-one A,B and independent uniform spatial directions, and choose radii |x|=(A/v_d)^(1/d), |y|=(B/(u v_d))^(1/d). Then (3) is

    k_d(u) = E[1_{x∉C_y} e^I],      0≤I≤min(A,B/u).

Hence

    |k_d(u)−1| ≤ E(e^I−1)+P(x∈C_y).                    (8)

For 1≤u≤2 the first term is uniformly bounded by E exp((A+B)/2)=4. For u≥2 use e^I−1≤(B/u)e^(B/u), expectation ≤4/u. The excluded-point event implies |x|≤2|y|, hence A≤2^d B/u; its probability ≤2^d/u since 1−e^−z≤z. For fixed d, these estimates show (4) absolutely convergent. Dividing (7) by L and dominated convergence proves Var N(1,e^L]/L→σ_d² finite and nonnegative.

## 4. Strict positivity of the variance constant

We give a lower bound for every dimension; it is not inferred merely from positivity of the event process.

Fix d. Let p_d=P(⟨U,e_1⟩>1/2)>0 for a uniform direction U on S^(d−1) (d=1 gives p_1=1/2). Let c_d=p_d(e^−1−e^−2)>0. Choose a fixed V>1 so that c_d log V≥2, and choose 0<a0≤1/V. For T>V let

    E_T={(z,t): 1<t<T/V, a0/2≤t V(z)≤a0}.

Here V(z) is the ball-volume function from §2, whereas the scalar V>1 is the chosen time factor; the meaning is indicated by the argument. The space-time measure of E_T is (a0/2) log(T/V). 

Consider the effect on F_T=N(1,T] of adding a deterministic point (z,t)∈E_T. It can add at most the single new child z itself, and it erases exactly those later root children y for which z∈C_y. Other existing points cannot become root children by adding a competitor, and the status of being a root child depends only on positions and birth times, not on parent assignments. Therefore

    E[F_T(Π+δ_(z,t))−F_T(Π)]
       ≤ 1 − ∫_t^(Vt)∫ 1_{z∈C_y} exp(−s V(y)) dy ds.

For s∈[t,Vt], restrict the integral's radial variable b=s V(y) to [1,2]. Then (|z|/|y|)^d = [t V(z)](s/t)/b ≤a0 V≤1. If angle cosine between z and y exceeds 1/2, then |z−y|<|y|, so z∈C_y. The radial-direction decomposition yields lower rate c_d/s and the double integral ≥c_d log V≥2. Thus the expected add-one change is at most −1 on E_T.

Set X_T=−(Π(E_T)−|E_T|). It is centered and Var X_T=|E_T|. Mecke gives Cov(F_T,X_T)=−∫_(E_T) E[F_T(Π+δ_w)−F_T(Π)]dw≥|E_T|. The needed second moments are finite by (7), or by the factorial moment estimates in §5. Cauchy–Schwarz yields

    Var F_T ≥ |E_T| = (a0/2) log(T/V).

Let T→∞ and use (7): σ_d²≥a0/2>0. This proof uses only a finite-measure compensated Poisson count and exact add-one semantics; no external first-chaos variance theorem is required.

## 5. Functional CLT for the stationary log-time process

For integers j≥0 let X_j=N(e^j,e^(j+1)] and take truncation X_j^(m) defined by ignoring all Poisson points born before e^(j−m) when deciding which points in the j-th block attach to the root. The deterministic root is still present. This truncation may only increase the count; it depends on Π restricted to absolute times (e^(j−m), e^(j+1)] and has stationary joint law in j under the scaling in §3. Thus truncated blocks at index separation >m+1 are independent. For m≥1,

    E[X_j^(m)−X_j]
       = ∫_(e^j)^(e^(j+1)) [1/(t−e^(j−m))−1/t]dt
       ≤ C e^−m.                                       (9)

The factorial moments of every fixed order p of X_j^(m) are uniformly bounded in j,m≥1, and of X_j likewise. To see this, apply p-fold Mecke; ignore all forced-point obstructions for an upper bound, and lower-bound the union space-time void volume by max_i(t_i−t0)V(x_i) ≥ p^−1 Σ_i(t_i−t0)V(x_i), where t0=e^(j−m) or zero. Integrating each spatial point gives p/(t_i−t0), each time over one block, and the product is bounded by (C p)^p. These bounds also imply uniform ordinary moments of all fixed integer orders.

The nonnegative integer difference in (9) is nonzero with probability ≤Ce^−m. Cauchy–Schwarz with fourth moments gives

    ||X_j^(m)−X_j||_2 ≤ C e^(−m/4).                    (10)

For a long log-time horizon L→∞, take m_L=ceil(16 log(L+2)); the sum of absolute centered discrepancies over O(L) indices tends to zero in L², by the triangle inequality and (10). Thus even the maximum over all partial sums, divided by sqrt L, is negligible in probability. The expectation difference is also negligible.

For completeness use an elementary independent-block functional CLT rather than assuming mixing. Fix A>0 and a range of O(AL) integer indices. Split the truncated centered sequence Y_j=X_j^(m_L)−E X_j^(m_L) into successive big blocks of b_L=floor(L^(1/5)) indices separated by gaps of m_L+2 indices. Treat any final incomplete block as a gap. Big block sums are mutually independent; all complete ones have the same distribution by stationarity. The gap set J has |J|=O(L m_L/b_L+b_L+m_L). To bound the maximum partial gap sum, partition J into m_L+2 residue classes modulo m_L+2. Within each class the variables are independent centered, so Doob's L² inequality for its successive partial sum gives expectation of maximal square ≤4Σ_{j in class} E Y_j². Summing classes with Cauchy gives

    E max_partial |gap sum|² ≤ C(m_L+2)|J| = o(L).

This includes the final incomplete block. In one big block, the maximum absolute internal partial sum is bounded by Σ |Y_j|, whose third moment is ≤C b_L³ by Minkowski and uniform third moments. Over O(L/b_L) big blocks, a union/Markov bound shows the maximum such internal deviation is o_P(sqrt L), because b_L²/sqrt L→0.

Let B_L denote one complete big block centered sum. By (10) its L² distance to the corresponding exact centered block sum is ≤C b_L e^−m_L/4=o(1); equation (7) with log duration b_L gives Var B_L/b_L→σ_d². Third moment bound E|B_L|³≤C b_L³ shows Lindeberg for the triangular independent block rows, since Σ E|B_L|³ / L^(3/2)=O(b_L²/sqrt L)→0. Cumulative variance of complete blocks ending by log-time index Lt, divided by L, tends to σ_d² t uniformly on 0≤t≤A (the gap-to-block ratio goes to zero). The standard independent triangular-array functional CLT now gives Brownian limit for the big-block cumulative sum step process; equivalently use independent mean-zero increments, Lindeberg and uniform variance clock. The gap/internal and truncation estimates transfer it to exact integer partial sums.

Noninteger log-time boundaries cause an error bounded by the maximum unit-log-block count plus a constant; uniform third moment and a union bound over O(L) blocks make this o_P(sqrt L). Therefore in D([0,A]),

    [N(1,e^(Lt)]−Lt]/sqrt L ⇒ σ_d B_t.                  (11)

The step processes are right-continuous under the (a,b] counting convention. Brownian limit is continuous. No positivity issue arises by §4.

## 6. Transfer to a finite torus and deterministic number of vertices

By translation invariance put the first torus vertex at the origin, and represent the remaining Poissonized arrivals on the centered cube Q=[−1/2,1/2)^d with time coordinate (0,∞). Couple these arrivals with the restriction of the same R^d×(0,∞) process. Let N_tor(T) count root children in torus through time T, including time (0,1] as needed, while N(1,T] is the infinite Euclidean late-time count.

For |x|<r0=1/8 the Euclidean ball C_x lies in Q (all points have |coordinate|<1/4), and the torus ball of radius |x| centered at x has exactly this representative. Thus for such x, the torus and Euclidean event of attachment to root agree at all times exactly. For other x the expected number of root children after time1 is finite in both models, uniformly in terminal T. In Euclidean geometry integrate ∫_1∞∫_{|x|≥r0} exp(−t V(x))dxdt; the radial lower cutoff c=v_d r0^d>0 gives ∫_1∞e^−ct dt/t finite. In the torus any far point has torus radius ≥r0 under the centered representative and its forbidden ball has volume ≥v_d r0^d, giving same finiteness on compact spatial torus. These far counts have finite second moments as well by two-fold Mecke bounding the pair void volume below by half the sum of the two time-space cylinder volumes. The Euclidean second factorial moment is bounded by the square of ∫_1∞∫_{|x|≥r0} e^(−t V(x)/2) dxdt and similarly for torus. Early torus count has all moments since bounded by the Poisson arrivals till1. Consequently

    sup_(T≥1) |N_tor(T)−N(1,T]| ≤ C(Π)

for a nonnegative random C(Π) with finite second moment. In particular variances of these counts differ by O(sqrt(log T)+1) by Cauchy-Schwarz and (7); their functional CLTs on every compact t-range agree after dividing by sqrt L.

On unit torus the total arrivals form a rate-one Poisson time process; let τ_m be its m-th arrival time (m≥1), τ_0=0, independent iid uniform ordered positions. The chronological-root degree D_d(n) is exactly N_tor(τ_(n−1)). For process transfer couple all n. Almost surely τ_m/m→1 and τ_m>0 for every m≥1, so

    sup_(m≥1) |log τ_m−log m| < ∞ almost surely.

Define the time change at t by S_n(t)=max(0, log τ_(max(1,floor(n^t)−1))/log n), where m=1 is used only to avoid log0. For the actual m=0 near t=0, root degree is zero; with this convention the difference is at most the count through max(τ1,1), finite a.s. Clamping any τ<1 to 1 changes count by at most early torus count. The deterministic difference between log(max(1,floor(n^t)−1)) and t log n is uniformly bounded for t≥0 (for n^t≥3, ratio ≥1/3; smaller values both logs O(1)). Hence S_n→identity uniformly on [0,A] almost surely, and S_n maps into [0,A+1] for all sufficiently large n a.s. Use the established torus CLT on [0,A+1]. Its tightness with continuous limit implies modulus of continuity in probability on vanishing time windows. Therefore composing with S_n and correcting centering by [log τ_m−t log n]/sqrt(log n) gives (2). No independence of the time change from the child process is used.

For variance at exactly n, where distributional time change alone is insufficient, give a separate L² estimate. Let h_n=n^(3/4). With probability at least 1−Ce^(-c sqrt n), τ_(n−1) lies in [n−h_n,n+h_n], by Chernoff bounds for rate-one Poisson counts at the endpoints. On this event the absolute count difference between N_tor(τ_(n−1)) and N_tor(n) is at most the root-child count W_n in that window. For t≥1, integrating the torus single candidate exponential exp(−t V_tor(x)/p) spatially is ≤C_{d,p}/t: use exact Euclidean radial volume near0 and exponential suppression outside. By first and second Mecke factorial estimates (as §5, using union void volume ≥half sum), E W_n≤C h_n/n and E[W_n(W_n−1)]≤C(h_n/n)². Hence E W_n²→0. On the exceptional event the absolute difference is at most n+P_n, where P_n is total Poisson arrivals by time n. Cauchy-Schwarz and E(n+P_n)^4=O(n^4) bound exceptional contribution to the second moment by O(n² e^(-c sqrt n/2))→0. Thus

    ||D_d(n)−N_tor(n)||_2→0.

Combined with the uniform bounded L² torus-to-Euclidean difference and (7), variance ratio (1) follows. The exact expectation in (1) is elementary and known: for arrival j>1, conditional on its position the j−1 iid predecessor locations are exchangeable and have almost surely unique closest point, hence chance first vertex is the parent 1/(j−1). Sum yields H_(n−1). Centering by log n only changes a bounded term.

## 7. Dimension-specific constants

### Dimension one

In R, C_x is the open interval between 0 and 2x (or reversed endpoints if x<0). Under the independent A,B exponential representation of §3, signs are independent uniform. For opposite signs there is no obstruction and I=0. For same signs, x∉C_y means |x|≥2|y|, i.e. A≥2B/u, and on this event C_y⊂C_x, I=B/u. Therefore

    k_1(u) = 1/2 + (1/2)∫_(b>0)∫_(a≥2b/u) e^(−a−b+b/u) da db
           = 1/2 + u/[2(u+1)]
           = 1−1/[2(u+1)].

Consequently σ_1²=1−∫_1∞du/[u(u+1)]=1−log2. Positive.

### High dimensions

We show both terms on the right side of (8) have integrals tending to zero against du/u as d→∞.

For the overlap term, for each fixed u≥1, A,B have dimension-independent exponential laws. With A,B fixed positive, ratios of radii |y|/|x|=(B/(u A))^(1/d)→1. The cosine of independent uniform directions tends to0 in probability (variance 1/d), so |x−y|/|x|→sqrt2 in probability. On the event these ratios are sufficiently close to their limits, the intersection C_x∩C_y lies in a cap of B(x,|x|) of projection threshold at least c|x| for some absolute c>0. Indeed writing w=z−x, D=y−x, the condition |w−D|²≤|y|² implies w·D≥(|D|²−|y|²+|w|²)/2≥(|D|²−|y|²)/2, and after division by |D| the latter is a fixed positive fraction of |x| near the limiting ratios. The volume fraction of that cap is at most 1/[c²(d+2)] by the second coordinate moment of a uniform ball point. Consequently I=|C_x∩C_y|→0 in probability (first restrict A,B to a fixed positive compact, then relax it). The bound e^I≤exp((A+B)/2) and the dimension-independent exponential law give uniform integrability, even in L^(1+δ) for δ<1. Thus E(e^I−1)→0 at each fixed u. Uniform bound 4 for u≤2 and 4/u for u≥2 from §3 is integrable against du/u. Dominated convergence proves the overlap term contributes o(1).

For the obstruction probability p_d(u)=P(x∈C_y), with A,B,directions coupled across u it decreases in u because the condition is cos(angle) ≥ |x|/(2|y|), and |y| decreases. At u=1 restrict A≥e^(−δ d), B≤e^(δ d), for fixed small δ>0 (e.g. δ=0.1). There |x|/(2|y|) ≥ e^(−2δ)/2 = c>0. The fourth moment of a uniform sphere coordinate is 3/[d(d+2)], so p_d(1)≤O(d^−2)+P(A<e^−δd)+P(B>e^δd)=O(d^−2). Thus

    ∫_1^(4^d) p_d(u) du/u ≤ (d log4) p_d(1) →0.

For the remaining u>4^d, p_d(u)≤2^d/u by §3, so the integral is ≤2^−d. This proves ∫_1∞ p_d(u) du/u→0. With (8) and (4), lim σ_d²=1. We have not sought sharp rate or monotonicity.

## 8. Relation to Casse's typical sibling integral, and local-limit interpretation

The same kernel (3) captures the second factorial moment of the number of children of the typical Palm vertex whose birth time is uniform T∈(0,1). Condition on its mark t. In the space-time PPP of the source local limit, insert the root at origin/time t, and count its children in (t,1]. Root attachment decisions use all prior Poisson points, including those born before t, not only points after t. Thus conditional child process has the same law as the restriction N(t,1] of our origin-at-time-zero process: the location of the deterministic root's birth changes only which candidates become its children, and for candidates after t the condition on other PPP points is exactly the same. In particular its conditional second factorial moment is 2∫_t^1 ds/s ∫_s^1 du/u k_d(u/s).

Averaging t uniform, Tonelli first gives 2∫_0^1 ds ∫_s^1 du/u k_d(u/s). Change ratio v=u/s, then s runs in (0,1/v), to obtain

    E[M(M−1)] = 2∫_1∞ k_d(v) dv/v².                      (12)

In a finite rooted tree the sum of oriented child sibling counts is Σ_v C_v(C_v−1), where C_v is the number of children of v. The corresponding typical Palm expectation is exactly Casse's known limiting mean sibling count. The source papers justify this typical/local-limit transition and moments; we only present the direct Palm identity (12), not a new convergence theorem for that empirical statistic. For d=1 (12) yields 1+log2 as already proved by Casse; for our first root variance the different logarithmic weighting (4) yields 1−log2. High-d limit of (12) equals2 (Casse's more precise exponential asymptotic is prior; our (5) is a separate chronological-root phenomenon).

Consequently the present exact first-root fluctuations relate rare early-arrival Palm geometry to a chronological degree at macroscopic graph size. The result can be read as progress toward the source's search for dimension-sensitive nonlocal statistics, but does not resolve the literal prohibition against derivability from the entire marked local limit, does not prove all-dimensional monotonicity, and does not identify the chronological root from an unmarked unlabelled graph. This precise limitation is intentional.
