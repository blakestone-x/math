# Polson–Sokolov Open Problem 30.4: negative HCM and van Dantzig answers for the Apéry GGC

Status: independently internally audited mathematical result, not externally reviewed. Both questions have negative answers in the precise senses below. The HCM obstruction holds for every nontrivial discrete probability Thorin measure with an isolated atom above its smallest rate and finite logarithmic moment. The van Dantzig obstruction also holds for the customary Gaussian-mixture/Wald interpretation of the question, not merely the characteristic function of a positive variable.

## 1. Source and conventions

Polson and Sokolov, *On Langlands Conjectures: Probabilistic Methods*, version 1.4.0, Chapter 30, Open Problem 30.4, p. 560, author-maintained list https://vsokolov.org/books/langlands/results.html and actual tagged source https://github.com/VadimSokolov/langlands/blob/v1.4.0/book/chapters/ch_zeta.tex (label op:zvhcm). The question asks whether the Apéry generalized gamma convolution Y has a hyperbolically completely monotone density, and whether it admits a van Dantzig partner. The question is currently listed as open. The authors define a normalized positive measure μ = Σ w_k δ_{λ_k}, the spectral probability measure at e_0 of the positive Apéry Jacobi operator, and Y = Σ G_k/λ_k with independent unit-rate gamma variables G_k of shapes w_k. Thus

L_Y(s)=exp[-Σ w_k log(1+s/λ_k)],  Σ w_k=1.

Chapter 17, Theorem 17.5 in the author's results list, explicitly treats van Dantzig pairs of characteristic functions φ(t), 1/φ(it), and the associated Wald transform relation M_X(s)L_H(s²)=1 (with the relevant normalization). We check both the literal characteristic function of Y and the natural interpretation where Y is the nonnegative Wald member. No claim about unrelated changes of variables.

An HCM function g on (0,∞) is one for which, for each u>0, g(uv)g(u/v) is completely monotone as a function of v+1/v. We use Bondesson's classical characterization that a continuous HCM function with g(0+)=1 is the Laplace transform of a GGC; see Bondesson (1992), *Generalized Gamma Convolutions and Related Classes of Distributions and Densities*, DOI https://doi.org/10.1007/978-1-4612-2948-3, and his own review *On univariate and bivariate generalized gamma convolutions*, Theorem 5, https://doi.org/10.1016/j.jspi.2009.05.015. The statement is also explicitly reproduced in the Bernoulli article https://projecteuclid.org/journals/bernoulli/volume-18/issue-4/Distributions-of-exponential-integrals-of-independent-increment-processes-related-to/10.3150/11-BEJ382.pdf#page=4. Beware: the Laplace transform of Y is HCM automatically because Y is GGC. The question is about its density.

## 2. Spectral hypotheses, independent of prior companion asymptotics

For n≥0, a_n=n³, b_n=34n³+51n²+27n+5, and (Ju)_n=a_nu_{n−1}+b_nu_n+a_{n+1}u_{n+1}. Let D be diagonal b_n and B=J−D. On the domain of D, ||Bu||² ≤2 Σ[a_{n+1}²+a_n²]|u_n|²; each a_{n+1}/b_n and a_n/b_n is ≤1/5. Hence ||Bu||≤(2/5)||Du||. Kato–Rellich gives selfadjointness there. The quadratic lower bound J≥diag(b_n−a_n−a_{n+1})≥4I follows by 2|uv|≤|u|²+|v|², and compact resolvent follows from diagonal resolvent compactness and bounded resolvent perturbation factor (use imaginary spectral parameter, ||B(D−i)^{-1}||≤2/5). Therefore λ_k increase discretely to ∞. Each eigenspace has dimension one: u_0 fixes all entries by recurrence, and u_0=0 forces u=0. Thus w_k=|u_0^{(k)}|²>0, with Σw_k=1. Since e_0 is in the operator domain, Σw_kλ_k=b_0=5. In particular Σw_k|log λ_k|<∞. Infinitely many eigenvalues exist since compact resolvent on an infinite-dimensional Hilbert space with no finite-dimensional complement. The separate Open 30.1 leading spectral asymptotics are not needed.

## 3. A Dirichlet-mean representation of the density

More generally let 0<λ_0<λ_1<... be locally finite rates, finitely or infinitely many, with at least two, positive weights summing to one, and Σw_k log^+ λ_k<∞. In this proof we initially assume Σw_kλ_k<∞, as holds for Apéry; the finite logarithmic moment extension is noted below.

