# Exact first-order metric entropy of polynomially decaying finite-p ellipsoids: scalar dual formula and strict non-Gaussian gap

26 December 2026. Independent internal mathematical audits passed; priority provisional. No claim of formal verification, external peer review, or priority.

## 1. Theorem and current open scope

Let 1≤p<∞, m>0 and a_j>0 satisfy a_j∼A j^{mp} for some A>0, j→∞. For γ>0 write
$$E=\{x\in\ell^p:\ \sum_{j\ge1}a_j|x_j|^p\le \gamma^p\}.$$
Let H(ε)=log N(E,εB_{\ell^p}), using natural logarithms, arbitrary centers in ambient ℓ^p, and a cover of every point. Set q=mp (this q denotes the weight exponent, NOT the second norm exponent in the cited papers). For scalar real laws P of finite p-th absolute moment define
$$M(P)={\mathbb E}_P|X|^p,\quad F_\lambda(P)=\inf_{Y|X}\{I(X;Y)+\lambda{\mathbb E}|X-Y|^p\},\ \lambda>0,$$
and for s>0 put
$$J_p(s)=\sup_{P:\ M(P)<\infty}[F_1(P)-s M(P)],\quad C_{p,m}=\int_0^1 J_p(t^{mp})\,dt.$$

**Theorem.** This integral is finite and positive, and
$$\boxed{\lim_{\varepsilon\downarrow0}\varepsilon^{1/m} H(\varepsilon)=\gamma^{1/m}A^{-1/(mp)} C_{p,m}.}$$
Moreover C_{p,m}=m for p=1,2, and C_{p,m}>m for every finite p∈(1,∞)\{2}. The right side is an exact scalar variational-integral formula, not an elementary closed numerical expression for other p. It establishes existence and identifies the first-order constant for the polynomially decaying diagonal ellipsoid in the same-norm problem. We do not claim the p≠q (distinct norm) case, or second-order asymptotics. If the logarithm is base 2, divide by ln 2.

**Latest material prior:** Thomas Allard and Helmut Bölcskei, *Metric entropy of ellipsoids in Banach spaces: Techniques and precise asymptotics*, J. Funct. Anal. (May 2026), DOI 10.1016/j.jfa.2026.111400, arXiv:2504.18321v2 https://arxiv.org/html/2504.18321v2. Their §3.1 Theorem13(iii), Eq(27), Corollary14(ii) provide two-sided first-order bounds for p=q (their notation), semiaxes μ_j∼c/j^m: in natural-log units the lower constant is m c^{1/m} and upper (m+ln2)c^{1/m}. The exact lower constant is proved for p=q=2 in their Theorem15 and Corollary16; their Theorem18/Corollary19 handles p=q=∞ separately. Despite the broad wording of their abstract, the actual general finite p=q result gives bounds, not the exact intermediate constant. Our formula sharpens exactly that same-norm gap for all finite p. We credit their block decomposition, volumetric bounds and prior Hilbertian results; no priority claim for p=2,∞.

Historical motivation: D. L. Donoho, *Wald Lecture I: Counting Bits with Kolmogorov and Shannon*, Stanford technical report 2000-38, author PDF https://davedonoho.stanford.edu/wp-content/uploads/2025/03/KolmogorovShannon.pdf, §2 Theorem2.1–2.2 Euclidean ball worst-case/RDF, §8.2 pp21–22 explicitly leaves the non-L² diagonal extension as future study and suggests a generalized Gaussian. His literal sequence model has a_0=1, a_{2k-1}=a_{2k}=1+k^{mp} (k≥1), so A=2^{-mp} after any finite reindexing. For these literal weights our theorem gives
$$H_{\rm bits}(\varepsilon)\sim \frac{2 C_{p,m}}{\ln2}(\gamma/\varepsilon)^{1/m}.$$
We state the normalization directly in terms of the displayed weights and ambient sequence norm, not as a claim about an accepted correction to any different convention in the historical report. The p≠1,2 strict gap shows why the naive volume-sharp non-Gaussian extension fails.

The earlier finite-p covering theorem and its proof (separate companion) use standard Csiszár–Körner type-covering and exact prior Zhong–Alajaji–Campbell 2006 Lemma3 and 2009 Lemma5 for Laplace shells, with a rigorous independent Laplace tilt repair of false shell inclusions in the 2006 proof. In particular we rely on the established finite-p scalar result S_p(D)=sup_{M(P)≤1}R_P(D) and the scalar Shannon equality obstruction, both supplied with complete proofs in that companion. The p=1 scalar fact used here is precisely S_1(D)=log(1/D) for D<1; p=2 likewise S_2(D)=(1/2)log(1/D). Non-self-decomposability of other generalized Gaussians is prior A. Dytso, R. Bustin, H.V. Poor, S. Shamai, *Analytical properties of generalized Gaussian distributions*, J. Stat. Distrib. Appl. 5 (2018) 6, DOI10.1186/s40488-018-0088-5, Theorem5. We recall the relevant implications below.

## 2. Scalar duals

