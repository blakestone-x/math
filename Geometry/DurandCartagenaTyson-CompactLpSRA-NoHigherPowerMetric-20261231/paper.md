# Compact subsets of every ℓp with arbitrarily small rough angles but no higher-power metric

## Source and exact scope

Estibalitz Durand Cartagena and Jeremy T. Tyson, *Metric spaces with small rough angles and the rectifiability of rough self-contracted curves*, arXiv:2504.03362, Section 5, printed p.39, Questions 5.5 and 5.6, https://arxiv.org/pdf/2504.03362; journal version J. Lond. Math. Soc., doi:10.1112/jlms.70691, https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.70691 directly preserves both questions and Appendix B partial answer. Q5.5 asks for a subset of ℓp, 1<p<∞, satisfying SRA(α) but whose given distance raised to any q>1 fails to be a metric. Q5.6 asks precisely which α∈(0,1) admit such an example in Hilbert space. Their Appendix B treats only α>1/√2 in ℓ2; Example 2.12 gives arbitrary abstract metric spaces and the text acknowledges no evident uniformly convex embedding. We answer both questions for every 1<p<∞ and every α∈(0,1), with an explicit countable compact example of Hausdorff dimension zero (a single accumulation point). The α=0 endpoint is negative. We do not treat their separate Q5.1–5.4 or Q5.7–5.9. No first construction in arbitrary metric spaces or for the already covered large α in Hilbert space is claimed.

Definition: for a metric d, SRA(α) means that for every triple of points x,y,z,

  d(x,z) ≤ max{d(x,y)+αd(y,z), αd(x,y)+d(y,z)}.

For 0≤α<1, if the sorted three side lengths of a triangle are A≤B≤C, this condition for every ordering is equivalent to C≤B+αA. Indeed the right-hand maximum for the largest left side uses B+αA; the other two left sides are automatically bounded by the largest right side among their two arguments. For α=0 this is exactly the ultrametric inequality, preserved under every positive power.

## 1. An arbitrarily small-angle obstructing triple in the unit sphere

Fix p∈(1,∞) and α∈(0,1). In ℝ³ with ℓp norm, take unit vector x=(1,0,0) and another unit vector z=(u,v,0), with v>0 sufficiently small, u=(1−v^p)^{1/p}>0. Let b=||x−z||p>0; choose v so b<1/2 (possible by continuity as v↓0). Choose 0<δ<1 so

  β := δ v^{p−1}/b^{p−1} ∈(0,α/2).

For 0<t<1, set the unit vector

  y_t=((1−t^p)^{1/p}, −δt, (1−δ^p)^{1/p} t).

Unit norm is immediate by summing the p-th powers. The three side lengths are a_t=||x−y_t||p, b, and c_t=||y_t−z||p. Since 1−(1−t^p)^{1/p}=O(t^p)=o(t), we have a_t^p=t^p+O(t^{p²}), and hence a_t/t→1.

The ℓp norm is differentiable at every nonzero vector in ℝ³ for p>1, including when some coordinates vanish. Equivalently, expand directly:

  c_t^p=|(1−t^p)^{1/p}−u|^p+(v+δt)^p+(1−δ^p)t^p
       = b^p+pδ v^{p−1}t+o(t).

The first term differs from (1−u)^p by O(t^p), because 1−u>0; the last is O(t^p). Differentiating the positive p-th root gives

  c_t = b+β t+o(t).

It follows that, for every sufficiently small t>0, the sorted lengths satisfy 0<a_t<b<c_t<1, and (c_t−b)/a_t→β∈(0,α), so c_t≤b+αa_t. This triangle is SRA(α).

For every fixed q>1, the same expansion gives

  (c_t^q−b^q)/a_t^q ∼ q b^{q−1} β t^{1−q} → ∞.

Consequently c_t^q>b^q+a_t^q for all sufficiently small t depending on q. This violates the triangle inequality for the q-powered distance. We only need one sequence t_n↓0 of SRA triples to obstruct all q>1 simultaneously; no uniform choice of t across q is required because for each q, all sufficiently large n violate its triangle inequality. Choose t_n decreasing to zero inside the sufficiently small interval where the SRA triangle and the bounds on lengths all hold, for example t_n=t_0 2^{−n} for a sufficiently small t_0>0 depending only on p,α,u,v,δ.

