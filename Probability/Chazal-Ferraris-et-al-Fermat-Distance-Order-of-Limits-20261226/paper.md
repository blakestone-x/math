# Fermat distance at large power: exact finite-sample corner asymptotic and the order-of-limits crossover

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit input SHA256: 4169e883561e89e9f8a2abd65f9ac5136dd29a316c639caea09d1c0546ba2113. Priority remains provisional; no external peer review or complete Lean formal verification claimed.

## Source and scope

F. Chazal, L. Ferraris, P. Groisman, M. Jonckheere, F. Pascal, F. Sapienza, "Choosing the parameter of the Fermat distance: navigating geometry and noise," arXiv:2311.18663v1, https://arxiv.org/pdf/2311.18663; published TMLR 2024, OpenReview id jDRNEoxVc7. Direct arXiv PDF inspected: Definition 1.1 p1 uses nearest **sample** neighbors of x and y as endpoints. Section 4 p8 explicitly considers the coefficient of variation as alpha varies and n is fixed; Proposition 4.1 and Eq. 4.2 instead use the n+1 1D spacings including deterministic 0 and 1; Eq. 4.3 takes n->infinity for fixed alpha and then interprets its alpha-dependent coefficient. Section 4.2 conjectures that CV scales exponentially in theta=alpha/d, and §5.4 Fig. 4 reports supporting simulations in dimensions 2–4. Proposition 4.2 concerns a Poisson sample and fixed cube endpoints 0,e1. The published TMLR paper was also directly verified by the independent reviewer using https://openreview.net/pdf?id=jDRNEoxVc7#page=7; its Definition 1.1, §4 fixed-n discussion, Eq. 4.2 inserted endpoints, Eq. 4.3 n-first interpretation, §4.2 conjecture, Proposition 4.2 and Fig. 4 retain the relevant scope.

This distinction of endpoint conventions and limits is substantive. We show exact non-exponential ultimate large-alpha behavior at fixed sample size in both conventions, and identify the uniform crossover from the source's valid n-first exponential asymptotic in one dimension. We do not refute a purely preasymptotic interpretation of their empirically observed finite-alpha scaling, nor claim general n->infinity variance asymptotics for d>=2. Exact finite-Dirichlet moments are already in the source Appendix A and classical. Minimax (bottleneck) path limit as power->infinity is elementary and not itself claimed new. The new candidate is the explicit all-dimensional cube-corner tail and corresponding finite-sample CV constant, plus uniform simultaneous-alpha/n crossover. Conventional source-title/author, sharp bottleneck/CV and specialist indexed searches found no exact result on the cube-corner constant. Direct specialist coverage incomplete. Live repo exact source 2311.18663 returned zero before work and again before freeze.

Let Q_n consist of n independent uniform points in [0,1]^d. Use query endpoints x=0,y=e1=(1,0,...,0), matching the explicit cube endpoint pair of Proposition 4.2. We study unrooted sample Fermat distance, the infimum of sums of alpha-th powers of Euclidean segment lengths, alpha>=1; its positive deterministic scaling cancels in the coefficient of variation. We distinguish:

* **Nearest-sample convention:** start and end at nearest sample points to x,y respectively, as in Definition 1.1. n>=2; if the same sample is nearest to both, the distance is zero. Ties have probability zero. Denote D_{n,d,alpha}^{near}.
* **Inserted-endpoint convention:** include the two deterministic endpoints in the set of permitted vertices and use them as start and end, as in Eq. 4.2 for d=1. Denote D_{n,d,alpha}^{ins}. n>=1.

CV(D)=sqrt(E D^2/(E D)^2-1) whenever E D>0.

## 1. Exact finite-sample theorem in every dimension, nearest-sample convention

Fix n>=2,d>=1. Write R=sqrt(d), v=dn, h_d=binom(d-1,floor((d-1)/2)). Define

S_{n,d}=sum_{a=1}^{n-1} binom(n,a) (ad)! ((n-a)d)!,
K_{n,d}= h_d R^{dn} S_{n,d} / [(d!)^n (dn)!].

For the bottleneck B=min over paths joining the two nearest sample endpoints of max segment length, with B=0 if same sample, the exact upper tail is

P(B>R-epsilon) ~ K_{n,d} epsilon^{dn}  (epsilon down to 0).

In particular R is its essential supremum, and for either p=1 or p=2 (indeed every fixed real p>0),

E[(D_{n,d,alpha}^{near})^p] ~ R^{p alpha} K_{n,d} (dn)! [R/(p alpha)]^{dn}.