For a fixed source P, write R_P(D)=inf I(X;Y) with E|X-Y|^p≤D. It is finite for D>0 (deterministic quantization on a lattice of spacing D^{1/p} gives finite entropy by the integer Gibbs entropy bound), convex and nonincreasing by kernel mixture and data processing. Thus continuous at every D>0. R_P(D)=0 for D≥M(P). We set R_P(0) to the information infimum at zero distortion, allowing +∞. The Lagrangian value is also F_λ(P)=inf_{D≥0}(R_P(D)+λD); this holds by both definitions, using approximate minimizers and actual distortions. Since R_P is convex, finite on D>0 and decreasing, a supporting slope at any D>0 is −λ with λ≥0. It follows that
$$R_P(D)=\sup_{\lambda\ge0}[F_\lambda(P)-\lambda D],\quad D>0,$$
where F_0=0. To justify a possible boundary D=0 in the inf of the supporting-line argument, the mixture proof of convexity includes D=0 with extended-real value, so the supporting line on the open domain remains below R_P(0).

For λ>0, F_λ is nonnegative, ≤λM(P) by Y=0, and is concave as a function of the source distribution P. In fact
$$F_\lambda(P)=\inf_Q\int -\log\left(\int e^{-\lambda|x-y|^p}\,Q(dy)\right)P(dx),\tag{1}$$
where Q ranges over all probability laws on R. To prove (1), for a conditional law W_x of Y let \bar W be its output marginal. The chain rule for relative entropy gives
\[
\int D_{\rm KL}(W_x\|Q)P(dx)=I(X;Y)+D_{\rm KL}(\bar W\|Q),
\]
with nonnegative extended values; hence I is the infimum over Q. Taking the two infima in either order, the Gibbs variational identity for fixed Q and x gives
\[
\inf_W\{D_{\rm KL}(W\|Q)+\lambda\textstyle\int|x-y|^p W(dy)\}
=-\log Z_Q(x),\quad Z_Q(x)=\int e^{-\lambda|x-y|^p}Q(dy)>0.
\]
This identity follows by subtracting the Gibbs law proportional to e^{−λ|x-y|^p}Q; it is attained by that law. The Gibbs kernel is Borel measurable in x by the integral expression. Pointwise its nonnegative relative entropy and cost sum to the displayed finite value (the exponentially damped cost is integrable for fixed x); thus after integration, equality holds even if the integral is infinite. This proves (1). Concavity follows since it is an infimum of linear functions of P. Scaling W and X shows F_λ(P)=F_1(P^{(λ^{1/p})}), with P^{(a)} the law of aX; the moment multiplies by λ.

It follows that J_p is nonnegative (P=δ0), convex and nonincreasing in s as a supremum of affine decreasing functions. It vanishes for s≥1 because F_1(P)≤M(P). It is finite for s>0 with the logarithmic bound J_p(s)≤K_p+(1/p)log(1/s) for 0<s≤1. Indeed unit-lattice deterministic rounding gives distortion≤1. For K=trunc(X), E|K|≤M(P)^{1/p}. Gibbs entropy with parameter h=(1+M(P))^{-1/p}∈(0,1] gives
$$H(K)\le\log\Big(\sum_{k\in\mathbb Z}e^{-h|k|}\Big)+h E|K|
\le K+(1/p)\log(1+M(P)),$$
where the series≤1+2/h≤3/h and hE|K|≤1. Thus F_1≤K+1+(1/p)log(1+M). For M≥0 maximize this upper estimate minus sM: writing u=s(1+M), the variable terms equal (1/p)log u−u−(1/p)log s+s, whose supremum is bounded by a p-dependent constant minus (1/p)log s. The countable entropy bound follows by log-sum on finite coarsenings and the finite Gibbs cross-entropy, as in the finite-p proof. J_p is therefore continuous on (0,∞), including at 1.

For a lower bound define G_p by density proportional to e^{−|x|^p/p}; E|G_p|^p=1 by integration by parts. The scalar Shannon lower bound for X=L G_p is
$$R_X(D)\ge \max(0,\log L-(1/p)\log D),\quad D>0.$$
For example it follows from the relative-entropy identity with independent noise D^{1/p}G_p and M(X)=L^p, exactly as in the finite-p companion. At distortion zero for this continuous source information is infinite: equality implies Y=X almost surely, and the diagonal has zero P_X⊗P_X mass. Put
$$f_0(M)=\inf_{D>0}\{\max(0,(1/p)\log(M/D))+D\}
=\begin{cases}M,&0\le M\le 1/p,\\ (1/p)(1+\log(pM)),&M\ge1/p.\end{cases}$$
For M=0 use the limiting value0. This minimization follows by differentiation on D≤M and by using the smallest D=M on the zero-rate part. Hence J_p(s)≥sup_M[f_0(M)-sM]=−(1/p)log s for 0<s<1, using the optimizer M=1/(ps). This proves J_p(s)→∞ as s↓0, and C_{p,m}≥m>0 by integration of −m log t. The previous logarithmic upper bound ensures C_{p,m}<∞. We return to equality/strictness in §7. The scalar generalized-Gaussian Shannon equality and backward independent-noise criterion are also prior in Dytso et al., On Lossy Compression of Generalized Gaussian Sources; no new scalar information theory claim.

