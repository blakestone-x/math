# Full prescribed-dimension asymptotics for all three linear-code equivalence counts

Research candidate, 2026-12-28; no public edits. This closes the remaining intermediate-dimension range of the Di Giusto–Ravagnani counting problem, by joining a new projective-composition estimate to the small-side companion and the authors' own near-balanced theorem. Classical fixed-small-dimension and near-balanced results explicitly credited. Mathematical enumeration only; no practical security, attack or algorithmic claim.

## 1. Source, dependencies, and priority

Andrea Di Giusto and Alberto Ravagnani, *The asymptotic number of equivalence classes of linear codes with given dimension*, current arXiv:2510.14424v1 (16 Oct 2025), https://arxiv.org/abs/2510.14424 and https://arxiv.org/pdf/2510.14424, published IEEE Transactions on Information Theory 72(6),3840–3847 (2026), DOI 10.1109/TIT.2026.3683726. The exact Problem statement §2 p4 asks for prescribed-dimension counts under the permutation, monomial and semilinear group actions, with q fixed and n→infty. Their Propositions3.1–3.2, Theorem4.1 Eq(12) give exact equivalents under condition (⋆) p5:
 n²/4−epsilon n+A sqrt(n)−k(n)(n−k(n))→−infty
for certain fixed positive A,epsilon. The source observes this excludes fixed dimension and proportional dimensions λn, 0<λ<1/2 (p6). Their regime includes all k with |k−n/2|=O(log n), used here as an actual prior theorem, not re-proved. Their later proportions are relative to dimension-averaged orbit counts, also known from Hou (2005/2009). The new formula covers every prescribed k(n), including the missing fixed, logarithmic, intermediate and proportional regimes, so those relative proportions follow by the same numerator/denominator division where desired; no duplication of their already known Gaussian binomial sums.

The classical exact code-to-vector/projective-multiset correspondence is prior: *Enumeration of the Semilinear Isometry Classes of Linear Codes*, https://imsc.uni-graz.at/fripertinger/papers/code_semilin.pdf p115 (PΓL action on column multisets, finite orbit enumeration). Fixed m asymptotic using finite group and Burnside is elementary/classical, credited. Hou, *On the asymptotic number of non-equivalent q-ary linear codes* (2005), and *Asymptotic numbers of non-equivalent codes in three notions of equivalence* (2009), established earlier all-dimension-averaged results; Di Giusto–Ravagnani directly credit them. Li–Wang–Zhou arXiv:2607.23936v2 Main Theorem proves a large-regime high-probability rigidity result; their §V asks closing the gap (monomial parent answers with critical law). High-probability rigidity alone gives no relative orbit-count equivalent, as rare large stabilizers may matter. The new proof controls the expected global stabilizer over the orbit model, not merely rigidity.

Exact dependencies:
1. DiGiusto-Ravagnani-Li-Wang-Zhou-Random-Linear-Codes-AllThree-EquivalenceClass-Counts-SmallGrowingDimensions-Exact-OccupancyWeighted-Burnside-Crossover-Companion-20261228.md (15838 bytes SHA5249d21aeef80e8bffb8646a3d903dad2fe926bdc0ab8d6073e2c247a93e324b), establishes all three counts for m=o(sqrt n) via independent geometric conditioning of uniform weak compositions, and exact expectation/birthday prefactors. Used below for m<20 log_q n. That companion depends on the classical projective correspondence, the new monomial/semilinear moving-line count and direct geometric conditioning. 
2. Di Giusto–Ravagnani's actual primary source Propositions3.1–3.2 at near-balanced |k−n/2|<20 log_q n, explicit condition (⋆) verified below.

The present new intermediate-range estimate uses a direct cycle-occupancy bound, rank-stratified count of linear/projective transformations, and semilinear fixed-span geometry. Earlier exact indexed searches of 2510.14424/title and growing-dimension projective asymptotics found no all-k counterpart beyond cited sources. Current live repo exact source searches before the small-side work zero; recheck before public release. Priority provisional. No new generic Burnside or projective correspondence claim.

## 2. Universal all-dimension formula

Fix q=p^f (constant) and n→infty, arbitrary 0≤k(n)≤n. Put m=min(k,n−k), V=q^m, L=(q^m−1)/(q−1). Denote counts N^S, N^M, N^Γ under permutation, monomial, and semilinear monomial equivalence (source notation). For m≥1,
 N^S_{k,n} ∼ binom(n+V−1,V−1)/|GL_m(q)|,
 N^M_{k,n} ∼ binom(n+L,L)/|PGL_m(q)|.                       (1)
For m≥2,
 N^Γ_{k,n} ∼ binom(n+L,L)/(f|PGL_m(q)|).                    (2)
