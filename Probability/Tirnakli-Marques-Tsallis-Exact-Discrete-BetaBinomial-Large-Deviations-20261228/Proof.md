# Exact large-deviation law for the Tirnakli–Marques–Tsallis transformed beta-binomial sum: polynomial exponent, arithmetic staircase and crossover

## Source, prior and scope

Ugur Tirnakli, Mauricio Marques, Constantino Tsallis, *Entropic extensivity and large deviations in the presence of strong correlations*, Physica D 431, 133132 (2022), DOI 10.1016/j.physd.2021.133132, arXiv:2202.01058, https://arxiv.org/pdf/2202.01058#page=3 . Equations (4),(7)–(11) define an exact symmetric beta-binomial row and a reweighted transformed law. Equations (12)–(14) conjecture a q-exponential large-deviation law with index q=2−1/Q for 1<Q<3. Equation (17) further suggests a relative-nonadditive-entropy rate with index q_r empirically fitted in Eq.(19), and Eq.(20) offers an approximate prefactor. The authors explicitly describe numerical interpolation in Fig.2 caption and leave the larger z range open. We analyze the literal discrete sum of the normalized Ftilde weights with transformed coordinate >z, as explicitly defined immediately before Eq.(12). The preceding sentence also mentions n/N>1/2+z; that is a different event, so results for both interpretations are given. No claim about undocumented interpolation code or fits, and no refutation of the underlying continuous q-Gaussian shape construction.

Later Dario Javier Zamora and Constantino Tsallis, *Probabilistic models with nonlocal correlations: Numerical evidence of q-Large Deviation Theory*, Physica A 608, 128275 (2022), DOI 10.1016/j.physa.2022.128275, arXiv:2205.00110, https://arxiv.org/pdf/2205.00110#page=3 , Eq.(3) generalizes only the beta parameter, Eq.(11)–(12) identifies equivalent Q, Eqs.(5)–(10) repeat the transformed-tail procedure. Their Fig.3 caption explicitly mentions linear interpolation and conclusion invites analytical approaches at any z including the unsampled range near 1/2. We solve the actual discrete mathematical law jointly for every admissible beta parameter, hence also that reparametrization when its positive Jacobian width is taken as in original source (the extracted follow-up Eq.(7) appears to have N/n rather than n/N inside the second factor; no literal-sign or typography claim without published-page visual verification). The prior Hanel–Thurner–Tsallis 2009 arXiv0908.4438 de Finetti representation and nonlinear change of variables are fully credited, not novel. Earlier Ruiz–Tsallis and Touchette debate on different beta-binomial LDP models also distinct. The 2023 thesis by Mauricio Marques Soares Filho, *Extensividade Entrópica e Grandes Desvios na Presença de Correlações Não Locais*, indexed physical p110 (printed p95), explicitly describes source results and invites analytical approaches; full PDF unavailable to this tool, no exhaustive thesis-priority claim. Exact repository queries 2202.01058 and author/title broad returned zero. Current conventional primary and follow-up searches found numeric works, the thesis chapter and distinct earlier compact-support models, no exact discrete staircase/crossover; specialist coverage incomplete. Priority provisional.

## 1. Exact model and statement

Let a>0 be fixed, with source a=(3−Q)/(2(Q−1)), Q∈(1,3), and define b=a+3/2=Q/(Q−1)>0. For N independent Bernoulli trials conditional on Θ~Beta(a,a), the unconditional count K_N has beta-binomial probabilities

p_N(k)=binom(N,k) B(k+a,N−k+a)/B(a,a),  k=0,...,N.

These are exactly source Eq.(4) microstate probabilities times multiplicities. Intermediate variable x=k/N, transformation u=(x−1/2)/sqrt[(Q−1)x(1−x)], and u~=u/(2max interior u). For 1≤k≤N−1 and N≥3, write j=N−k and