## 3. Exact finite-block variational lemma

We first extend the all-point type-covering argument to finitely many coordinate groups. Let L be a fixed positive integer. For each ambient scaling index n (positive real tending to infinity is also allowed), suppose there are n_i=n_i(n) coordinates of type i, n_i integers and n_i/n→α_i>0 for i=1,...,L. Fix weights w_i>0, and body
$$K_n(w)=\{(x_{ij}): \sum_i w_i\sum_{j=1}^{n_i}|x_{ij}|^p\le n\}.$$
For D>0 the limiting logarithmic covering rate at error radius (nD)^{1/p} is
$$E_{\alpha,w}(D)=\sup_{\substack{P_i\\\sum_i\alpha_iw_i M(P_i)\le1}}\
\inf_{\substack{D_i\ge0\\\sum_i\alpha_i D_i\le D}}\sum_i\alpha_i R_{P_i}(D_i).\tag{2}$$
Here each P_i has finite moment. This finite-block formula is exact for unconstrained ambient centers. Define
$$U_{\alpha,w}(\lambda,B)=
\sup_{\sum_i\alpha_iw_i M(P_i)\le B}\sum_i\alpha_i F_\lambda(P_i),\quad B\ge0.$$
For fixed P_i, the distortion-allocation objective V(D) is convex, nonincreasing and finite for D>0 by root-error bounded scalar quantization; it is obtained equivalently as an inf over L joint kernels with weighted distortion≤D. Its Lagrangian inf separates across i. The same supporting-line argument as §2, allowing approximate minimizers, gives
$$V(D)=\sup_{\lambda\ge0}[-\lambda D+\sum_i\alpha_i F_\lambda(P_i)].$$
Taking the two suprema in either order yields
$$E_{\alpha,w}(D)=\sup_{\lambda\ge0}[-\lambda D+U_{\alpha,w}(\lambda,1)].\tag{3}$$
Also E is nonnegative, finite, nonincreasing, convex and continuous on D>0: quantizing each scalar at the same fixed fine spacing gives distortion≤D and a uniform entropy bound because each moment is bounded by 1/(α_iw_i); convexity follows directly from (3).

**Lower bound in (2).** Fix feasible P_i, λ≥0, and a∈(0,1). Draw all coordinates independently with law P_i in block i. The average weighted cost W_n=n^{-1}sum_i w_i sum_j |X_{ij}|^p converges in L^1 to sum_iα_iw_i M(P_i)≤1 by the ordinary integrable LLN in each of the finitely many blocks and n_i/n→α_i. Hence aX lies in K_n with probability→1. Use a presumed cover of K_n with M_n centers on that event and divide the selected center by a to reproduce X, and use zero on the complement. The additional expected normalized distortion on the complement is ≤(min w_i)^{-1} E[W_n 1_{W_n>1/a^p}]→0, by L^1 convergence and the strictly larger threshold. Consequently the expected normalized distortion is at most D/a^p+o(1).
By independence and mutual-information chain rule/data processing,
$$\frac{\log(M_n+1)}n
\ge \frac1n\sum_{ij} I(X_{ij};Y_{ij})
\ge \sum_i (n_i/n) F_\lambda(P_i)-\lambda(D/a^p+o(1)).$$
Each reconstruction is finite-valued, so the chain rule is legitimate. Let n→∞, a↑1, then take sup over P_i and λ. Equation (3) proves the desired lower bound.

**Upper bound in (2).** Write α_{i,n}=n_i/n. We detail why the finite-block proof is uniform over empirical types, without assuming a channel or optimal profile is continuous in source laws. For all large n, total coordinate dimension n_*:=sum n_i≤C n for a fixed C, and ordinary p-cost≤n/w_min. Fix D_0<D and η>0. Choose lattice spacings g,h>0 with D_0^{1/p}+(h+2g)C^{1/p}<D^{1/p}. Choose a fixed truncation threshold T_0 sufficiently large (below).
Split any x into sparse part supported where |x_{ij}|>T_0 and bounded part elsewhere, round both toward zero on gZ. Both weighted costs remain ≤n, and each rounding error is at most g(Cn)^{1/p}. The sparse support has size≤n/(w_min T_0^p). The count of exact sparse grid vectors is bounded by
$$\sum_{k\le n/(w_{\min}T_0^p)}
\binom{n_*}{k}2^k\binom{\lfloor n/(w_{\min}g^p)\rfloor}{k}.$$
The reason is integer magnitudes consume at least one unit per nonzero and sum of integer magnitudes≤sum of their p-th powers for p≥1. Using \binom{N}{k}≤(eN/k)^k, when z=k/n the exponent per n of each term is at most z log(2e² C/(w_min g^p z²)), tending to zero uniformly as z→0. Fix T_0 so that this cost per n is≤η; the number of terms is O(n). Thus sparse list costs at most η+o(1) per n.

