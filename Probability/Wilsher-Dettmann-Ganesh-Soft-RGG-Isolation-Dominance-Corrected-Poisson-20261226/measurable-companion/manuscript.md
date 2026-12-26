# Companion: exact isolated-vertex law on line and circle for arbitrary measurable soft kernels

Mathematical companion note, 26 December 2026. This is a scope extension of the same Wilsher–Dettmann–Ganesh research program. It is not externally peer-reviewed and priority remains provisional. It complements the companion connectivity manuscript (whose connectivity theorem requires positive nonincreasing unbounded-support H). The present isolation law does not assume monotonicity, positivity at every distance, unbounded support, regularity, or a prescribed decay rate. The extension uses an exceptional spatial-pair relation controlled by an integral, rather than a geometric proximity cutoff.

## Model and theorem

Let H:[0,infinity)→[0,1] be measurable with 0<I=integral H<infinity and I2=integral H²<I; put q=I2/I∈[0,1). This is precisely the softness/integrability assumption in Wilsher–Dettmann–Ganesh arXiv:2202.08044, p.2, Theorem 1, without any additional monotonicity. On either the line segment or the periodic circle of length L, sample a rate-one Poisson point process and join every pair independently with probability h_L(x,y)=H(dist(x,y)/R_L). Assume R_L~log L/(2I). Define

    A_L(x)= integral_{domain} h_L(x,z) dz,
    mu_L= integral_{domain} exp(-A_L(x)) dx.

This is the exact Palm expected isolated count, by Mecke and the Poisson generating functional. For the circle A_L(x) is constant A_L=2R_L integral_0^{L/(2R_L)} H, and mu_L=L exp(-A_L). On the line it is

    A_L(x)=R_L[integral_0^{x/R_L} H + integral_0^{(L−x)/R_L} H].

**Theorem (general corrected isolated count).** If mu_L→mu in [0,infinity), N_iso converges in total variation to Poi(mu). If mu_L→infinity, N_iso/mu_L→1 in probability. For any sequence of these scales (including oscillatory means),

    P(N_iso=0) − exp(-mu_L) → 0.

In particular the entire original 2023 isolated-count theorem extends to arbitrary H under its stated assumptions if its scale is centered by the actual finite-domain mean, rather than the infinite-line integral alone. The precise assertion for the line is also given above.

When H in addition is monotone positive with unbounded support, Theorem 1 of the companion backbone manuscript applies and yields

    P(graph connected) − exp(-mu_L) → 0

on both line and circle. No connectivity statement for arbitrary nonmonotone or bounded-support H follows from this note; the latter can have different gap obstructions.

## Proof

We work with the rate-one Poisson process and independent graph edges without any conditioning or exposure. On the circle put S_L=the entire domain. On the line let D_L=R_L(log L)^2 and S_L=[D_L,L−D_L], for sufficiently large L. In both cases

    A_L(x)=(1+o(1))log L uniformly for x∈S_L.                (1)

Indeed the upper bound A_L(x)≤2R_L I is universal. On the circle the lower bound uses the integral out to L/(2R_L)→infinity; on the line S_L it uses both sides to at least D_L/R_L=(log L)^2→infinity. For any x on the full line, at least one side has length≥L/2, so

    A_L(x)≥R_L integral_0^{L/(2R_L)} H=(1/2+o(1))log L.

Consequently the expected number of isolated vertices in the removed line strips is bounded by 2D_L L^{-1/2+o(1)}=o(1). Let N_L count isolated vertices in S_L, still requiring isolation in the full graph, not a graph induced by S_L. Then

    P(N_L≠N_iso)=o(1),   mu'_L:=E N_L=mu_L+o(1).           (2)

On the circle these identities hold with equality. All subsequent factorial-moment integrations for inserted labels are restricted to S_L, but their neighbors still range over the entire domain.

Define the symmetric nonnegative overlap function and threshold

    J_L(x,y)= integral h_L(x,z) h_L(y,z) dz,
    eta_L=1/log L.

Call x,y an exceptional pair if h_L(x,y)>eta_L or J_L(x,y)>eta_L. Since integral_y h_L(x,y)≤2R_L I for every x, Tonelli gives

    integral_y J_L(x,y) dy
      = integral_z h_L(x,z)[integral_y h_L(y,z) dy] dz
      ≤ (2R_L I)^2.

