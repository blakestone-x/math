# A non-Gaussian final painting law on vertex-transitive Cayley graphs

Two independent internal mathematical/source audits passed, 27 December 2026. Historical priority provisional.

## 1. Source and result

Jason Miller, *Painting a graph with competing random walks*, Annals of Probability 41 (2013), 636–670, DOI 10.1214/11-AOP713, arXiv:1003.2168v2, https://arxiv.org/pdf/1003.2168. Section 1 specifies two independent discrete-time lazy walks starting from stationarity; a vertex is permanently painted by the first visitor and an independent fair coin breaks ties. Theorem 1.3 gives variance asymptotics under Assumption 1.2. Section 6(1), PDF physical page 34, conjectures that the final number of vertices of one color, centered and divided by its standard deviation, tends to a normal law for *all* graphs satisfying Assumption 1.2.

We exhibit a sequence of connected simple undirected vertex-transitive Cayley graphs satisfying all three parts of that assumption, with an explicit non-Gaussian limit. In particular, the counterexample does not use weighted edges, continuous-time replacements, nonstationary starts, a nontransitive bottleneck, or a fixed fraction of the mixing time relative to the graph size. The original variance theorem itself is unaffected.

Fix any real a with 0<a<1/2. For integer m→∞ choose an odd positive q=q_m∼m^a, q<m. Make two cliques on m vertices each, indexed by Z_2×Z_m, and connect each (0,j) to (1,j+s) for s in a symmetric subset S_m⊂Z_m of size q, e.g. consecutive offsets from −(q−1)/2 to (q−1)/2. This gives G_m, the Cayley graph on Z_2×Z_m with generator set {(0,s):s≠0}∪{(1,s):s∈S_m}. It has 2m vertices and degree D=m−1+q.

Let A_1 be the final first-visitor color-1 set, under exactly Miller's lazy random walk and tie convention. Then

$$
\frac{q}{m}(|A_1|-m)
\ \Longrightarrow\
L=-\frac14\int_0^\infty e^{-t/2}B_+(t)\,dB_-(t),
\tag{1}
$$

where B_+, B_- are independent standard Brownian motions. The second moments converge, and

$$
\operatorname{Var}(|A_1|)\sim \frac{m^2}{16q^2}.
\tag{2}
$$

Conditionally on B_+, L is centered Gaussian with variance (1/16)∫_0^\infty e^{-t}B_+(t)^2dt. This variance is nonconstant, so the standardized law is not Gaussian. In particular the full universal normality conjecture is false. No statement about fixed-dimensional tori is made.

Priority: direct source and ordinary title/author/source-ID searches including the specialist terms normal limit and non-Gaussian counterexample found no direct exact counterpart; the related recent Maxence Baccara, *On the range of competing random walks*, arXiv:2607.02406 (July 2026), https://arxiv.org/abs/2607.02406, concerns deterministic-time competitive ranges on the infinite lattice with stable-law increments, not terminal first-visit painting on a growing finite vertex-transitive graph. Standard telegraph-process martingale invariance principles, martingale stochastic integration and independent-label bounded differences are prior machinery. Live repository exact-ID search 1003.2168 returned no result; broad author/title search at reference 894de192dd7b0e30a31f57cdb22c92dd6aabc376 gave unrelated archive snippets, no exact match. Priority remains provisional, not a first claim.

## 2. Verification of Miller's hypotheses

Use move probability λ=1/2, so each tick has holding probability 1−λ. Write

$$
c=c_m=\lambda q/D,\qquad \rho=1-2c.
$$

Each walk's clique sign Y_j∈{−1,+1} flips independently with probability c per tick. The two sign chains are stationary and independent. The nonmacro Fourier eigenvalues of the nonlazy transition are

$$
(-1\pm\widehat{1_{S_m}}(k))/D,\qquad k\ne0.
$$

Indeed, summing a nontrivial Z_m character over the nonzero within-clique offsets gives −1, and the cross term is the character sum over S_m. Symmetry makes it real, and its modulus is at most q. After laziness, their moduli are bounded by any fixed b>1/2 for all sufficiently large m, say b=3/4. The remaining eigenvalues are 1 and ρ. Fourier inversion thus represents the kernel relative to uniform stationarity as 1 plus the macro term of absolute magnitude ρ^j and the sum of 2m−2 high-mode terms of total absolute magnitude ≤2m b^j. The uniform mixing time threshold in Assumption 1.2 is 1/4. For j proportional to m/q the high-mode sum vanishes and the macro term sets the maximum, yielding