Each possible bounded rounded vector has a tuple of empirical source laws P_i on fixed alphabet A=gZ∩[-T_0,T_0], with \sum α_{i,n}w_i M(P_i)≤1. For that tuple, by definition of V(D_0) and E_{α_n,w}, choose joint kernels with total normalized expected distortion≤D_0 and total normalized mutual information≤E_{α_n,w}(D_0)+η. Clip the output to [-T_0,T_0], decreasing each error, then quantize toward zero on hZ; Minkowski on the disjoint-union probability spaces with weights α_{i,n} gives increase of total distortion-root at most h C^{1/p}. Data processing cannot increase mutual information. The finite output alphabet B=hZ∩[-T_0,T_0] is fixed. For each block round row counts n_i P_{X_i,V_i}(x,y) down to integers except the last cell, fill the integer remainder in that cell to preserve each input row sum. The total ℓ1 joint-probability error within block≤2|A||B|/n_i. The normalized total distortion error tends uniformly to zero since each error |x-y|^p≤(2T_0)^p. Continuity of finite entropy on its compact simplex gives total normalized information error≤η for sufficiently large n, uniformly in the type tuple. Fix D_1 with (D_0^{1/p}+h C^{1/p})^p<D_1 and D_1^{1/p}+2g C^{1/p}<D^{1/p}; then paired joint counts have normalized distortion≤D_1.

Draw a codeword with independent blocks, each uniform on the rounded output type in its block. For every fixed bounded word of the given input types, the probability of those joint counts in block i is the product of its row multinomial coefficients divided by the output multinomial coefficient. The elementary type estimate gives ≥(n_i+1)^{-|A||B|} exp[-n_i I(J_i)]. As a reminder, count coefficients lie between (N+1)^{-l} e^{NH} and e^{NH}: the count vector k is a mode under probabilities k/N (moving a count from surplus to deficit cannot decrease probability), and there are at most (N+1)^l count vectors; the upper coefficient bound follows from total probability≤1. Consequently the all-block hit probability is ≥(Cn+1)^{-L|A||B|} exp[-n(E_{α_n,w}(D_0)+2η)]. Draw ceil(exp[n(E_{α_n,w}(D_0)+4η)]) independent codewords. A fixed word miss probability is bounded by exp[-(Cn+1)^{-L|A||B|} exp(2nη)]; union over at most |A|^{Cn} words yields probability<1 for all sufficiently large n, uniformly in all types. There are at most (Cn+1)^{L|A|} type tuples. Taking their codebooks together and adding all sparse vectors covers the original K_n, since Minkowski with the two rounding residuals uses radius <(nD)^{1/p}. The limsup covering rate is therefore ≤limsup E_{α_n,w}(D_0)+5η.

To control this last term, for any η'>0 and sufficiently large n, α_{i,n} and α_i differ by at most a common multiplicative factor 1+η' in either direction. Nonnegativity of F and the moment costs yields
$$U_{\alpha_n,w}(\lambda,1)\le(1+\eta')U_{\alpha,w}(\lambda,1+\eta').$$
For every λ, U(B) is concave nondecreasing in B: mixing component source laws preserves the mixed mood budgets and concavity of F_\lambda gives a lower bound by the mixed objective. U(0)=0 (each scalar X=0), so U(1+η')≤(1+η')U(1). Therefore (3) gives
$$E_{\alpha_n,w}(D_0)\le (1+\eta')^2 E_{\alpha,w}(D_0/(1+\eta')^2).$$
Let η'↓0 by continuity, then η↓0 and D_0↑D to obtain the upper bound in (2). All constants and finite alphabets are fixed before n→∞; no bounded-grid, finite-support or typical-source replacement has been made in the final theorem.

## 4. Exact dual formula for the block cost

For λ>0, U_{\alpha,w}(\lambda,B) is finite (Fλ≤λM yields U≤λB/min w_i), concave, nondecreasing and zero at B=0 as just proved. A nonnegative supporting slope μ at B=1 for this finite concave function gives the exact constrained-cost dual
$$U_{\alpha,w}(\lambda,1)
=\inf_{\mu\ge0}\left[\mu+\sum_i\alpha_i\sup_{P_i}(F_\lambda(P_i)-\mu w_i M(P_i))\right].$$
Indeed the upper bound holds for each μ by any feasible profile. For the supporting slope, any finite-moment profile with cost B satisfies objective≤U(B)≤U(1)+μ(B-1), hence the expression's unconstrained supremum is ≤U(1). The supporting line at B=1 also holds at B=0 by concavity (or continuity from U(B)≤λB/min w_i). Separability on finitely many blocks makes the unconstrained supremum the displayed sum. The supremum is infinite at μ=0 because F_\lambda of growing-scale generalized Gaussian sources diverges by §2. Thus the inf can be taken over μ>0. Scaling X by λ^{1/p} yields
$$\sup_P(F_\lambda(P)-\mu w_i M(P))=J_p(\mu w_i/\lambda).$$
Combining with (3),
$$E_{\alpha,w}(D)=\max\left(0,\sup_{\lambda>0}
\left[-\lambda D+\inf_{\mu>0}\{\mu+\sum_i\alpha_i J_p(\mu w_i/\lambda)\}\right]\right).\tag{4}$$
The explicit zero corresponds to λ=0. This argument does not swap a sup with an inf unjustifiably: distortion dual via convexity, source sup and λ sup commute, and cost dual uses concavity in P from (1).

