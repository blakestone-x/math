# Almost sure empirical laws for broken Pareto records in every fixed dimension

Candidate for independent source and mathematical audit, 2026-12-27. No settled priority or external validation.

## 1. Source and theorem

James Allen Fill, *Breaking bivariate records*, Combinatorics, Probability and Computing 30 (2021), 105–123, arXiv:1901.08232, https://arxiv.org/pdf/1901.08232, published article https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/breaking-bivariate-records/02A030814A8C56F1C334EF9CBA868261. Section 4.1 (preprint p.13) states Conjecture 4.1: almost sure uniform-in-k convergence of the fraction of the first M successive Pareto record setters that kill k surviving records to \(2^{-(k+1)}\). Section 4.2 Conjecture 4.2 states the fixed-k version for every k≥0. The observation-time ratio in Conjecture 4.3 follows directly from the same limits. Theorem 1.2 in that paper addresses a *single observation*, conditioned on being a record, not the empirical record-epoch law. The conjectures ask for almost sure convergence along one indefinitely continued sample, not an expectation or marginal law. The proposed variance route in the source is unnecessary for that purpose. We do not claim the source's separate proposed variance and CLT conjectures.

Fill, *Breaking multivariate records*, Electronic Journal of Probability 28 (2023), DOI 10.1214/23-EJP968, arXiv:2109.14846v2, https://arxiv.org/pdf/2109.14846, Theorems 1.3 and 1.3′ give the limiting conditional marginal distribution \(\mu_d=\mathcal L(\mathcal K(d))\) of the number killed given that the \(n\)-th observation is a record, in all fixed dimension d. For d=2 this is the shifted geometric law above. Proposition 4.1 proves all moments finite; Lemma 3.8 even gives an exact Gamma expression for the expected number of killed current records at a sufficiently distant transformed location. These are credited prior. The following theorem upgrades the conditional marginal law to a samplewise record-epoch empirical law in every fixed dimension, including all moments.

**Theorem.** Let \(X_1,X_2,\ldots\) be iid d-dimensional observations with independent continuous coordinate distributions, \(d\ge2\) fixed. The orientation for each coordinate may be chosen increasing or decreasing. Write \(K_m^*\) for the number of still-surviving prior Pareto records killed by the m-th record-setting observation. Let
\[
\widehat\mu_M=\frac1M\sum_{m=1}^M\delta_{K_m^*}.
\]
Then, almost surely,
\[
\|\widehat\mu_M-\mu_d\|_{\rm TV}\longrightarrow 0,\qquad
\frac1M\sum_{m=1}^M(K_m^*)^q\longrightarrow
\mathbb E[\mathcal K(d)^q]\quad(q=1,2,\ldots).
\tag{1}
\]
In particular the original bivariate conjectures 4.1–4.3 follow simultaneously after the observation-time change, in fact in the stronger total variation metric, along with convergence of every empirical moment. The record count among the first n observations satisfies \(R_n\sim (\log n)^d/d!\) almost surely, a known type of record-count law derived here in the course of the proof, not a novelty claim. Independent continuous coordinate laws are reduced to uniform coordinates by coordinatewise probability integral transforms and reversal where needed, which preserve all coordinate comparisons almost surely (ties have probability zero). We use record-small orientation throughout.

## 2. Exact stationary spatial representation

Start with a homogeneous Poisson point process \(\Pi\) of intensity \(dt\,dx_1\cdots dx_d\) on the entire \((0,\infty)\times(0,\infty)^d\). For a point \((t,x)\), call it a full record if there is no other point \((s,y)\) with \(s<t\) and \(0<y_i<x_i\) for every i. At any such point define the full killed set to consist of earlier points \((s,y)\) with every \(y_i>x_i\), that are minima among the full observations strictly before t. In other words there is no other point with time \(<t\) strictly below y in every coordinate. All tests exclude the involved point itself. Although the full process has infinitely many earlier observations in the unbounded spatial domain, the lower spatial boxes of interest have finite volume and finite time intensity. These conditions define measurable attributes of the countable point configuration (using compact exhaustion); no chronological enumeration of the infinite process is needed. Equal coordinates or times among distinct points have probability zero, by countable bounded exhaustion and diffuseness. Denote the number of killed full records by \(K(t,x)\), initially allowing infinity.

