# Power-bias fixed points for every Borel nonnegative real exponent law: existence, unique scale, and continuous compactification
28 December 2026. Companion to the verified integer-mixture theorem. Two independent cold internal mathematical/source audits passed. No new named source resolution count.

## 1. Statement and source scope
For w>0 let V_w~Beta(w,1). Let ψ be any Borel probability on [0,∞), with no boundedness, discrete support, positive minimum or finite moment condition on ψ. For a positive random variable X write μ_X(s)=E X^s and define the mixed bias B_ψ(X) by
 E f(B_ψ(X))=∫ [E X^s f(X)/μ_X(s)] ψ(ds),
 provided 0<μ_X(s)<∞ for ψ-a.e. s. At s=0 this is the original law. V_w taken independent of the biased law.

**Theorem.** A strictly positive solution X =d V_w B_ψ(X) exists iff ψ≠δ_0. Whenever it exists the solution is unique up to positive scaling, has all finite positive moments, and admits a strictly positive smooth density on (0,R) for some R∈(0,∞]. Its log-law is smooth log-concave, satisfies the exact first-order equation below and has vanishing endpoint density in log coordinates. For any a>0 with m=ψ([a,∞))>0, normalized E X^a=1,
 μ_X(k+a)≤(1+k/w) μ_X(k)/m, all real k≥0.
All existing solutions are nondegenerate. (A point mass cannot solve the equation with nondegenerate independent Beta multiplier.)

In particular, normalize E X=1 and denote law L(w,ψ). If w_n→w>0, ψ_n⇒ψ weakly on [0,∞), ψ_n≠δ0, then:
 (a) If ψ≠δ0, L(w_n,ψ_n)⇒L(w,ψ) and all finite positive moments converge.
 (b) If ψ=δ0, L(w_n,ψ_n)⇒δ0, despite mean always one. The limiting positive fixed point does not exist, and at the boundary one cannot claim moment convergence of order ≥1. For moments 0<r<1, uniform integrability by mean1 implies convergence to zero. For r>1, moments diverge (proved below). Thus assigning δ0 on that boundary gives continuous normalized probability-law compactification, with exact moment escape.

Source Peköz–Röllin–Ross arXiv:1607.03211v2 https://arxiv.org/pdf/1607.03211v2 Definition2.1 allows probability on nonnegative INTEGERS, Proposition2.2(ii) specifically positive integers, Remark2.3 existence and Question3.1 unique scale. Inverse urn hypothesis remains integer only. The antecedent note Pekoz-Rollin-Ross-PolyaUrn-Questions31-33-Conjecture32-AllPowerBiasMixtures-Exact-Existence-ScaleUniqueness-QuantileTransport-EndpointNormalization-Correction-Review-20261229.md proves all positive-integer mixtures. This is an extension to arbitrary real exponents, including continuous mass accumulating at zero, and weak-parameter convergence; not an enlargement of the actual urn model. Single fixed real exponent generalized gamma transformation is prior PRR arXiv1309.4183 *Generalized gamma approximation with rates for urns, walks and trees* Definition 1.13, Definition 1.14 Eq. 1.6 and Remark 1.15; the latter explicitly credits Pakes–Khattree (1992), Theorem 5.1, and Pitman–Ross (2012), Proposition 9, for the exact single-positive-real-exponent generalized-gamma fixed-point characterization, also Lemma 5.17, Pakes–Navarro 2007 prior density characterization cited in source, and ordinary power bias is classical. Conventional direct exact real-power mixture searches returned source, single-exponent prior and unrelated smoothing transforms; no arbitrary Borel random exponent fixed-point theorem surfaced. Earlier integer source direct WRS title aliases yielded only WRS-P009553-v1 deterministic calendars (distinct); Diderot live330 records exact1607.03211, Pekoz, Peköz, power bias, power-bias, mixture fixed point all no match. Current repo/source alias gate to be repeated by director before release. No absolute priority guarantee.

## 2. Characterization and regularity for any positive solution
If ψ=δ0, X=d V_w X with independence impossible, since V_w X<X strictly under natural coupling, contradicting equality for a bounded strictly increasing test. Suppose henceforth ψ((0,∞))>0. Let R=ess sup X and r=log R (possibly infinite), and write p=ψ({0}).