t_{N,j}=u~(N−j)
=(1/2) [(1−2j/N)/(1−2/N)] sqrt[(1−1/N)/(j(1−j/N))].

This exact expression cancels Q and follows directly from Eqs.(7)–(8). It is strictly decreasing in j on the interior since original u(x) strictly increasing. t_{N,1}=1/2, t_{N,N−1}=−1/2. Eq.(9) divides p_N(k) by a factor proportional to [x(1−x)]^{-3/2}, and Eq.(11) renormalizes by sum over interior points, not by a quadrature integral in transformed u. Thus the exact normalized weights are

w_N(k)= p_N(k) [x(1−x)]^{3/2}/D_N,
D_N=Σ_{k=0}^N p_N(k) [(k/N)(1−k/N)]^{3/2},

with endpoint weights zero. For operation as a discrete mass law, let P_N(z)=Σ_{1≤j≤N−1: t_{N,j}>z} w_N(N−j) for 0≤z≤1/2; this is the source's precise transformed event. For odd N no center tie, even N has a center atom and P_N(0)=(1−w_N(N/2))/2 rather than exactly 1/2, but tends to 1/2. We use strict > as printed; endpoint z=1/2 has P_N=0.

**Theorem A (fixed-z and complete edge steps).** For every fixed 0<z<1/2, put
J(z)={j∈N: 1≤j<1/(4z²)}.
Then the selected indices are exactly J(z) for all sufficiently large N, and

N^b P_N(z) → C_a(z)
= [1/B(b,b)] Σ_{j∈J(z)} j^{3/2} Γ(a+j)/j!.           (1)

At the discrete breakpoints z_j=1/(2sqrt j) for fixed j≥2, the equality index j is excluded under strict inequality because
t_{N,j}=z_j[1−3(j−1)/(2N)+O_j(N^{-2})].
This also fully specifies thresholds z_N tending to a positive breakpoint: all lower indices are included, all higher excluded eventually, and index j inclusion is exactly z_N<t_{N,j}; for limits of N(z_N/z_j−1) distinct from −3(j−1)/2 this reduces to the corresponding strict comparison. At exact second-order equality the explicit finite formula remains valid. For z_N→z∈(0,1/2) nonbreakpoint, (1) unchanged; z_N→1/2 with z_N<1/2 eventually gives sole j=1 and same coefficient. If z_N=1/2 the tail is zero exactly; no claim of positive coefficient there.

**Theorem B (central and moderate threshold crossover).** For z_N≥0 with z_N sqrt N→λ∈[0,∞),

P_N(z_N) → P(Beta(b,b)> (1+λ/sqrt(1+λ²))/2).          (2)

For z_N→0 and z_N sqrt N→∞,

P_N(z_N) ~ (4N z_N²)^{-b}/[b B(b,b)].                  (3)

These cases and Theorem A govern every subsequential regime of positive threshold in [0,1/2], allowing oscillations at discrete breakpoints by exact inclusion rule. In particular original conjectured q index q=2−1/Q is exactly correct for the fixed-z polynomial exponent (1/(q−1)=b), but the leading coefficient is a staircase not a smooth universal function of z. The physical untransformed count and the reweighted discrete law are different; see below.

## 2. Normalizer and fixed-index asymptotic

The de Finetti representation and conditional LLN give K_N/N⇒Θ~Beta(a,a), a classical prior. The function [x(1−x)]^{3/2} is bounded continuous and nonnegative, with positive expectation. Hence

D_N→ E[(Θ(1−Θ))^{3/2}]=B(b,b)/B(a,a).

More generally weighting weak convergence by this continuous function shows that if V_N has probabilities w_N, then V_N/N⇒Beta(b,b). Thus all normalizers explicit; no local density approximation at endpoint needed.

Exact gamma formula for beta-binomial near right endpoint is

p_N(N−j)=Γ(N+1)Γ(N−j+a)Γ(j+a)/
 [Γ(N+2a)Γ(N−j+1)Γ(j+1)B(a,a)].