Markov's inequality for Lebesgue measure therefore gives uniformly over x a bound on the measure of its exceptional neighbors y in the entire domain,

    M_L := sup_x |{y : xy exceptional}| ≤ eta_L^{-1}[(2R_L I)+(2R_L I)^2]
                                        = O(log^3 L).      (3)

This holds for merely measurable H, without a pointwise estimate for far-separated pairs. If desired, the supremum may be taken as an essential supremum, which is equally sufficient for all integrations. Also uniformly in x,y

    J_L(x,y) ≤ (integral h_L(x,z)^2 dz · integral h_L(y,z)^2 dz)^{1/2}
             ≤ 2R_L I2 = (q+o(1)) log L.                 (4)

For fixed k, exact k-fold Mecke and the Poisson generating functional yield

    E[(N_L)_k] = integral_{S_L^k} P_L(x_1,...,x_k) exp(-V_L(x_1,...,x_k)) dx,
    P_L = product_{i<j}(1−h_L(x_i,x_j)),
    V_L = integral [1−product_{i=1}^k(1−h_L(x_i,z))] dz.  (5)

Both the mutual-edge absence factor and residual-process generating functional are necessary; there are no omitted pair terms.

For tuples without an exceptional pair, union Bonferroni and J_L≤eta_L give

    sum_i A_L(x_i)−binom(k,2)eta_L ≤ V_L ≤ sum_i A_L(x_i),

and P_L≥(1−eta_L)^{binom(k,2)}. Thus the integrand equals (1+o(1)) product_i exp(-A_L(x_i)), uniformly for these tuples.

We now bound the omitted tuple volume. On the k inserted labels define a graph using exceptional pairs as edges; let j be its number of connected clusters, and m the number of clusters of size at least two. Tuple volume for any given cluster partition and spanning-forest structure is at most

    L^j M_L^{k−j}.

Indeed integrate one root coordinate per tree freely; for each further coordinate, given its parent coordinate, the exceptional relation confines it to a set of measure≤M_L by (3). Fubini, integrating leaves recursively, justifies the same bound regardless of dependencies between edge relations. There are finitely many labeled spanning forests and partitions for fixed k; hence the volume of all tuples of a given j,m is at most C_k L^j M_L^{k−j}. This argument does not require the exceptional relation to be transitive or spatially contiguous.

By (1), integrals of product_i exp(-A_L(x_i)) over tuples having any exceptional pair are bounded by

    sum_{j≤k−1} C_k L^j M_L^{k−j} L^{-k+o(1)} = o(1).     (6)