Multiplication by V_w shows X absolutely continuous, with density f(x)=w x^{w−1}∫_{(x,∞)} t^{-w} Law(B_ψ(X))(dt) for x>0. Its support exactly (0,R) in sense that this density strictly positive there and zero beyond R. Indeed bias by finite positive moments preserves essential supremum R, and B_ψ has no atoms because X already has none. By Tonelli, bias law has density A_X(x) f(x),
                    A_X(x)=∫ x^s/μ_X(s) ψ(ds).
For each x<R choose b∈(x,R) with P(X≥b)>0. Then x^s/μ_X(s)≤(x/b)^s/P(X≥b) for ψ-a.e. s; in particular A finite, smooth in y=log x locally inside support (for any compact y-range choose b beyond, so derivatives s^j uniformly bounded after exponential damp). It is increasing strictly because positive exponent mass. On y<r use g(y)=e^y f(e^y), giving
               g(y)=w e^{w y} ∫_y^r e^{-w z} A_X(e^z) g(z) dz,
               g′(y)=w (1−A_X(e^y)) g(y).                 (D)
The integral representation defines a positive continuous g and differentiating yields smoothness on support. It is log-concave, strictly so because A′>0. For any finite reference y0<r, integrated potential uses
 log g(y)−log g(y0)=w(y−y0)−w[ p(y−y0)+∫_{s>0}(e^{s y}−e^{s y0})/(s μ_X(s)) ψ(ds)].
This locally finite formula avoids assuming ∫1/s ψ(ds)<∞. It follows by integrating (D) on compact interior and Tonelli separately by sign.

As x↓0, A_X(x)→p by dominated convergence using fixed b>0 valid for small x. Thus g′/g→w(1−p)>0 and g→0 at left endpoint; eventually log slope ≥w(1−p)/2 proves integrable lower tail. When r finite, e^{w y} bounded and the tail integral above tends zero since B_ψ has no atom at R and t^{-w} bounded near positive R. Hence g→0 at endpoint. If r=∞, there exist 0<a≤B<∞ and finite K with ψ([a,B]∩{μ_X(s)≤K})>0, since ψ gives positive mass to positive exponents with finite moments. For y≥0, A_X(e^y)≥c e^{a y}; integrating (D) yields g(y)≤C exp(w y−c′e^{a y}). Therefore g→0 at infinity and X has all finite positive moments (bounded when R finite). Also g′ changes sign at most once, hence ∫|g′|<∞. At r finite derivative need not be bounded near endpoint, but g has vanishing trace and finite variation.

Conversely if X has density g in log coordinates on interval with (D), all relevant moment denominators finite and right trace g(y)e^{-w y}→0, integrate (D) to obtain displayed beta integral equation, hence fixed point. In particular p<1 atom at zero can be absorbed into w′=w(1−p), ψ′=ψ|_(0,∞)/(1−p): (D) identical for (w′,ψ′); endpoint trace vanishes in both formulations at finite r and at infinite r, so equivalence in both directions. This includes literal zero-exponent degeneracy. No negative exponents considered.

## 3. All-moment identity, uniform moment control
For real k≥0, from independence and E V_w^k=w/(w+k),
                 ∫ μ_X(k+s)/μ_X(s) ψ(ds)=(1+k/w) μ_X(k).     (M)
Initially all μ_X(k) finite by §2; Tonelli and fixed equation justify finiteness of integral even when ψ has heavy tails. For k≥0, s↦μ(k+s)/μ(s) nondecreasing by convexity of log μ(s) on [0,∞), using Hölder (difference of equal-length chords monotone). For a>0 with m=ψ([a,∞))>0, scale X so μ(a)=1, then (M) bounds
                 m μ(k+a)≤(1+k/w) μ(k).                     (U)
Iteration at k=ja and interpolation by Hölder bounds all positive moments in terms of a,m,w. For a converging parameter family w_n→w>0 and ψ_n⇒ψ≠δ0, select a>0 continuity point with m>0 and hence m_n≥m/2 eventually. Uniform all moments established. μ_n(a)=1, uniform bound μ_n(2a)≤C gives P(X_n^a≥1/2)≥1/(4C) by Paley–Zygmund. Thus uniform lower bound on μ_n(s) over *all* s≥0: for s≥a, monotone L^p norm gives μ_n(s)≥1; for 0≤s<a, event X_n≥2^{-1/a} implies X_n^s≥1/2 and hence μ_n(s)≥1/(8C). For each fixed r>0, μ_n(r) bounded above/away from zero, permitting eventual scaling to mean1.