Thus

CV(D_{n,d,alpha}^{near}) ~ alpha^{dn/2} / sqrt[ 2^{dn} K_{n,d} (dn)! R^{dn} ],

equivalently the squared leading constant multiplying alpha^{dn} is (d!)^n/[2^{dn} h_d d^{dn} S_{n,d}]. This is polynomial, and not exponential, for every fixed sample size and dimension in this natural query geometry.

### 1.1 Corner forcing

On any finite metric sample, removing loops gives a simple optimal path, so B^alpha <=D_alpha <=(n-1) B^alpha (also when query samples coincide). A direct path gives B<=R. Let the two query samples be s,t. On {B>R-epsilon}, |s-t|>R-epsilon. For any u,v in the cube with |u-v|>R-epsilon, each coordinate difference has magnitude >=1-C_d epsilon: indeed sum_{j=1}^d [1-(u_j-v_j)^2]=d-|u-v|^2 <2R epsilon, so 1-|u_j-v_j|<=2R epsilon. Consequently they belong to O(epsilon) coordinate neighborhoods of a pair of antipodal cube corners. Label these corners c,c'=1-c with c_1=0 and c'_1=1. For all small epsilon this pair is unique.

For every other sample z, at least one of |s-z| and |z-t| is greater than R-epsilon; otherwise the path s,z,t has bottleneck <=R-epsilon. The same coordinate estimate implies z belongs to an O(epsilon) coordinate neighborhood of c or c'. For example if near s the opposite corner forced by a long segment to s must be c', because s's own corner is already uniquely determined. Choose a fixed large enough C_d (say 4R+4) for all such bounds. Thus on the event, all n sample points lie in the union of those two corner boxes of side C_d epsilon, with each occupied, and s,t belong to different boxes.

Conversely, for a configuration inside those boxes, within-box distances are <=sqrt(d) C_d epsilon, while between-box distances are >=R-O(epsilon). For small epsilon these scales are separated. If the query samples are in different boxes, any path between them must contain a cross edge, and every pair of vertices in a box is connected by one short edge. Therefore the exact bottleneck is the minimum of all cross-box edge lengths. If both queries select the same box the bottleneck is short, so the upper-tail event cannot occur.

### 1.2 Scaled configurations and endpoint tie conditions

For fixed corner representatives and a nonempty proper subset A of sample labels near c, with complement B0 near c', use inward coordinate offsets w_i in [0,C_d]^d so that each coordinate is epsilon (w_i)_j when its corner coordinate is 0 and 1-epsilon (w_i)_j otherwise. The product uniform sample density in the offsets supplies Jacobian epsilon^{dn}. Write U_i=|w_i|_1. Each cross edge has length

R - epsilon (U_i+U_j)/R + O_d(epsilon^2)

uniformly on these bounded offsets, because its squared distance is sum_j [1-epsilon((w_i)_j+(w_j)_j)]^2. Thus the minimum cross edge is at least R-epsilon to leading order precisely when max_{i in A} U_i + max_{j in B0} U_j <= R. The equality surface has Lebesgue measure zero (finite union of affine hyperplanes). The resulting limiting domain fits inside the offset boxes since every U_i<=R.

Write r=sum_{j=2}^d c_j. The squared distances from c and c' to the two query endpoints are:

to 0: r, d-r;
to e1: r+1, d-r-1.

