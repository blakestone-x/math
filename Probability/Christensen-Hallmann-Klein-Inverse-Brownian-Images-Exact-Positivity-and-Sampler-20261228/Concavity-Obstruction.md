# Strict analytic concavity is not sufficient for the positive inverse method of images: quantitative local obstruction and robust finite-horizon gap

Two independent mathematical audits passed; direct specialty prior searches found no matching theorem. Historical priority is provisional. Sören Christensen, Oskar Hallmann, Maike Klein, *On first passage time problems of Brownian motion -- The inverse method of images revisited*, arXiv2404.16615v1 https://arxiv.org/html/2404.16615v1 (latest unversioned abstract v1), Eq(2.1), Lemma2.1, Definition2.5, standing assumption (A) and §4 ask for existence/characterization of positive σ-finite image measure for given boundary b. §5.3 lines1110–1129 gives numerical evidence supporting representability of examples sqrt(1+t), log(2+t), and calls evidence indicative for concave boundaries; it does NOT explicitly state a proved universal or named conjecture. We prove analytic strictly concave positive increasing boundaries need not be representable on prescribed finite horizons, and a quantitative local obstruction and nonzero residual gap in positive-image approximation. We do not claim those two numerical examples fail, no characterization purely in terms of b sufficient for all curves, no signed-measure obstruction.

Substantial priors: H.R. Lerche, *Boundary Crossing of Brownian Motion*, Springer LNS40 (1986), PDF https://p3test23.uni-freiburg.de/emeriti/lerche/inhalte/1986-artikel-boundary-crossing-of-brownian-motion p15 Lemma1.1–1.2 already gives concavity, reciprocal-time transformation and initial support; text writes strict second derivative (with point-mass linear exception implicit). We credit basic concavity mechanism and do not claim strictness alone as new. Zipkin, *On the method of images and the asymptotic behavior of first-passage times*, Ann Oper Res241 (2016)201–224 DOI10.1007/s10479-012-1295-y, examines slope/intercept and tilted second moment, summarized in Hallmann 2023 thesis pp14–15, https://macau.uni-kiel.de/receive/macau_mods_00003885 . Full Zipkin text not retrieved. Zipkin 2013 positive LP approximation prior DOI10.1007/s10479-012-1249-4. Conventional exact source/title and third-derivative obstruction/completely monotone/representability searches retrieved prior concavity and LP results but not local quantitative inequality below; live repo exact arXiv ID zero results. Indexed specialty queries no exact hit; direct specialty gates independently required. No first image method or general convex-duality claim.

## 1. Statement

Let b:[0,T]→R be continuous with b(0)=b0>0, T finite or infinity, C³ on (0,T). Assume some positive σ-finite Borel measure μ on (0,∞) satisfies
 ∫ exp(−θ²/(2t)+θ b(t)/t) μ(dθ)=1 for all 0<t≤T      (1)
