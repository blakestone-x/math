# Exact bounded periodic correction to the half-giant minimum-bisection onset

Internally audited companion, 28 December 2026. Two independent cold mathematical reviews and director reconstruction passed. This completes the bounded error from the associated leading and half-log-log manuscripts, not a separate named-source solve. External priority remains provisional.

## 1. Model and theorem

For even n, G=G(n,c_n/n), c_n→c_*=2 log 2. Let Γ be its largest component, Δ=|Γ|−n/2, and B the minimum number of crossing edges in any equal-size bisection. Put ρ(c)=1−exp(−cρ(c)) (positive solution), D=max(√n,n(ρ(c_n)−1/2)_+), L=log(n/D), a_n=c_n−1−log c_n, a=c_*-1-\log c_*>0, r=(L−(1/2)log L)/a_n, m=floor r, φ=r−m, and q=exp(−a). Then D=o(n), D≥√n and L→∞. Write
 β=(1−log 2)/2, K=β a^{3/2}/√(2π), A=K/a.
For x>0 and φ real, define the decreasing sequence
 H_φ(j)=A q^{j−φ}/(1−q), j∈Z.
Choose integer j with H_φ(j+1)≤x≤H_φ(j), and define
 Ψ(x,φ)=j−φ + A q^{j+1−φ}/[x(1−q)^2].                          (1)
At a tie either choice gives the same value: their difference equals 1−A q^{j+1−φ}/[x(1−q)], which vanishes. Thus Ψ is continuous, 1-periodic in φ, and bounded on x in any positive compact interval.

Theorem. For any fixed 0<δ<M<∞ and ε>0,
 P(δD≤Δ≤MD, |Δ/B − r − Ψ(Δ/D,φ)|>ε)→0.                    (2)
Interpret Δ/B on this event as +∞ if B=0; that case occurs with probability o(1). Equivalently,
 a_n Δ/B = L−(1/2)log L + a Ψ(Δ/D,φ)+o_P(1)
on the same event. Notation o_P on an event means P(event and absolute error > fixed ε)→0, regardless of the probability of the event.

Let B_g be the minimal number of maximal hanging tree branches of the giant whose combined sizes cover Δ, selected in nonincreasing size order, with equal-size ties arbitrary. These branches lie outside the giant's 2-core, and each is joined by one edge to a core vertex. Then on the same event, with probability tending to one relative in the above sense, the selection exists, gives a genuine bisection after isolate padding, and
 0 ≤ B_g−B = o_P(D/L²).                                      (3)
No claim that greedy is exactly optimal at integer resolution is made. The formula is uniform along all deterministic sequences c_n→c_*, with positive surplus bounded away from zero in the D normalization. It is not a conditional theorem for rare events where Δ/D→0.

In the barely supercritical regime √n(c_n−c_*)→+∞, Δ/D→1 in probability and (2) holds with Ψ(1,φ) in place of Ψ(Δ/D,φ). In the critical window √n(c_n−c_*)→h∈R, D/√n→d_h=max(1,h/[4(1−log2)]); Δ/D converges to X=(h+2Z)/[4(1−log2)d_h], Z standard normal. Every subsequence with φ→φ_0 modulo 1 has the bounded correction a Ψ(X,φ_0) jointly with X, restricted to X in any compact subinterval of (0,∞) whose endpoints have zero atom. This is a second-order lattice-profile correction, not a full fine-scale fluctuation distribution of B.

## 2. Dependencies and exact source scope