For m=1, N^M=N^Γ=n exactly, so the monomial equivalent in (1) remains valid and the semilinear divisor f must not be inserted. For m=0 all three counts exactly 1. Apply case-wise if m oscillates. These statements mean the relative ratio tends to 1 along arbitrary feasible deterministic dimension sequences; hence uniformity over k in the usual sequential sense. No omitted intermediate regime.

Equivalent first moments of ambient code stabilizers (permutation ordinary, monomial and semilinear quotiented by scalar matrices):
 E|A_S| ∼ n! q^{−mn} binom(n+V−1,V−1),
 E|A_M| ∼ n! ((q−1)/q^m)^n binom(n+L,L).
For m≥2, E|A_Γ|∼E|A_M|; for m=1 exact factor f; boundary m=0 actual full groups. In particular above the birthday window, m−2log_q n→+infty, all these expectations tend to 1 in every dimension regime, strengthening typical rigidity and recovering source near-balanced orbit law. If n²/q^m→a∈[0,infty), critical factors exp(a/2) and exp((q−1)a/2) from the small-side companion apply without further conditions on m (when a=0 and m large use this full theorem). When a diverges the binomial-product equivalents in (1)–(2) remain valid; no unjustified simple exponential of n²/q^m in that regime.

We use duality so m≤n/2. One-dimensional generator correspondence and scalar convention as in parent; semilinear field component preserves scalar subgroup as normal but not necessarily central.

## 3. Exact orbit model and new target

Recall classical model: permutation classes are GL_m-orbits of spanning multisets of n vectors on alphabet F_q^m, including zero. Monomial classes are PGL_m-orbits of spanning multisets on alphabet {0}∪PG(m−1,q) (zero distinct), and semilinear classes are PΓL_m-orbits of same with effective field action for m≥2. Span means occupied nonzero labels span F_q^m. Number of all weak compositions of n into b labels is M_b(n)=binom(n+b−1,b−1), where b=V or b=L+1. Group size respectively |GL_m|, |PGL_m|, f|PGL_m|. For uniform composition X,
 #classes = M_b(n)/|H| × E[|Stab_H(X)| 1_{span(X)}].           (3)
Thus need E(|Stab|−1)→0 and P(span)→1. The small-side parent establishes these when m=o(sqrt n). Current proof addresses
 m≥20 log_q n and s=n/2−m≥20 log_q n.                         (4)
Then b≍_q q^m≥c_q n^{20}. Both m,s may be half-integral? m integer; s real (integer or half-integer), all inequalities still hold. The constants 20 and 3 below are arbitrary convenient fixed choices, not optimized.

## 4. Uniform cycle-occupancy bound in the very sparse alphabet regime

Consider any permutation g of b labels with F fixed labels and nonfixed cycles of length at least two. A uniform composition fixed by g has equal multiplicities along each cycle. Let v be the total mass on nonfixed labels, so fixed labels receive n−v. Number of fixed-label assignments is binom(n−v+F−1,n−v) if F>0, bounded by (F+n)^{n−v}/(n−v)!. If F=0 actual number is zero unless n−v=0, same bound valid with convention zeroth power one. On nonfixed cycles let each cycle count be a nonnegative integer c_C shared by its labels. Total number of units sum_C c_C≤floor(v/2), because each cycle length at least two. There are at most b cycles. Ignoring the exact total mass v, number of such cycle assignments is at most binom(b+floor(v/2),floor(v/2)) by stars-and-bars including a slack variable, bounded by (b+n)^{floor(v/2)}/floor(v/2)!.

All compositions M_b(n)=b(b+1)...(b+n−1)/n!≥b^n/n!. Therefore
 P(g fixes X) ≤ sum_{v=0}^n [(F+n)/b]^{n−v} [n sqrt(b+n)/b]^v.            (5)
To derive use n!/(n−v)!≤n^v, (b+n)^floor(v/2)≤(b+n)^{v/2}, and discard the denominator floor(v/2)!. This holds for all F,b; intentionally coarse but powerful when b≫n. Set U=(F+n)/b and D=n sqrt(b+n)/b. In range (4), D≤C_q n q^{-m/2}. If U≤U_* and D/U_*≤1/2, geometric sum bounds probability by 2 U_*^n. Otherwise simply bound by (n+1)max(U,D)^n. This handles nonfixed cycle lengths uniformly, no assumption that all are transpositions and no approximation of total mass distribution.

## 5. Low rank linear/projective elements