(without upper endpoint requirement when T=∞). Then at every interior t
 b'''(t) ≤ −3 b''(t)/t − [(b(t)−t b'(t))²/(2t²)] b''(t)
                  +(3/b0) t [b''(t)]².              (2)
Also either μ is supported on a single point (b affine on horizon) or b''(t)<0 at every interior t. Basic strict concavity is prior, third-derivative inequality is the additional obstruction.

Consider b_*(t)=2−e^(−10t), t≥0. This is everywhere real analytic, bounded, positive, strictly increasing, b''<0 everywhere and has finite slope at0, exactly within source assumption (A). It violates (2) at t=1. Consequently it cannot be represented by any positive σ-finite measure on [0,T] whenever T>1, particularly T=2. For each prescribed finite T>0 the Brownian-rescaled curve
 b_T(t)=√(T/2) b_*(2t/T) 
has same qualitative properties and is not representable on [0,T]. We do not infer b_* cannot be represented on a much shorter horizon T≤1.

Robustness: if b continuous, b0>0, locally Lipschitz at T>0 from left, nonrepresentable on [0,T], then
 inf_{μ≥0, supp μ ⊂ [2b0,∞)} sup_{0<t≤T} |∫ exp(−θ²/(2t)+θ b(t)/t) μ(dθ)−1| >0.   (3)
Admissible μ can be arbitrary positive σfinite with finite integrals (otherwise error infinity). Indeed failure witnessed at some finite set of time points with strictly positive tolerance, through compactness; no explicit finite list asserted. Also representable boundary class (with b(0)>0 and horizon T) is closed under uniform limits whose limiting b is left-Lipschitz at T, and same proof gives closure under pointwise convergence when endpoint and initial values converge. Thus explicit b_* has positive separation from all positive-image boundaries on [0,2] in sup norm. No lower bound claimed for signed image approximations or direct approximation of actual FPT law by other methods.

## 2. Support and reciprocal-time identities

Let s=1/t, x(s)=s b(1/s), s>1/T. Standard support fact θ_* =inf support μ =2b0 by source Lemma2.1 and Remark2.2 (Lerche Lemma1.2). Only lower bound θ≥2b0 needed; directly if μ positive mass on a compact subinterval of (0,2b0), then for t small, θ[b(t)−θ/2]/t uniformly positive divergent there, contradicting (1). Exhaust (0,2b0) by compact intervals. Thus θ_min=2b0>0. No finiteness of unweighted μ needed.

Define probability ν_s(dθ)=exp(−s θ²/2+x(s)θ) μ(dθ) from (1). Polynomial moments finite locally uniformly in s for interior s>1/T: choose smaller s1>1/T, use finite integral at s1, and compare exponent ratios on neighborhood s−s1≥c>0, x(s)−x(s1) bounded; any θ polynomial times exp(−cθ²/2+Cθ) bounded. Thus all differentiations up to third order rigorous by dominated convergence even for σ-finite μ.

Write m=E_s θ>0, Z=x'(s)θ−θ²/2. Differentiate (1):
 E_s Z=0, hence x'=E_s θ²/(2m).
Further
 E_s (Z²+x''θ)=0, hence x''=−E_s Z²/m ≤0.          (4)
If equality, since positive tilted measure equivalent to μ, Z=0 μ-a.s.; θ>0 forces θ=2x' constant μ-a.s. Then (1) implies exactly b affine by single-atom logarithm. Otherwise strict x''<0; relation x''=t³ b'' gives strict concavity on interior. This recovers prior strictness with explicit exception.

For derivative of (4), note d/ds E_s f=E_s(∂_s f+f Z) (normalization identically1). Since ∂_s Z=x''θ,
 x'''=−E_s Z³/m−3 x'' E_s(θ Z)/m.                 (5)