## 5. Homogeneous continuum dual

For each λ>0 and μ>0, substitution t=(λ/μ)^{1/q}u gives
$$\int_0^\infty J_p(\mu t^q/\lambda)\,dt=C_{p,m}(\lambda/\mu)^{1/q}.$$
Write C_*=C_{p,m}. Elementary differentiation (λ,μ strictly positive) computes
$$\inf_{\mu>0}\{\mu+C_*(\lambda/\mu)^{1/q}\}
=(q+1)(C_*/q)^{q/(q+1)}\lambda^{1/(q+1)},$$
attained at μ_*=(C_*/q)^{q/(q+1)}λ^{1/(q+1)}; the function diverges at zero and infinity. Consequently
$$\sup_{\lambda>0}\{-\lambda D+(q+1)(C_*/q)^{q/(q+1)}\lambda^{1/(q+1)}\}=C_* D^{-1/q},\tag{5}$$
with maximizer λ_*=(C_*/q)D^{-(q+1)/q}, found by derivative or strict concavity. This optimization is exact. Replacing t^q throughout by b t^q for a fixed b>0 replaces C_* by b^{-1/q}C_*.

We also need a compactness detail for using truncated intervals from below. Fix λ>0 and b>0. Let δ↓0 and T↑∞ along nested intervals. Then
$$\inf_{\mu>0}\{\mu+\int_\delta^T J_p(\mu b t^q/\lambda)dt\}
\uparrow \inf_{\mu>0}\{\mu+C_*(\lambda/(b\mu))^{1/q}\}.\tag{6}$$
The left side is increasing by J≥0 and bounded above by the right side. Choose almost-minimizing μ for the nested intervals. They stay bounded above since the objective includes μ and the right side is finite. They stay bounded away from zero for intervals eventually containing [1,2], because nonincreasing J implies that integral is ≥J_p(μ b 2^q/λ)→∞ as μ↓0. (A fixed interval containing [1,2] suffices.) A subsequence converges to μ_*>0. For any fixed inner interval [δ_0,T_0], continuity of J on its compact positive argument range gives convergence of that integral along this subsequence. Since each preceding interval eventually contains this fixed inner interval, the limiting lower bound is μ_*+ that integral. Let δ_0↓0,T_0↑∞ by monotone convergence to get ≥full objective at μ_*, in particular ≥its inf. This proves (6), including the asserted monotonicity and no hidden minimizer existence assumption.

## 6. Passing from the scaled ellipsoid to the full continuum

It suffices first γ=1 by exact rescaling. Set n=A^{-1/q}\varepsilon^{-1/m} (positive real), which tends to infinity and satisfies \varepsilon^p A n^q=1. Define z=n^{1/p}x/\varepsilon. The transformed body is
$$K_n=\{z:\sum_{j\ge1}w_{j,n}|z_j|^p\le n\},\quad w_{j,n}=\varepsilon^p a_j.$$
The radius ε in the original body becomes n^{1/p} in ℓ^p. There are constants c_0,c_1>0 with c_0(j/n)^q≤w_{j,n}≤c_1(j/n)^q for every j and n from comparability of the positive a_j with A j^q; more precisely for fixed δ>0, w_{j,n}/(j/n)^q→1 uniformly for j≥δn by definition of the asymptotic. We prove log N(K_n,n^{1/p}B)/n→C_*.

**Lower bound.** Fix 0<δ<1<T with T≥2, and a small θ∈(0,1). Restrict K_n to coordinates in δ<j/n≤T (all others zero). On this interval approximate t^q by a finite positive step function w^+(t), chosen so
$$(1+\theta/2)t^q\le w^+(t)\le(1+\theta)t^q.$$
Such a partition exists by uniform relative continuity on the compact positive interval (take a fine grid, choose inflated local maxima with factor 1+θ/2). For sufficiently large n, w_{j,n}≤w^+(j/n). The finite-block body with these weights and normalized budget n is a subset of the restriction of K_n. Projecting any ambient ℓ^p cover to these coordinates cannot increase error, so the full covering number is at least that finite-block covering number. Its block lengths /n converge to the step interval lengths α_i. By (2),(4) and J nonincreasing, for any λ>0 the liminf of the full logarithmic covering rate is at least
$$-\lambda+\inf_{\mu>0}\{\mu+\int_\delta^T J_p(\mu(1+\theta)t^q/\lambda)dt\}.$$
Indeed the step sum in (4) is the integral of J_p(μw^+(t)/λ), and w^+(t)≤(1+θ)t^q. Let δ↓0,T↑∞, keeping θ,λ fixed (for each interval suitably choose its partition). By (6), this lower bound tends to the full continuum dual expression with b=1+θ, D=1. Taking sup over λ and using (5) yields lower bound (1+θ)^{-1/q}C_*. Let θ↓0.

