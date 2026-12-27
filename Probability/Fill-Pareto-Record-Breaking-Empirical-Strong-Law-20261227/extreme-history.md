# Largest number of broken Pareto records along a sample path: exact almost-sure extreme scale in every fixed dimension

Candidate companion 2026-12-27. This is an application of the exact marked stationary strong-law, local approximation and unconditional tail theorems in the same research program, not a separate numbered source conjecture. Independent audits of dependencies and this argument required.

## 1. Theorem and dependencies

Let \(X_1,X_2,\ldots\) be iid random vectors with independent continuous coordinates, fixed d≥2, considering record-small values. For each successive record index m, let \(K_m^*\) count the prior surviving records destroyed by this record. For each observation index n, let \(K_i\) be the corresponding mark if observation i is a record (otherwise ignore it), and \(R_n\) the total record count. Set
\[
B_M=\max_{1\le m\le M}K_m^*,\qquad
D_n=\max_{1\le i\le n,\ i\text{ record}}K_i.
\]
All are computed from one indefinitely continued sample, not independent draws from the one-record marginal distribution.

**Theorem.** Put \(\beta_d=1/(d-1)\) and let
\[
c_2=\log 2,\qquad c_d=((d-1)!)^{1/(d-1)}\quad(d\ge3).
\]
Then almost surely,
\[
\frac{B_M}{(\log M/c_d)^{1/\beta_d}}\longrightarrow1,
\qquad
\frac{D_n}{(d\log\log n/c_d)^{1/\beta_d}}\longrightarrow1.
\tag{1}
\]
In dimension two the largest broken count among the first M actual record events is therefore asymptotic to \(\log_2 M\), not a claim that their marks are independent. For d≥3 it is asymptotic to \((\log M)^{d-1}/(d-1)!\). The observation-clock scale is correspondingly smaller than \(\log n\).

Primary source J.A. Fill, *Breaking bivariate records*, arXiv:1901.08232, 2021 CPC, establishes the geometric conditional marginal law and discusses empirical record-epoch marks. *Breaking multivariate records*, EJP28 (2023) DOI10.1214/23-EJP968, arXiv:2109.14846, Thm1.3′ establishes the exact limiting conditional law \(\mu_d\), §4.2 partial tail exponents, and Lemma3.8 displacement control. Its source tail and marginal laws are credited, as are related Ao Sun dissertation 2025 marginal methods. We use the following exact internal companion results:
- empirical strong-law editorial 19,980B SHA bc145de730a0e3ba124e91c09edcba0b3ca1571317fb382115b53b7ed1626631, especially the stationary log-coordinate PPP and \(R_n\sim(\log n)^d/d!\) a.s.;
- marked covariance/local approximation companion 29,337B SHA 4cbf9565ae1cbc86e49e6e87812ff900ba1987fcddfc6c0d8f745f39c80f1c8f, §3, especially exponentially small expected local errors uniformly per cell, full/true marks and arbitrary deterministic center cuts; bounded higher moments and finite local dependence;
- exact tail-rate companion 17,500B SHA c01283a730437e3858949fbb5b23fdd3a51cd49d82fa314aab76af1972c4f306, asserting \(-\log\mu_d([k,\infty))\sim c_d k^{\beta_d}\) for d≥3. For d=2 the exact tail \(\mu_2([k,\infty))=2^{-k}\) is directly prior in Fill's source.

The proof below uses only these explicitly stated consequences and repeats the relevant local controls in §2. No use of a variance limit, Gaussianity or presumed extremal independence. In particular the result for d=2 does not rely on the newly sharpened d≥3 tail constant.

## 2. Stationary marks and local approximants

Reduce by coordinatewise distribution transforms to iid uniform points on (0,1)^d and embed the observation sequence as the restriction of full homogeneous space-time Poisson points on \((0,\infty)^d\times(0,\infty)\) to the unit spatial cube. Arrival times have rate one and are independent of the iid spatial marks. In logarithmic coordinates \(u_i=-\log x_i,\ w=\log t-\sum_i u_i\), the full process intensity is \(e^w\,du\,dw\). Its full record process is stationary in u, with intensity measure for w
\[
r(w)dw=e^w e^{-e^w}dw
\]
per unit u volume. The full killed-mark law under intensity normalization is \(\mu_d\), as exact conditional Mecke with \(a=e^w\) and mixing \(a\sim\mathrm{Exp}(1)\) gives Fill's law. In particular if \(p_k=\mu_d([k,\infty))\) then the expected number of full records with marks ≥k in a fixed u region B (all w) is \(|B|p_k\). Truth in the unit cube means \(u_i>0\). Every true record is a full record there; its true killed count is the number of full killed points inside the cube, hence no larger than its full killed count.

