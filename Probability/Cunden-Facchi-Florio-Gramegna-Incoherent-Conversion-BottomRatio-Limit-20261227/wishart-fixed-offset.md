# Fixed-offset complex Wishart conversion: a Bessel partial-sum ratio limit

AI-assisted manuscript, December 27, 2026. Independently audited mathematics/source PASS by two separate reviewers: [geometry audit](wishart-fixed-audit-a.md) and [energy audit](wishart-fixed-audit-b.md). Both audited the exact original 13,760-byte SHA256 9593e05d32e605735b393ae2768b3fcb0ab5c7066ae11c066169e3d7951848c9; this update changes the stale candidate status only (and removes internal note-path prefixes). Priority provisional; no external acceptance claim.

## 1. Source problem and scope

Cunden–Facchi–Florio–Gramegna, arXiv:1910.04646, https://arxiv.org/pdf/1910.04646, Eq. (17), p. 7, conjectures a limiting law of optimal conversion probability for balanced random pure states; §5.2, p.19, identifies the smallest eigenvalues, and Eq. (58) writes the minimum of bottom cumulative ratios. Jain–Kwan–Michelen, arXiv:2406.03335, https://arxiv.org/pdf/2406.03335, published CMP 2026 DOI 10.1007/s00220-026-05711-4, Theorem 1.1 addresses incomparability and Theorem 1.3 the non-square proportional-aspect-ratio regime. Their Remark 1.4 leaves the near-square/aspect-one probability problem. We address balanced and fixed rectangular offset only, not growing offset or arbitrary aspect-one sequences. This is distinct from the independent-coordinate Dirichlet/IO conversion model.