For nonidentity GL_m matrix (permutation model) define r=rank(A−I)=m−dim ker(A−I)≥1. It fixes F=q^{m−r} vector bins (including zero). For nonidentity projectivity (monomial and linear subgroup of semilinear model), choose any nonscalar lift A∈GL_m(q) and let m−r be the largest dimension among its eigenspaces over eigenvalues in F_q^×, assigning zero if no such eigenvalues. Then r≥1; fixed labels are eigenlines plus zero. This notion is independent of scalar lift. Split "low rank" by
 1≤r≤m/2−3 log_q n.                                       (6)
Here there is an eigenspace of dimension m−r, necessarily unique largest by total dimension; remaining distinct eigenspaces total dimension≤r. They give at most (q^r−1)/(q−1) additional eigenlines, because sum_i(q^{d_i}−1)≤q^{sum_i d_i}−1. Consequently fixed bins in projective model obey
 F ≤ 1 + (q^{m−r}−1+q^r−1)/(q−1)
   = (q^{m−r}+q^r+q−3)/(q−1).
Total b=(q^m+q−2)/(q−1). In vector model b=q^m and F=q^{m−r}. In both models, with absolute q-dependent constants,
 U=(F+n)/b ≤ q^{-r}(1+ C_q q^{2r−m}+C_q n q^{r−m}).        (7)