Consequently the nonexceptional tuple contribution to (5) is (mu'_L)^k(1+o(1))+o(1).

For an actual exceptional tuple, define f_C(z)=1−product_{i in C}(1−h_L(x_i,z)) for each cluster C. A singleton cluster contributes A_L(x_i)=(1+o(1))log L. For a nonsingleton select any two labels i,j in it; integrating their union probability yields A_L(x_i)+A_L(x_j)−J_L(x_i,x_j)≥(2−q+o(1))log L by (1),(4). Adding further labels cannot lower that contribution. For different clusters all cross pairs are nonexceptional, so integral f_C f_{C'}≤sum_{i in C,j in C'}J_L(x_i,x_j)≤k² eta_L. Another union Bonferroni bound therefore gives uniformly

    V_L ≥ [j + m(1−q)+o(1)] log L.

As soon as an exceptional pair exists, m≥1. Bounding P_L≤1 and multiplying by the cluster-volume bound gives

    integral of these tuples ≤ C_k M_L^{k−j} L^{-m(1−q)+o(1)} = o(1),     (7)

because M_L=O(log³L), q<1 and k fixed. Summing over finitely many j,m proves for every fixed k≥1,

    E[(N_L)_k] = (mu'_L)^k(1+o(1)) + o(1).                 (8)

The k=1 relation is exact. If mu_L has finite positive limit, (2),(8) imply all moments converge to those of a Poisson variable; its mgf is finite in a neighborhood of zero, so the law is determined by its moments. Thus N_L converges in distribution, and since all random variables are integer-valued, it converges in total variation (point probabilities converge, and a finite set controls tails). Equation (2) transfers this to N_iso. If mu_L→0, Markov suffices. If mu_L→infinity, (8) for k=2 and exact first moment give Var(N_L)/(mu'_L)^2→0; Chebyshev and (2) give N_iso/mu_L→1. For arbitrary mu_L, every subsequence has a further subsequence on which mu_L converges in [0,infinity] compactified. On all such subsequences P(N_iso=0)−exp(-mu_L)→0 by the preceding cases. Thus the entire sequence has this property. This proves all assertions. For the monotone positive unbounded-support case, the independent backbone theorem then supplies the matching connectivity law as described.

## Conventional parameter and explicit line corrections

The circle exact expression and counterexample in the main manuscript remain valid under the present wider hypothesis. On the line, with R_L=log(tau L)/(2I), write T(u)=integral_u^infinity H. Then

    mu_L = (1/tau) integral_0^1
       exp{R_L[T(vL/R_L)+T((1−v)L/R_L)]} dv.             (9)

This follows directly from A_L(x)=2I R_L−R_L[T(x/R_L)+T((L−x)/R_L)] and x=vL.

A sufficient light-tail condition is log t · T(t)→0 as t→infinity. Fix any c0∈(0,1/2). For x in the interior [L^{c0}, L−L^{c0}], both arguments in (9) (before substitution) grow at least as L^{c0}/R_L; tail monotonicity of T gives R_L T(L^{c0}/R_L)=o(1) under the sufficient condition. Thus e^{-A_L(x)}=(tau L)^{-1}(1+o(1)) uniformly there. Each outer strip of width L^{c0} contributes at most L^{c0} L^{-1/2+o(1)}=o(1) to the isolated mean by the earlier one-sided degree bound. Therefore mu_L→1/tau, and the conventional line scaling indeed gives Poi(1/tau) under this condition for all H satisfying the source softness assumption. For monotone unbounded H, connectivity matches exp(-1/tau).

For the positive monotone counterexample H(t)=c/[(e+t)(log(e+t))²] of the main note, I=c and T(t)=c/log(e+t). On fractions v in any fixed [epsilon,1−epsilon], the exponent in (9) is

    [log(tau L)/2] [1/log(e+vL/R_L)+1/log(e+(1−v)L/R_L)] → 1

uniformly. To pass to all v, first remove the outer strips x≤L^{c0} or x≥L−L^{c0}, whose contribution is o(1) as before. On the remaining interior both logarithmic denominators are at least (c0+o(1))log L, so the exponent is bounded above by a fixed finite constant depending only on c0,tau. The portion outside [epsilon,1−epsilon] thus contributes O(epsilon) plus o(1). Let epsilon↓0 to conclude mu_L→e/tau also on the original line segment. Hence its isolated-count law is Poi(e/tau) and its connectivity probability exp(-e/tau).

For alpha∈(0,1), H(t)=c/[(e+t)(log(e+t))^{1+alpha}], I=c/alpha, T(t)=(c/alpha)(log(e+t))^{-alpha}. On any fixed v∈[epsilon,1−epsilon], the exponent in (9) grows like (log L)^{1−alpha} uniformly. Thus mu_L→infinity (the fixed interior contributes a positive fraction of an exponentially diverging integrand), N_iso/mu_L→1, and connectivity tends to zero because this kernel satisfies the monotone unbounded-support assumption. Both examples are rigorous distributional counterexamples to the literal mean1/tau claim without a tail-rate condition, not just divergent first moments.

## Source and status

The primary 2020 paper arXiv:2007.06301 (Conjecture4.1 on the line, §5 Assumption B for unbounded monotone H and concluding connectivity question) and 2023 sequel arXiv:2202.08044 (circle, exact assumptions I finite and I2<I, Theorem1 and Lemma1 expectation formulas) were directly inspected. The sequel additionally anticipates analogous line results, which the present note proves with corrected finite-domain centering. Earlier exact source Poisson work is credited; this companion removes any geometric separation or monotonicity restriction from the corrected isolation proof and covers the original line. No claim of settled priority, external peer review, or accepted erratum; this is a companion to the connectivity theorem.
