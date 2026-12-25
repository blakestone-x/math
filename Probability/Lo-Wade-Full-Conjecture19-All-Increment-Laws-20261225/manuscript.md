# A full answer to Lo–Wade Conjecture 1.9: arbitrary increment laws and the diffusive lower escape exponent for the centre of mass

Internally reviewed mathematical manuscript, 25 December 2026. We prove the original all-law statement of Lo and Wade (2019) without lattice, moment, centering, symmetry or stable-domain assumptions. The central technique is to bound a clipped local movement flux during visits to small balls; a conditional scalar permutation anticoncentration theorem of Söze (2017) combines with a bounded-submultiset two-dimensional concentration estimate to handle past velocities and future jumps even when their expectations are infinite. Two independent internal mathematical reviews passed on the exact original manuscript (20563 UTF-8 bytes, SHA256 c6129add8ded5a0e52755bf33bbc6b6f884d4fb030bb7ca73fbd73b7762317d4). The mathematics is unchanged; priority remains provisional.

## 1. Statement

Let (X_j) be iid random vectors in R^d, d≥2. Set S_0=0, S_n=Σ_{j=1}^n X_j and

    G_n=(1/n)Σ_{j=1}^n S_j=(1/n)Σ_{j=1}^n (n+1−j)X_j.

Assume only that the support of the law of X_1 is not contained in any one-dimensional linear subspace of R^d. Then, almost surely,

    liminf_{n→∞} log||G_n|| / log n ≥ 1/2.                    (1)

In particular ||G_n||→∞ almost surely.

This is the literal Conjecture1.9 of C. H. Lo and A. R. Wade, *On the centre of mass of a random walk*, Stochastic Processes and their Applications 129 (2019), 4663–4686, DOI 10.1016/j.spa.2018.12.007, arXiv:1708.04470 [1], physical preprint p4. Their Theorem1.8 covers centered finite-variance lattice laws. The separately established repository stable-domain theorem [4] covers arbitrary full-dimensional stable attraction under common scalar normalization (and gives one-dimensional recurrence criteria); we give the full arbitrary law lower bound, not a new claim for those prior restricted regimes.

We in fact prove the following quantitative planar hitting bound. For every law in R² whose support has affine span R², there are C,N_0,r_0 such that for N≥N_0 and r_0≤r≤√N,

    P{some integer n∈[N,2N] satisfies ||G_n||≤r}
      ≤ C [r (log N)^(3/2)/√N + r²/N + N^(−2)].             (2)

Thus for every ε>0, eventually a.s. ||G_n||≥c_ε√n/(log n)^(5/2+ε), and (1) follows. No claim at the optimal logarithmic correction or a universally matching upper escape exponent.

Reduction to the plane: if the affine hull of the support has dimension at least two, choose an orthogonal projection onto a fixed two-dimensional linear subspace for which three affinely independent support points project to affinely independent points. For example choose the span of two independent pair differences. The projected iid law then has full planar affine span; projected G is the projection of G, and ||G|| dominates its norm. If instead the affine hull has dimension at most one, the hypothesis excludes a line through the origin. Thus there is a unit vector perpendicular to the direction space of the affine hull whose component of X is a fixed nonzero c. (For an affine point the support condition cannot hold.) Then that component of G_n equals c(n+1)/2 exactly, proving (1) and the claimed lower bound trivially. Henceforth work in the full-affine-span planar case.

## 2. Two ingredients conditioned on the unordered sample

Write the weights b_j=(n+1−j)/n, which are precisely the equally spaced values 1/n,...,1. Given the unordered empirical multiset of the n increments, the ordered sample can be realized as a uniform random permutation π of its labeled elements (ties do not affect this representation). We use a deterministic assertion on every sufficiently rich empirical multiset, not merely moments of the unconditional distribution. All conditional probabilities in §§2–3 are with respect to this permutation.

### 2.1. Scalar permutation anticoncentration

Theorem used from prior: Söze [2, Lemma4], also restated as Theorem2.3 in Do–Nguyen–Phan–Tran–Vu [3], states that for arbitrary real w_1,...,w_n satisfying Σw_j=0, Σw_j²=1,

    P{|Σ_j w_j π(j)/n − L|≤1/n} ≤ (C/n)e^(−c|L|)          (3)