Apply the smooth bijection
\[
u_i=-\log x_i\ (i=1,\ldots,d),\qquad
w=\log t-\sum_i u_i.
\]
The process in \((u,w)\in\mathbb R^d\times\mathbb R\) has intensity
\[
e^w\,du\,dw.
\tag{2}
\]
Indeed \(x_i=e^{-u_i}\), \(t=e^{w+\sum u_i}\), and the absolute Jacobian is \(t\prod_i x_i=e^w\). Any translation of u with w unchanged acts on original x by positive coordinate scaling and on t by a positive uniform scaling, preserving time ordering and coordinate comparisons. Thus record status, K, and relative log displacements from the record to its killed points are translation-covariant attributes.

In particular, the full projected record process in u, with K marks and w marks, is a stationary measurable factor of the Poisson process (2). It is ergodic under the integer translations of u. For example the underlying Poisson configurations in two bounded u regions and bounded w regions become independent under sufficiently large u-displacement. Cylinder events in bounded u,w boxes generate the full configuration sigma field by countable exhaustion; approximation of events then proves mixing of the underlying translation action, hence ergodicity. Equivalently, the restrictions to the half-open unit u cubes (each with whole w-axis, a sigma-finite intensity) are an iid family indexed by \(\mathbb Z^d\). Factors inherit ergodicity.

## 3. Intensity, exact mark law, and integrability

The Mecke formula at \((t,x)\) gives probability of record status
\[
e^{-t\prod x_i}=e^{-e^w}.
\]
Consequently the intensity of the projected full record process marked by w is \(du\,r(w)dw\), where
\[
r(w)=e^w e^{-e^w},\qquad \int_{\mathbb R}r(w)\,dw=1.
\tag{3}
\]
In particular the projection is locally finite almost surely (finite expected count on bounded u regions), including when all w are retained. The distribution of \(a=e^w=t\prod x_i\) under the intensity-normalized record mark law is standard exponential. All moments of \(|w|\) are finite by (3).

Conditional on the Poisson process having a record at the specified \((t,x)\) in the Mecke calculation, the earlier points projected onto their spatial coordinates are a homogeneous rate-t Poisson process outside the lower box \(\prod(0,x_i)\), with no points inside the box. This follows from independent restrictions of the Poisson process and projection of the finite time interval. Scaling each coordinate by \(1/x_i\) yields a homogeneous rate-a Poisson process on the complement of \((0,1)^d\) in the positive orthant. Its minima with all coordinates greater than 1 are precisely the killed set. Alternatively scaling these transformed points by \(a^{1/d}\) yields a unit-rate process outside the lower box with corner \((a^{1/d},\ldots,a^{1/d})\); the minima killed are those coordinatewise larger than that corner. Thus mixing over \(a\sim{\rm Exp}(1)\) produces exactly Fill's prior Theorem 1.3′ limiting law \(\mu_d\) (2023 version, pp.4–5). This is an equality of the spatial Palm mark distribution with that already identified marginal law, *not* a claim to rediscover the law itself.

For clarity one can directly check finiteness and a useful displacement estimate. By the conditional Mecke formula, at a full record of parameter a the expected number killed with ratio vector \(z=(y_i/x_i)_i\in(1,\infty)^d\) lying in a Borel set D equals
\[
a\int_D e^{-a(\prod_i z_i-1)}\,dz.
\tag{4}
\]
The exponent is the volume of the lower box of a prospective prior minimum minus the already empty unit lower box, times a. It is finite for the whole orthant of ratios at every a>0, for example by the substitution \(v_i=\log z_i\ge0\), making the integrand superexponentially decreasing in \(\sum v_i\) apart from a factor \(e^{\sum v_i}\). Integrating (4) over exponential a gives
\[
\mathbb E_{\rm rec}\#\{\text{killed ratio vectors in D}\}
=\int_D\frac{dz}{(\prod_i z_i)^2}.
\tag{5}
\]
For all D this is exactly 1; hence the full mark K is finite a.s. under the intensity measure. By local countable exhaustion and Mecke, almost surely every full record has finite K. Also the expected number of killed full records for which some log ratio exceeds b is at most \(d e^{-b}\) by (5). In fact the sum of the log ratios has the Gamma(d) first-moment tail in Fill's Lemma 3.8, which is prior.

