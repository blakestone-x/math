# A multiscale corner obstruction proves Reiland's type-I diameter-four conjecture

Research manuscript, 26 December 2026. Independently internally audited; priority assessment provisional, not external peer review. This is distinct from the separate type-II interval digraph results. Source: Elizabeth Honda Reiland, *Interval Digraphs*, Johns Hopkins University PhD dissertation, May 2019, Chapter 5, Conjecture 1 (printed p.107/PDF page 116). Primary PDF indexed text at https://jscholarship.library.jhu.edu/bitstream/handle/1774.2/61488/REILAND-DISSERTATION-2019.pdf?sequence=1#page=116. The source established that the type-I diameter is 3 or 4 with high probability (Theorem 4.23, printed pp.87–90/PDF pages 96–99), but only a lower bound 1/2 for the limiting probability of diameter four. We prove probability tending to one by finding a multiscale localized obstruction to every directed path of length at most three. The known upper bound is credited explicitly.

## 1. Model and theorem

Take n iid intervals I=[l,r] by sorting two iid U[0,1] endpoints. They have density 2 on 0<l<r<1, all endpoint equalities having probability zero. The type-I directed graph has an arc from I to J exactly if their intervals are nested (either one contained in the other, giving both arcs), or their endpoints strictly interlace in forward order l_I<l_J<r_I<r_J. In particular an overlap with neither nesting nor forward left-to-right order is not an arc, and disjoint intervals have neither arc. This is exactly Reiland §1.2.1 printed p.9 (PDF page18), which explicitly enumerates the three endpoint orders. Independent uniform endpoint model confirmed in §4.3.1, e.g. Lemma4.18 and Cor4.19 (PDF pages89–90).

**Theorem.** With probability tending to one as n→∞, the type-I random interval digraph has directed diameter exactly four. Consequently Reiland's Conjecture 1 is true. The proof uses Theorem4.23 for the upper bound, and establishes a quantitative lower-side estimate P(diam≤3)=O(1/log n) independently of that upper bound.

We define distance as infinity if no directed route exists. The source upper bound also establishes strong connectivity with high probability. Our lower obstruction applies regardless of strong connectivity.

## 2. A deterministic local obstruction

Let positive α,β satisfy α<β<1/2. Suppose the interval sample contains a right-short A and left-short B such that

    l_A≥1−β,  r_A≥1−α,
    l_B≤α,   r_B≤β.

In addition suppose the sample contains no interval in either long forbidden corner region

    F^+ = { l≤β,  r≥1−α },
    F^- = { l≤α,  r≥1−β }.

Then A and B are distinct, disjoint, and no directed walk from A to B of length at most three exists.

Proof. For any possible out-neighbor X of A, the edge definition implies l_X≥l_A or r_X≥r_A. Indeed the only case with l_X<l_A is that X contains A, requiring r_X≥r_A. Therefore X is of right-local type (l_X≥1−β) or right-long type (r_X≥1−α), possibly both. For any possible in-neighbor Y of B, the edge definition implies r_Y≤r_B or l_Y≤l_B, because the only case with r_Y>r_B is containment of B by Y. Thus Y is of left-local type (r_Y≤β) or left-long type (l_Y≤α).

We show no arc X→Y in each of the four type combinations:
- Right-local X and left-local Y are disjoint, since l_X≥1−β>β≥r_Y.
- Right-local X and left-long Y satisfy l_X>l_Y. For X→Y one must have X⊆Y, hence r_Y≥r_X≥l_X≥1−β. Together with l_Y≤α this puts Y in F^−, impossible.
- Right-long X and left-local Y satisfy r_X>r_Y. For X→Y one must have Y⊆X, hence l_X≤l_Y≤r_Y≤β. Together with r_X≥1−α this puts X in F^+, impossible.
- Right-long X and left-long Y lie outside the two forbidden regions. Hence l_X>β≥α≥l_Y and r_Y<1−β≤1−α≤r_X. A leftward nonnested pair of this form cannot have X→Y, because l_X>l_Y and r_X>r_Y rule out X⊆Y, while the strict left-endpoint order rules out Y⊆X. In particular if they intersect, the sole arc is in the opposite direction.

This proves no walk A→X→Y→B. The same argument handles shorter walks by padding with repetitions A and/or B, treating self-loops as available solely for the proof: A itself meets the right-local and right-long constraints, B itself the left constraints, and the no-X→Y argument rules out equality of X,Y as well in every type combination (it would entail forbidden membership or disjointness). Adding self-loops cannot change distances between distinct vertices. Thus d(A,B)≥4, with infinity allowed. QED.

## 3. Many almost-independent candidate scales in the iid sample

For large n let a_j=n^{1/4}2^j, for j=0,...,J_n with J_n=floor((log_2 n)/12). Set

    α_j=a_j/n,  β_j=1/a_j.

Then a_j ranges between n^{1/4} and n^{1/3}, α_j β_j=1/n, α_j≤n^{-2/3} and β_j≤n^{-1/4}, so 0<α_j<β_j<1/2 for all sufficiently large n. Let the left witness region and reflected right witness region be

    L_j = {0<l<α_j, β_j/2<r<β_j},
    R_j = {1−β_j<l<1−β_j/2, 1−α_j<r<1}.