Using independent G_k as above let T=ΣG_k and P_k=G_k/T. Monotone convergence and E T=1 show T finite almost surely. Its transform is (1+s)^−1, so T is Exp(1), positive a.s. For every finite partition of the indices, the gamma totals are independent gammas of the corresponding shapes. The elementary change of variables into total and proportions gives Dirichlet proportions independent of T. Applying this to finite sets plus their complement and using a monotone-class argument shows the full sequence P is independent of T. Also EP_k=w_k.

Put Z=Σλ_kP_k. Our first-moment assumption gives E Z=Σw_kλ_k<∞. For t>0 the transform of TZ=Σλ_kG_k is the product of (1+tλ_k)^−w_k. On the other hand the independence and Exp(1) law give E e^(−tTZ)=E(1+tZ)^−1. Thus for real s>0,

S(s):=E[1/(s+Z)]=∏(s+λ_k)^−w_k.

This is the mass-one Dirichlet mean / Markov–Krein identity, classical; see James, Roynette, Yor, *Generalized Gamma Convolutions, Dirichlet means, Thorin measures, with explicit examples*, Probability Surveys 5 (2008), DOI https://doi.org/10.1214/07-PS118. We derived it here rather than assume new identity priority.

C:=exp(Σw_k log λ_k) lies strictly between zero and infinity. Hence L_Y(s)=C S(s). By Tonelli, the function

f(t)=C E e^(−tZ), t≥0,

is integrable with integral C E[1/Z]=1, by S(0+) and monotone convergence. Its Laplace transform is C S(s), so uniqueness shows that it is the continuous density of Y. In particular f(0+)=C.

The law of Z has left endpoint λ_0. It is bounded below by λ_0, and P_0 has Beta(w_0,1−w_0) law, independent of the normalized remaining proportions (gamma factorization). On an event of positive probability the remaining weighted mean is bounded, independently of P_0, and P_0 can be arbitrarily close to one. This proves the left endpoint. The same decomposition, with remaining mean ≥λ_1 and P_0 a continuous nonconstant beta, shows Z is nondegenerate. In the finite-log-only version, Σλ_kG_k is finite a.s. because its Laplace transform tends to one at zero by dominated convergence of Σw_k log(1+tλ_k), dominated for 0<t≤1 by Σw_k log(1+λ_k)<∞. Then T>0 implies Z finite and the remaining argument unchanged.

## 4. A regularity lemma for GGC laws

Every nondegenerate GGC has a density locally bounded on the open halfline above its left support endpoint. Here is a short proof avoiding any extra assumptions on the Thorin measure.

Write its transform as exp(−as−∫log(1+s/u) τ(du)), a≥0. The left support endpoint is a: indeed −log L(s)/s→a by dominated convergence since log(1+s/u)/s decreases to zero and is dominated for s≥1 by log(1+1/u), integrable; for every nonnegative variable the limit −log L(s)/s is its essential infimum, by elementary upper and lower bounds on the transform. Thus subtract the drift.

If total Thorin mass β is finite and positive, approximate τ by finite discrete measures with total mass β and transforms converging at each s>0. For example truncate to [1/m,m], put outside mass at rate 1, then approximate the compact part by sufficiently fine partitions (for s in [0,m], uniform continuity on the compact rectangle), increasing m. The omitted integrals tend to zero by the defining Thorin integrability. For each finite gamma convolution with total shape β, gamma normalization yields X=T_β R, where T_β~Gamma(β,1) independent of the finite Dirichlet mean R of the reciprocal rates. Conditional density at x>0 equals x^{β−1} R^{-β} e^{-x/R}/Γ(β) and is at most β^β e^{-β}/(Γ(β)x), since q^β e^{-q} is maximized at q=β. Therefore on every interval separated from zero these approximants have uniformly bounded densities. Transform continuity implies weak convergence to the driftless GGC; for continuous compactly supported test functions on that interval the domination survives, implying absolute continuity there with the same bound. The endpoint at zero has no atom because L(s)→0 as s→∞ when β>0, by monotone convergence in the Thorin integral.

If τ has infinite total mass, choose a compact subset of (0,∞) with finite mass β_*>2, which is possible by local finiteness. For the distribution belonging to this compact submeasure, the modulus of its characteristic function is exp[−(1/2)∫ log(1+t²/u²) τ_*(du)] ≤ C(1+|t|)^−β_* (bound u by its finite upper endpoint). The full characteristic function has modulus no larger since the remaining independent GGC factor has modulus ≤1. Fourier inversion gives a bounded continuous density. If τ=0 the law is a point mass, excluded. This proves the lemma.

## 5. Non-HCM density obstruction

Suppose f is HCM. Then g(t)=f(t)/f(0+) is continuous HCM and g(0+)=1, so by Bondesson's characterization it is the transform of a GGC. From Section 3 it is exactly the transform of Z. Laplace uniqueness would imply Z is a GGC. We contradict the local bounded density lemma at the second rate λ_1.