$$
T_{\rm mix}\sim\frac{\log4}{2c}\asymp m/q.
$$

This tends to infinity and satisfies T_mix=o(m/(\log m)^2).

For the Green function g(x,y)=∑_{j=0}^{T_mix} P^j(x,y), Parseval in the Fourier basis gives

$$
\sum_y g(x,y)^2
=\frac1{2m}\sum_{\chi}\left|\sum_{j=0}^{T_{\rm mix}}\mu_\chi^j\right|^2
\le C\left(1+\frac{T_{\rm mix}^2}{m}\right).
$$

The high-mode geometric sums are bounded by 1/(1−b), while the two macro sums are at most T_mix+1. This upper bound is o(T_mix/\log(2m)) because both \log m/T_mix and T_mix\log m/m tend to zero. Dropping y=x can only improve it. Finally, for any distinct x,y,z, at every step before the first hit of {y,z}, the conditional probability of hitting it next is at most 2λ/D. Thus

$$
P_x(\tau(y)\wedge\tau(z)\le T_{\rm mix})
\le 2\lambda T_{\rm mix}/D=o(1)
$$

uniformly. Taking a sufficiently late subsequence if necessary gives a single bound ρ_0<1, as required by part (3). These are exactly all parts of Assumption 1.2.

## 3. A discrete-time independent-label reduction

Let J=J_m=⌈K m\log m⌉, T=J/m, with a fixed sufficiently large K. Each walk independently chooses at each tick whether to move, with indicator I_{i,j} of mean λ. Given a move, choose independently whether to cross, with probability p=q/D. When moving within a clique, choose uniformly from the other m−1 labels; when crossing, choose a uniform offset in S_m. This is an exact construction of the source walk.

Construct an ideal list of painting samples by assigning an independent uniform label of the current clique to each active move, and likewise uniform labels at the stationary initial time. Conditional on the move indicators and macro signs, all these ideal labels are independent. Couple actual internal moves to ideal labels: if the ideal draw differs from the actual previous label, use it; if it equals the previous label, draw uniformly from the other labels. The resulting conditional law is exactly uniform over the other m−1 labels. Cross moves may be coupled arbitrarily and all counted as possible mismatches. A holding step adds no new visit to either list. Couple the initial labels identically.

Let E_m count possible mismatches in the two lists up to J. Cross counts are binomial, with mean O(q\log m). For an internal move the only possible mismatch comes from the independent uniform label equaling the actual old label, a conditional probability 1/m. The conditional-probability bound implies second moment O((J/m)^2+J/m) by expanding the sum of pair indicators and conditioning the later one on its past. Hence

$$
\|E_m\|_2=O(q\log m+\log m).
\tag{3}
$$

Changing one entry in a colored sampling list can change the color of at most two vertices (the old and the new label); this also holds for their possibly unpainted status at horizon J. It holds whether a fixed simultaneous ordering or the fair coin tie-breaking is used, since the histories of all other vertices are unchanged. To use exact expectation formulas below, order two active moves at the same tick by a fixed walker order. This differs from the actual fair tie rule in the ideal list only when both walks at that tick newly visit the same vertex. Such ticks are bounded by all same-label simultaneous ideal active pairs. Given the macro/clock information their per-tick probabilities are ≤1/m and they depend on disjoint independent label pairs as the time varies. Their second moment is O((\log m)^2+\log m). The actual tie rule may first be coupled through label replacement with the same preassigned fair coins (one for each vertex), and then compared with the ideal deterministic tie rule. Initial visits contribute at most two vertices to the net count and may now be omitted.

We also need full rather than truncated painting. The next section supplies the elementary moment estimate, for every fixed r≥2,

$$
E\sup_{0\le t\le T}|W_i(t)|^r
\le C_r q^{-r/2}(1+T)^{r/2},\qquad
W_i(t)=\frac1m\sum_{j\le mt}Y_{i,j-1},
\tag{4}
$$