We recall explicitly the required uniform local bound from the fluctuation companion. At center u approximate record status using earlier dominators inside \(u+[-R,R]^d\). To approximate its killed mark, restrict candidate earlier points to log-ratio offsets with each coordinate in \((0,R/2]\), and test their minima status only inside that same radius-R box; for the true mark include only candidates inside the original cube. For \(R\ge1\), the expected number per unit u volume of incorrect center scores (record status or killed count) is \(O(e^{-R/2})\), uniformly in the mark threshold k, in full or true convention, and under arbitrary deterministic center restrictions. Indeed local record false positives have intensity \(q_R^{-1}-1=O(e^{-R})\), \(q_R=(1-e^{-R})^d\). Full far-killed-point intensity is \(O(e^{-R/2})\) by mixing the conditional Mecke killed ratio density \(\prod z_i^{-2}\) over some \(\log z_i>R/2\). Candidate spurious minima inside the retained ratio box have two-point Mecke intensity bounded by \((q_{R/2}^{-2}-1)\int_{z_i\ge1}\prod z_i^{-2}dz=O(e^{-R/2})\), using the local lower-box dominator fraction at least \(q_{R/2}\); excluding candidate or center ties causes no issue. These bounds hold also for true marks because dominators of points inside the original cube stay there. Taking a supremum over all integer thresholds does not lose any factor: the error event is actual record status or count disagreement, not an individual-threshold numerical approximation.

For any unit u cell, the total full record count N in it has moments of all orders bounded independently of its position. In fact its r-th factorial moment is at most \(\int_{(0,\infty)^r}e^{-\max a_i} da_1\cdots da_r=r!\) by multivariate Mecke and union void intensity at least \(\max a_i\); ordinary moments follow. Each locally computed count/indicator for a unit cell is measurable in its u-enlargement by R (all w); disjoint such enlarged cells are independent. This last independence is about exact local approximants, not about the full marks themselves.

Let \(T_L=\{u_i>0,\sum u_i\le L\}\), \(V_L=L^d/d!\), and denote by \(D^+(e^L)\) the largest true mark seen up to actual Poisson calendar time \(e^L\). Such record centers have
\[
u_i>0,\qquad \sum u_i+w\le L.
\tag{2}
\]
We prove \(D^+(e^L)\sim b_L\) a.s. for
\(b_L=(\log V_L/c_d)^{1/\beta_d}\) (for L sufficiently large). We work along dyadic L then interpolate monotonically, which is harmless on this log-volume scale.

## 3. Upper bound

Fix \(\epsilon>0\) and \(k_L^+=\lceil(1+\epsilon)b_L\rceil\). Choose \(B=A\log L\) with \(A>d+3\). The expected number of true records by calendar \(e^L\) with \(|w|>B\) is at most
\[
\frac1{d!}\int_{|w|>B} r(w)(L-w)_+^d\,dw
\le C_d (L+B+1)^d e^{-B}.
\tag{3}
\]
This includes the entire unbounded u region permitted in (2) when w is negative, and uses \(r(w)\le e^w\) on the negative axis and faster decay on the positive axis. Along \(L_j=2^j\), this upper bound is summable. By Markov and Borel–Cantelli almost surely all true record centers being considered have |w|≤B eventually along these dyadic L. By (2) they then all belong to \(T_{L+B}\); their marks are no larger than their full marks. The expected number of full records in \(T_{L+B}\) with mark ≥\(k_L^+\) is exactly
\[
V_{L+B}\,p_{k_L^+}
= L^{\,d-d(1+\epsilon)^{\beta_d}+o(1)}
\]
by the tail asymptotic and \(V_{L+B}\sim V_L\). The exponent is strictly negative. Thus this expectation too is summable along \(L=2^j\), and Borel–Cantelli gives the upper bound \(D^+(e^L)<k_L^+\) eventually on that sequence. No joint distribution of different marks has been used for this upper bound.

## 4. Lower bound

Take \(0<\epsilon<1\), \(k_L^-=\lfloor(1-\epsilon)b_L\rfloor\). For a fixed full unit u cell Q let \(Z_k\) count full records with mark ≥k there, all w. Then
\(\mathbb E Z_k=p_k\), and \(0\le Z_k\le N\) with the full record count N having moments of all fixed orders. For any fixed q>1 an integer, Hölder gives
\[
P(Z_k>0)\ \ge\
\left(\frac{p_k}{\|N\|_q}\right)^{q/(q-1)}.
\tag{4}
\]
Indeed \(p_k\le\|Z_k\|_q P(Z_k>0)^{1-1/q}\le\|N\|_q P(Z_k>0)^{1-1/q}\). The constant \(\|N\|_q\) is uniform in unit-cell location by stationarity. At \(k=k_L^-\),
\[
p_k=L^{-d(1-\epsilon)^{\beta_d}+o(1)}.
\]
Choose q sufficiently large that \(\alpha=\frac q{q-1}(1-\epsilon)^{\beta_d}<1\). Fix \(\gamma\) strictly between \(\alpha\) and 1. Equation (4) implies for all large L
\(P(Z_{k_L^-}>0)\ge L^{-d\gamma}\) (absorbing the constant via the strict exponent margin). This avoids a wasteful second-moment inequality that would square the rare-event probability. Fixed arbitrarily high moments are available, irrespective of growing k.