Classical ingredients credited explicitly: Marchenko–Pastur bulk convergence; Laguerre unitary hard-edge Bessel point process scaling (Tracy–Widom Bessel kernel and subsequent convergence theory; see also Tracy–Widom, https://arxiv.org/abs/math/0309082, and fixed-parameter finite-size scaling in https://arxiv.org/abs/1903.08823); Hough–Krishnapur–Peres–Virág, Determinantal Processes and Independence, https://arxiv.org/abs/math/0503110, for Bernoulli representation of DPP counts. The contribution below is the bottom-sum ratio limit and elementary all-diverging-rank estimate sufficient to justify the infinite minimum. No novelty claim for Bessel universality or point-process concentration. Conventional focused searches surfaced the original papers, hard-edge theory and related work, not this exact conversion law; live repository queries for 1910.04646, 2406.03335 and Wishart hard edge LOCC yielded zero matches on December 27. Specialty registry priority not certified.

## 2. Theorem

Fix a nonnegative integer a. Take two independent complex standard Gaussian n by (n+a) matrices X,Y, where E|X_ij|^2=1. Let increasing eigenvalues of XX*/n and YY*/n be lambda_j and lambda'_j. Normalize each by its own trace to obtain probability vectors x and y. Set

P_n = min_{1<=k<=n} (sum_{j<=k} x_j)/(sum_{j<=k} y_j).

Let (xi_j) and (xi'_j) be independent increasing sequences of points of the order-a classical Bessel determinantal process, in normalization 4n^2 lambda_j => xi_j. Then

P_n => P_a := inf_{k>=1} (sum_{j<=k} xi_j)/(sum_{j<=k} xi'_j).

All positive moments converge. The infimum is almost surely positive, at most one, and is attained at a finite index whenever strictly below one. Its CDF is continuous at every p<1. In the balanced case a=0 it has full support on [0,1]. No assertion that it has no atom at 1, no rate of convergence in n and no growing-a theorem are made.

Moreover, for each fixed epsilon>0 one may choose delta>0, K0 and positive constants C,c (depending on epsilon and a) such that for all sufficiently large n and K0<=j<=delta n,

Pr(|sqrt(lambda_j)/[(pi/2)j/n]-1|>epsilon) <= C exp(-cj).

Consequently for every eta in (0,1), for some C_eta,c_eta>0 the Bessel limit can be truncated to its first K ranks in CDF calculations at p<=1-eta with absolute error at most C_eta exp(-c_eta K).

## 3. Exact loop identity

The unordered eigenvalue density on (0,infinity)^n is proportional to

exp(-n sum lambda_i) prod lambda_i^a prod_{i<j}(lambda_i-lambda_j)^2.

The Laguerre kernel is a rank-n orthogonal projection on Lebesgue space. Put

m_n(s)=n^{-1} sum_i (lambda_i+s)^{-1}, s>0.

Integrate the derivative in each coordinate against psi(x)=x/(x+s) and add. Boundary terms vanish: at zero psi=0 even if a=0, and at infinity the weight is exponentially decaying. The integrands after multiplying by the density are integrable, including collision sets because Vandermonde squared cancels the apparent poles. The derivative term is sum_i s/(lambda_i+s)^2. The pair term from the Vandermonde equals 2s sum_{i<j}[(lambda_i+s)(lambda_j+s)]^{-1}, since the divided difference of psi is s/[(x+s)(y+s)]. The weight derivative contributes a sum_i(lambda_i+s)^-1 -n^2+n s sum_i(lambda_i+s)^-1. Thus exactly

s E[m_n(s)^2]+(s+a/n) E[m_n(s)]=1.                 (1)

For a DPP with Hermitian projection kernel L and nonnegative test f, the variance of sum f is integral f^2 L(x,x) minus integral f(x)f(y)|L(x,y)|^2; hence with f=(x+s)^-1,

0<=Var(m_n(s))<=n^{-2} E sum_i(lambda_i+s)^-2
                 <= E m_n(s)/(ns).                (2)

Write t=sqrt(s) E m_n(s). Then

t^2 +(sqrt(s)+a/(n sqrt(s)))t+s Var(m_n(s))=1,
0<=s Var(m_n(s))<=t/(n sqrt(s)).

In particular 0<=t<=1, and for every sequence s_n>0 with s_n→0 and n sqrt(s_n)→infinity, t→1.

## 4. Mean singular-value counts down to any diverging rank

Let eta_n→0 and n eta_n→infinity. Define a measure on [0,infinity)

rho_n=(n eta_n)^{-1} E sum_i delta_{sqrt(lambda_i)/eta_n}.

For every fixed c>0, Eq. (1)-(2) give

integral (u^2+c^2)^-1 rho_n(du)
   = eta_n E m_n(c^2 eta_n^2) -> 1/c.              (3)

This implies

rho_n([0,u]) -> 2u/pi for every finite u>=0.       (4)

For completeness, define finite measures omega_n=(1+u^2)^-1 rho_n on the one-point compactification [0,infinity]. Their total masses converge to 1 by c=1. Every subsequential weak limit omega has, by (3), integrals of the continuous extended function (1+u^2)/(c^2+u^2) equal to 1/c. These integrals determine omega uniquely: change variable x=(1+u^2)^-1 in [0,1] (infinity maps to 0), expand [1+(c^2-1)x]^-1 uniformly for |c^2-1|<1, and recover every moment by uniqueness of power series. Polynomials are dense on [0,1]. The measure (2/pi)(1+u^2)^-1 du has those integrals, by the usual elementary arctangent integral. It is therefore the unique limit, with no atom at zero, finite u or infinity. On a fixed interval [0,u], multiplication by 1+v^2 is bounded, and the only discontinuity of the cutoff has zero limiting mass; (4) follows. This proves the claim without an asymptotic kernel estimate at a changing distance from the hard edge.

Let N_n(r) count singular values sqrt(lambda_i) <=r. Fix 0<epsilon<1. Equation (4) implies for every sequence j=j_n→infinity, j/n→0,

E N_n((pi/2)(1±epsilon)j/n)/j -> 1±epsilon.        (5)

A two-parameter uniform version follows: for a sufficiently large fixed K0, sufficiently small fixed delta>0, and all sufficiently large n, the two expectations in (5), uniformly for K0<=j<=delta n, are within epsilon/3 of 1±epsilon after division by j. Otherwise, for each integer ell one could select n>=ell^2 arbitrarily large and ell<=j<=n/ell violating the bound, contradicting (5).

Each count has the law of a sum of independent Bernoulli variables, by the restricted DPP kernel. Standard Chernoff bounds for its upper and lower tails, using the preceding mean gaps at j, show

Pr(sqrt(lambda_j)>(pi/2)(1+epsilon)j/n)
  +Pr(sqrt(lambda_j)<(pi/2)(1-epsilon)j/n)
  <= C_epsilon exp(-c_epsilon j).                 (6)

Endpoint equalities are null because of the eigenvalue density. Union over all j in J<=j<=delta n gives C' exp(-cJ) for J>=K0. The constants do not depend on n or J. The same proof holds for any fixed finite set of offsets using their maximum, but is not an assertion for unbounded offsets.

## 5. Infinite Bessel ratios and finite-spectrum truncation

Classical hard-edge convergence gives joint convergence of every fixed number of the increasing eigenvalues in scaling 4n^2. The process is simple and locally finite with positive finite first point. One can also deduce that the hard-edge process contains infinitely many points from (6) and fixed-rank convergence, or use the standard infinite Bessel process theorem. Passing (6) to fixed j by the continuous densities of Bessel ordered points gives

Pr(|sqrt(xi_j)/(pi j)-1|>epsilon)<=C exp(-cj) for j>=K0.

Borel–Cantelli for a countable sequence of epsilon tending to zero yields sqrt(xi_j)/(pi j)→1 almost surely, and similarly for the independent primed process. Therefore both bottom sums are asymptotic to pi^2 k^3/3, and their ratios tend to one. Each finite ratio is positive, so the infimum is positive and <=1. If strictly less than one, some finite term must attain it.

To justify the convergence of minima, fix 0<eta<1. Choose epsilon sufficiently small that [(1-epsilon)/(1+epsilon)]^2 is close enough to 1, say >=1-eta/8. Let J>=K0 and K>=J be such that J/K<=eta/8. Except on an event of probability <=2C' exp(-cJ), both spectra obey the (6) rank bounds for all J<=j<=delta n. For K<=k<=delta n, deleting the first J-1 terms from the numerator or denominator bottom sum removes at most fraction (J-1)/k of the corresponding sum, by monotonicity of terms. The ratios of remaining terms are between [(1-epsilon)/(1+epsilon)]^2 and its reciprocal. Thus all such bottom sum ratios are within a prescribed multiplicative neighborhood of one, e.g. 1-eta/2 as a lower bound. 

For k>=delta n, use standard Marchenko–Pastur weak empirical convergence at aspect one, with first moments n^-1 sum lambda_i→1 in probability (the latter is an average of n(n+a) independent squared Gaussian magnitudes divided by n^2). Weak convergence plus convergence of first moments of nonnegative measures implies W_1 convergence in probability; equivalently their quantile functions converge in L^1(0,1) (the assertion follows subsequentially from pointwise quantile convergence and Scheffé's lemma). Hence integrated quantiles I_n(u)=integral_0^u Q_n(v)dv converge uniformly to the same deterministic I(u) for the two samples. Their values at u=k/n are n^-1 times the bottom sums. Since I(delta)>0, their ratios converge uniformly to one for k>=delta n. Finally trace normalization multiplies all ratios by sum lambda'_i/sum lambda_i→1 in probability. For the fixed eps,delta chosen above, take J proportional to eta K and then n→infinity. The probability that any k>=K has normalized ratio below 1-eta is bounded in limsup by C_eta exp(-c_eta K). The identical infinite-Bessel argument, omitting the bulk segment and normalization, gives the stated exponential truncation bound.

For each fixed K the minimum over the first K ranks converges in distribution by classical hard-edge joint convergence and continuity of the positive-denominator ratio map. For any p<1, choose eta with p<1-eta; CDF differences between the full minimum and its K truncation are bounded by the preceding tail probabilities. Each Bessel finite minimum is atomless at p: the two ordered K-tuples have an absolutely continuous joint law. To see absolute continuity, any Lebesgue-null set of ordered tuples can be contained in the corresponding event that a distinct ordered K-tuple of the point process belongs to the null set, which has expected factorial count 0 by the DPP correlation density; independence gives the two-tuple assertion. The ratio of two bottom sums has an absolutely continuous law at least in the needed atomlessness sense, by a linear hyperplane equation for any fixed ratio level. A union over K yields atomlessness of the infimum below one because finite attainment holds there. Send K→infinity to obtain full CDF convergence at each p<1; outside [0,1] and at p=1, convergence is trivial. This proves weak convergence. Boundedness in [0,1] gives convergence of every positive moment.

## 6. Balanced case: full support

For offset a=0 let y_1<...<y_n be raw eigenvalues of XX*. Use variables z=y_1, w_i=y_{i+1}-y_1 (i=1,...,n-1). Their joint density factors as

exp(-n z) [ exp(-sum w_i) prod_i w_i^2 prod_{i<j}(w_i-w_j)^2 ],

on z>0 and 0<w_1<...<w_{n-1}. Thus y_1 is exponential of rate n, independent of the shifted (n-1)-point LUE with parameter 2. In scaling 4n, the first point xi_1 has exponential law of rate 1/4 and is independent of the full sequence of differences g_j=xi_j-xi_1, g_1=0. The factor independence survives finite-dimensional convergence and therefore holds for the generated infinite sigma fields (the natural (n-1)-scale differs by a factor tending to one). Also g_j~pi^2 j^2 almost surely.

Condition on all these gaps and the independent primed process. For a possible value b>0 of xi_1, define

F(b)=inf_{k>=1} (k b+sum_{j<=k} g_j)/(sum_{j<=k} xi'_j).

This function is nondecreasing and Lipschitz continuous with constant <=1/xi'_1 (each affine term has slope k/sum xi'_j <=1/xi'_1); it is positive for b>0 and at most one by the asymptotic bottom-sum ratio. It approaches zero as b→0, using the k=1 term. It approaches one as b→infinity: for sufficiently large k the gap-only ratio already exceeds 1-epsilon; each of the remaining finitely many affine terms becomes >=1-epsilon once b is large enough. Consequently for every open interval contained in (0,1), and also intervals touching 0 or 1 relatively in [0,1], there exists a nonempty open set of b>0 mapped to that interval. The independent exponential variable has positive probability there. This proves full support without an assertion about a possible endpoint atom at one.

## 7. Exact boundaries of the result

The proof resolves existence and identifies the balanced limiting conversion law; it supplies also the fixed finite rectangular offset family and exponential truncation in rank away from ratio 1. It does not determine whether P_a has an atom at 1. In particular it does not replace the separate incomparability theorem by an unproved statement about a limiting atom. The source's entire near-square regime with a=a_n growing is not claimed. Equations (1)-(3) do yield a mean count estimate when a=o(n eta_n), but this is insufficient without an additional lower-rank result at the offset scale. No hardware or experimental statement.