## 4. Uniqueness by genuine integral quantile transport (not discrete approximation)
Let X,Y be any two solutions with same w,ψ. Their log-law densities g_X,g_Y from §2, and increasing quantile map T between open support intervals has T′>0 continuous and derivative g_X/g_Y∘T. Write Z~g_X, D(z)=T(z)−z, h_L(z)=clip_[−L,L](D(z)). For each s>0, put U_s=e^{sZ}/μ_X(s) and W_s=e^{sT(Z)}/μ_Y(s), both mean1; W−U has sign of D−c_s, c_s=(log μ_Y(s)−log μ_X(s))/s. Therefore
 E[(W_s−U_s) h_L(Z)] = E[(W_s−U_s)(h_L(Z)−clip_L(c_s))]≥0.
At s=0 difference zero, and ∫ absolute original bounded integrands ≤2L by Tonelli, so integration gives
 E[(V_Y′(T(Z))−V_X′(Z)) h_L(Z)]≥0,
 V_X′(z)=w(A_X(e^z)−1), V_Y similarly.

Integration by parts in each log law gives opposite sign exactly, because both endpoints trace zero, h bounded, g′ absolutely integrable. Detail as antecedent: source derivative h′=1_{|D|<L}(T′−1) has negative part ≤1; target derivative of h∘T^-1 is 1_{|D∘T^-1|<L}(1−(T^-1)′) with positive part≤1; compact interval exhaustion and boundary control prove opposite parts integrable. Convert target expectation back via T and reciprocal derivative, yielding
 E[(V_Y′(T(Z))−V_X′(Z)) h_L(Z)]
    =−E[1_{|D(Z)|<L}(T′(Z)+1/T′(Z)−2)]≤0.
Consequently T′=1 on union of clipped interiors for all L integers almost everywhere, hence everywhere by positivity and continuity. T(z)=z+c. Thus Y=d e^c X, regardless of noninteger or nonatomic exponent law.

## 5. Existence for finite real supports
For ψ supported on finite positive exponents K⊂(0,∞), ψ_s>0, let a_s=e^{u_s}, define
 Z(u)=∫_R exp(w y−w∑_{s∈K} e^{u_s+s y}/s)dy,
 J(u)=log Z(u)+w∑_{s∈K} ψ_s u_s/s.
Gauge u_s→u_s+c s multiplies Z by e^{-wc} and cancels linear term, so restrict max_s u_s/s=0. All u_s≤0 and some equals0; log Z uniformly bounded above on this gauge by the largest of finitely many single-coefficient normalizers. If any coordinate →−∞, weighted linear term →−∞. Hence J attains maximum by compact superlevel sets and continuity. Gauge invariance makes this global max in full finite-dimensional space. Differentiation of Z dominated locally by stretched exponential tail and left exponential; stationarity gives e^{u_s} μ_X(s)=ψ_s for normalized log density. It therefore solves (D), has correct vanishing right boundary, and is positive fixed point by §2. If finite support ψ has zero atom and other exponents, reduce to w′,ψ′ as above. This finite real theorem uses no urn result.

## 6. Weak compactness, existence for all Borel ψ, and parameter stability away from δ0
Approximate ψ≠δ0 weakly by finitely supported laws ψ_n≠δ0; e.g. truncate to [1/n,n], round exponents to grid including a bin 0 if wanted; weak convergence as n→∞. Use finite construction with parameter w_n=w, normalize μ_n(a)=1 and use §3. More generally start existing solutions for any prescribed w_n→w>0, ψ_n⇒ψ≠δ0, normalized same way. Tightness and UI at all positive moments yield subsequential X_n⇒X≥0 with μ_X(a)=1. Need exclude zero mass without assuming ψ_n uniform distance from exponent0, since atom p or mass near0 is allowed.

Let W_n=B_{ψ_n}(X_n) and V_n independent Beta(w_n,1), so V_n W_n=d X_n. For 0<r<1 and 0<ε<r,
 P(X_n≤ε)≤P(V_n≤r)+P(W_n≤ε/r).