## 2. Compact gluing into disjoint coordinate blocks

In ℓp(N) allocate mutually disjoint triples of coordinates, one block per n≥1. Let J_n map ℝ³ isometrically into block n. Choose 0<η<1 with η^{p−1}/p<α; let R_n=η^n and set

  X={0} ∪ ⋃_{n≥1}{R_n J_n x, R_n J_n y_{t_n}, R_n J_n z}.

This is compact: each block consists of three points at norm R_n, and R_n→0, so every infinite sequence from distinct blocks tends to 0. Every nonzero point is isolated, and the only accumulation point is 0. The countable set is closed and totally bounded in the complete ℓp metric; its Hausdorff dimension is zero by countable stability. A point from block i and another from block j≠i have distance exactly (R_i^p+R_j^p)^{1/p} regardless of their unit vectors, by disjoint support.

Check SRA(α) exhaustively for distinct triples (repetitions automatic).
* All three in one block: the triangle of Section 1 is SRA(α), unchanged by common scaling.
* Two from block i and the third from another block, or from origin: the two cross distances coincide and are ≥R_i, while the within-block distance is <R_i. Thus the triple is ultrametric and in particular SRA(α).
* Three distinct blocks, or two distinct blocks and origin: their ordered radii are a>b>c≥0, with b/a≤η; for the origin c=0. By disjoint support the largest, middle, smallest side lengths are, respectively,
    C=(a^p+b^p)^{1/p}, B=(a^p+c^p)^{1/p}, A=(b^p+c^p)^{1/p}.
  The concavity of x↦x^{1/p} on x>0 gives
    C−B ≤ (a^p+b^p)^{1/p}−a
        ≤ b^p/(p a^{p−1}) ≤ (η^{p−1}/p)b ≤ α A,
  using A≥b. Hence this triple also satisfies the SRA(α) inequality.

Thus X is a compact SRA(α) subset of ℓp for every α>0 in the stipulated range. For every q>1, choose a sufficiently large n from Section 1. Multiplying all distances of its within-block triple by R_n does not alter failure of the q-power triangle inequality, since the inequality is homogeneous of degree q. Therefore (X,||·||p^q) is not a metric for any q>1. The argument is simultaneous and uses one fixed X for the given p,α. At α=0 every positive power of an ultrametric is again an ultrametric, so no such example exists. This gives the full exact parameter range for 1<p<∞, in particular all α∈(0,1) in ℓ2.

The compactness may be dispensed with by taking R_n=1 and omitting 0: all cross-block distances are the common 2^{1/p}, and all mixed triples are ultrametric. We retain the compact version as stronger. This concerns powers of the specified original norm metric, NOT impossibility of an equivalent metric whose higher power is a metric. No claim about finite-dimensional normed spaces, where the source already proves SRA-freeness and an infinite sequence of these obstructions cannot assemble in the same manner.

## 3. Priority gate and credits

Own GitHub exact arXiv2504.03362 returned zero at time checked (geometry Q5.2 and Q5.1 under current separate work; no overlap). Raw WRS 14,045 / AIRR 5,021 all-version title, author, source, keyword search (2504.03362, small rough angle, rough self-contract, SRA, Durand–Tyson, snowflake triangle) returned zero. Current/historical directed queries exact Q5.5/Q5.6, ℓp no higher-power metric, Hilbert rough-angle subspace and orthogonal triples returned source and its published journal still open, plus related Le Donne et al./Tyson–Wu work on bi-Lipschitz snowflake metrics and rectifiability (distinct). In particular the source Appendix B already covers Hilbert α>1/√2 and abstract Example 2.12 arbitrary α>0; our result addresses the previously unspecified Hilbert α≤1/√2 and all p in a single compact construction. Classical norm differentiability and disjoint-coordinate ℓp identity are elementary antecedents, not new. The exact historical and current priority remains scoped (not exhaustive); the primary named question and recent author version were directly verified.