Under the stationary record mark law, all moments of K are finite by Fill's Proposition 4.1, whose hypotheses and law have just been matched exactly. Thus for every integer \(q\ge0\),
\[
\int r(w)(1+|w|)^d\mathbb E_{\rm rec}[1+K^q\mid w]\,dw<\infty,
\tag{6}
\]
by Cauchy–Schwarz, using the \(2q\)-th K moment and the \(2d\)-th w moment. This suffices for weighted time trimming. No independence of K and w is assumed.

## 4. Almost sure spatial averaging

Use the conventional pointwise ergodic theorem for stationary integrable random measures under a \(\mathbb Z^d\) action along expanding regular boxes. One can apply the discrete pointwise theorem for tempered Følner sets to the integrable mass of the half-open unit cube; see E. Lindenstrauss, *Pointwise theorems for amenable groups*, Invent. Math. 146 (2001), 259–295. For explicit shape control, use axis-aligned boxes with fixed positive aspect ratios scaled by a factor L, approximated by integer cubes. Their lattice index sets have \(O(L^d)\) cardinality, boundary difference \(O(L^{d-1})\), and are Følner; for integer L their prior-index-set difference unions lie in a box of side \(O(L)\), verifying temperedness. The resulting a.s. limits for rational-coordinate boxes are mass intensity times Euclidean volume, after division by \(L^d\). Non-anchored rational boxes follow from inclusion-exclusion of anchored rectangles; boxes with some negative coordinates can also be handled directly but are not needed here. Countably many rational boxes and countably many measures below can be treated on one probability-one event. For a bounded Jordan measurable set B in the positive orthant, approximate it from above and below by finite disjoint boxes of a fine rational partition of a surrounding box; nonnegative measure gives a squeeze, and the Lebesgue volume difference tends to zero. Unit-cube boundary approximations can likewise be squeezed by arbitrarily close rational boxes. Finally real scaling parameter L follows by integer squeezing for the simplex used below (which is nested). This explains the standard random-measure conclusion without needing unrestricted anisotropic multi-index convergence in an \(L^1\) multiparameter theorem.

Let
\[
T_L=\{u\in[0,\infty)^d:\ \sum_i u_i\le L\},\quad V_L=L^d/d!\qquad(L>0).
\tag{7}
\]
The preceding result applies to \(T_L\) because its boundary has zero Lebesgue measure. For every fixed \(k\ge0\), let \(N_k(B)\) count full records projected into B whose full mark is k, retaining all w. Let \(N(B)=\sum_kN_k(B)\), and for \(q\ge1\) let \(N^{(q)}(B)\) be the sum of \(K^q\) over full record centers in B. These are nonnegative stationary ergodic random measures with integrable unit-cube masses and respective intensities \(\mu_d(k),1,\mathbb E_{\mu_d}K^q\). Therefore, almost surely,
\[
\frac{N_k(T_L)}{V_L}\to\mu_d(k),\qquad
\frac{N(T_L)}{V_L}\to1,\qquad
\frac{N^{(q)}(T_L)}{V_L}\to\mathbb E_{\mu_d}K^q.
\tag{8}
\]
These are limits simultaneously for all integer k,q, a countable family.

## 5. The true quadrant and calendar cut

Restrict the original PPP to \(0<x_i<1\) for all i, equivalently \(u_i>0\). It is the usual rate-one Poissonized arrival sequence of iid uniform observations in the source's cube, independently of arrival times. A point therein is a record in this restricted process exactly when it is a full record: an earlier full dominator has every coordinate lower than x and hence also belongs to that cube. Likewise an earlier point inside the cube is a surviving minimum in the restricted process at time t precisely when it is a full minimum at time t. Thus the killed set at a true record is *exactly* its full killed set intersected with the cube, not an approximation. Write \(K^+(t,x)\le K(t,x)\) for the true count.