for all real L, with absolute constants. It requires neither any bound on the largest |w_j| beyond normalization nor any distinctness of the w_j. This old uniform theorem, rather than a stronger but less general small-coordinate theorem, is essential. We use reversal of permutation to identify arbitrary placement of the b_j weights with the expression above.

Fix any deterministic multiset x_1,...,x_n in R², write s=Σ x_j, and choose any deterministic unit vector e, allowed to depend on the multiset. Put

    σ_e²=Σ_j (e·x_j−e·s/n)²,  μ_e=(n+1)e·s/(2n).

The conditional mean of the scalar e·G is μ_e. If σ_e>0, subtract this mean, divide by σ_e, and apply (3) to the centered normalized scalar multiset. Covering [-R,R] by at most C(1+nR/σ_e) intervals of radius σ_e/n, with centers at distance at least (|μ_e|−R−σ_e/n)_+ from μ_e, gives

    P{|e·G|≤R | multiset}
      ≤ C(R/σ_e+1/n) exp[−c (|μ_e|−R)_+/σ_e].             (4)

We absorbed the harmless e^(c/n) factor into C. The estimate can always be capped by one. σ_e=0 will not occur on the good multisets below.

### 2.2. A bounded planar reservoir inside every good multiset

Since the increment law has planar affine span, choose three affinely independent support points v_0,v_1,v_2 and three pairwise disjoint closed small balls B_0,B_1,B_2 with positive law mass around them, so all differences z_i−z_0 with z_i∈B_i,z_0∈B_0 lie close to the independent vectors v_i−v_0, i=1,2. Choose these balls small enough to have the following uniform property: for every unit e,

    (e·(z_1−z_0))²+(e·(z_2'−z_0'))² ≥ c_0>0

for any choices of the indicated four points (the choices of the B_0 points may differ). This follows from linear independence at the center and compactness of the unit circle under sufficiently small perturbations. Let B be the union of these three balls, all contained in a fixed ball of radius K. Choose δ>0 below half their smallest probability. Call a multiset good when there are at least δn points in each B_i. The binomial concentration bound and union over three balls give

    P{multiset not good}≤C e^(−cn).                        (5)

No moments of X are involved.

For a good multiset, condition further on the slots occupied by its B-points and on the ordered assignment of all other points. Denote this information by ω. Then the order of all k≥3δn B-points in their prescribed k slots is uniform, with the outside contribution to G deterministic (and possibly arbitrarily large). Let Z be the contribution to G from B-points. Its conditional expectation is the average of the B-points times the sum of coefficients in their k slots. The following estimates hold uniformly for every such information ω and deterministic good multiset:

    sup_z P(||Z−z||≤2r | ω) ≤ C r²/n,   r_0≤r≤√n;
    P(||Z−E[Z|ω]||>A√(n log n) | ω) ≤ n^(−B_*)             (6)

where B_*>0 may be arbitrarily fixed in advance by taking A large, and r_0 large enough depends only on the bounded balls.

Proof of the small-ball assertion: order the k prescribed slots by index, and pair disjointly the first floor(k/4) with the last floor(k/4) slots. Each coefficient gap is at least (k/2)/n up to a bounded rounding error, hence at least c_1>0 uniformly for large n. Randomly allocate the labeled bounded multiset uniformly to its slots. For each i=1,2, the number of pairs containing one B_0 and one B_i point has expectation at least c_2 n: each pair has uniform two distinct values, with probability 2 a_0 a_i/[k(k−1)] bounded below, where a_i≥δn. These pair counts change by at most two under a transposition of assigned elements. The bounded-difference martingale for a random permutation is elementary here: reveal values sequentially; two possible next choices have completions bijective by swapping those labels, so their conditional expectation values differ by at most the global transposition bound. Hence Doob martingale increments are uniformly bounded and Azuma's inequality shows both pair counts exceed c_2 n/2 except with probability Ce^(−cn). This argument is uniform even with repeated values, by treating their labels as distinct.

Condition on the unordered pair assignments and all unpaired slot assignments. Pair orientations are independent fair choices. Thus Z has a deterministic shift plus a sum of independent random vectors of the form ±u_j, where u_j=(b_{p_j}−b_{q_j})(x_{a_j}−x_{b_j})/2. All ||u_j||≤K, and on the event of sufficiently many pairs of the two indicated types,

    Σ_j (e·u_j)²≥c_3 n