Primary source A.G. Percus, G. Istrate, B. Gonçalves, R.Z. Sumi, S. Boettcher, The peculiar phase structure of random graph bisection, arXiv:0808.1549v2, https://arxiv.org/abs/0808.1549, J. Math. Phys. 49,125219 (2008), DOI 10.1063/1.3043666. Section 2 Eqs.9–26 already establish the mantle-tree cutting upper mechanism and its fixed-mean asymptotic estimates. We do not claim a new use of dangling trees. Leading sharp coefficient and its logarithmic critical window are in the [first-order sharp transition theorem](README.md), and half-log-log order in the [second logarithmic companion](Second-Logarithmic-Correction.md). We use the following previous conclusions/proofs explicitly:
 (i) Δ_+/D tight; in the positive-surplus event, B=Θ_P(D/L); there are linearly many isolates with probability tending to one.
 (ii) Simultaneously all minimizers have smaller giant portion s=O_P(D), where s≥Δ. For every η>0 there exists C' with limiting exceptional probability ≤η on the event.
 (iii) For any fixed ε>0, with probability tending to one no cut of Γ into two pieces of size ≥ε n has o(n) crossing edges (in particular crossing count 1). The precise meaning is for any prescribed deterministic sublinear bound on crossing count; the sprinkling proof takes a fixed smaller-mean giant covering all but o_ε(n) of Γ and counts partitions through a spanning tree. Related spanning-tree/sprinkling lower bound method is prior in Do–Erde–Kang, A note on the width of sparse random graphs, arXiv:2202.06087, JGT 106 (2024) 273–295, DOI 10.1002/jgt.23081, §3 Theorem 1.4 and Eq.7, with references to Łuczak–McDiarmid and Spencer–Tóth (Crossing Numbers of Random Graphs, RSA21 (2002), 347–358, Thm6, DOI10.1002/rsa.10053); the previous manuscript gives the explicit near-half-giant adaptation.
 (iv) For fixed C', expected count N_{s,b} of connected sets with size s≤C'D and exactly b boundary edges satisfies
 E N_{s,b} ≤ C n s^{-5/2} exp[−(a_n−ε_n)s] (C s/b)^b,        (4)
 ε_n=O_{C'}(D/n). This bound follows by choosing s vertices, Cayley spanning trees, and b boundary edges independently, ignoring additional internal edges. For s>1: binom(n,s)s^{s−2}p^{s−1} binom(s(n−s),b)p^b(1−p)^{s(n−s)−b}; Stirling and binomial bounds give (4), as detailed in prior companion. We only use s≥r+O(1)→∞.
 (v) For every fixed integer offset from r and cutoff C'D, the excess from all connected sets with boundary b≥2 is o_P(D/L). For completeness §4 below repeats its summation uniformly.
These are results already proved in associated packets, not asserted as established external source results. All are valid for c_n→c_*; no need c_n−c_* converges at a particular speed. We rederive the novel spectrum, integer allocation, and matching lower bound here.

The standard 2-core size LLN is explicit in Ding–Lubetzky–Peres, Anatomy of the giant component: The strictly supercritical regime, arXiv:1202.6112, https://arxiv.org/pdf/1202.6112, Theorem 5.1(i), b_1(λ)=(1−μ)(1−μ/λ) attributed to Pittel–Wormald [20, Theorem 6], μ<1 solving μe^{-μ}=λe^{-λ}. Also their Theorem 1 describes a contiguous model attaching independent PGW(μ) trees at core vertices. We do not need to transfer any quantitative law through contiguity, nor condition on core size in the actual graph. At λ=c_*, μ=λ/2=log2. For a varying λ_n→λ, monotone edge coupling at fixed λ±ε, uniqueness of the linear component and containment of the smaller giant in the larger giant whp squeeze core sizes using this continuous formula. Thus the LLN applies to G(n−O(log n),c_n/n) and so does the usual giant uniqueness/size LLN. All components outside the giant are sublinear whp. The same argument applies to any threshold for component size asymptotic to n/3, since the giant size/n→1/2. The core size fraction is bounded in [0,1], so this convergence holds in all finite L^p.

Prior search for the base and half-log-log refinement: live Project Diderot library 327 papers (bisection, Percus, source ID zero), WRS 13,646 archive titles (bisection 21 unrelated, source ID zero), AI Proof Watch 2 problems and 7 contributions matching bisection unrelated, conventional search source exact and critical-window terminology no matching exact coefficient. This does not certify novelty; renewed direct-source and indexed exact periodic/log-log searches found no matching bounded refinement. Specialty source-ID searches for the same program were previously zero. Fixed-λ mantle anatomy and Borel sizes are classical; the claim here is the exact minimum-bisection bounded correction and greedy error, not the tree size distribution.

## 3. Exact maximal hanging branch spectrum

A connected component with nonempty 2-core consists of that core and disjoint maximal hanging trees, each attached by a single edge to a core vertex. Indeed the vertices outside the core form a forest (cycles would survive peeling). Every component of this forest has at least one edge to the core by original connectivity; two edges would create a cycle or a path joining core vertices, which would survive peeling. Thus there is exactly one. Adding a hanging tree to a graph never alters the graph's 2-core: peel the tree from its leaves inward. This observation gives exact branch count moments without random-core conditioning.

For an integer k≥2, define X_k by counting k-sets S with (a) induced tree, (b) exactly one boundary edge with outer endpoint in remainder 2-core, (c) the outer endpoint's remainder component has size >n/3. For all k=O(log n), on the event of unique giant >n/3+O(log n) and all other components <n/3−O(log n), this equals the count of maximal hanging k-branches of Γ, simultaneously. To see this use the peeling characterization just proved. More generally any counted sets of any sizes are actual maximal hanging branches in the original graph, so two distinct counted sets are disjoint, no overlap terms in factorial moments. The finite threshold merely selects which components qualify.

Let V_{n-k} be the number of vertices in the 2-core of components of an independent G(n−k,p), p=c_n/n, whose size exceeds n/3. For k=O(log n),
 E X_k = binom(n,k) k^{k−1} p^k
        (1−p)^{binom(k,2)−(k−1)+k(n−k)−1} E V_{n-k}.         (5)
Choose the tree (k^{k−2}), inside attachment endpoint (k choices), and outside endpoint (V choices after revealing the remainder), then require all other internal and boundary edges absent. These events are disjoint for different choices of tree and edge. Exactly no conditioning on global Γ. The prior LLN gives EV/n→β. Stirling, k→∞ with k=O(log n), and log(1−p)=−p+O(p²), yield
 E X_k ∼ [β n/√(2π)] k^{-3/2} exp(−a_n k).                    (6)

For E[X_k(X_k−1)], choose two ordered disjoint k-sets. Their unique boundary edges must attach to outside core vertices, never to either selected tree. Reveal the graph on n−2k remaining vertices. Its core remains unchanged after adding both branches. If V^- and V^+ count remainder core vertices in components of size respectively >n/3 and >n/3−k, then the number of ordered outside endpoint selections allowed by the two separate single-removal predicates is between (V^-)² and (V^+)². Endpoints need not be distinct. Lower: component large enough already. Upper: adding back the other branch can increase size by at most k. Thus the exact factorial count is bounded above and below using the corresponding expected squares, times
 binom(n,k)binom(n−k,k) k^{2k−2}p^{2k}
 (1−p)^{2[binom(k,2)−(k−1)+k(n−k)−1]−k²}.                   (7)
The subtraction k² avoids double-counting absent cross edges. E(V^±/n)^2→β². The disjoint-binomial ratio relative to squared (5) is 1+O(k²/n), and (1−p)^{-k²}=1+O(k²/n), so E X_k(X_k−1)/(E X_k)^2→1. Since EX_k→∞ for k=m+j and fixed integer j, Chebyshev gives joint convergence for any finite set of j:
 (L/D) X_{m+j} − K q^{j−φ}→0 in probability.                  (8)
Indeed exp(−a_n r)=e^{-L} L^{1/2}, (m+j)/L→1/a and (j−φ) bounded, giving (6) at precisely these scales.

We need the same spectrum after summing all j≥J, not merely pointwise. First show largest maximal branch in Γ is O(log n) whp. Its complement contains the core, of size βn+o_P(n). By (iii) no branch of size ≥εn whp for fixed ε>0 sufficiently small. For s≤εn, direct Cayley estimate (4) with b=1 and ε_n replaced by Cε gives E N_{s,1}≤C n s^{-3/2}e^{−a s/2}, choosing ε small uniformly for all large n (C depends only on bounded c_n). Sum over s≥C_0 log n with C_0 large to get o(1). Thus all maximal branches lie below C_0 log n whp. On that event they coincide with X_s; we may use any fixed C'D as an upper cutoff eventually.

For j≥J≥0, s=m+j≤C'D, (4) gives
 (L/D) E N_{s,1} ≤ C exp(−a j/2),
uniformly in j, since ε_n m=o(1), a_n−ε_n≥a/2, and m∼L/a. Therefore Markov,
 lim_{J→∞} limsup_n P((L/D) sum_{j≥J}(1+j) X_{m+j}>η)=0      (9)
for each η>0, with the sum here referring to actual giant branches (on good event only s≤C'D; no expectation assertion needed on its complement). Since (m+j)/L≤C(1+j), (8)–(9) imply simultaneously for each fixed integer j, with error o_P(1),
 D^{-1} sum_{s≥m+j}s X_s = H_φ(j)+o_P(1),
 (L/D) sum_s (s−m−j)_+ X_s =
      K q^{j+1−φ}/(1−q)^2 + o_P(1).                           (10)
Hereafter use X_s for the actual maximal branches. The right-hand side sums geometric series; ∑_{l>j}(l−j)q^{l−φ}=q^{j+1−φ}/(1−q)^2. The estimates hold with moving φ because finite-j convergence followed by a uniformly summable geometric tail, and uniformly over any fixed finite set of j.

## 4. The lower bound: all edges, not just mantle cuts

Fix C'>0 and fixed integer J. For any t=m+j with |j|≤J, let U_t^multi sum (s−tb)_+ over all connected sets of size s≤C'D and b≥2 boundary edges. By (4), with a_eff=a_n−ε_n, writing s=tb+u (integer u≥1), and using (s/b)^b≤t^b e^{u/t},
 E U_t^multi ≤ C n sum_{b≥2} (tb)^{-5/2}
       [C t e^{-a_eff t}]^b sum_{u≥1}u exp(−(a_eff−1/t)u).
Since t=r+O(1), ε_n t=o(1), Q=Ct exp(−a_eff t)=O(L^{3/2}e^{-L})→0, this is O(n L^{-5/2}Q²)=O(D L^{1/2}e^{-L})=o(D/L). Uniform finite |j|≤J, hence U_t^multi=o_P(D/L). This treats cuts having arbitrarily large boundary size without any hidden bounded b assumption.

Let U_t^cycle sum (s−t)_+ over connected sets of size s≤C'D with exactly one boundary edge whose induced graph is not a tree. A union bound over a spanning tree and any extra internal edge gives the same estimate as (4), b=1, multiplied by at most s² p (independence from boundary edges and required tree edges). Thus
 E U_t^cycle ≤ C n sum_{s>t}s^{-3/2} e^{-a_eff s} (s−t) s²/n
 ≤ C (D/L) (L²/n) = o(D/L).
For the last inequality write s=t+u, bound s^{1/2}≤t^{1/2}(1+u) and sum u(1+u)e^{-a u/2}; the exponentially centered factor e^{-a_eff t}=O(e^{-L}L^{1/2}). Again uniform finite |j|≤J.

Consider an arbitrary minimum bisection. Its smaller portion of Γ has s≥Δ, and s≤C'D with high probability after choosing C' for any desired error, by (ii). On this event decompose the portion into connected induced components S_i within Γ; their graph-boundary counts b_i≥1, total ∑ b_i≤B, since no edges between these components. Every one-boundary tree component is contained inside a single maximal hanging branch, by iterative peeling of its vertices, starting away from its unique attachment. For disjoint such components contained in a branch of size v, their combined positive excess satisfies
 ∑(s_i−t)_+≤(v−t)_+.
If there is any positive term, sum their sizes ≤v and subtract t at least once; otherwise it is trivial. Therefore, simultaneously for all minimizers and fixed finite |j|≤J,
 Δ≤s≤t B+∑_v(v−t)_+ X_v+U_t^multi+U_t^cycle
       = t B+∑_v(v−t)_+ X_v+o_P(D/L).                         (11)
We may remove the exceptional event s>C'D using arbitrary η and then C' depending only on η (the Markov estimates hold for every fixed C'). Thus (11) is in the event-restricted probability sense on δD≤Δ≤MD. This is the key matching lower estimate. In particular, nested smaller branches are never double-counted: all terminal tree components are charged to their containing maximal branch once by the deterministic excess inequality.

## 5. Greedy allocation and exact lattice correction

Fix the event δD≤Δ≤MD. By the range of H_φ(j) uniformly for φ∈[0,1], choose a finite J large enough that H_φ(−J)>M+1 and H_φ(J)<δ/2 for all φ. By (10) these volume inequalities hold for actual cumulative branch capacities whp. Let t=m+j_g be the size of the final branch selected by descending greedy to cover Δ. Then −J≤j_g<J and the selection exists. All selected branches are disjoint and attach to the core; deleting them crosses exactly B_g edges. Their total size Q_g lies in [Δ,Δ+t), so the remainder of Γ has size n/2−(Q_g−Δ). Pad with Q_g−Δ isolates (available whp since linearly many isolates, t=O(L)) to make half, and put every other vertex in the opposite half. Hence B≤B_g. This padding does not create any additional cut edge.

By definition,
 Q_g = t B_g+∑_v(v−t)_+ X_v,                                 (12)
because every branch larger than t was selected, and any partial ties at t contribute zero excess. Also the actual volumes ≥t+1 and ≥t sandwich Δ, so by (10),
 H_φ(j_g+1)−o_P(1)≤x:=Δ/D≤H_φ(j_g)+o_P(1).                  (13)
The sum of excess in (12) is O_P(D/L), Q_g=Δ+O(L), t∼L/a, and Δ≥δD, so B_g∼aΔ/L in event-restricted probability. Dividing (12) by B_g and using (10),
 Δ/B_g =
 r+j_g−φ + [A q^{j_g+1−φ}/(x(1−q)^2)] + o_P(1).              (14)
Overshoot divided by B_g is O_P(L²/D)=o(1). Because j_g belongs to a finite integer set, (13) and continuity of (1) imply expression (14) equals r+Ψ(x,φ)+o_P(1) uniformly on this event. One formal verification is to clamp x to the closed interval [H_φ(j_g+1),H_φ(j_g)]; its distance is o_P(1), all values and denominators are uniformly bounded/positive, and formula (1) is continuous across adjacent endpoints. 

Apply (11) at this same t, allowed by uniformity in finite |j|≤J. Subtract from (12):
 0≤ t(B_g−B) ≤ Q_g−Δ+o_P(D/L) ≤ O(L)+o_P(D/L).
As D≥√n, L²=o(D); dividing by t∼L/a proves (3). Since B_g∼aΔ/L and B=B_g−o_P(D/L²), both bounded below by a fixed positive multiple of D/L on the event with vanishing exception. Then
 |Δ/B−Δ/B_g|= Δ(B_g−B)/(B B_g)=o_P(1),
which with (14) proves (2). The critical-window and barely-supercritical interpretations use the Δ asymptotics from the previous leading manuscript and continuous mapping on positive compact sets. No uniform assertion near x=0 is obtained.

## 6. Why the bounded term is genuinely periodic

The adjustment j in (1) changes by exactly one under φ→φ+1. Ψ is not a constant function of φ at fixed x: on any interior interval where j is fixed, derivative in φ is −1+aA q^{j+1−φ}/[x(1−q)^2], not identically zero since a>0 and q∈(0,1). The oscillation comes from integer branch sizes and their geometrically spaced cumulative capacities, not from an uncontrolled O(1) rounding. Even though optimal cuts may split multiple clusters or use core edges, (11) shows none can improve the greedy bounded correction.

This is an exact deterministic profile for the average displaced giant volume per crossing edge. It does not establish microscopic fluctuations of branch counts, a Gumbel law for individual extreme branch sizes, exact greedy cut equality, a full fixed-c near-threshold replica-overlap law, or boundary behavior at surplus o(D). Two independent mathematical audits and renewed priority/source searches passed; novelty and external acceptance remain provisional.