In log coordinates the record time bound \(t\le e^L\) corresponds to the region
\[
\mathcal A_L=\{(u,w):u_i>0,\ \sum_i u_i+w\le L\}.
\tag{9}
\]
Compare this with \(T_L\times\mathbb R\), which has no time cutoff. For any nonnegative mark weight \(h\le 1+K^q\), the expected sum of h over the symmetric difference of these two regions is at most
\[
\begin{aligned}
\int r(w)\mathbb E_{\rm rec}[1+K^q\mid w]\,
 \frac{|(L-w)_+^d-L^d|}{d!}\,dw
&\le C_{d,q}\,(1+L^{d-1})\quad(L\ge1).
\end{aligned}
\tag{10}
\]
Indeed at each w the two nested simplices differ by exactly the indicated volume. The elementary mean-value bound \(|(L-w)_+^d-L^d|\le d|w|(L+|w|)^{d-1}\) and (6) prove the estimate. In particular both regions have finite weighted record sums a.s.

Consider \(L_j=j^2\), so \(L_{j+1}/L_j\to1\), and divide (10) by \(V_{L_j}\). Markov's inequality gives summable probabilities for each fixed positive deviation; Borel–Cantelli with countably many rational deviation levels and q gives
\[
\frac{1}{V_{L_j}}\sum_{\mathcal A_{L_j}\triangle(T_{L_j}\times\mathbb R)}
 (1+K^q)\longrightarrow0
\quad\text{a.s.}
\tag{11}
\]
The weight 1 alone follows as well.

Now control the difference of K and \(K^+\) in \(T_L\). For fixed b>0, record centers in \(T_L\) with some \(u_i<b\) lie in a boundary union. Their weighted mass with weight \(1+K^q\), divided by \(V_L\), tends to zero a.s. Indeed for every rational \(\epsilon>0\), this strip is contained eventually in the scaled Jordan set \(L\{z\in T_1:\min_i z_i<\epsilon\}\), whose volume tends to zero with \(\epsilon\); apply the ergodic averaging argument. On all other centers each \(u_i\ge b\). If \(K^+\ne K\), some killed point is outside the cube, i.e. its \(u_i'<0\) for some i, so its log ratio \(u_i-u_i'=\log(y_i/x_i)\) exceeds b. Define the stationary random measure \(D_b^{(q)}\) by assigning weight \(1+K^q\) to full record centers with a killed point whose maximum log ratio exceeds b. Its intensity
\[
\eta_{b,q}=\mathbb E_{\rm rec}[(1+K^q)\mathbf1_{\{\exists\text{ such killed point}\}}]
\longrightarrow0\quad(b\to\infty)
\tag{12}
\]
by finite K, finite ratio vectors (all spatial coordinates positive finite), and dominated convergence using the prior finite moments. This needs no independence of killed points; for weight 1, (5) also supplies the quantitative \(d e^{-b}\) bound. Apply (8)'s spatial averaging to this measure for integer b,q and let b tend to infinity. The resulting almost sure limit is
\[
\frac1{V_L}\sum_{\substack{\text{full records}\\u\in T_L}} (1+K^q)\mathbf1_{\{K^+\ne K\}}
\longrightarrow0.
\tag{13}
\]
Points in boundary hyperplanes have zero count a.s. by intensity nullness. The definition of \(K^+\) at centers in \(T_L\) is valid with all positive u, irrespective of w.