**Upper bound.** Fix a distortion budget slack τ∈(0,1/3) (for p-th power errors) and 0<δ<1. Choose T large enough (fixed) that c_0^{-1}T^{-q}≤τ. Coordinates j/n>T can be reproduced by zero, with total p-error≤n/(c_0 T^q)≤τ n from the weighted cost constraint. For the middle block δ<j/n≤T choose positive step weights w^− satisfying
$$(1-\theta)t^q\le w^-(t)\le(1-\theta/2)t^q,$$
for θ∈(0,1) fixed, by relative continuity and local minima. Then for sufficiently large n, w_{j,n}≥w^−(j/n), so the middle projection of K_n lies in the finite-block body with budget n and weights w^−. Cover this body at p-error≤n(1-2τ). Equation (4) and w^−≥(1−θ)t^q show its limiting normalized logarithmic cardinality is at most the full-continuum expression (5) with b=1−θ and D=1−2τ: for each λ,μ the step sum is ≤∫_δ^T J_p(μ(1−θ)t^q/λ)dt≤the full integral, and inf/sup preserve inequality. Hence its upper rate is at most (1−θ)^{-1/q}C_*(1−2τ)^{-1/q}.

For the early coordinates, j/n≤δ, use disjoint dyadic groups I_k=(δ2^{-k-1},δ2^{-k}], k=0,1,...; only finitely many groups have integer-index coordinates j≥1. Let m_{k,n} their counts; m_{k,n}≤ nδ2^{-k-1}+1, with occupied k≤O(log n) for fixed δ. On a group the weight lower bound gives ordinary p-ball radius at most
$$R_k=n^{1/p}c_0^{-1/p}\delta^{-m}2^{m(k+1)}.$$
Cover that ball at radius r_k=(nτ2^{-k-1})^{1/p}. Their p-error budgets sum≤nτ. The ordinary volume-packing net bound in dimension m_{k,n} is at most (1+2R_k/r_k)^{m_{k,n}}: take a maximal r_k-separated set in the radius R_k ball, use disjoint r_k/2-balls inside radius R_k+r_k/2, and it covers by maximality. For dimension zero no center choices. Since δ,τ<1, the logarithm factor is at most K_{p,m,c_0} + m log(1/δ)+(1/p)log(1/τ)+(m+1/p)(k+1)log2. Multiplying by the counts and summing gives
$$\limsup_{n\to\infty}\frac{\log N_{\rm early}}n\le
K'_{p,m,c_0}\delta(1+\log(1/\delta)+\log(1/\tau));$$
the contributions of the +1 in the count bound are O((log n)^2)/n→0. This argument handles every early coordinate, including any finitely many nonasymptotic weights.

Take the Cartesian product of early and middle codebooks and put zeros beyond Tn. Each chosen block error contributes to the sum of p-th powers, so early (τn), middle ((1−2τ)n), and tail (τn) give total ≤n. Ambient centers are finitely supported ℓ^p. Cardinality multiplies, so the limsup normalized log is bounded by the middle estimate plus the early estimate. Let δ↓0 for fixed τ,θ,T, then τ↓0 and θ↓0 (choose T afresh when τ changes). Obtain ≤C_*. Together with the lower bound this proves the claimed limit. Since \varepsilon^{1/m} n=A^{-1/q}, the theorem constant is A^{-1/q}C_*. For general γ, replacing ε by ε/γ introduces γ^{1/m} exactly.

## 7. Exact p=1,2 and strict gap for all other finite p

For any M>0, scaling X and Y shows that the worst scalar rate-distortion over moment≤M is S_p(D/M) (where S_p is defined with moment≤1). For p=1,2 the known/independently derived finite-p formula gives S_p(D/M)=max(0,(1/p)log(M/D)). The generalized Gaussian G_p at scale M^{1/p} attains this lower bound exactly, by Laplace or Gaussian independent-noise decomposition. It follows that F_1(P)≤ f_0(M(P)) for every P and equality for the scaled generalized Gaussian; consequently J_p(s)=−(1/p)log s for 0<s<1, J_p(s)=0 for s≥1. Integrating gives C_{p,m}=m.

For p≠1,2, p finite, the prior generalized-Gaussian non-self-decomposability theorem and the exact Shannon lower bound equality criterion from the finite-p companion give some d∈(0,1) with R_{G_p}(d)>R_0(d):=−(1/p)log d. For clarity, the equality criterion follows from the relative-entropy identity
$$D_{\rm KL}(P_{Y,X-Y}\|P_Y\otimes d^{1/p}G_p)=I(X;Y)+(1/p)\log d-1/p+{\mathbb E}|X-Y|^p/(pd),$$
which tends to zero along any equality-approaching minimizing sequence of feasible joints. Pinsker and tightness of the output marginals (bounded p-moment) give in the limit an independent-noise factorization of G_p at scale d^{1/p}. Equality at every d would imply self-decomposability, hence infinite divisibility, impossible by Dytso et al Theorem5. This is not a claim that equality fails at every radius.

