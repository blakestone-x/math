# Persistent seed influence in size-biased random-walk graph formation: uniform near-perfect unlabeled star–path separation

Author-side candidate, 26 December 2026. Source Benjamin Bloem-Reddy and Peter Orbanz, *Random-walk models of network formation and sequential Monte Carlo methods for graphs*, JRSS B 80 (2018), 871–898, DOI 10.1111/rssb.12289, arXiv:1612.06404v2. The conclusion of the final published article, pp.895–896, question (a), explicitly asks whether the seed graph remains detectably influential in their random-walk graph model, analogous to preferential attachment. This also appears in the preprint §6 p25 as open question 1. We prove a strong positive answer for the size-biased multigraph process RWSB, every fixed α∈(0,1) and every distribution P on positive integer walk lengths: the unlabeled multigraph laws generated from sufficiently large fixed equally sized star versus path seeds remain almost perfectly distinguishable, uniformly at every subsequent edge count, even if the two walk laws differ. The statement also holds at α=1, for which the underlying preferential attachment seed influence and maximum-degree diagnostic are established prior, not an original claim.

Primary source correction: the complete final journal PDF is now accessible through the indexed publisher PDF result at the DOI landing article https://academic.oup.com/jrsssb/article/80/5/871/7048386 (full indexed Silverchair PDF, final title and June2018 revision, printed pp.871–898, 1659 extracted lines). The source's final p.875 Algorithm1 expressly permits arbitrary finite seed; final pp.895–896 question (a) explicitly raises seed influence, credits Bubeck et al.2015. Its final Theorem1 Eq6 p.878 retains vanishing conditional return and Poisson simulation assertion; final Theorem2 Eq8 p.879 retains law-independent conditional marginal. This directly strengthens the earlier RWSB parity/marginal manuscript's final-version source scope: preprint Thm3.3/3.4 correspond to final Thm1/2, including conclusion's separate question which laws P satisfy Eq6. No accepted erratum claim.

Prior: Bubeck–Mossel–Rácz, *On the influence of the seed graph in the preferential attachment model*, IEEE Trans Netw Sci Eng 2 (2015)30–39, arXiv:1401.4849, directly establishes maximum-degree based TV separation for PA seeds of differing degree profiles and strong star distinction. Curien–Duquesne–Kortchemski–Manolescu, *Scaling limits and influence of the seed graph in preferential attachment trees*, J École polytech Math 2 (2015)1–34, https://www.numdam.org/item/JEP_2015__2__1_0.pdf, extends to all differing tree seeds with at least three vertices. The maximum-degree idea itself and α=1 tree case are fully credited. Our new claim is robust graph-model extension to 0<α<1 with arbitrary walks, not a new PA theorem or pairwise identifiability of every seed. Direct focused author/title + seed influence/RWSB/TV searches, including indexed specialized archives, gave original paper and PA prior, no same RWSB all-walk result. Live exact repo gate reviewed in ongoing source program; other companions address distinct questions. Priority remains provisional.

## 1. The theorem and initialization

Let m≥2 be an integer. Both seeds are simple trees with m edges and m+1 vertices: S_m the star with m leaves, and L_m the path on m+1 vertices. Set G_m^S=S_m or G_m^L=L_m at absolute edge count m. For t=m,m+1,… the update from G_t to G_{t+1} is exactly Algorithm1's size-biased multigraph version: pick first vertex with probability D_v(t)/(2t), independently choose birth with probability α, otherwise add an edge to a random-walk terminal using any fixed length law P. Degrees count incident edge copies (loops count twice); weighted adjacency is symmetric with diagonal loops doubled so transition is D^-1A as the source. This is an unlabeled multigraph law preserving incidences/multiplicity, not the underlying simple support after deleting loops/parallel edges. Source starts at edge count1 for one-edge seed; for general m the absolute count convention above is exactly the same transition with total degree2t, not a mistaken use of step number in denominator.

Put a=(2−α)/2∈[1/2,1) and

    B_p(s,t)=Π_{u=s}^{t−1}(1+pa/u),       1≤s≤t,
    B_1(m,m)=1.