For fixed j≥1, gamma ratio asymptotics yield
N^a p_N(N−j)→Γ(a+j)/(j! B(a,a)).
Multiplying weight factor [(1−j/N)j/N]^{3/2} and dividing D_N gives

N^b w_N(N−j)→ j^{3/2} Γ(a+j)/(j! B(b,b)).              (4)

Uniformly over 1≤j≤J_N where J_N=o(N), large-N gamma ratio factors involving N or N−j tend to the same limiting ratio uniformly, since N−j≥N−J_N→∞ and (N−j)/N→1. More precisely (4) holds with multiplicative error 1+o(1) uniformly over that range, keeping Γ(a+j)/j! exact. This uses standard fixed-parameter gamma asymptotic Γ(s+c)/Γ(s+d)=s^{c−d}(1+O_{c,d}(1/s)) as s→∞. For large j, Γ(a+j)/j!∼j^{a−1}. Therefore if J_N→∞ and J_N=o(N), summing the uniform estimate yields

Σ_{j=1}^{J_N} w_N(N−j)
 ∼ N^{-b} J_N^{b}/[b B(b,b)],                         (5)

because summands j^{3/2} Γ(a+j)/j!∼ j^{a+1/2}=j^{b−1}, and b>0. Fixed finite initial j are negligible when J_N→∞. No assumption of uniform approximation of gamma factors at small j.

## 3. Geometry of the transformed threshold

For fixed j, t_{N,j}→1/(2√j). Taylor expansion of exact formula gives
(1−2j/N)/(1−2/N)=1−2(j−1)/N+O_j(N^-2),
sqrt[(1−1/N)/(1−j/N)]=1+(j−1)/(2N)+O_j(N^-2),
hence stated transition coefficient. For fixed z>0 all included j remain bounded: if j≥N/2 t≤0, while for j≤N/2 and N≥4 the formula bounds t≤C/√j with absolute C. Therefore only finitely many j could contribute. For each such j strict limiting comparison determines inclusion, and at equality j≥2 the negative correction excludes it. (At j=1 equality z=1/2 excluded exactly.) Apply (4) to finite set to prove (1).

If z_N→0 but √N z_N→∞, the maximum included j, J_N, tends infinity since each fixed j eventually included. The same C/√j bound shows J_N=O(z_N^-2)=o(N). On this range,
t_{N,j}= (1+o(1))/(2√j) uniformly for all 1≤j≤J_N or any comparable o(N) range. Define j_*=1/(4z_N²)→∞, j_*=o(N). For each ε∈(0,1), j≤floor((1−ε)j_*) included for large N and j≥ceil((1+ε)j_*) excluded, by uniform asymptotic and monotonicity. Thus J_N∼j_*. Equation (5) now gives (3).

For central threshold let x=V_N/N under weights w_N. Exact transformed variable is √N u~=
 [sqrt(1−1/N)/(1−2/N)] (x−1/2)/sqrt[x(1−x)].
This follows directly from t formula. The limit law for x is Beta(b,b) with no endpoint atoms; applying continuous mapping on (0,1) gives convergence to h(X)=(X−1/2)/sqrt[X(1−X)]. Inverting monotone h at λ≥0 gives x=(1+λ/sqrt(1+λ²))/2. This transformed limit has a continuous density everywhere, so moving threshold λ_N→λ poses no atom issue and (2) follows.

## 4. Distinguish two genuine probability laws from graphical density

For actual beta-binomial count law p_N, X_N=K_N/N⇒Beta(a,a). Therefore if source's earlier wording n/N>1/2+z is taken literally, for fixed 0<z<1/2 the ordinary probability tends to positive Beta(a,a) upper tail, not vanishes. Even if taken under reweighted w_N it tends to positive Beta(b,b) tail. The polynomial decay pertains specifically to moving-edge event induced by normalized transformed coordinate t_{N,j}>z, not physical fixed raw-count-fraction deviation.