Define the baseline R_0(D)=max(0,−(1/p)log D) for D>0, and F^0_\lambda=inf_D(R_0(D)+λD). The convex supporting-line relation gives R_0(d)=sup_\lambda(F^0_\lambda−λd). Since R_{G_p}(d)=sup_\lambda(F_\lambda(G_p)−λd) is strictly larger, some λ>0 has F_\lambda(G_p)>F^0_\lambda. For λ≤1/p, F^0_\lambda=λ (choose D=1; derivative shows the minimum) and F_\lambda(G_p)≤λ by Y=0, impossible. Thus λ>1/p. Let s=1/(pλ)∈(0,1) and source P the law λ^{1/p}G_p. Its moment is λ and F_1(P)=F_\lambda(G_p)>F^0_\lambda=(1/p)(1+\log(pλ))=f_0(λ), by elementary minimization at D=1/(pλ). Hence
$$J_p(s)\ge F_1(P)-sλ>f_0(λ)-sλ=-(1/p)\log s.$$
J_p is continuous at positive s, so the inequality is strict on some nonempty open subinterval of (0,1), while the lower inequality holds everywhere. Changing variable s=t^q, whose inverse is continuous and strictly increasing, shows a positive-length interval of strict excess in the integral. Therefore C_{p,m}>m for every m>0. No identification of the maximizing generalized Gaussian law or explicit size of excess is presumed.

## 8. Scope and audit checklist

Known prior bounds for same-norm polynomial axes in Allard–Bölcskei (2026) directly checked; this manuscript supplies exact first-order limit and a scalar integral formula rather than numerical closed constants. Prior Donoho §8.2 historical question is about the literal diagonal model, not all Sobolev functions with a physical-space L^p norm (Fourier coefficients do not preserve general L^p). No accepted correction to Donoho's normalization is asserted. Allard's distinct norm and second-order results are outside the present theorem; the regularly varying same-norm axes extension is supplied in the subsequent audited addendum. General weighted block decomposition and type covering are standard and credited. The priority check is provisional; conventional source searches on 26 Dec 2026 found the exact 2026 bounds, not an already exact finite-p=q variational integral. No claim of novelty for the underlying scalar Shannon identity or L^p ellipsoid coding framework.

Independent audit should inspect scalar variational dual and concavity (including measurable Gibbs kernels and extended KL), finite-block profile cost/distorion dual directions, uniform conditional-type rounding and sparse enumeration with total dimension Cn, L1 tail cost in lower bound, cost slope at B=1, μ=0 exclusion, truncated integral compactness around μ→0/infty, scaling factors and early-coordinate dyadic counts, exact source constants and strict J argument. This is the same finite-p covering research program expanded to the explicit weighted diagonal problem; no inflated count of earlier known endpoint results.


# Regularly varying semiaxes: exact same-norm constant in Allard–Bölcskei Theorem 13

26 Dec 2026. Addendum to the exact finite-p weighted polynomial ellipsoid theorem at exact parent manuscript 28455 bytes SHA256 723e4de908260faf99c205e7b6f730462032e9d557968ee48855f0a0043e5380; no separate problem count or claim of first-priority. Two independent internal mathematical audits passed; priority provisional. This extension reaches exactly the regularly varying sequence assumption in Allard–Bölcskei Theorem13 for p=q finite.

Let 1≤p<∞, m>0, and let μ_j>0 be a nonincreasing sequence regularly varying with index −m, namely μ_{\lfloor tn\rfloor}/μ_n→t^{−m} for every fixed t>0. Define E={x:sum |x_j/μ_j|^p≤1}, H(ε)=log N(E,εB_{\ell^p}) in nats with unconstrained ambient centers, and n_ε=max{j:μ_j≥ε} for sufficiently small ε. Then
$$\lim_{\varepsilon\downarrow0}\frac{H(\varepsilon)}{n_\varepsilon}=C_{p,m},$$
where the exact scalar integral C_{p,m} defined in the parent theorem is m for p=1,2 and strictly larger than m for every other finite p≥1. In source log-base-2 normalization H_2=H/ln2 and step function φ(t)=μ_{\lfloor t\rfloor+1},
$$\boxed{\lim_{\varepsilon\downarrow0}\frac{\varepsilon}{\phi(H_2(\varepsilon))}
=\big(C_{p,m}/\ln 2\big)^m.}$$
In particular the lower constant in Allard–Bölcskei Eq(27) is attained for p=1,2, but strictly exceeded for every other finite p. No p=q=∞ novelty claim (their Theorem18/Cor19 have that exact separate case); no p≠q result.

**Proof.** Put a_j=μ_j^{-p}, q=mp. Then a_j is positive nondecreasing and regularly varying of index q. It tends to infinity: for sufficiently large j the ratio a_{2j}/a_j is at least 2^{q/2}>1, and monotonicity fills between doublings. Hence n_ε is well defined and diverges as ε↓0. The adjacent ratio a_{n+1}/a_n→1: for any fixed t>1 and all large n, 1≤a_{n+1}/a_n≤a_{\lfloor tn\rfloor}/a_n→t^q; let t↓1. As μ_n≥ε>μ_{n+1} for n=n_ε, it follows ε^p a_n→1. (This also covers plateaus because the largest index was selected.) Rescale z_j=n^{1/p}x_j/ε. The cost becomes sum w_{j,n}|z_j|^p≤n, with w_{j,n}=ε^p a_j, and covering radius n^{1/p} as in the parent proof.