Combining (8), (11), and (13) yields the almost sure limits for the true cumulative processes at times \(e^{L_j}\):
\[
\frac{R(e^{L_j})}{V_{L_j}}\to 1,\quad
\frac{R_k(e^{L_j})}{V_{L_j}}\to\mu_d(k),\quad
\frac{R^{(q)}(e^{L_j})}{V_{L_j}}\to\mathbb E_{\mu_d}K^q.
\tag{14}
\]
Here \(R(t)\) counts true records up to time t; \(R_k(t)\) counts those whose true mark is k; \(R^{(q)}(t)\) sums the q-th powers of their true marks. For mark indicators the discrepancy on a center is at most \(\mathbf1_{K^+\ne K}\); for power weights it is at most \(K^q\mathbf1_{K^+\ne K}\), since \(0\le K^+\le K\). For time trimming both actual and full weights are bounded by \(1+K^q\), so (11) suffices. All these cumulative processes are nondecreasing (they count marks at the time of each record event, not the later number of surviving records). Since \(V_{L_{j+1}}/V_{L_j}\to1\), sandwiching any real L between consecutive \(L_j\) extends (14) to all \(L\to\infty\), on the same probability-one event. This is the essential almost sure temporal interpolation; no independence between the different logarithmic times is necessary.

## 6. De-Poissonize and pass to record index

The arrival times \(\tau_n\) of the restricted PPP satisfy \(\tau_n/n\to1\) a.s. by the usual exponential interarrival strong law, and the observation sequence is iid uniform there. At \(\tau_n\) the three limits in (14) give the corresponding actual discrete observation counts divided by \((\log n)^d/d!\), since the asymptotics hold for *all* real L and \(\log\tau_n/\log n\to1\). In particular infinitely many records occur a.s. Let \(n(M)\) be the observation index of the M-th record setter. It is finite a.s., tends to infinity, and \(R_{n(M)}=M\) exactly. Dividing the marked counts by total record count at this random index gives
\[
\widehat\mu_M(k)\to \mu_d(k)\quad\text{for all }k\ge0,\qquad
\sum_{k\ge0}k^q\widehat\mu_M(k)\to\mathbb E_{\mu_d}K^q\quad(q\ge1)
\]
on a single probability-one event. Pointwise convergence on the nonnegative integers to a probability law entails total variation convergence: for any finite cutoff the finite partial absolute sum tends to zero, and the two tail masses are close to the small limiting tail mass. Thus (1) follows. The bivariate \(\mu_2(k)=2^{-(k+1)}\) is the *prior* one-record marginal theorem; the new samplewise result has exactly the original conjecture's record-index normalization. Neither a variance asymptotic nor a Gaussian fluctuation law is inferred from this proof.

## 7. Prior audit boundary

The 2019 preprint's conjectures are explicit. The 2023 author's own generalized theorem identifies the conditional marginal law and moments, and its §2 possible extension concerns positions of killed records in the single-observation limit; neither that nor the prior tail computations are claimed here. Ao Sun's dissertation *Studies in Multivariate Pareto Records*, Johns Hopkins University (2025), §§6.1–6.4, https://jscholarship.library.jhu.edu/server/api/core/bitstreams/7ca48c8a-5406-49b2-979f-adf49c725f4d/content#page=160, is additional direct prior for the independent-coordinate marginal law and all-order conditional moments, including orthant Poisson restriction coupling. The contribution here is not that coupling alone: it is the stationary entire-time log-coordinate translation action, triangular spatial ergodic averaging, and almost sure transfer to empirical record-epoch marks. Subsequent author work *On the probability of a Pareto record* (Fill–Sun, 2024) concerns single-observation record probabilities under dependence; *Sharpened localization of the trailing point of the Pareto record frontier* (AofA 2024) addresses frontier localization, not this empirical record-index mark law. Current focused indexed title/author/conjecture and specialist-domain searches retrieved the original conjecture and these prior marginal works, not an exact later empirical a.s. result. Direct author page https://www.ams.jhu.edu/~fill/ is dated 2013, so cannot establish comprehensive modern priority; the later papers were checked separately. Current live repository queries for the exact preprint ID and title did not identify a matching research paper (an unrelated archive index hit on broad terms). This is provisional priority only. The new proof uses classical Poisson Mecke, ergodic theorem, truncation and monotonicity; their general tools are not novelty claims. The novel candidate contribution is their stationary log-coordinate combination controlling the empirical record-epoch marks and giving the actual almost sure law for all fixed d.
