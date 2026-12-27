# Karp–Sitnik Eq.(38): literal exponent obstruction and sharp repaired Stieltjes bound

Internally audited prior-derived editorial, December 27, 2026. No claim of first refutation of either original sum-condition conjecture. Two independent mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)).

## Source and known prior

D. Karp and S. M. Sitnik, Inequalities and monotonicity of ratios for generalized hypergeometric function, J. Approx. Theory 161 (2009), 337–352, DOI 10.1016/j.jat.2008.10.002, arXiv:math/0703084v2 https://arxiv.org/pdf/math/0703084v2 printed p.14 Eq.(38). Screenshot of p.14 directly confirms the displayed literal upper bound is (1+x K)^(-σ), where K=Π_i Γ(a_i)Γ(b_i−σ)/[Γ(b_i)Γ(a_i−σ)]. There is no inner exponent 1/σ on K. The text motivates this equation by asymptotic Eq.(16), which instead calls for (1+x K^(1/σ))^(-σ). We distinguish these precisely. This is an editorial analysis of the verified author version; not a claim that the authors were unaware, nor an assertion about a differently corrected edition.

Both full sum-condition Conjectures 1 and 2 were already refuted by TrueTuring, including Lean-certified finite witnesses at σ=1:
https://www.trureturing.org/research/karp-sitnik-2009-luke-lower-bound/
https://www.trureturing.org/research/karp-sitnik-2009-luke-upper-bound/.
The second dossier explicitly distinguishes the literal expression and asymptotically precise inner exponent, so that observation itself is prior. Their witnesses violate componentwise order. Further, Karp–Prilepkina 2012 arXiv:1112.5769, DOI 10.1016/j.jmaa.2012.03.044, Theorem 5 Eq.(26), already proves the Jensen lower bound for all σ>0, x>−1 under weak supermajorization, including componentwise order and 0<σ<1,−1<x<0. Their broader positive Stieltjes representation is prior; Karp 2014 arXiv:1409.3071 and Karp–Prilepkina 2016 arXiv:1609.02340v2 Thm15 also develop Jensen/positive transform bounds. The classical concavity of negative-power means is not new. Current repo exact source ID 0703084 gave zero. Conventional focused searches found the exact previous refutations and lower theorem, not the explicit upper repaired phase below. Thus this note is a prior-derived clarification and sharpening to the positive Stieltjes class, no new named conjecture count.

## Universal sharp reciprocal-power interpolation

Let T be any nonconstant random variable in [0,1], and σ>0. For x>−1 set F(x)=E[(1+xT)^(-σ)], H(x)=F(x)^(-1/σ), m=ET. Put c_+=(E T^(-σ))^(-1/σ), taking value zero if the moment is infinite or if there is positive mass at zero. Put c_-=1−(E[(1−T)^(-σ)])^(-1/σ), interpreting an infinite expectation as giving c_-=1.

Then a(x)=(H(x)−1)/x (for x≠0, extended at zero by m) is continuous, strictly decreasing on the whole interval (−1,∞), with exact limiting endpoint values a(−1+)=c_-, a(0)=m, a(∞)=c_+. In particular c_- > m > c_+ for nonconstant T. For x>0:
  (1+mx)^(-σ) < F(x) < (1+c_+ x)^(-σ).
For −1<x<0:
  (1+mx)^(-σ) < F(x) < (1+c_- x)^(-σ).
At x=0 all are equal. Each constant is best possible in this one-pole family on its specified real half-interval (strict inequality away from endpoints). If T constant, replace all strict signs by equality and all constants by that constant, except the formula for c_- at T=1 gives one as intended. The formulas also handle zero atom/infinite negative moment (upper bound on x>0 then is one).

Proof: bounded T and x bounded away from −1 justify all derivatives. Write μ_x for probability tilted by (1+xT)^(-σ)/F(x), and V_x=T/(1+xT). Then F'/F=−σ E_x V_x and F''/F=σ(σ+1)E_x V_x². Hence
 H' = H E_x V_x,
 H'' = −(σ+1) H Var_x(V_x) < 0
for nonconstant T, since V_x strictly increasing in T and the tilt equivalent. This is direct classical power-mean concavity. H(0)=1, H'(0)=m. Strict secant-slope monotonicity around zero follows on both sides by integrating the strictly decreasing H' over the segment between x and zero, with the negative x orientation: all left secant slopes exceed m, all right less. Thus a(x) strictly decreasing on the whole interval. At positive infinity H(x)/x=(E[(T+1/x)^(-σ)])^(-1/σ)→c_+ by monotone convergence. At x down to −1, F(x) increases to E(1−T)^(-σ), giving c_-. Positivity of all comparison denominators follows from 0≤c±,m≤1. For x>0, H lies between 1+c_+x and 1+mx; for x<0, between 1+c_-x and 1+mx. Apply the decreasing function H↦H^(-σ). Endpoint continuity of secants proves optimality of the constants. No general complete monotonicity of H or a asserted.

## Hypergeometric application: full componentwise class and broader known positivity domain

For all positive vectors a,b of equal length q, define v(t)=Σ_{i=1}^q(t^{a_i}−t^{b_i}). Suppose v(t)≥0 for 0<t<1. This includes b_i≥a_i after pairing or permuting, and the established weak supermajorization sufficient condition of Karp–Prilepkina 2012. Suppose parameters are not identical multisets (equivalently v not identically zero). For all σ>0 the hypergeometric function
F(x)={}_{q+1}F_q(σ,a;b;−x)
has the above positive representation. For the componentwise case this is elementary: take T product of independent Beta(a_i,b_i−a_i) variables, with factor 1 for equality, and compare moments E T^n=Π_i(a_i)_n/(b_i)_n. Power series near x=0 and analytic continuation on slit domain establish the identity all x>−1.