Let \(B=A\log L\) as above large enough, and \(R=A'\log L\) with \(A'\) also large, chosen so both \(C e^{-B}\) and \(C e^{-R/2}\) are \(o(L^{-d\gamma})\) and summable after multiplication by \(O(L^d)\) on dyadic L. For example \(A>d+4,A'>2d+8\) suffice. Restrict eligible centers to \(|w|\le B\); the expected number of omitted full records in a unit cell is \(O(e^{-B})\) by the intensity, so the probability in (4) loses at most that much. Replace full record/mark computation in the restricted cell by its locally computed version of radius R. This changes the event of existence of a qualifying mark ≥\(k_L^-\) by probability at most \(C e^{-R/2}\) from §2. Accordingly every such local event has probability at least \(\frac12 L^{-d\gamma}\) for large L, uniformly in the position of the unit cell.

Choose a family of unit u cells wholly within \(T_{L/2}\), with all coordinates of each cell at least R, spaced in sup norm by at least \(3R+3\). There are at least \(c'_d(L/R)^d\) choices for a positive packing constant \(c'_d\) for large L: e.g. use a lattice of cell centers with spacing \(\lceil3R+4\rceil\) in a fixed box of side of order L in the interior of \(T_{L/2}\), all coordinates positive and bounded away from the faces at scale L. Their enlarged u cells are disjoint. For each cell compute the above local existence event with true-cube convention: since all center coordinates are at least R, the prior candidate coordinates in the approximation (at log displacement at most R/2 below u) are all positive, so the local full and true marks exactly coincide. Also the center w-cut ensures calendar eligibility: for such u and |w|≤B we have \(\sum u_i+w\le L/2+B\le L\). The local events are independent by disjoint u dependence regions. The probability that none occurs is bounded by
\[
\exp[-c'_d(L/R)^d L^{-d\gamma}]
=\exp[-c_{d,\epsilon}L^{d(1-\gamma)}/(\log L)^d],
\tag{5}
\]
summably along dyadic L.

For each chosen cell the expected true status/mark discrepancy of its local approximation under the center cut is at most \(C e^{-R/2}\), uniformly k. The union bound over at most \(O(L^d)\) chosen cells gives summable probability \(C L^d e^{-R/2}\) along dyadic L. Thus almost surely eventually all chosen-cell local existence events equal their actual true record existence events, and at least one occurs by (5). These are eligible true calendar records with mark≥\(k_L^-\), proving the lower bound on the dyadic sequence. We do not assert spatial independence of true records nor independence across dyadic L. Only a first Borel–Cantelli lemma is needed.

## 5. Clock conversion

Combining upper and lower for each rational ε>0 gives \(D^+(e^{2^j})/b_{2^j}\to1\) a.s. Both cumulative maximum and normalizing b are eventually nondecreasing, and \(b_{2^{j+1}}/b_{2^j}\to1\), since \(\log V_{2^j}=dj\log2-\log(d!)\). Squeezing between successive dyadic L gives \(D^+(e^L)/b_L\to1\) for *all* L→∞ on one probability-one event.

At the discrete n-th arrival \(\tau_n\), the iid exponential time law gives \(\tau_n/n\to1\) a.s.; the actual maximum is \(D_n=D^+(\tau_n)\). By pathwise convergence at all calendar times, \(D_n\sim [d\log\log n/c_d]^{1/\beta_d}\). The strong-law companion gives \(R_n\sim(\log n)^d/d!\) a.s. In particular record times \(n(M)\) are all finite eventually, \(R_{n(M)}=M\), and \(\log M=d\log\log n(M)-\log(d!)+o(1)\). At that random observation index \(B_M=D_{n(M)}\); substituting into the previous almost-sure maximum law yields the first assertion in (1). This proves the samplewise result at both source clocks.

## 6. Prior and scope

Focused direct source and recent title/author searches for largest broken count across a single history retrieved the original conditional one-observation and empirical conjectures, the generalized marginal law, and the related trailing-frontier and remaining-record-count papers. The latter extrema concern counts or locations of *surviving* minima at an epoch, not the cumulative maximum of the broken-record marks. Ao Sun 2025 dissertation Chapter6 concerns marginal laws and moments and is credited. Exact current repo source-gate checks in this program found the same related internal candidates only, no independently known matching extreme-history theorem. Priority remains provisional. This is not a marginal-independence inference, a claim of a Gumbel/Poisson limit for extrema, an extremal index, or an exact finite-observation conditional tail. All dimensions fixed, independent continuous coordinates. The scale constants in (1) depend on the exact tail theorem in d≥3; the mechanism works for any dimension with the indicated marginal tail and local control.