Let Δ_max(G) be the maximum multigraph degree, a function of the unlabeled multigraph alone. There is absolute C<∞ such that for all m≥2, t≥m, all common α∈(0,1], and any two positive-integer walk laws P_S,P_L, the test

    A_{m,t} = {Δ_max(G) ≥ (m/2) B_1(m,t)}                    (1)

satisfies

    P_S(A_{m,t}^c | S_m) ≤ C/m,
    P_L(A_{m,t} | L_m) ≤ C/m³.                               (2)

Therefore, for the two unlabeled multigraph distributions,

    d_TV( law(G_t^S), law(G_t^L) ) ≥ 1−C'/m                 (3)

uniformly every t≥m, both fixed and as t→∞, with absolute C' independent of α and walk laws. In particular for every η>0 there are same-size fixed finite seeds with TV≥1−η at all subsequent sizes, for every common α and every pair of laws. For fixed common law P the Markov kernel on unlabeled multigraphs is the same, so TV is nonincreasing with t and has a limit still bounded below by (3). Different laws need not give monotonic TV, and only the uniform lower bound is asserted in that case.

The test uses m, t and α, not labels, latent arrivals, walk law, or any other hidden graph history. A threshold known to depend on the considered statistical hypotheses suffices for TV. It gives strong affirmative existence of persistent seed influence in the source's degree-biased model. Identifiability of every nonisomorphic pair, especially degree-matched seeds, and the uniform-start RWU seed question remain open here.

## 2. Exact degree drift and normalized martingales

For any existing vertex of current positive degree D, write Δ=D(t+1)−D(t)∈{0,1,2}. Let β=1−α. The degree-biased distribution is stationary for every mixed random-walk transition Q_t, since symmetric weighted adjacency yields reversible D^-1A and mixtures of powers preserve stationarity. First endpoint selection probability is D/(2t); second endpoint equals this vertex with probability β D/(2t), since a birth uses a new vertex. Their overlap is β D Q_t(v,v)/(2t). Counting both incidences (including loops) gives exactly

    E[Δ|F_t]=aD/t,
    P(Δ=2|F_t)=β D Q_t(v,v)/(2t),
    E[Δ²|F_t]≤2aD/t.                                      (4)

Thus Y_t=D(t)/B_1(s,t) is a nonnegative martingale starting at D(s), for a vertex already present at deterministic time s. The same is true conditional on its birth at s or its history F_s.

We record elementary product comparability, uniformly α∈(0,1], s≥1, t≥s, each fixed positive integer p:
    c_p (t/s)^{pa} ≤ B_p(s,t) ≤ C_p(t/s)^{pa}.              (5)
Indeed log(1+x) lies between x−x²/2 and x for x≥0, and ∑_{u=s}^{t−1}1/u differs from log(t/s) by at most1/s whereas ∑_{u=s}^{∞}1/u²≤2/s. Since pa≤p, constants depend only on p, not α.

For the star seed center v, D(m)=m and its Y_t has mean m. Its martingale increment is
    Y_{t+1}−Y_t = [Δ−aD(t)/t]/B_1(m,t+1).
Conditional variance ≤2aD(t)/(t B_1(m,t+1)^2) by (4). Orthogonality of martingale increments and E D(t)=m B_1(m,t) give
    Var(Y_t) ≤ 2a m Σ_{u=m}^{t−1} B_1(m,u)/(u B_1(m,u+1)^2)
             ≤ C m Σ_{u=m}^{∞} (m/u)^a/u ≤ C_1 m.         (6)
Last sum ≤1/m +1/a≤3, uniformly. Thus Chebyshev gives P(Y_t<m/2)≤4C_1/m. Since maximum degree at least center degree, proves first error of (2). In fact Doob's martingale maximal inequality can bound P(inf_{t≥m}Y_t<m/2)≤C/m as well, but not needed. No return assumptions are used.

## 3. Uniform high moments from every small-degree starting vertex

For completeness, we derive the moment estimate without invoking the source's incorrect conditional Mittag–Leffler formula. Define rising factorial F_p(x)=x(x+1)…(x+p−1). For integer p≥1 the elementary identities
    F_p(x+1)−F_p(x)=p F_p(x)/x,
    F_p(x+2)−2F_p(x+1)+F_p(x)=p(p−1)F_p(x)/[x(x+1)]