Define θ-size-biased probability Q_s(dθ)=θ ν_s(dθ)/m. Then E_Q θ=2 x' by first derivative identity, and
 E_s(θ Z)/m=E_Q Z=−Var_Q θ/2,
 −x''=E_Q[θ(θ/2−x')²] ≥(θ_min/4) Var_Q θ.         (6)
Also Z=x'θ−θ²/2≤(x')²/2 by completing square for all real θ, hence E Z³≤ (x')² E Z²/2 (multiply pointwise by Z²≥0, including negative Z). Substitute in (5),(6); because x''≤0, variance upper bound reverses when multiplied by x'':
 x''' ≥ [(x')²/2] x'' +(3/2)x'' Var_Q θ
      ≥ [(x')²/2] x'' − 6(x'')²/θ_min.             (7)
Now t=1/s, x'=b−t b', x''=t³ b'', x'''=−3t⁴ b''−t⁵ b''' by chain rule. Divide (7) by−t⁵<0; substitute θ_min=2b0 to obtain exact (2). All signs verified.

## 3. Strictly analytic, strictly concave counterexample

For b_*=2−e^(−10t), b0=1, at t=1 let k=100e^−10>0. Then b''=−k, b'''=10k, b−t b'=2−11e^−10<2 and positive. Inequality (2) divided by positive k would require
 10≤3+(2−11e^−10)²/2+3k ≤5+300e^−10 <10,
since e^10>60 already from first three terms of exponential series (1+10+50=61). Contradiction. At t=1 must be interior, so any T>1 fails. Exact analytic witness no numerical calculation.

Brownian invariance: if b̃(t)=√a b(t/a), set θ=√a ϑ to obtain
 −θ²/(2t)+θ b̃(t)/t=−ϑ²/[2(t/a)]+ϑ b(t/a)/(t/a).
Hence representability up to T for b̃ iff representability up to T/a for b by pushforward image measure. Choose a=T/2. Strict analytic concavity, monotonicity, positivity preserved.

A simpler obstruction (prior-derived strictness) is strictly concave analytic b with isolated b''=0 interior; e.g. b(t)=2−(t−1)^4+b0 offset chosen positive initially, but that may not remain positive/increasing. The exponential witness above avoids ALL weak-curvature exceptions and remains positive, increasing, bounded globally, so it is stronger than strictness observation.

## 4. Compactness, approximation gap and finite infeasibility certificate

Fix horizon T<∞ and b continuous, b0>0, left-Lipschitz at T (in particular source analytic). Set θ_min=2b0, compact space K=[θ_min,∞] one-point compactification of interval. For t∈(0,T) define
 k_t(θ)=exp[−(1/(2t)−1/(2T))θ² +(b(t)/t−b(T)/T)θ], k_t(∞)=0.
These are continuous bounded on K because leading quadratic coefficient strictly negative. Let μ_n positive measures supported on [θ_min,∞) with residual sup tending0; define finite weighted measure P_n(dθ)=exp[−θ²/(2T)+θ b(T)/T] μ_n(dθ). Its total tends1, positive. Extend to K by zero at∞, take weak subsequence to probability P on K via compactness. For every fixed t<T, ∫k_t dP_n →1 and k_t continuous, so ∫k_t dP=1. No diagonal issue because weak convergence defines integrals against every fixed continuous k_t simultaneously. Potential escaped mass at∞: as t↑T, left-Lipschitz b implies |b(t)/t−b(T)/T|≤C(T−t), while quadratic coefficient ≥c(T−t). Therefore for finite θ, k_t≤exp(C' (T−t)) by completing square, and k_t→1; at∞ k_t=0. Dominated convergence gives ∫ k_t dP→P([θ_min,∞))=1, hence no atom at∞. Undo weighting to μ(dθ)=exp[θ²/(2T)−θ b(T)/T]P(dθ), positive σfinite (locally finite) on actual finite interval. Then original integrals at t<T equal1, and at T total1. This is a representation, contradicting nonrepresentability. Thus gap (3)>0.

In fact finite set failure with tolerance: choose countable dense times t_j∈(0,T) plus endpoint T. Suppose for every n and every accuracy there existed positive image measure matching t_1,…,t_n and T to accuracy 1/n. Same weighted compactification sequence gives ∫k_{t_j}dP=1 all j. Continuity in t on compact interior intervals (uniform sup bound and Gaussian domination) extends to all t<T, then no escape by endpoint argument. Contradiction. Therefore some finite set and positive error tolerance is already infeasible. Can equivalently separate point (1,…,1) from compact convex hull of kernel vectors k_t(K) after normalizing endpoint; Hahn–Banach finite-dimensional elementary dual supplies a certificate, but no explicit coefficients computed here. This is a robust obstruction in the source LP discretizations as time grid becomes sufficiently fine; no assertion about an algorithm's exact finite iteration behavior.

Closure for variable b_n: suppose each b_n representable up to T, b_n→b pointwise on [0,T] (uniform suffices), b0>0, b left-Lipschitz at T. By initial support condition each μ_n supported on [2b_n(0),∞), so for all large n common positive lower bound θ≥b0. Compactify [b0,∞]. Define P_n using actual b_n(T); total1. For each t<T kernel k_{t,n} with b_n(t), b_n(T) converges uniformly in θ on compactification to k_t by fixed strictly negative quadratic term and uniformly bounded linear coefficient (tails uniformly exponentially small), ordinary uniform on bounded θ. Hence same argument gives P limit solving all t and no escape. Support on [2b0,∞) from weak convergence of lower endpoints (not needed for contradiction, but follows). Thus closure and positive sup-distance separation for explicit b_*; if inf distances zero, sequence uniform→b_* would yield representation, contradiction.

## 5. Further global asymptotic obstruction (optional corollary)

Assume globally represented nonaffine b has finite affine asymptote b(t)=ℓ t+B+o(1), B finite. Concavity implies f(t)=b(t)−ℓ t increases to B and t f'(t)→0, e.g. monotone f'≥0 and t f'(t)≤2[f(t)−f(t/2)]. Thus x'=b−t b' bounded, and with k(t)=−b''(t)>0, ∫_{t0}∞ t k(t)dt<∞ because derivative of b−t b' is t k. Rewrite (2) as
 −k'/k ≤3/t+(b−t b')²/(2t²)+(3/b0)t k.
Integrate from fixed t0 to t; last two terms have finite total integral by bounded intercept and preceding k identity. Hence k(t)≥c t^−3 for all large t. Integrating twice using b'(t)→ℓ and f(t)→B yields
 ℓ t+B−b(t)=∫_t∞ (u−t)k(u)du ≥ c/(2t).
No non-linear asymptotically affine represented curve can approach its asymptote with gap o(1/t), in particular exponential approach. This corollary follows directly from local inequality without any moment assumption on original μ. Zipkin prior characterizes leading asymptotic slope/intercept; no first such characterization claimed.

## 6. Limits of conclusion

Positive image measures only, as source's Definition2.5/optimization context; signed images can behave differently. We answer negative to general sufficiency of even strict analytic concavity, consistent with source giving sufficient conditions rather than asserting universal theorem. We do not disprove specific sqrt/log numerical examples or claim an exact closed-form FPT for the witness. Finite horizon counterexample requires t=1 interior or Brownian scaling to place it there. All results proved analytically, no physical or financial advice.