Both sides of S(z)=∏(z+λ_k)^−w_k are analytic on the upper half-plane, using principal logarithms. For the left side use local domination by 1/Im z; for the right side use normal convergence of Σw_k Log(z+λ_k) on compact subsets, following from the logarithmic moment plus the local finiteness and strictly positive lowest rate. They agree initially on the right half-plane by analytic continuation of the real identity, hence everywhere in the upper half-plane.

For z=−λ_1+iε with ε↓0, the log term with k=1 gives

|S(−λ_1+iε)| = ε^−w_1 exp[−Σ_{k≠1} w_k log|λ_k−λ_1+iε|] ∼ c_1 ε^−w_1,   0<c_1<∞.

Indeed the rates are isolated and all other finitely many nearby terms converge, while the far-tail log is dominated by a constant plus log λ_k. If Z were a GGC, it is nondegenerate and its left support endpoint λ_0<λ_1. Its density would be bounded by some M in (λ_1−δ,λ_1+δ) for δ>0 small. But then

|S(−λ_1+iε)| ≤ M ∫_{−δ}^{δ}(u²+ε²)^−1/2 du + 1/δ = O(1+log(1/ε)).

Since w_1>0, contradiction. Thus the Apéry density is not HCM. In fact the result applies to every discrete probability Thorin measure as in Section 3 with at least two rates. The one-rate exception has Y exponential, density HCM, and corresponds to a point mass Dirichlet mean. The conclusion is independent of the numerical spectral weights and their tail asymptotics.

## 6. Negative van Dantzig and Wald answers

For the literal characteristic function φ_Y(t)=L_Y(−it), its analytic continuation near zero satisfies φ_Y(it)=L_Y(t)<1 for t>0, so 1/φ_Y(it)>1 and cannot be a characteristic function. This already rules out a raw-Y van Dantzig pair. Because a positive GGC is normally used on the other side of a Wald identity, however, consider the stronger nontrivial interpretation.

Write m_j=Σ w_k λ_k^−j. Since λ_k≥λ_0>0, the logarithmic transform expansion converges absolutely near zero. Strict Jensen gives m_2>m_1² since μ is a probability measure with at least two rates. Thus

1/L_Y(s²)=exp(m_1 s²−(m_2/2)s⁴+O(s⁶))
=1+m_1s²+[(m_1²−m_2)/2]s⁴+O(s⁶).

If there were a real random variable X with M_X(s)L_Y(s²)=1 for s in a neighborhood of zero, its moment generating function would be analytic there and its fourth coefficient E X⁴/24 nonnegative. The displayed coefficient is strictly negative. Hence no Wald partner exists under the book's transform convention (or any positive constant scaling of the argument s²).

This also excludes the source's one-sided Wald convention: if the real variable has a finite moment generating function on a positive open interval, its fourth derivative there is nonnegative by exponential tilting (domination by nearby exponential moments). The proposed analytic reciprocal instead has strictly negative fourth derivative for sufficiently small positive s. Hence no assumption of a two-sided moment generating function is needed.

Equivalently, the natural symmetric Gaussian variance mixture with characteristic function ψ(t)=L_Y(t²), corresponding to variance 2Y, has no van Dantzig partner: 1/ψ(it)=1/L_Y(−t²)=1−m_1t²+[(m_1²−m_2)/2]t⁴+O(t⁶). Every characteristic function χ satisfies Re[χ(2t)−4χ(t)+3]=2 E[(cos(tX)−1)²]≥0. For the proposed partner this expression equals 12[(m_1²−m_2)/2]t⁴+O(t⁶)<0 for small positive t, contradiction without any a priori moment assumption. This applies to all discrete or continuous nondegenerate probability Thorin measures bounded away from zero, and does not require the HCM argument.

## 7. Attribution and limits

Classical GGC/HCM transform equivalence and Dirichlet-mean identity are indispensable prior, fully credited above. The proposed contribution is their application via an isolated interior spectral atom to the actual Apéry density and the strict moment obstruction for the source's Wald interpretation. Preliminary exact-title, author site, HCM/Dirichlet mean and van Dantzig searches and repository search "Apéry GGC" found no exact answer; current registries indexed searches likewise returned no matching answer. This is not a guarantee of priority or external verification. No claim of a new general GGC identity. We use only the operator positivity/selfadjointness/compact spectral support, not the independent Open 30.1 candidate or numerical estimates. In that separate problem the finite-section varying coefficient zero distribution prior by Kuijlaars–Van Assche, JAT99 (1999), DOI https://doi.org/10.1006/jath.1999.3316, is mandatory credit for the Weyl law route.