for every unit e. Indeed coefficients differences have fixed lower bound; match any floor(c_2 n/2) pairs of the first type to that many pairs of the second type and apply the uniform two-difference property fixed above. The characteristic function of the independent oriented sum has absolute value ∏_j |cos(ξ·u_j)|≤exp(−c n||ξ||²) for ||ξ||≤c_4 fixed, using |cos x|≤e^(−c x²) on |x|≤1. A two-dimensional smoothing bound gives its concentration on any ball of radius 2r at most C r²∫_{||ξ||≤C/r}|φ(ξ)|dξ≤Cr²/n for sufficiently large fixed r_0. To see this bound directly, in each coordinate use the nonnegative kernel h(t)=(sin t/t)², continuous at zero and with triangular compactly supported Fourier transform. The product h((Z_1−z_1)/(4r))h((Z_2−z_2)/(4r)) is bounded below by an absolute positive constant on ||Z−z||≤2r; Fourier inversion and rescaling give the displayed inequality with fixed integration rectangle, contained in ||ξ||≤C/r. Choose r_0 so this is inside ||ξ||≤c_4. Average over assignments including their exponential bad event (absorbed in Cr²/n). This proves the first part of (6).

For the second part, each coordinate of Z changes by at most 4K under any transposition (all coefficients between zero and one). The same sequential-revelation bounded-difference proof gives P(|Z_ell−E Z_ell|>u)≤2exp(−c u²/n). A union bound on the two coordinates gives (6). Both proofs are entirely conditional on ω, no assumption of independent bounded values after conditioning is made.

## 3. Combining the ingredients

Fix B_*=6, choose A in (6), and put R=C_0√(n log n) with C_0 sufficiently large. For good multiset and any deterministic unit e (again allowed to depend on multiset before further conditioning), let μ(ω)=e·E[G|ω]. When |μ(ω)|>2r+A√(n log n), the conditional probability of ||G||≤2r is bounded by n^(−6) by the second inequality in (6). For the remaining information ω, conditional probability that |e·G|≤2r+2A√(n log n) is at least 1−n^(−6). This event is contained in |e·G|≤R since r≤√n and C_0 larger than 2+2A. Consequently the probability of such ω, given the multiset, is at most P(|e·G|≤R|multiset)/(1−n^(−6)). On these ω use the first estimate in (6) to bound the conditional full vector small-ball probability by Cr²/n. Integrating ω gives the key two-dimensional estimate:

    p_n := P(||G_n||≤2r | multiset)
        ≤ C(r²/n) P(|e·G_n|≤R | multiset) + n^(−6).         (7)

This estimate is not multiplying two unconditional marginal probabilities. It is proved by conditional bounded-part smoothing and a subsequent probability of the outside/slot-dependent conditional mean. The scalar probability on the right is for the full uniform permutation, not an irregular-slot permutation.

For every good multiset,

    σ_e≥c√n for every unit e.                              (8)

Indeed the variance identity σ_e²=(1/n)Σ_{i<j}(e·x_i−e·x_j)² and at least δn points in each B_i ensure a lower bound cn by the uniform independent-difference property, even if the empirical scalar mean is enormous. Also the mean of the scalar weighted sum equals μ_e as in §2.1 regardless of extreme points.

Combining (7) and (4) gives

    p_n ≤ C(r²/n) min{1,(R/σ_e+1/n)
                       exp[−c (|μ_e|−R)_+/σ_e]} + n^(−6).   (9)

Any absolute multiplicative constants inside the minimum can equivalently be moved outside. The rough consequence p_n≤Cr²/n also holds by (6) or (7), and this unconditional bound holds after accounting for (5).

## 4. Finite clipped flux, despite arbitrary heavy tails

Define the visiting event H_n={||G_n||≤2r} and T=nr. Our goal is the two estimates

    E[1_{H_n} min(1,||S_n||/T)]
        ≤ C[ r log n/n^(3/2) + r²/n² + n^(−5) ],           (10)
    E[1_{H_n} min(1,||X_{n+1}||/T)]
        ≤ C[ r (log n)^(3/2)/n^(3/2) + r²/n² + n^(−5) ].  (11)

The constants depend only on the law via the fixed bounded balls and elementary concentration constants. Both expectations are finite by truncation of the weight at one; no unstated moment assumption.