On every fixed 0<δ<T<∞, a_{\lfloor tn\rfloor}/a_n→t^q uniformly for t∈[δ,T]. An elementary proof uses monotonicity in t: at finitely many grid points convergence holds by definition, and the intermediate ratios are bracketed by adjacent grid points, while the continuous target t^q varies uniformly little on a fine grid. Hence w_{j,n}/(j/n)^q→1 uniformly whenever δ<j/n≤T. The finite-block comparisons w^±(t) in §6 of the parent proof continue to apply verbatim. No global comparability with j^q is assumed.

For completeness the needed one-sided Potter bounds follow by dyadic iteration, without a new external technical hypothesis. Choose any 0<ρ<q. By regular variation, for all integer j≥j_0 sufficiently large,
$$2^{q-\rho}\le a_{2j}/a_j\le 2^{q+\rho}.$$
If j_0≤j≤n, put k=ceil(log_2(n/j)), so a_n≤a_{2^k j}≤2^{k(q+ρ)}a_j. Thus
$$a_j/a_n\ge2^{-(q+\rho)}(j/n)^{q+\rho}.$$
If j≥n≥j_0, put k=floor(log_2(j/n)), so a_j≥a_{2^k n}≥2^{k(q−ρ)}a_n. Thus
$$a_j/a_n\ge2^{-(q-\rho)}(j/n)^{q-\rho}.$$
These hold uniformly in the stated integer ranges; the factors ε^p a_n→1 can be absorbed into a fixed positive constant c. The dyadic arguments and uniform convergence are classical regular variation tools; see Bingham–Goldie–Teugels, *Regular Variation*, Cambridge 1987, §§1.2,1.5,1.9, with the elementary monotone version spelled out here.

The tail j/n>T≥1 now has w_{j,n}≥c T^{q−ρ}, so its total p-error under zero reproduction is≤n/(cT^{q−ρ}), arbitrarily small relative to n as T→∞. The early coordinates j_0≤j≤δn split into the same dyadic groups I_k=(δ2^{-k−1},δ2^{-k}] in the variable j/n. The new lower bound gives group p-ball radius≤n^{1/p}c^{−1/p}δ^{-m−ρ/p}2^{(m+ρ/p)(k+1)}. Allocate the early p-error budget τ n/2 over these groups geometrically, as (τn/2)2^{-k-1}. The volume net estimate in the parent proof is unchanged except for replacing the exponent m by m+ρ/p, so its logarithmic cardinality divided by n is O(δ[1+log(1/δ)+log(1/τ)])+o(1).

The finitely many remaining coordinates j<j_0 satisfy w_{j,n}≥c'/a_n for large n because ε^p a_n→1 and min_{j<j_0}a_j>0. Their combined p-ball radius is O((n a_n)^{1/p}). Use distortion budget τ n/2 to cover them, by ordinary fixed-dimensional volume net with log cardinality O(1+log a_n+log(1/τ)). Dyadically iterating the upper doubling bound from a fixed index ≥j_0 and using monotonicity gives a_n≤C n^{q+ρ}; thus for fixed τ this cardinality logarithm is O(log n)=o(n). If j_0=1 the finite exceptional part is empty and no estimate needed. Combining early groups and exceptions stays within τn. The lower bound never needed early or tail coordinates.

We have now reproduced precisely all hypotheses of the middle-block lower and upper comparison in the parent §6, with the stated modified tail constant and early exponent and unchanged continuum weight t^q. The order of limits is the same: fixed slack and fixed δ,T first, n→∞, δ↓0 and T chosen as large as necessary, then slack→0. It follows H(ε)/n_ε→C_{p,m}. In particular H_2(ε)/n_ε→C_{p,m}/ln2>0. By monotone uniform convergence on compact t intervals, with (floor(H_2)+1)/n_ε→C_{p,m}/ln2,
$$\frac{\phi(H_2(\varepsilon))}{\mu_{n_\varepsilon}}\longrightarrow(C_{p,m}/\ln2)^{-m}.$$
Since ε/μ_{n_ε}→1, this establishes the boxed exact ratio, in the same convention as Allard–Bölcskei Theorem13/Eq(27).

**Priority scope.** Current primary arXiv2504.18321v2 (5 March 2026; latest version verified from arXiv landing), JFA2026 DOI10.1016/j.jfa.2026.111400, Eq(27) for p=q gives only lower (m/ln2)^m and upper (m/ln2+1)^m in the above ratio, with exact Hilbert lower case and hyperrectangle separate prior. The present extension is entirely powered by the audited-if-validated parent scalar variational formula and standard regular variation, not a new unrelated result. It closes the same-norm finite p first-order regularly varying asymptotics with priority provisional. No novel second-order, distinct-norm or all Sobolev L^p results claimed.