For vector model the first extra term can be omitted. Since q fixed, (6) implies q^{2r−m}≤n^{-6}; also n q^{r−m}≤n q^{-m/2} n^{-3}≤n^{-12} in (4). Thus choose U_* = q^{-r}(1+C'_q n^{-6}), for all these group elements. Then D/U_*≤C_q n q^{r−m/2}≤C_q n^{-2}<1/2 for n large. Equation(5) yields
 P(g fixes X)≤2 U_*^n≤C_q q^{-rn}.                         (8)
Uniformly in low r, including r=1. The important precision of (7) avoids a constant to power n for small r; using only a constant factor in the eigenline fraction would fail near balance.

Count lifts in vector model with rank(A−I)=r at most number of arbitrary m×m matrices of rank r (subtract I is injective). This count ≤ [m choose r]_q q^{mr}≤C_q q^{r(2m−r)}, by selecting image subspace and any linear map into it; Gaussian coefficient bound constant uniform in m,r for fixed q. For projective low r, each lift has rank(A−a I)=r for some a∈F_q^×, and hence count at most (q−1)C_q q^{r(2m−r)}, still an upper bound on number of projective classes; overcount by multiple lifts harmless. Same bound for linear subgroup in PΓL.

Sum of invariance probabilities over all low rank elements ≤
 C_q sum_{r≥1} q^{r(2m−r)−rn}
 = C_q sum_{r≥1} q^{-r(2s+r)}
 ≤ C_q q^{−(2s+1)}/(1−q^{−(2s+1)}) → 0,                 (9)
since s≥20log_q n. No dependence on unknown Jordan canonical form.

## 6. High rank and strictly semilinear elements

For vector model high r>m/2−3log_q n, fixed bins q^{m−r}≤ n³ q^{m/2}; for projective model high r, each eigenspace over F_q has dimension≤m−r, and at most q−1 eigenspaces (one per nonzero eigenvalue), so fixed eigenlines plus zero count ≤C_q q^{m−r}≤C_q n³ q^{m/2}, including the case no eigenlines. Thus U≤C_q n³ q^{−m/2}, because extra n in (F+n)/b contributes O_q(n q^{-m}) and b≈_q q^m. 

Every strictly semilinear projectivity also satisfies this high-rank fixed-bin bound, with no rank classification needed. Let its nontrivial field part σ have fixed field size q0≤sqrt q. Let W be F_q-span of all its fixed projective lines, of dimension d≤m. This span is invariant and admits a basis chosen from fixed line representatives; if no fixed lines, d=0. On W, in that basis semilinear transformation is diagonal-coordinate σ. For each last nonzero-coordinate chart, count fixed points by normalizing that coordinate to 1. Each earlier coordinate satisfies c_i σ(x_i)=c_j x_i and hence has at most q0 solutions (either only zero or zero and a multiplicative coset of F_{q0}^×), as in semilinear parent. Every fixed line is in W by its definition, so count ≤sum_{j=0}^{d−1} q0^j≤C_q q0^d≤C_q q^{m/2}. This also works when fixed lines span a proper subspace, not merely when they span all of F_q^m. Add zero bin harmlessly. Thus all such strictly semilinear transformations have U≤C_q n³ q^{-m/2}. 

Together with D≤C_q n q^{-m/2}, equation(5) yields for every high-rank or strictly semilinear element, 
 P(g fixes X) ≤ (n+1)(C_q n³ q^{−m/2})^n.
Total group size ≤f q^{m²} for every model (fixed f). Hence sum of all such invariance probabilities ≤
 C_q (n+1) q^{−m(n/2−m) + 3 n log_q n + O_q(n)}.            (10)
By (4), m+s=n/2 with both≥20 log_q n. Product ms minimized at either endpoint of interval [20log_q n, n/2−20log_q n], so 
 ms≥20log_q n(n/2−20log_q n)=10n log_q n−400(log_q n)^2.
Exponent in (10) ≤−7n log_q n+O_q(n+(log n)^2)→−infty. All constants absorb fixed q,f (not growing alphabet). Combining (9)–(10) proves E|Stab_H(X)|−1→0 across full intermediate range in the uniform composition law, not just probability of trivial stabilizer.

## 7. Spanning in intermediate range

If support of a vector/projective multiset fails to span, it lies within some hyperplane together with zero. Number of hyperplanes L=(q^m−1)/(q−1)≤q^m. In vector model each permits b'=q^{m−1} bins of b=q^m. In projective model b'=(q^{m−1}+q−2)/(q−1) of b=(q^m+q−2)/(q−1). In each b'/b≤q^{-1}(1+C_q q^{1−m}). Exact uniform composition probability support lies inside hyperplane is
 M_{b'}(n)/M_b(n)=prod_{j=0}^{n−1}(b'+j)/(b+j)≤((b'+n)/b)^n
 ≤ q^{-n}(1+C_q n q^{-m})^n = q^{-n}(1+o(1)),
uniformly by m≥20log_q n. Hyperplane union ≤q^{m−n}(1+o1)→0 since m≤n/2. No rank conditioning of the ordinary iid generator law used here; rank loss is controlled in the actual uniform composition measure. Thus (3) yields (1)–(2) throughout (4).

## 8. Joining all dimension regimes and exact source use

For m<20log_q n, the small-side companion applies (indeed m=o(sqrt n)), including fixed m=0,1 covered exactly. For m,s≥20log_q n, Sections4–7 prove the formulas directly. Remaining s<20log_q n implies |k−n/2|<20log_q n; the authors' condition (⋆) then holds, since
 n²/4−epsilon n+A sqrt(n)−k(n−k(n)) = s²−epsilon n+A sqrt(n)→−infty.
For arbitrary oscillating dimension sequence, apply prior theorem along this subsequence by extending it off the subsequence by k=floor(n/2), which also satisfies (⋆). Their Propositions3.1–3.2 give
 N^S∼[n choose k]_q/n!, 
 N^M∼[n choose k]_q/[n!(q−1)^{n−1}],
 N^Γ∼[n choose k]_q/[f n!(q−1)^{n−1}]
in this near-balanced range. These are exactly (1)–(2) there: rank probability of iid m×n generator tends to one, and
 [n choose m]_q |GL_m(q)|=q^{mn}(1+o(1)),
 binom(n+V−1,V−1) ∼ V^n/n!,
 binom(n+L,L) ∼ (q^m/(q−1))^n/n!,
the last two by product expansions since q^m exponentially large and n²/q^m→0. In projective case b=(q^m+q−2)/(q−1) and replacing b by q^m/(q−1) creates multiplicative 1+o1. Also |PGL_m|=|GL_m|/(q−1). Substitute these identities to see equality of equivalents. This is an explicit use of the authors' prior theorem, not an independent near-balanced proof.

The three regimes exhaust every m; if formulas failed along any sequence, choose a subsequence with relative error bounded away from zero and then one of the three regimes infinitely often, contradict above (off-subsequence extension is always permitted because prior conditions and new estimates concern arbitrary sequences). Thus full all-dimension classification, including proportionally small m, m approaching n/2 at arbitrary rates, and logarithmic/fixed regimes, is established.

The expectation formulas follow for all dimensions from exact Burnside identities and full-rank count just as in Section7 of small-side parent, no assumption on expected group size from high-probability events. In the supercritical range q^m/n²→infty, the products of the parent simplify to exp(O(n²/q^m))→1 even when m no longer small, because the full expectation equivalent above covers all m. When bounded a_n→a, same expansion gives the critical factor; a>0 necessarily small side, a=0 may be anywhere now covered. Low-dimension boundary group counts as in Sections2–3 are exact.

## 9. Scope

This is a full prescribed-dimension relative asymptotic of counts for the three equivalence notions in the fixed-alphabet, increasing-length problem of Di Giusto–Ravagnani. It does not compute exact finite-n orbit counts or provide a polynomial-time code-equivalence algorithm, and does not assume impossibility/security of any decoding/signature task. Near-balanced result explicitly prior; new middle-range Burnside estimate plus small-side estimate cover all remaining dimension sequences. Classical exact correspondence and fixed dimension counts credited. No priority assertion outside this exact scope, and independent mathematical/source audits required.