with linear interpolation. The signed active move counts divided by m differ from λW_i by a martingale with bounded increments plus a cross-count error, while their unsigned counts divided by m differ from λt by a martingale with bounded increments and interpolation. These facts are detailed in section 5. They show, by a sufficiently high fixed moment in (4), bounded-increment moment estimates and binomial tails, that at T=K log m+O(1/m) each clique has received at least (λ/4)mT ideal samples from the first walker alone, except on an event of probability O(m^{-A}) for any prescribed fixed A. To see the large-deviation estimate directly, the signed occupation error exceeding T/8 has probability ≤ C_r(qT)^{-r/2} for T≥1; q grows as a fixed positive power. The unsigned and signed martingale clock errors exceeding λT/8 have arbitrarily high polynomially small tail by their bounded differences, and the crossing count exceeding λmT/16 does as well since q/m→0. Constants can be adjusted by taking the several errors each below λT/16, giving both clique sample counts ≥(λ/4)mT.

Conditional on this event, each clique is covered by ideal independent samples with probability at least 1−m exp(−λT/4). Choosing K sufficiently large and r sufficiently high gives failure probability O(m^{-A}) for any particular A needed below (take A>2+2a). If the ideal list covers both cliques, any vertices unpainted in the actual list at J must occur among labels touched by the mismatches (and omitted initial samples do not hurt this bound), hence at most 2E_m+2 such vertices. Completing the actual process later can affect the net color difference by at most that many additional vertices. On the exceptional event we use the trivial bound 4m on a difference of two net painting counts. Together with (3), since q^2\log m/m→0, the error from replacing the true final count by the truncated ideal list's signed count is o(m/q) in L².

Let D_m be the ideal truncated number of color-1 vertices minus color-2 vertices, with deterministic simultaneous ordering and no initial samples, and let \mathcal H be the clock and macro sign history through J. Given \mathcal H, the labels are independent; changing one label changes D_m by at most 4 (indeed at most two vertex contributions each bounded in difference by 2). Efron–Stein therefore yields

$$
\mathbb E\left[(D_m-E[D_m\mid\mathcal H])^2\right]\le C J.
\tag{5}
$$

As q< m^{1/2−\epsilon} for some fixed ε>0, q√(J)/m→0. Consequently all sampling and tie noises are negligible in L² at the scale m/q. The only surviving random component is the conditional mean given the two macro histories.

## 4. Telegraph occupation martingales and their limit

For each sign chain set

$$
M_{i,j}=Y_{i,j}-Y_{i,0}+2c\sum_{\ell=1}^jY_{i,\ell-1},
\qquad
\beta_m=\frac{\sqrt q}{2mc},
\qquad X_{i,j}=\beta_m M_{i,j}.
$$

M is a martingale, since E[Y_j|past]=ρY_{j−1}. Its predictable bracket increment is 1−ρ²=4c(1−c), deterministic. The two martingales are independent and have zero predictable cross bracket. Each jump of X has absolute magnitude ≤4β_m=O(q^{-1/2}) and its bracket through time j/m is

$$
\beta_m^2\,4c(1-c)j=\frac{q(1-c)}{mc}\frac jm
\longrightarrow \frac{t}{\lambda}.
$$

The standard martingale functional central limit theorem (deterministic bracket convergence and vanishing bounded jumps) yields jointly on every compact time interval

$$
(X_{1,\lfloor mt\rfloor},X_{2,\lfloor mt\rfloor})
\Longrightarrow (\lambda^{-1/2}B_1,\lambda^{-1/2}B_2),
\tag{6}
$$

with B_1,B_2 independent standard Brownian motions.

Let U_i(t)=√q W_i(t). At grid times, U_i=X_i−β_m(Y_i−Y_i0). The difference is uniformly O(q^{-1/2}), and between grid points the interpolation error adds only O(√q/m). Thus (6) holds for U_i as well.

For completeness, all the fixed-power estimates used here follow from bounded jumps: the discrete martingale Burkholder inequality gives

$$
E\sup_{j\le mT}|X_{i,j}|^r\le C_r(1+T)^{r/2}\quad(T\ge0,r\ge2),
\tag{7}
$$