For the broader v≥0 class, positivity is the cited classical result and can also be reconstructed directly. Set
ν(du)=v(e^(−u))/[u(1−e^(−u))] du, u>0.
It is nonnegative, ∫ min(1,u) ν<∞ since v(e^(−u))=O(u) near zero and decays exponentially at infinity. Form X as the sum of points of a Poisson random measure of intensity ν; large jumps finite number a.s., small jumps sum has finite expectation, so X finite nonnegative a.s. Truncated Poisson Laplace transforms and monotone convergence give E e^(−sX)=exp(−∫(1−e^(−su))ν(du)) for s≥0. The digamma difference integral or its elementary derivation from the Euler gamma product yields
log[Π Γ(b_i)Γ(a_i+s)/(Γ(a_i)Γ(b_i+s))]=−∫(1−e^(−su))ν(du).
Indeed differentiate in s to get the digamma difference, then integrate from zero; dominated convergence on compact s≥0 follows from the integrability just checked. T=e^(−X) in (0,1] has those moments and the hypergeometric representation. T is not constant if ν nonzero: for example Var X=∫ u² ν>0 by independent compensated truncated Poisson sums, finite by exponential tail and small-u bound. The identity on the full real interval uses analytic continuation of the integral (principal branch, holomorphic on the slit x∈C\(−∞,−1]), since T∈[0,1] and denominators uniformly away from zero on compacts.

For 0<σ<min_i(a_i,b_i), the exponential Poisson moment formula gives E e^(σX)=Π Γ(b_i)Γ(a_i−σ)/(Γ(a_i)Γ(b_i−σ))=1/K. This follows using the same gamma integral on s=−σ; finite large-jump exponential moment ensured by σ<all parameters; monotone convergence of truncated e^(σX). Under v≥0 minimum b cannot be less than minimum a (otherwise negative leading t-power near zero), so σ<min a suffices. At equality σ=min a the moment can diverge; one must not evaluate uncancelled infinite Gamma ratios, and c_+=0 whenever the true moment diverges. Canceled parameters may first be removed, or the probabilistic definition used. Since T nonconstant in (0,1], 0<K<1 wherever this moment finite. Also m=Π a_i/b_i.

It follows that the asymptotically precise reading of Eq.(38),
 {}_{q+1}F_q(σ,a;b;−x) < (1+x K^(1/σ))^(-σ)
is valid for EVERY x>0, every positive Stieltjes case above and every finite negative moment. In particular it holds for all original componentwise b_i>a_i>0 and σ<min a_i, with the probabilistic trivial bound at moment-divergent endpoint. It is the best upper constant in this family, not merely a convenient bound. Asymptotic matching follows directly as x→∞ from x^σ F(x)↑E T^(-σ)=1/K. This is a repaired restricted/domain theorem, not a correction of the already disproved unrestricted sum-condition assertion. For x<0 the endpoint upper constant from c_- is also optimal. If D=Σ(b_i−a_i) then E(1−T)^(-σ) equals the positive-coefficient hypergeometric series at argument 1 (possibly infinity). By Stirling for positive coefficients, kth term is asymptotic to [(ΠΓ(b_i)/Γ(a_i))/Γ(σ)] k^(σ−1−D); thus the value is finite iff D>σ. This remains valid with canceled factors; no special closed form at q>1 claimed.

## Exact literal Eq.(38) classification in the positive-moment class

For finite K∈(0,1), the literal printed inequality at x>0 is equivalent to a(x)>K, by taking inverse σth roots. The strict monotonicity proved above completely characterizes it:
* σ≥1: K≤c_+ (equality at σ=1), so the literal inequality is true for every x>0, although its prefactor is asymptotically sharp only at σ=1.
* 0<σ<1: K>c_+. If K≥m, the literal inequality fails strictly for every x>0. If c_+<K<m there is one unique x*>0 with a(x*)=K; the literal inequality holds precisely for 0<x<x*, is equality at x*, and reverses for x>x*. Thus even componentwise parameter restrictions cannot rescue the literal expression at all x when σ<1.

Concrete exact witness: q=1, a=1,b=2,σ=1/2, x=8. The integral gives F(x)=∫_0^1(1+xt)^(-1/2)dt=2/(√(1+x)+1), so F(8)=1/2. The ratio K=Γ(1)Γ(3/2)/(Γ(2)Γ(1/2))=1/2, hence literal upper expression 1/√5<1/2. In fact K=m, so strict failure occurs at every positive x. The repaired expression at x=8 is 1/√3>1/2, consistent with exact asymptotic matching. This distinct elementary literal counterexample does not supplant the earlier TrueTuring sum-condition refutations.

## Verification and scope

Review literal source Eq.(38), gamma normalization and asymptotic Eq.(16), positivity assumptions and nonconstant condition, strict concavity/endpoint sign orientation, the exact literal crossing classification. No claim unrestricted sum-condition conjecture solved anew, no claim source authors not aware of typo, no new elementary power-mean inequality claimed. The potentially useful contribution is explicit best constants and full literal-versus-repaired classification for all positive Stieltjes laws, as a concise prior-derived editorial.