If the smaller corner distances for both endpoints occur at the same corner, asymptotically the split cannot contribute. If both inequalities are strict and opposite, the split necessarily occurs. Given c_1=0, the only possible opposite split is 0 favoring c and e1 favoring c': the difference |z'|^2-|z|^2 between z' near c' and z near c is reduced by 2(z'_1-z_1)>0 upon replacing 0 by e1, so a reverse ordering cannot occur. Strict opposite preference holds for (d-2)/2<r<d/2, i.e. d odd and r=(d-1)/2. At an equality for one endpoint (d even), r=d/2-1 or d/2. Both corners are then equidistant from that endpoint, and the first-order correction for squared distance of a point in a chosen corner is -2epsilon times the sum of its inward offsets over coordinates in which the corner differs from that endpoint, plus O(epsilon^2). Each equidistant corner differs from the endpoint in exactly d/2 coordinates. Thus the tie endpoint prefers whichever group has the larger maximum of these coordinate-sums over its labels. Equality of the two maxima is a null set: each maximum is over a finite nonempty set with a nonzero linear form in independent continuous coordinates on a Lebesgue-integrated region, and the equality is contained in a finite union of proper hyperplanes. The other endpoint has strict preference.

In an even-dimensional tie case, summing over all nonempty label splits A, exactly half of the limiting offset volume gives the required opposite preference. To verify this, pair every label split with its complement and transport each point's offset vector into the opposite corner category, using a fixed coordinate permutation interchanging the two equal-sized differing-coordinate sets for the tied endpoint. The permutation preserves U_i and Lebesgue measure; the maximum linear scores of the two groups are swapped, the condition max U_A + max U_B0<=R unchanged. The transformation is invertible and exchanges the desirable and undesirable strict inequalities for the tied endpoint. Equality was null. This argument applies to the sum over all label splits, not claiming half for each fixed cardinality.

For odd d the number of contributing corner representatives is binom(d-1,(d-1)/2). For even d the two r classes each contain binom(d-1,d/2-1) representatives, and each contributes half the unrestricted split integral. The resulting effective count is h_d in either case. For d=1 the strict split r=0 is valid, h_1=1.

All transformations take place in a fixed finite product box and involve finitely many corners/splits. For Lebesgue-almost every scaled configuration the event's indicator tends to the domain indicator just described (cross distance or endpoint tie equalities are null). Dominated convergence, disjointness of the corner categories for sufficiently small epsilon, and their epsilon^{dn} Jacobian now give the exact limiting tail constant. To calculate it, for |A|=a, |B0|=b=n-a, the volume with max_{i in A} U_i<=u and max_{j in B0} U_j<=R-u equals [u^d/d!]^a [(R-u)^d/d!]^b. Differentiating the first factor and integrating gives

I_{a,b}=(d!)^{-n} ad integral_0^R u^{ad-1}(R-u)^{bd}du
= R^{dn} (ad)! (bd)! /[(d!)^n (dn)!].

Summation over the binom(n,a) label choices and h_d effective corner representatives proves K_{n,d}, finite and strictly positive. The domains with score preference strict have positive mass by the symmetry argument (or strict odd case), confirming the essential supremum R.

### 1.3 High-power moment transfer

For any fixed positive real p, standard elementary Laplace integration of P(B>R-epsilon)~K epsilon^v yields

E B^{p alpha} ~ R^{p alpha} K Gamma(v+1) (R/(p alpha))^v.

For completeness, write E B^s = s integral_0^R b^{s-1} P(B>b) db, put u=s(R-b)/R, and divide by R^s s^{-v}; over fixed u, (1-u/s)^{s-1}->e^{-u}, tail probability normalized tends K R^v u^v. Upper domination on a fixed small neighborhood of R follows from the power-tail upper bound and (1-u/s)^{s-1}<=e^{-u/2} for s>=2. Away from R the integral is exponentially smaller; then dominated convergence gives the formula.

Fix a small constant epsilon_0. On B>R-epsilon_0 the corner structure above applies, each query sample is connected to the corresponding endpoint of a minimizing cross edge by at most one short within-box link. In fact choose the corner box width proportional to epsilon_0; then

B^alpha <= D_alpha <= B^alpha + 2(c_d epsilon_0)^alpha

for a fixed c_d. Choose epsilon_0 small enough that c_d epsilon_0<R-epsilon_0. Thus on that event D_alpha/B^alpha=1+O(rho^alpha) uniformly for some rho<1. On B<=R-epsilon_0, D_alpha^p<=(n-1)^p (R-epsilon_0)^{p alpha}, exponentially smaller than the derived full moment. This proves the moment transfer and CV formula, subtracting 1 negligible since ratio grows as alpha^{dn}.

As a check, d=1 gives S_{n,1}=(n-1)n!, hence K_{n,1}=n-1. This agrees with the upper tail of the maximum of the n-1 interior uniform spacings. The exact variance again has polynomial exponent n/2.

### 1.4 Fixed-intensity Poisson nearest-sample version

Let N be Poisson(lambda), lambda>0 fixed, and conditional on N sample uniform cube points. For Definition 1.1 condition on N>=1 (necessary for nearest samples); N=1 gives zero distance. The same statements hold with v=2d and K=P(N=2|N>=1) K_{2,d}. In particular CV grows as alpha^d with the stated replacement. Alternatively condition N>=2, using the corresponding conditional probability. If an application defines distance as zero for the empty event, use unconditioned P(N=2); the source nearest sample definition by itself cannot define distance on an empty sample.

Proof: for small epsilon corner forcing gives for every n>=2 the uniform bound P(B>R-epsilon|N=n)<=2^{d-1}[2(C_d epsilon)^d]^n, by choosing a corner pair and requiring every sample to lie in its two boxes. Therefore contribution from n>=3 in the mixture is O(epsilon^{3d}), while n=2 has the exact leading term. For moment transfer use a tail bound weighted by (N-1)^p: the same sum over n>=3 weighted by n^p is O(epsilon^{3d}), due to Poisson moments. Then E[D_alpha^p;N>=3] <= E[(N-1)^p B^{p alpha};N>=3]=O(R^{p alpha}alpha^{-3d}) plus exponentially small terms from B away from R. Conditional n=2 contributes the leading formula above. This establishes the exact moment and CV asymptotic without an unjustified exchange of n and alpha.

## 2. Inserted endpoints, all fixed dimensions

For the other convention, direct edge from 0 to e1 costs 1. Let B_ins be its minimax bottleneck using the deterministic endpoints and sample vertices. For each finite sample,

D_alpha^{ins} -> 1_{B_ins=1}

as alpha->infinity. Indeed if B_ins<1 a finite simple path of strictly subunit edges has vanishing powered-length sum; if B_ins=1 every path has at least one edge length>=1, while direct cost is one, so D_alpha=1 for all alpha. Also 0<=D_alpha<=1 always. Let p=P(B_ins=1). Whenever 0<p<1, dominated convergence gives CV->sqrt((1-p)/p). The sharper global bound holds for every alpha>=1:

CV^2 <=1/p-1,

because E D^2<=E D and E D>=p.

For fixed n>=1,d>=2, p>0: the event all sample points lie in the nonempty open subset of the cube at distance >1 from 0 has strictly positive probability. Then every non-direct path begins with an edge >1, so B_ins=1. Also p<1 because the event at least one sample lies in the positive-volume intersection of open unit balls centered at the endpoints (inside cube) permits a two-edge path of both lengths <1. For a finite-intensity Poisson sample in all d>=1, p>0 by the empty-sample event, and p<1 by the same lens argument. These are all fixed-parameter statements including Poisson; no claim that p stays bounded away from zero as intensity or n increases. More generally any random finite configuration with inserted distinct endpoints at distance ell>0 has D_alpha/ell^alpha->1_{B_ins=ell} and the same normalized CV conclusion if that event's probability is strictly between zero and one. In d=1 with n>=1 fixed binomial sample p=0, and the next section gives the precise divergent polynomial coefficient.

The source Eq. 4.2 uses this inserted convention in d=1; it must not be conflated with Definition 1.1, for which the preceding cube theorem gives a different limiting behavior in d>=2. Both show no literal ultimate positive exponential-in-alpha rate at fixed n; neither disputes empirical growth over a bounded alpha range or the source's n-first leading coefficient.

## 3. Uniform simultaneous alpha,n in dimension one

With uniform n samples on [0,1], the vector of N=n+1 consecutive spacings including the external two has flat Dirichlet distribution. For alpha>=1, any direct shortcut over intermediate ordered vertices costs at least the sum of the powered lengths of the covered consecutive gaps. A path must cross each consecutive gap between its endpoints, and summing over its edges pays at least once for each; the increasing path realizes equality. Hence distance is the sum of all N powered spacings for inserted endpoints, and of the m=n-1=N-2 interior spacings for nearest-sample endpoints (assuming n>=2). Put m=N for inserted endpoints (n>=1). The source Appendix A already computes the exact single and mixed Dirichlet moments, so the following finite formula is their immediate specialization; credit those exact moments.

Let
G_N(alpha)=Gamma(N+alpha)^2/[Gamma(N)Gamma(N+2alpha)],
H(alpha)=Gamma(2alpha+1)/Gamma(alpha+1)^2.

Then exactly

CV^2 = G_N(alpha) [H(alpha)+m-1]/m -1.

Indeed E D=m Gamma(N)Gamma(alpha+1)/Gamma(N+alpha), and E D^2=Gamma(N)/Gamma(N+2alpha)[m Gamma(2alpha+1)+m(m-1) Gamma(alpha+1)^2]. These formulas also cover m=1 (n=2) by zero cross terms.

The key uniform result is: **along every sequence alpha->infinity and any allowed integers n=n(alpha)**,

CV ~ sqrt[G_N(alpha) H(alpha)/m].

This relative approximation holds even when CV tends to zero. Proof: by log-convexity of Gamma, 0<G_N<=1. The leading term in CV^2 is L=G_N H/m; the subtracted positive term is 1-G_N+G_N/m. We show that the latter divided by L tends to zero. By the standard trigamma series psi'(x)=sum_{k>=0}(x+k)^(-2), -log G_N is a double integral of psi'(N+s+t) for s,t in [0,alpha], hence at most C alpha^2/N for N>=2. When alpha<=N^{1/4}, N->infinity and G_N->1. Then the ratio is at most C(1+alpha^2)/H, which tends to zero by Stirling H~4^alpha/sqrt(pi alpha).

For alpha>N^{1/4} and N unbounded, the function G_N(alpha) H(alpha) increases with alpha for all N>1: its logarithmic derivative is 2[psi(2alpha+1)-psi(alpha+1) - (psi(N+2alpha)-psi(N+alpha))]>0, because both differences integrate the decreasing positive trigamma over intervals of length alpha, and the second interval is a translate of the first to the right by N-1. At alpha=N^{1/4}, G_N~1 and H/m->infinity; therefore L->infinity along this regime. The correction is bounded by 1, so negligible. When N remains bounded, pass over the finitely possible N; fixed-N gamma ratios below give L->infinity. The same argument covers mixed sequences by splitting these cases or further subsequences. This proves the uniform result.

For fixed n, use Gamma(N+alpha)/Gamma(alpha+1)~alpha^{N-1} and Gamma(2alpha+1)/Gamma(N+2alpha)~(2alpha)^{1-N}. Thus

CV ~ alpha^{n/2}/sqrt[2^n m n!],

i.e. the fixed-dimensional direct formula in d=1 for m=n-1, or the polynomial inserted-endpoint formula m=n+1. If n->infinity too, simultaneous Stirling yields a more informative expression, uniform for arbitrary positive a=alpha/N:

CV ~ [2^alpha/(sqrt(m)(pi alpha)^{1/4})] [(1+2a)^{1/4}/sqrt(1+a)] exp[N phi(a)/2],

phi(a)=2(1+a)log(1+a)-(1+2a)log(1+2a).

The relative Stirling error is O(1/N+1/alpha), since all arguments tend to infinity, and no cancellation occurs in the retained formula. This proves all simultaneous regimes. For example:

* alpha=o(sqrt(N)): the multiplicative correction is 1+o(1), giving CV~2^alpha/[sqrt(m)(pi alpha)^{1/4}], the exponentially increasing source n-first coefficient with its n normalization.
* alpha/sqrt(N)->z finite: the preceding approximation is multiplied by exp(-z^2/2). More generally alpha=o(N^{2/3}) gives multiplicative correction exp(-alpha^2/(2N)) to that exponential approximation, by phi(a)=-a^2+O(a^3).
* alpha/N->a0 in (0,infinity): log CV/N ->[2 a0 log 2 + phi(a0)]/2, strictly positive. Indeed f(a)=2 a log2+phi(a) has f(0)=0 and f'(a)=2 log[2(1+a)/(1+2a)]>0.
* alpha/N->infinity: f(a)=log a+1-log2+o(1) by expanding log(1+1/a), so log CV~(N/2) log(alpha/N) when N->infinity. The prefactors' logarithms are negligible on this scale: they are O(log N+log alpha), whereas N log(alpha/N) diverges and dominates both (since log alpha=log N+log(alpha/N) and N->infinity).

Thus the source's exponential-in-power coefficient is an n-first or initial simultaneous regime, with a sqrt(n) correction scale and a genuinely different large-power regime. It is not a fixed-n ultimate asymptotic.

## 4. Limit of the root and general finite datasets

For every deterministic finite dataset with distinct query samples (or inserted endpoints), with at most q edges on a simple path, the bottleneck inequality B^alpha<=D_alpha<=q B^alpha gives B<=D_alpha^{1/alpha}<=q^{1/alpha}B. Consequently the rooted metric tends uniformly relatively to the minimax distance over every finite sample, and for growing sample sizes this deterministic bound yields the same multiplicative approximation whenever log q=o(alpha). On the zero-bottleneck event both distances are zero. This is the classical soft-max to hard-max observation, included only to make the order-of-limits interpretation explicit; it does not supply a random-geometry large-n variance limit.

The exact cube-corner theorem is for n fixed (or finite-intensity Poisson as stated), and the uniform growing-n transition is specifically one-dimensional under either endpoint convention. No claims about still-open Euclidean FPP variance exponents for d>=2, or about the optimal machine-learning tuning range, are made. Primary and direct conventional prior search as above, specialist coverage incomplete; no external acceptance or priority settled. Cold review should verify even-dimensional tie symmetry, localization of all samples to corner boxes, moment transfer with Poisson N, and uniform gamma relative error.