For the ordinary count law, nonlinear transformed variable h(X) has density
[2^{1−2a}/B(a,a)](1+u²)^{-(a+1/2)},
which after constant rescaling is exactly Q-Gaussian because a+1/2=1/(Q−1). This is the Hanel–Thurner–Tsallis mechanism, explicitly prior. In contrast the discrete point-mass law obtained by dividing by Jacobian and normalizing over count index, w_N, has nonlinear central limiting density
[2^{1−2b}/B(b,b)](1+u²)^{-(b+1/2)}.
Thus as actual probability measures the two have distinct tail index. This does not contradict a graphical density-data convergence of Ftilde values on a nonuniform transformed grid: dividing by cell width precisely changes density values, and integrating those values with grid widths would recover the original count masses (up to normalizer). We analyze the source's separate definition of the tail as unweighted sum of Ftilde entries. No claim about the figure's graphical approximations without distinction of integration measure. In particular Q-Gaussian histogram shape at central points need not equal weak limit of normalized discrete masses.

## 5. Consequences and identifiability of q-rate parameters

The original Eq.(13) predicts q=2−1/Q, and (1) gives exactly b=Q/(Q−1)=1/(q−1). Hence the conjectured fixed-z power is confirmed, with explicit positive leading coefficient for every fixed z<1/2. A canonical q-log rate, taking P0=1 by convention and defining ln_q(u)=(u^{1−q}−1)/(1−q), is

−N^{-1} ln_q P_N(z) → C_a(z)^{-1/b}/(q−1).

This is also an exact staircase. If one instead writes an asymptotic q-exponential form P_N(z)~P0(z)[1+(q−1)r(z)N]^{-1/(q−1)}, matching (1) determines only the combined factor P0(z)[(q−1)r(z)]^{-b}=C_a(z). This single condition does not separately identify two fitted functions. In particular if both P0 and r are positive continuous on (0,1/2), their combination is continuous, impossible because C_a(z) has strictly positive jump size at every breakpoint z_j, j≥2. The source's proposed smooth relative entropy Eq.(17) and illustrative smooth amplitude Eq.(20) thus cannot both be exact for the literal discrete probability. This is not a claim that relative entropy with a separately chosen discontinuous prefactor cannot match the leading exponent; nor a disproof of the interpolated fitted data whose exact procedure is different from the literal sum. The arithmetic jumps disappear under the moderate limit z_N→0 with J_N→∞, yielding the smooth asymptotic (3); canonical rate in this regime would have a leading constant times z² as expected by numerical small-z fits.

The same proof applies to Zamora–Tsallis source family by taking its positive parameter a=[c−(c−1)Q_c]/(Q_c−1). Their Eq.(11) maps it to Q=(2a+3)/(2a+1), equivalent to source parameterization, and normalized t formula cancels Q_c. Assuming the intended real-positive Eq.(9) Jacobian from original paper, the normalized weights are exactly ours. Their numerical q relation is thus confirmed as exponent for all admissible fixed a>0, not dependent on which self-dual parameter representation is chosen. No claim for Q→1 changing with N or Q=1 binomial model (transformation singular in Q−1 and independent case separate), arbitrary q-LDP, arbitrary interpolated procedure, physical nonexchangeable models or thermal limit.

## Verification boundaries

Classical beta-binomial formulas, gamma ratios and Hanel–Thurner–Tsallis transformed density are prior ingredients. The distinct result is exact noninterpolated polynomial leading law at every fixed threshold (including arithmetic jump boundaries), with all small-threshold scales and separate actual weak probability-law interpretation, and a precise identifiability limitation for fitted entropy rate. Direct source arXiv and follow-up checked; journal abstract verified published title and DOI, exact equations referenced by preprint rather than unverified published full text. Thesis indexed conclusion explicitly seeks analytical approaches; full thesis not verified. Independent mathematical/source audit required. No claimed first resolution before external review.