uniformly for large m. One may use the version bounding the moment by a constant times the r/2 power of the predictable quadratic variation plus the sum of rth jump moments: the former is O(T^{r/2}), while the latter is at most C_r q^{1−r/2}T because each conditional rth jump moment is bounded by C_r q^{-r/2}c. Thus the right side is indeed bounded as in (7); the uniform bounded correction from X to U proves (4). We also have \(E U_i(t)^2\le C(1+t)\) and \(E U_i(t)^4\le C(1+t)^2\).

## 5. Exact conditional mean and its reduction to a weighted area

Let s∈{−1,+1} index sides and let C_{i,s}(t) be the cumulative number of active arrivals of walker i on side s through tick ⌊mt⌋ divided by m. Interpolate linearly. Define

$$
A_i(t)=m^{-1}\sum_{j\le mt}I_{i,j},\quad
Z_i(t)=m^{-1}\sum_{j\le mt} I_{i,j}Y_{i,j}.
$$

Then C_{i,s}=(A_i+sZ_i)/2 exactly. The clock A_i satisfies

$$
\|\sup_{t\le T}|A_i(t)-\lambda t|\|_2=O(\sqrt{T/m}+m^{-1}).
$$

For Z_i, replace each Y_{i,j} with Y_{i,j−1}; their difference is zero except at a cross, and the discrepancy is bounded by twice the cross count divided by m. With the pre-step sign, subtracting λW_i gives the martingale sum m^{-1}∑(I_{i,j}−λ)Y_{i,j−1}; its L² maximal error is O(√(T/m)) by Doob's inequality. Therefore

$$
\left\|\sup_{t\le T}\left|C_{i,s}(t)-C^*_{i,s}(t)\right|\right\|_2
\le C\left(\sqrt{T/m}+\frac{qT}{m}+\frac1m\right),
\qquad
C^*_{i,s}(t)=\frac{\lambda}{2}\left[t+sW_i(t)\right].
\tag{8}
$$

The same clock bounds in every fixed L^r follow from the bounded-increment martingale inequality (using conditional variances O(J)) and elementary binomial moments. This justifies the high-power tail claims in section 3. Both C_{i,s} and C^*_{i,s} are nondecreasing, since W_i has slopes ±1 and λ>0.

For each sample in side s, conditional on \mathcal H its probability of being the first visit of its independently drawn label is exactly (1−1/m)^b, where b is the number of previous samples in that same side from either walk. Hence its expected signed net increment is the sign of its walker multiplied by this probability. Divide the sum by m. Replacing (1−1/m)^b by exp(−b/m) gives error at most C T²/m uniformly: b≤2J=2mT, the individual survival-weight error is at most C T/m, and the sum of all increments divided by m is at most 2T. Within one time step there are at most two arrivals, so the same expression is approximated by a Stieltjes integral over the interpolated paths with error O(T/m). Thus

$$
\frac{E[D_m\mid \mathcal H]}m
=\sum_s\int_0^T e^{-C_{1,s}(t)-C_{2,s}(t)}
\,d(C_{1,s}-C_{2,s})(t)+O(T^2/m).
\tag{9}
$$

Replacing every C by C^* in (9) gives an L² error bounded by C(1+T) times the right side of (8). Indeed every survival weight is nonincreasing from 1 with total variation at most one, so integration by parts bounds the perturbation of a Stieltjes integrator by twice its sup norm per monotone term. The change of the exponential coefficient is bounded by the uniform cumulative-count difference times the total integral variation ≤CT, because exponential on nonnegative arguments is 1-Lipschitz. Multiplication by q makes the total error o(1), since T=O(\log m), q∼m^a, a<1/2.

Write W_Σ=W_1+W_2 and W_Δ=W_1−W_2. The two side terms in (9), with C^*, sum *exactly* to

$$
-\lambda\int_0^T e^{-\lambda t}
\sinh\!\left(\frac{\lambda}{2}W_\Sigma(t)\right)\,dW_\Delta(t).
\tag{10}
$$

This identity is the cancellation of the first-order occupation fluctuation: the unsigned clocks have canceled between walkers and the signed first-order contributions cancel between the two cliques.

From (4), Taylor expanding the hyperbolic sine in (10) is valid at the required scale:

$$
\frac{q}{m}E[D_m\mid\mathcal H]
=-\frac{\lambda^2}{2}\int_0^T e^{-\lambda t}
U_\Sigma(t)\,dU_\Delta(t)+o_{L^2}(1).
\tag{11}
$$

Here and below an integral of the interpolated U paths is an ordinary pathwise Riemann–Stieltjes integral. To verify the error explicitly, on the event \sup_{t≤T}|W_\Sigma|\le1, the Taylor error times q is bounded by CqT \sup|W_\Sigma|³, since the variation of W_Δ is at most 2T. Its L² norm is O(T(1+T)^{3/2}/√q)=o(1) by the sixth moment in (4). On the complementary event, expression (10) is a difference of the original two nonnegative-survival integrals with absolute value at most CT. Its scaled bound CqT suffices, because (4) with sufficiently large r gives exceptional probability O(((1+T)/q)^{r/2}). The quadratic approximation on the exceptional event is bounded in L² by CqT (E[\sup|W_\Sigma|² 1_{bad}])^{1/2}, also o(1) by (4) with high r and sup|W|>1. This proves (11) without a stochastic-Taylor assumption.

## 6. Limit of the weighted ordinary area

We prove, jointly with the occupation limit, that the integral on the right of (11) converges in distribution and second moments to

$$
\int_0^\infty e^{-\lambda t}
(\lambda^{-1/2}B_1(t)+\lambda^{-1/2}B_2(t))
\,d(\lambda^{-1/2}B_1(t)-\lambda^{-1/2}B_2(t)).
\tag{12}
$$

The right hand stochastic integral is Itô. Its integrand and integrator are independent Brownian linear combinations, so there is no quadratic-covariation correction for their product.

A direct proof avoids invoking continuity of stochastic area for uniform convergence of paths, which would be invalid. Write f(t)=e^{−λt}. First, the two self terms are classical integration by parts:

$$
\int_0^T f U_i\,dU_i
=\frac12 f(T) U_i(T)^2-\frac12\int_0^T f' U_i^2\,dt.
\tag{13}
$$

Using (6) and (7), on each fixed horizon these converge jointly to the corresponding continuous Brownian formula, i.e. the weighted Stratonovich self integrals. In the *difference* of the self terms their deterministic quadratic variation corrections cancel: both limiting variances are t/λ. The tail from any T_0 to T in (13) has L² norm bounded by C(1+T_0)e^{−λT_0} plus an endpoint term C(1+T)e^{−λT}; hence vanishes uniformly as T_0→∞ (for T≥T_0). Uniform moments higher than two on fixed intervals follow from (7).

For cross terms i≠k, use the grid formula. On each tick, |ΔU_i|,|ΔU_k|≤√q/m. The difference between the path integral and its left-point grid sum is bounded in L² by

$$
C\sum_j \left(e^{-\lambda t_{j-1}}\frac q{m^2}
+\frac1m e^{-\lambda t_{j-1}}\frac{\sqrt q}{m}
\,\|U_k(t_{j-1})\|_2\right)=O(q/m+\sqrt q/m)=o(1),
\tag{14}
$$

uniformly even over arbitrarily long horizons. We used the Lipschitz change of f and the interpolation slope bound. The grid increments satisfy

$$
\Delta U_i=\Delta X_i-\beta_m\Delta Y_i.
$$

The first contribution ∑ f(t_{j−1})U_k(t_{j−1})ΔX_i is a martingale stochastic integral. Replace U_k by X_k at grid times: the sup-norm error is at most 2β_m and the bracket increment of X_i is deterministic O(1/m), so by the martingale isometry the L² error is O(β_m), uniformly over all horizons. For a fixed horizon the resulting martingale integral ∑ fX_k ΔX_i converges jointly with (6) to its Brownian Itô counterpart. A fully elementary argument uses deterministic partition approximations: replace the predictable integrand on each partition interval by its value at the left endpoint. Orthogonality and E|X_k(t)−X_k(s)|²≤C(|t−s|+1/m) show that the L² approximation error tends uniformly to zero as the mesh tends to zero. The resulting finite left sums converge by (6), and the Brownian integrals by Itô isometry. On fixed horizons the approximation also gives convergence of second moments: each left sum has convergent second moments by the fourth and higher maximal bounds (7), and the uniform L² approximation transfers them. The infinite-time tail of the discrete integral has squared L² norm at most C∑_{j/m≥T_0}m^{-1}e^{−2λj/m}(1+j/m), which tends to zero uniformly as T_0→∞. The corresponding Brownian bound is identical.