For s≥δ>0 the s-biased probability of X_n≤ε/r is at most (ε/r)^δ/c, where c is the uniform lower bound for μ_n(s), as ε/r<1. For s≥0, s-bias stochastically dominates original X_n by monotone likelihood ratio or Chebyshev covariance: E[X_n^s 1_{X_n>u}]≥E X_n^s P(X_n>u), since both increasing. Thus
 P(X_n≤ε)≤r^{w_n}+ψ_n([0,δ]) P(X_n≤ε/r)+(ε/r)^δ/c.
Take δ continuity point of ψ, ε and ε/r continuity points of X (uncountably available), n→∞ along subsequence then ε↓0. For q=P(X=0) this gives q≤r^w+ψ([0,δ])q. Send δ↓0 along continuity points, then r↓0 to get q≤p q. As p<1, q=0, proving strictly positive limit. This works even with atoms at 0 and avoids a uniform density lower-tail assumption.

For any bounded continuous test f on [0,∞) and compact exponent interval [δ,B] with δ>0, functions s↦E X_n^s f(X_n) converge uniformly to limiting ones: pointwise by weak convergence and UI; equicontinuity via |x^s log x|≤Cδ,B(1+x^{B+1}) for s∈[δ,B] (near x=0 finite). Same for denominator μ_n(s), uniformly bounded away from zero. At s=0 also uniform on [0,B] once positivity established: split x below η at cost ≤C P(X_n<η) uniformly for all n large and s≥0 (since x^s≤1 there), above M at cost of uniform high-moment tails, on [η,M] bounded log derivative; then send η↓0 and M↑∞. This includes atom p in weak integration. For tail exponent >B, integrands bounded |f|≤||f||∞ because normalized bias; ψ_n tight. Thus mixed biased law W_n⇒B_ψ(X), and independent multiplier converges as V_n=U^{1/w_n} in distribution using common uniform. Pass fixed equation to limit. Existence follows for arbitrary ψ; uniqueness after μ_X(a)=1 implies all subsequences converge and all positive moments converge. Re-normalizing by mean (bounded away zero with uniform PZ) gives the theorem's stated mean1 parameter continuity. No assumption Eψ S finite.

## 7. Exact δ0 parameter boundary and escaping moments
Now w_n→w>0, ψ_n⇒δ0 while ψ_n≠δ0, normalize E X_n=1. Tightness of X_n by Markov. Let subseq X_n⇒X≥0. Suppose P(X>0)>0; choose x0>0 continuity point with P(X≥x0)>0, so uniform mass X_n≥x0. Select δ_n↓0 (δ_n≤1/2) with ψ_n([0,δ_n])→1, possible by diagonal weak convergence. For s∈[0,δ_n], uniform denominator lower μ_n(s)≥c>0 by mass at x0 and Jensen upper μ_n(s)≤1. Let
 C_n=∫_[0,δ_n] μ_n(s)^-1 ψ_n(ds).
It is bounded above and liminf≥1. After subsequence C_n→C>0. For any continuous bounded f compact supported in (0,∞), x^s→1 uniformly on support for s≤δ_n, so
 E f(W_n)=C_n E f(X_n)+o(1),
 since complementary ψ_n mass vanishes and bias expectation bounded by ||f||∞. W_n tight: P(W_n>M)P(V_n≥1/2)≤P(X_n>M/2)≤2/M, using independence and w_n bounded away zero. Thus further subsequence W_n⇒W≥0 and the product laws give X=d V_w W. On (0,∞), law of W equals C times law of X by compactly supported tests. But P(X>0)=P(W>0) because V_w>0 a.s., so C=1. Conditional on W>0, V_w remains independent, and conditional positive laws of X and W coincide. This would give a strictly positive X^+=d V_w X^+ with independent multiplier, previously ruled out. Contradiction, so X=0 a.s. Every subsequence has same limit δ0. For 0<r<1, uniform high moment at order1 and r<1 imply UI of X_n^r and limit0. Mean stays exactly1. For r>1, if moments at r bounded along any subsequence, that would imply UI of first moments, contradict X_n⇒0; therefore μ_n(r)→∞. This exhausts moment boundary behavior. All claims concern normalized weak laws, not actual urn time convergence.

## 8. Boundaries
No negative exponents, arbitrary multiplicative distributions replacing Beta, or convergence of a repeated bias-iteration asserted. This is exact abstract nonlinear fixed-point theory and its weak parameter topology. Countable integer source problem and generalized gamma single exponent credited; no new named claim count, no public edits.