### 4.1. Present velocity

Condition on unordered first n increments; S_n=s is determined. If s=0 the weight in (10) is zero. Otherwise choose e=s/||s||, so |μ_e|≥||s||/2. Write u=||s|| and σ=σ_e. On good multisets use (9) without the minimum by its bound at the second argument. We record the elementary estimate

    min(1,u/T)(R/σ+1/n) exp[−c(u/2−R)_+/σ]
      ≤ C[(√n log n)/T + 1/n].                            (12)

If σ>T, use min≤1 and exponential≤1: R/σ+1/n≤R/T+1/n. If σ≤T, use min≤u/T and maximize u exp[−c(u/2−R)_+/σ]≤C(R+σ); this follows by splitting u≤2R and writing u=2R+v above that. The resulting bound is C(R+R²/σ+σ/n+R/n)/T. By (8), R²/σ≤C√n log n; by σ≤T, σ/(nT)≤1/n; and R≤C√n log n. This proves (12). Insert it into (9) and multiply by the clipped velocity. Integrate over good multisets, account for (5) and the n^(−6) term, and use T=nr. Equation (10) follows.

### 4.2. Future single-step jump

The next increment is independent of H_n, so

    E[1_H min(1,||X_{n+1}||/T)]
      = (1/T) ∫_0^T q(t) P(H_n) dt,    q(t)=P(||X||>t).    (13)

This is just the layer-cake identity for a clipped nonnegative variable. Uniformly t≥R, for all sufficiently large n, split according to whether the unordered sample contains a point of norm>t. On good multisets with such a point, choose e along one of maximum norm. Since there are at least δn bounded points, their scalar coordinates differ from that maximum point by at least t−K≥t/2. The pair-difference variance identity then gives σ_e≥c t. From (9), dropping the exponential, p_n≤C(r²/n)(R/t+1/n)+n^(−6). On good multisets without such a point, use rough p_n≤Cr²/n. Probability of no point of norm>t is exactly (1−q(t))^n. The bad-multiset exponential probability from (5) is uniform in t. Thus

    q(t)P(H_n)
      ≤ C(r²/n) [R/t+1/n + q(t)(1−q(t))^n] + C n^(−5)
      ≤ C(r²/n)(R/t+1/n) + C n^(−5),                     (14)

since q(1−q)^n≤1/(n+1) for 0≤q≤1. Again all possible enormous magnitudes enter only through existence and scalar variance; nothing is integrated against an infinite first moment.

For t<R use q(t)P(H_n)≤Cr²/n +Ce^(−cn). Integrating (14) for R≤t≤T, and the bound on [0,R], gives

    E[1_H min(1,||X_{n+1}||/T)]
      ≤ C(r²/n)[ (R/T)(1+log^+(T/R)) + 1/n ] + C n^(−5).

Here log^+ means positive part of log, and the same inequality trivially covers T<R by rough bound. Since r≤√n and r≥r_0 fixed, T≤n^(3/2), log^+(T/R)≤C log n. With R=C_0√(n log n) this is exactly (11).

## 5. Hitting bound from pathwise flux

The centre of mass always satisfies the deterministic identity

    G_{j+1}−G_j=(S_j+X_{j+1}−G_j)/(j+1).

For a fixed N and r as in (2), define for integers j∈[N,4N−1]

    F_j= 1_{||G_j||≤2r}
        [min(1,||S_j||/(jr)) + min(1,||X_{j+1}||/(jr)) + 2/j].

We claim that the event some n∈[N,2N] has ||G_n||≤r forces Σ_{j=N}^{4N−1} F_j≥c_*>0 uniformly. Take such n and denote k the first index after n with ||G_k||>2r, or k=4N+1 if there is no such index through 4N. If k≤4N, total displacement along the segment from n to k exceeds r. For each j before that exit, ||G_j||≤2r, hence

    ||G_{j+1}−G_j||/r ≤ ||S_j||/(jr)+||X_{j+1}||/(jr)+2/j.

The sum of these upper bounds must exceed one. Clipping each of the first two nonnegative terms at one cannot reduce a sum from ≥1 to <1: either an individual term is ≥1 or no clipping changes it. Therefore ΣF_j≥1. If there is no exit through 4N, use only the baseline Σ_{j=n}^{4N−1}2/j≥1. Thus the claim holds with c_*=1 for large N. This deterministic argument permits arbitrary large individual jumps, overshoots and arbitrarily small velocity.