It remains to show the correction −β_m∑ fU_k ΔY_i vanishes in L², rather than relying on the small size of β_m Y_i times a possibly large total variation. Discrete summation by parts writes it as two endpoint terms plus β_m∑ Y_{i,j} Δ(fU_k)_j (up to the harmless choice of indices). Endpoints and the summand arising from Δf are O(β_m) in L², uniformly by (7) and exponential damping. The remaining summand is a constant bounded independently of m times

$$
m^{-1}\sum_j f(t_{j-1})Y_{i,j}Y_{k,j-1}.
\tag{15}
$$

The coefficient is β_m√q= q/(2mc)=O(1). The product sign process in (15) has mean zero, and by independence and stationarity its covariance at lag h is ρ^{2|h|}. Hence its weighted time average has second moment bounded by

$$
\frac C{m^2}\sum_j e^{-2\lambda j/m}\sum_{h\in\mathbb Z}\rho^{2|h|}
\le \frac C{mc}=O(1/q),
$$

with endpoint indices adjusted if needed. This establishes the correction claim uniformly over all horizons. It is at this point that the fast macro fluctuations and independence of the walks are essential.

Combining the cross terms with the difference of (13) proves (12). Second moment convergence of the complete sum follows by the same joint finite-partition approximation (or polarization), and the uniform tail bounds. There is no dependence on an artificial continuous-time change of either walk.

## 7. Non-Gaussian law, exact variance and consistency

By (3)–(5), (9)–(11) and section 6, the L² errors in the approximation of the scaled actual signed count vanish. If the actual final net difference is D_actual=|A_1|−|A_2|, then |A_1|−m=D_actual/2 exactly, since all 2m sites are eventually painted. Consequently its normalized weak limit is

$$
-\frac{\lambda^2}{4}\int_0^\infty e^{-\lambda t}
(\lambda^{-1/2}B_1+\lambda^{-1/2}B_2)
\,d(\lambda^{-1/2}B_1-\lambda^{-1/2}B_2)
=-\frac{\lambda}{2}\int_0^\infty e^{-\lambda t} B_+\,dB_-,
$$

where \(B_\pm=(B_1\pm B_2)/\sqrt2\) are independent standard Brownian motions. In our λ=1/2 convention this is (1). Centering by m is the exact mean because the original initial law and tie rule are symmetric between the walkers.

By Itô isometry,

$$
E L^2=\frac{\lambda^2}{4}\int_0^\infty e^{-2\lambda t}t\,dt=\frac1{16}.
$$

Second moments converge by the L² reductions and area estimates, proving (2). The mixture variance

$$
V=\frac{\lambda^2}{4}\int_0^\infty e^{-2\lambda t}B_+(t)^2dt
$$

has strictly positive variance: a centered jointly Gaussian pair has covariance of squares equal to twice the square of its covariance, hence

$$
\operatorname{Var}(V)=
2\left(\frac{\lambda^2}4\right)^2
\int_0^\infty\!\int_0^\infty e^{-2\lambda(t+s)}\min(t,s)^2\,dt\,ds>0.
$$

It is finite by exponential damping. Conditional on B_+, the stochastic integral against independent B_- is centered Gaussian with variance V, so \(E L^4=3E V^2>3(E V)^2\), ruling out a Gaussian law. Thus

$$
\frac{|A_1|-m}{\sqrt{\operatorname{Var}(|A_1|)}}\Longrightarrow 4L,
$$

a variance-one mixed Gaussian, not N(0,1). The law is symmetric but excess kurtosis is positive. The proof claims weak convergence and convergence of second moments; the fourth-moment computation pertains to the limiting variable only, not a claim of convergence of fourth moments for the graph statistic.

The original source variance formula is consistent with this scale: our mixing time is proportional to m/q, and the low Fourier mode gives a nontrivial Green-kernel contrast on the two cliques. But unlike the source, this proof resolves the distribution in a regime dominated by a finite number of slow macro modes. It does not contradict the variance theorem, nor does it show non-Gaussian limits on tori. QED.
