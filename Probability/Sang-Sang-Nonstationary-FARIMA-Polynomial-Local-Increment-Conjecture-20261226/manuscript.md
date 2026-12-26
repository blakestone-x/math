# Local increment universality for polynomial transformations of nonstationary fractional processes: the Sang–Sang conjecture

Independent internal mathematical audits passed; no external peer review. Priority provisional.

## Source, theorem and scope
Hailin Sang and Yongli Sang, *Memory properties of transformations of linear processes*, Statistical Inference for Stochastic Processes 20 (2017),79–103, DOI 10.1007/s11203-016-9134-4, arXiv:1602.04850v2 (https://arxiv.org/pdf/1602.04850). Section 3, preprint p10 after Theorem 3.1 and before Table3, conjectures that under suitable moments all polynomial transformations of nonstationary FARIMA(0,d,0), 1/2<d<1, preserve LM(d). Their proof of square case Theorem3.1 on p26 ends specifically by proving Corr(Δ(X_n²),Δ(X_{n+h}²))→Corr(Y_n,Y_{n+h}) for each fixed h and uses that as asymptotic LM(d). Thus the intended answer here is in that asymptotic autocorrelation sense, not literal covariance stationarity of differences of a nonlinear process. Their introduction's ordinary LM(d) definition for stationary first differences is not literally applicable to these growing-variance increments. Dittmann–Granger 2002, *Properties of nonlinear transformations of fractionally integrated processes*, J Econometrics 110,113–133, DOI10.1016/S0304-4076(02)00089-1 (https://repub.eur.nl/pub/11356), already establishes Gaussian square memory preservation and discusses polynomial nonstationary moment trends and simulations; the present result proves every nonconstant polynomial for general iid innovations and gives the local joint law. Constant polynomials necessarily have zero variance, so not included.

Let 1/2<d<3/2 (including d=1) and let ε_j, j∈Z, be iid real centered variance1 with E|ε_0|^{2m}<∞ for a fixed degree m≥1. Put
a_j=(d−1)_j/j!, j≥0, with a_j=0 for j<0 and a_0=1 (when d=1, a_j=0 for all j>0).
Y_t=∑_{j≥0} a_j ε_{t−j}, X_0=0, X_n=∑_{t=1}^n Y_t,
s_n=(Var X_n)^{1/2}, and P a real polynomial of degree exactly m with leading coefficient c_m≠0.
The sums defining Y converge in L² (and in L^{2m} under the moment condition). Set D_n=P(X_n)−P(X_{n−1}).

**Theorem.** For every fixed nonnegative integer H,
 (D_{n+h}/s_n^{m−1}:0≤h≤H) ⇒ m c_m G^{m−1}(Y_h:0≤h≤H),
where G is a standard normal independent of the whole stationary vector (Y_h). All coordinate means and all pairwise second moments converge. Specifically, for each fixed h≥0,
 E D_{n+h}/s_n^{m−1}→0,
 Var(D_{n+h})/s_n^{2m−2}→m²c_m² E G^{2m−2} Var(Y_0)>0,
 Cov(D_n,D_{n+h})/s_n^{2m−2}→m²c_m² E G^{2m−2} Cov(Y_0,Y_h).
Consequently Corr(D_n,D_{n+h})→Corr(Y_0,Y_h), exactly the asymptotic correlation criterion used to establish the source's square theorem; normalized limiting spectral profile of this fixed-lag covariance sequence is that of FARIMA(0,d−1,0). This settles the source's polynomial conjecture for all nonconstant polynomials and arbitrary centered iid innovations with finite 2m-moment, in its own asymptotic sense. For m≥2 and d>1/2 the increment variance diverges, so we explicitly do not claim literal stationary LM(d) for P(X_n). No assertion concerning uniformity in growing h or consistency of a particular finite-sample memory parameter estimator.

The proof uses a general local-delta principle for slowly growing levels of linear processes whose normalized largest coefficient tends to zero.

## 1. Coefficient bounds and Gaussian level
For j≥0 write B_j=∑_{i=0}^j a_i=(d)_j/j!, and B_j=0 when j<0. The identity follows from multiplying generating functions (1−z)^(-(d−1))/(1−z)=(1−z)^(-d), valid at |z|<1. In X_n, the coefficient of ε_{n−j} is
 b_n(j)=B_j−B_{j−n} , 0≤j<∞.
Indeed summing a_{j−r} over r=0,...,n−1 gives this exact expression, including j=n (source's split formula at j=n appears to have an off-by-one if interpreted literally; we use direct coefficient sum). For all j≥0, B_j>0 and B_j∼j^{d−1}/Γ(d) as j→∞.

For 1/2<d<1, B_j decreases from1, hence |b_n(j)|≤1. For d=1, b_n(j)=1 for j<n and 0 otherwise. For 1<d<3/2, B_j increases and a_j>0 decreases, so b_n(j) is maximal at j=n−1, as this maximizes a sum of consecutive n nonnegative decreasing terms with initial index≥0. Therefore sup_j |b_n(j)|≤C n^{max(0,d−1)}. For j<n, b_n(j)=B_j; summing squares over n/2≤j<n yields s_n²≥c n^{2d−1}. For j<2n, the same global sup bound is too coarse when d<1, but sum both squares of B_j and B_{j−n} using |b_n(j)|²≤2B_j²+2B_{j−n}² gives O(n^{2d−1}), because exponent 2d−2>−1. For j≥2n, using a_i=O((i+1)^{d−2}) when d≠1 (the d1 case exact), |b_n(j)|≤C n (j+1)^{d−2}. Its squared tail sums to O(n² n^{2d−3})=O(n^{2d−1}) because 2d−4<−1. Thus
 s_n ≍ n^{d−1/2}→∞ , and max_j |b_n(j)|/s_n→0.
In particular the normalized linear coefficient arrays have ℓ² norm1 and vanishing ℓ∞ norm.

We record two elementary facts for such triangular arrays, allowing countably many coefficients per row. For arbitrary deterministic square summable coefficients u_j and independent copies of a centered ε with finite p-th moment, p≥2, Rosenthal's inequality gives
 ||∑_j u_j ε_j||_p ≤ C_p ||ε||_p (∑_j |u_j|²)^{1/2}.
This follows for finite sums because ∑|u_j|^p≤(∑u_j²)^{p/2}, and the infinite sum extends by L^p Cauchy convergence. Hence sup_n ||X_n/s_n||_{2m}<∞ and ||Y_0||_{2m}<∞.

Further, for coefficient arrays with sum squares1 and maximum→0, the normalized sum tends to N(0,1). One direct proof is via the expansion E exp(i t u ε)=1−t²u²/2+o(u²) uniformly for u near0, from finite second moment; logarithm of product yields −t²/2+o(1), because sum squares1 and higher remainder O(∑u_j^4)≤O(max u_j²). Infinite products justified by L² approximation. This proves X_n/s_n⇒G.

We also need convergence of moments through any finite p≤2m with uniform integrability at the endpoint. For p≥2, let ε^A=ε1_{|ε|≤A}−E[ε1_{|ε|≤A}]. Then ||ε−ε^A||_p→0. Rosenthal uniformly bounds ||∑u_j(ε_j−ε_j^A)||_p by C_p||ε−ε^A||_p. The truncated variables are bounded, so their normalized sums have uniformly bounded (p+1)-moments by the same inequality; hence their p-powers are uniformly integrable. The original sums' p-powers are uniformly integrable as well: if S=T+R, |S|>K implies either |T|>K/2 or |R|>K/2, and a convenient bound is
 E[|S|^p1_{|S|>K}] ≤ 2^{p−1} E[|T|^p1_{|T|>K/2}] + C_p E|R|^p,
because on |T|≤K/2, |S|>K forces |R|≥|S|/2, while on |T|>K/2, |S|^p≤2^{p−1}(|T|^p+|R|^p). First K→∞ then A→∞ proves the claim. Thus moments of normalized X_n through order2m converge to Gaussian moments. This proof also applies to any arrays with uniformly bounded ℓ² norms and largest coefficient irrelevant for UI itself.

## 2. Local independent Gaussian multiplier
Set Z_n=X_{n−1}/s_n. Since ||X_n−X_{n−1}||_{2m}=||Y_n||_{2m}=O(1), Z_n−X_n/s_n→0 in L^{2m}, and Z_n⇒G with moments through2m. More generally X_{n+h−1}/s_n−Z_n→0 in L^{2m} for each fixed h as a sum of h stationary Y terms divided by s_n.

For fixed H, define Y_{n+h}^{(M)}=∑_{j=0}^M a_j ε_{n+h−j} for 0≤h≤H. The vector depends on innovations only in [n−M,n+H]. Let Z_n^{(M)} be the level Z_n with all innovations of indices≥n−M removed. This drops at most M coefficients (X_{n−1} is causal), each after normalization at most C n^{max(0,d−1)}/s_n=o(1). Rosenthal gives ||Z_n−Z_n^{(M)}||_{2m}→0 for fixed M. The remote level Z_n^{(M)} is independent of the truncated vector, tends to G, and is uniformly bounded in L^{2m} with UI at exponent2m by the preceding truncation argument. Meanwhile the truncated vector has the stationary distribution (Y_h^{(M)}) and all full innovations moments required. It follows by independence that (Z_n^{(M)},Y_{n+h}^{(M)}:0≤h≤H) converges jointly in law to (G,Y_h^{(M)}:0≤h≤H) independently.

The truncation error for each Y is bounded uniformly in n,h by C||ε||_{2m}(∑_{j>M}a_j²)^{1/2}→0 since d<3/2. Letting M→∞, bounded Lipschitz tests show joint convergence of (Z_n,Y_{n+h}) to (G,Y_h) independently, without requiring original increments Gaussian. For polynomial mixed moments of total degree≤2m, the same limit holds: either use joint-law convergence plus UI of the marginal 2m-powers (total monomial bounded by weighted AM–GM by sum of coordinate 2m-powers, hence UI), or use Hölder to replace individual factors one at a time and take M→∞. Thus in particular
 E[Z_n^{m−1}Y_{n+h}]→E G^{m−1} E Y_h=0,
 E[Z_n^{2m−2}Y_{n+h}Y_{n+k}]→E G^{2m−2} E[Y_hY_k].
All uses of L^{2m} are covered at exact imposed moment; no extra higher moment of original ε assumed. In the case m=1 one can omit Z entirely.

## 3. Polynomial increments
Write x=X_{n+h−1}, y=Y_{n+h}. Exactly,
 P(x+y)−P(x)=∑_{r=1}^m c_r∑_{j=1}^r binom(r,j)x^{r−j} y^j .
After division by s_n^{m−1}, the term r=m,j=1 is m c_m(x/s_n)^{m−1} y. Every other term has r−j≤m−2; since ||x/s_n||_{2m} uniformly bounded, ||y||_{2m} bounded and total degree r≤m, Hölder gives L² norm O(s_n^{r−j−(m−1)})=o(1). Also ||x/s_n−Z_n||_{2m}→0 at fixed h; factoring powers and Hölder shows ||[(x/s_n)^{m−1}−Z_n^{m−1}] y||₂→0. For m=1 the formula is exact. Therefore jointly over h≤H,
 D_{n+h}/s_n^{m−1}=m c_m Z_n^{m−1}Y_{n+h}+o_{L²}(1).
The joint convergence and moments established in Section2 imply the claimed Gaussian-multiplier limit, convergence of means and second cross moments. All limiting variances positive since c_m≠0, G nonzero a.s., and Var Y0≥a0²=1. Hence correlation limit holds after exact normalization. As s_n grows, m≥2 leads to diverging Var D_n; the result is local normalized second-order structure, not stationarity of ΔP(X).

## 4. Consequences and interpretation
- For m=2, this rederives source Theorem3.1 in its fixed-lag correlation sense and gives stronger local mixture convergence; source's principal square result is prior work. For all m≥3, arbitrary polynomial lower terms are negligible in the precise local scale, so source Table3 conjecture is established, including Hermite polynomials x³−3x, x⁴−6x² and arbitrary nonzero leading coefficient. The d∈[1,3/2) range is extra (white-noise increments at d=1 via continuous coefficient convention); all d satisfy same argument.
- The limiting stationary covariance profile is γ_Y(h)/γ_Y(0) where Y is FARIMA(0,d−1,0), with spectral f_Y(λ)=(2π)^−1 |1−e^{−iλ}|^{-2(d−1)}. This follows from ℓ² filter and transfer generating function on radial approach (standard Fourier limit by Parseval). Hence the source's asymptotic LM(d) terminology, based on fixed-lag Δ correlation, is justified precisely in that sense. It is not ordinary I(d) for a nonstationary variance trend and does not by itself guarantee finite-sample estimators see this asymptotic order.
- The local increment limit for Gaussian innovations is generally a non-Gaussian common scale/sign mixture for degree≥2. In particular conditional covariance given G is m²c_m²G^{2m−2}γ_Y, a random shared amplitude. For d1 and m≥2 the same factor shows local increments uncorrelated but not mutually independent in limit.
- General principle: any causal linear integrated levels with stationary L^{2m} increments admitting finite-past approximations in L^{2m}, normalized coefficient arrays with ℓ² norm1,max→0, s_n→∞, have this polynomial local limit. The proof above only uses these ingredients. No additional broad nonlinear K claim here.

## Prior screen and limitations
Direct checked arXiv source sections 1,3,5.3 and author-hosted PDF https://home.olemiss.edu/~sang/Hailin_Sang/Research_files/12172015.pdf, author's dissertation abstract https://egrove.olemiss.edu/etd/674/ and research listing https://home.olemiss.edu/~sang/Hailin_Sang/Research.html. Live repo exact source-ID and Sang FARIMA polynomial searches both no result as of 2026-12-26. Conventional searches with both authors, exact title/conjecture, polynomial nonstationary correlation, and site:aixiv.online arXiv ID/name found original, author dissertation and Dittmann–Granger predecessor, no matching all-non-Gaussian polynomial theorem. The dissertation full text has not been separately compared, and specialist archive unavailable; novelty provisional. Dittmann–Granger 2002 square Gaussian case and moment-trend results credited. This is a complete result for the precise polynomial conjecture interpreted as source's own fixed-lag final proof, not an answer to §3 all arbitrary transformations, §2 antipersistent question or spectral estimator asymptotics. No liquidity, practical trading or forecast claim. Requires independent audit before publication.