Let F_j=F_j^+∪F_j^- with α,β replaced by α_j,β_j. All rectangles lie inside the triangle of sorted endpoints. Define event E_j that L_j and R_j each contain at least one sample interval, and F_j contains none. On E_j the deterministic lemma supplies a pair at distance at least four.

These sets have the following exact masses under the interval density 2. Write μ for the interval probability measure. First,

    μ(L_j)=μ(R_j)=2 α_j (β_j/2)=1/n.

The opposite short corners are disjoint, and the L_j over different j are disjoint except null boundaries because the r-bands halve at successive j. The R_j are likewise disjoint by reflection. All witness regions are disjoint from all forbidden regions, because witnesses have both endpoints near one side while forbidden intervals stretch from near zero to near one. For each j the two forbidden rectangles have individual mass2/n and intersection mass2α_j², so

    f_j:=μ(F_j)=4/n−2α_j²,     0≤n f_j≤4.                  (1)

For j<k the same-sign long rectangles overlap in mass at most 2 α_j β_k= (2/n)2^{−(k−j)} each (min α_j, min β_k). Opposite-sign long rectangles have intersection mass at most 2 α_j α_k each: since α_i≤n^{-2/3} and β_i≥n^{-1/3}, every α_i is less than every β_i. Thus using a union bound over four intersections,

    n μ(F_j∩F_k) ≤ 4·2^{−(k−j)}+4n α_j α_k
                  ≤ 4·2^{−(k−j)}+4n^{-1/3}.              (2)

The overlapping forbidden events therefore have summably decaying dependence in log-scale, plus a vanishing term. The following exact multinomial calculation avoids any need to de-Poissonize a nonmonotone graph event.

For a union of forbidden regions of total probability mass f and m disjoint witness regions of equal mass1/n, all disjoint from the forbidden union, inclusion-exclusion gives exact probability that no forbidden sample point occurs and every witness region is occupied:

    P_m(f)= Σ_{s=0}^m (−1)^s binom(m,s)(1−f−s/n)^n.       (3)

Indeed an intersection of assigned witness-emptiness conditions and forbidden-emptiness is simply absence from the union, whose mass is f+s/n.

For m≤4 and 0≤f≤8/n we have uniformly

    (1−f−s/n)^n = exp(−nf−s)+O(1/n),
    P_m(f)= e^{−nf}(1−e^{-1})^m + O(1/n).                (4)

For the first estimate put u=nf+s∈[0,12], Taylor expand n log(1−u/n)=−u+O(1/n) uniformly, and exponentiate; the finite sum preserves the error bound.

Applying (3)–(4) with m=2 gives

    P(E_j)= e^{−nf_j}(1−e^{-1})²+O(1/n)
            ≥ e^{-4}(1−e^{-1})²−O(1/n).

Therefore every candidate scale has probability at least a fixed c>0 for all sufficiently large n. With m=4 and f=f_j+f_k−μ(F_j∩F_k), disjointness of the four witness sets established above gives

    P(E_j∩E_k)= e^{−n(f_j+f_k)+n μ(F_j∩F_k)}
                       (1−e^{-1})^4+O(1/n).

Subtracting product of the single-scale probabilities yields

    |Cov(1_E_j,1_E_k)| ≤ C [2^{−|j−k|}+n^{-1/3}+n^{-1}], (5)

since n μ(F_j∩F_k) is bounded by 4 and e^u−1≤e^4 u for u∈[0,4], using (2). All constants absolute.

Let Z_n=Σ_{j=0}^{J_n}1_E_j and K_n=J_n+1=Θ(log n). Then

    E Z_n≥c K_n,
    Var Z_n≤C' [K_n + K_n² n^{-1/3}].

For the summable covariance part use Σ_{j<k}2^{−(k−j)}≤K_n. Chebyshev thus gives

    P(Z_n=0)≤Var Z_n/(E Z_n)²=O(1/log n).

Every event E_j produces a local distance≥4, so P(diam≤3)≤P(Z_n=0)=O(1/log n). In particular diameter≥4 w.h.p. Combining with Reiland Theorem4.23, diameter≤4 w.h.p., proves the theorem. This finishes the complete source Conjecture1, not just a bound for a specially selected extreme pair.

## 4. Source and novelty scope

Primary indexed dissertation exact source checks 2026-12-26:
- PDF page18, printed p.9, §1.2.1 lists all exact allowed type-I directed endpoint orders.
- PDF pages89–90, printed pp.80–81, Lemma4.18/Cor4.19 select interval endpoints independently uniformly from [0,1], with sorted endpoint probabilities.
- PDF pages96–99, printed pp.87–90, Theorem4.23 states diameter 3 or4 w.h.p.; closing paragraph gives prior lower limit ≥1/2 for probability diameter4 and notes the conjecture unresolved.
- PDF page116, printed p.107, Chapter5 Conjecture1 states diameter4 w.h.p. and identifies case d(v_r,v_l)=2 where diameter3 could not be excluded.

Conventional exact title/author/source/type-I diameter conjecture searches did not identify a matching resolution beyond this dissertation and nearby interval-digraph subjects. The separately audited type-II manuscript addresses distinct questions and excludes Conjecture1. The exact primary source definitions and statements were checked in its indexed full text. Specialist prior art not exhaustively checked; priority remains provisional. The mathematical contribution is the multiscale corner witness and direct covariance argument closing the remaining diameter case.
