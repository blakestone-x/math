# Finite-variance singular partitions need not balance conditional means: exact counterexample and resistance threshold

Two independent internal mathematical/source audits passed. This is a counterexample to the unqualified finite-variance-alone inference in the source's final heuristic, not a disproof of its true optimum-only balance theorem. No external claim or experimental implication.

## 1 Source and scope

Chak, Lelièvre, Stoltz, Vaes, *Optimal importance sampling for overdamped Langevin dynamics*, Bernoulli32(3) (2026)1827–1852, DOI10.3150/25-BEJ1934, direct full arXiv2307.11744v1 https://arxiv.org/html/2307.11744v1 §5.2 Remark42 lines876–882 discusses disconnected positivity regions of a singular *optimal* bias. Its final heuristic sentence, however, explicitly says that nondivergence of the approximating asymptotic variance forces equal conditional averages. We distinguish the genuine optimality clause from the finite-variance-only implication. The optimality clause is affirmed under the continuous optimum representative by the independently reviewed companion [optimal balance companion](../Optimal-Remark42-Component-Balance/Proof.md). Here the broader nondivergence-alone implication is false in every d≥1, even when the singular limit is uniform in the source's unnormalized density and its positivity components have smooth flat boundaries.

Direct source Lemma11 Eqs20–21 gives actual continuous-time asymptotic variance for each smooth admissible bias. Its 1D Eq28–34 already gives the weighted resistance formula and explicitly distinguishes a singular relaxed quantity from actual asymptotic variance. We derive our example independently and credit that exact prior formula; the d-dimensional extension is a cylinder with uniform unused coordinates. Neither claim is first resistance theory. Fresh exact source/keyword live repository search 2307.11744 Remark42 no hits; conventional direct source title/Remark42/conditional partition counterexample searches found no matching correction, prior gate provisional and no claim of first priority. Exact numbering is arXiv v1; final complete journal unavailable as in parent.

## 2 Explicit family

Let D=T^d=(R/2πZ)^d, any d≥1. V=0, target m=(2π)^−d, f(x)=sin x1 and I=0. For α>0 and ε>0 take actual smooth bias
 U_ε(x)=−(α/2) log(sin² x1+ε²).
Then e^(−U_ε)=w_ε(x1)=(sin² x1+ε²)^(α/2) converges uniformly to w_*=|sin x1|^α. Every ε>0 is smooth compact-domain source Assumption7 admissible (source Remark10), and no changing dynamics or estimator. Normalize A_ε=∫_0^{2π} w_ε(s)ds, sampling density p_ε=w_ε/[A_ε (2π)^(d−1)]. Uniform convergence also holds after normalization. The singular U_* has finite values precisely on the two open components Ω_+= (0,π)×T^(d−1) and Ω_−=(π,2π)×T^(d−1). Their target conditional means ±2/π are unequal and neither is I=0.

We compute the exact asymptotic variance of the source estimator, not merely a trial upper bound. Set J(x)=m cos x1 e1, so −div J=f m. Its weighted velocity J/p_ε equals [A_ε/(2π)] cos x1/w_ε(x1) e1, a periodic gradient: integral of the scalar coefficient over a period is zero by reflection s↦π−s or by opposite signs on shifted half periods. Let ψ_ε be its smooth periodic primitive (subtract mean under p_ε). Then −div(p_ε ∇ψ_ε)=f m exactly. Source Poisson solution in Lemma11 is φ_ε=(Z/Z[U_ε]) ψ_ε, since constant scaling yields −L_U φ=f e^U. Uniqueness up to constants and Eq21 therefore give
 σ_f²[U_ε]=2∫ |J|²/p_ε dx
              = [A_ε/(2π²)] ∫_0^{2π} cos²(s) (sin²(s)+ε²)^(-α/2)ds.   (1)
Equivalently the weighted flux is exactly minimizing at that fixed sampling density. No estimate involving metastable crossing times is used.

## 3 Exact finite variance and sharp exponent

A_ε→A_α=∫|sin|^α>0 by uniform convergence. For 0<α<1, integrable upper bound cos²(s)|sin(s)|^-α gives by dominated convergence
 σ_f²[U_ε]→[A_α/(2π²)] ∫_0^{2π} cos²(s)|sin s|^-α ds <∞.
For example α=1/2, strictly positive finite limit, yet conditional means ±2/π. This directly disproves the implication from nondivergence alone, and satisfies the stated uniform approximation of the raw sampling weights.

For α≥1 the same integral diverges by monotone convergence (cos² near 1 and |sin| comparable to distance to zero). More precisely α=1 gives
 σ_f²[U_ε] ∼ (8/π²) log(1/ε).
Indeed two zeros on the circle, each a full two-sided neighborhood. Their local integral ∫ (s²+ε²)^−1/2 ds has leading 2log(1/ε) each, and A_1=4. For rigor choose fixed small neighborhood radius h, compare sin² s to s² times factors tending1 as h→0 and cos² s uniformly to1; off-neighborhood bounded integral. Divide by log(1/ε), squeeze then h→0.
For α>1,
 σ_f²[U_ε] ∼ [A_α/π²] ε^(1−α) ∫_R (1+t²)^(-α/2)dt.
This follows by s=εt in each zero neighborhood, two zeros; use |sin s|≥c|s| there and extend integrand by zero, dominated by C(1+t²)^−α/2, and off-neighborhood negligible after multiply ε^(α−1). Thus the exact threshold is integrability of reciprocal sampling density across the separating zeros, not mere infinite height of limiting U_*.

## 4 Genuine optimum unaffected

The scalar transport optimum for this f is p_opt∝|cos x1|, with variance 8/π². For completeness, the normalized 1-Lipschitz circle potential u with derivative sgn cos x1 and periodicity (zero integral derivative), used also on T^d, gives dual pairing ∫f m u=∫|cos|m=2/π by integration by parts. The explicit J above has exactly mass2/π, so dual and primal agree in every dimension. The older source 1D formula and parent multivariate result give global actual admissible infimum 2(2/π)^2=8/π². Equality in (1)'s Cauchy–Schwarz lower bound requires p∝|J|. In the α∈(0,1) singular limit p_*∝|sin|^α, these continuous functions are not proportional (zero sets differ; also positive measure mismatch), so the limiting value is strictly greater than optimum. In particular no purported minimizing counterexample occurs. For the true optimum, positivity components are centered at x1=0,π, and each target-conditioned mean of sin x1 is zero as expected.

The result corrects only the literal finite-variance-alone strengthening of Remark42. We do not assign an asymptotic variance to the inadmissible singular SDE itself, nor claim its paths cannot cross; the statement concerns actual smooth approximating models and their finite limiting CLT variances. Infinite limiting barriers without divergent weighted resistance need not produce asymptotic separation on the timescale informally invoked by the source. Under actual optimality, the transport-ray theorem separately supplies the affirmative conclusion.