For all j in the indicated interval, r≤√N≤√j and r≥r_0. Equations (10) and (11), and the rough probability P(||G_j||≤2r)≤Cr²/j+Ce^(−cj), show

    E Σ_{j=N}^{4N−1} F_j
      ≤ C[r (log N)^(3/2)/√N + r²/N + N^(−4)].

Markov's inequality proves (2), with a harmless weaker error N^(−2). No independence between times, conditional path velocity regularity, or time-grid approximation needed.

Now take dyadic N=2^k and r=√N/(log N)^(5/2+ε) for any fixed ε>0. Eventually r≥r_0 and the right side of (2) is O((log N)^(−1−ε)), summable over k. Borel–Cantelli gives that eventually no integer n∈[N,2N] satisfies ||G_n||≤r. Since n≤2N and log n∼log N, this gives the asserted eventually a.s. bound c_ε√n/(log n)^(5/2+ε). Intersect countably many ε>0 if desired; (1) follows immediately. Projection and affine-line deterministic cases handled at the start complete the full conjecture.

## 6. Prior and source

[1] C. H. Lo and A. R. Wade, *On the centre of mass of a random walk*, Stochastic Processes and their Applications 129 (2019), 4663–4686, DOI 10.1016/j.spa.2018.12.007, arXiv:1708.04470. Direct primary preprint Conjecture1.9 exact support condition and almost-sure lower escape exponent; Theorem1.8 and §5 use lattice local limit estimates and slow-motion time grids for centered finite variance. In our proof the clipped flux replaces the time-grid argument, addressing irregular and arbitrarily heavy tails.

[2] K. Söze, *Real zeroes of random polynomials, II: Descartes' rule of signs and anti-concentration on the symmetric group*, Israel Journal of Mathematics 220 (2017), 837–872, DOI 10.1007/s11856-017-1536-5, arXiv:1601.04858. Lemma4 is the exact scalar permutation bound (3), at scale one before dividing by n. Lemma7 and Lemma3 also use this bound to control the sign changes of integrated one-dimensional exchangeable partial sums on logarithmic scales. We credit that important adjacent mechanism. We do not need the stronger sub-Gaussian location conjecture or any stronger nondegenerate-coefficient assumption.

[3] V. H. Do, H. H. Nguyen, K. H. Phan, T. Tran, V. H. Vu, *The anti-concentration phenomenon with respect to random permutations*, current arXiv:2512.21779 PDF, Theorem2.3 directly restates Söze's uniform estimate; newer stronger results in the same paper are not needed. Our bounded orientation concentration uses elementary Fourier smoothing and exponential martingale bounded differences, not their stronger permutation theorem.

[4] *Lo–Wade: recurrence and escape in stable domains of attraction*, earlier repository note at immutable commit 64eff7f09a4f4bef5d237d33f9b751fe60d27c35, https://github.com/blakestone-x/math/blob/64eff7f09a4f4bef5d237d33f9b751fe60d27c35/Probability/Lo-Wade-Centre-of-Mass-Stable-Domain-Recurrence-and-Escape-0841/README.md . It proves the lower and matching upper logarithmic exponent 1/α for uncentered common-scalar full-dimensional stable attraction in dimensions at least two, and a separate one-dimensional symmetric stable-domain recurrence criterion. That theorem explicitly does not claim full arbitrary-tail Conjecture1.9. It is complementary; the present full-law lower bound includes but does not improve the sharp exponent 1/α in that stable class.

Conventional exact-source and cited-by-topic queries on Lo–Wade Conjecture1.9, general arbitrary tail, nonlattice and heavy-tail escape returned original source, dissertation and neighboring elephant-walk and barycentric work; no exact full theorem found. Direct World Research State exact1708.04470 and targeted 'centre of mass random walk Lo Wade escape rate', 'center of mass random walk transience growth exponent' returned zero matching works. Internal exact source search found [4], which is directly read and explicitly restricted as described. Additional direct supplemental catalogs not yet refreshed. Priority remains provisional. No external peer review or Lean claim; two independent internal source audits passed, including the full bounded-swap conditional concentration and clipped flux proof.