hold for positive integer x. With increments only 0,1,2, conditional expectation expands through the first difference times EΔ and second difference times P(Δ=2). By (4),
    E[F_p(D(t+1))|F_t] = (1+pa/t)F_p(D(t))
             + [β p(p−1)/(2t)] Q_t(v,v) F_p(D(t))/(D(t)+1).
Since Q≤1, β≤1 and F_p(x)/(x+1) ≤ p F_{p−1}(x) for p≥2, we obtain
    E[F_p(D(t+1))|F_t] ≤ (1+pa/t) F_p(D(t)) + (C_p/t)F_{p−1}(D(t)). (7)

Suppose a vertex starts with D(s)≤2 at time s (including all path seed vertices with s=m and each newborn at its birth time). Conditional on F_s this yields
    E[D(t)^p|F_s] ≤ E[F_p(D(t))|F_s] ≤ K_p(t/s)^{pa}        (8)
on that starting-degree event, with constants uniform in s,t,α,P. Induct on p. For p1 use exact drift and D(s)≤2. For p≥2 normalize (7) by B_p(s,t+1), use induction and (5). The accumulated normalized correction is bounded by
    C_p Σ_{u=s}^{∞} (u/s)^{(p−1)a}/[u(u/s)^{pa}]
      = C_p Σ_{u=s}∞ (s/u)^a/u ≤3 C_p.
Initial F_p(D(s))≤(p+1)! and product comparability then yield (8). Every step is valid for actual multigraph walk return, including full even-step laws. Also valid for any arbitrary predictable family of length laws preserving degree-biased stationarity, though the theorem only requires fixed P.

## 4. The path cannot develop a comparable degree with significant probability

In the path seed process all m+1 original vertices have degree≤2 at m. For each time s>m define the contribution from its newborn vertex if a birth occurs, zero otherwise. Then (8) and conditional expectation given birth/history imply for integer p=4,
    E Σ_{v∈V(G_t^L)} D_v(t)^4
      ≤ K_4 [ (m+1)(t/m)^{4a} + Σ_{s=m+1}^{t} (t/s)^{4a} ].
For the later terms we used at most one birth per edge update (discarding the probability α≤1 only weakens the upper bound). Divide by B_1(m,t)^4, applying (5) for p1, to get
    E Σ_v [D_v(t)/B_1(m,t)]^4
      ≤ C [ m+1 + Σ_{s=m+1}^{∞} (m/s)^{4a} ] ≤ C' m,       (9)
because 4a≥2 and the tail sum ≤m^{4a}∫_m^∞x^{-4a}dx=m/(4a−1)≤m. Event (1) implies this nonnegative fourth-power sum ≥(m/2)^4, so Markov and (9) yield P_L(A_{m,t})≤16C'm^{-3}. This is second error of (2), including at α=1.

Subtract error bounds in (2) to obtain (3) from the very definition of TV as supremum over measurable events; A_{m,t} is label-independent and computable from the multigraph's weighted degrees. No use of graph coupling or future observations. For t≥m a common parameter kernel respects isomorphism, hence data processing yields nonincreasing TV with t when both processes use the same P.

## 5. Scope and prior

The distinct statistical conclusion is that seed geometry is not necessarily forgotten even by the random-walk mediated graph-growth dynamics; the highly connected initial center is maintained in a normalized martingale whereas bounded-degree initial vertices and all later arrivals have bounded high moments at their age scale. This makes large fixed star/path seeds distinguishable at arbitrarily large observation times, uniformly across the entire family of positive-integer walk lengths and α>0, even when the walk length laws used by the two candidate hypotheses differ. The proof genuinely accommodates double-incidence loop jumps and never uses independence of endpoints. If α=1, the classical preferential attachment result is prior, credited explicitly; the same estimates provide a unified proof, not priority.

No all-pair seed identifiability, no simple graph variant with censored loops, no RWU seed result, no unknown-parameter inference claim, and no external review or accepted novelty claim. This is one answer to the source's separate seed-influence question (a), to be grouped with other source results if released.