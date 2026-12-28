# Three-token domination in complete bipartite graphs: all aspect ratios, exact two-phase leading term

Internally audited theorem, 28 December 2026. Two independent mathematical checks and director reconstruction passed; not externally certified. No claimed literal named conjecture beyond source's open general k≥3 regime; source balanced theorem and fixed-small-shore result already known. This is a closed-form all-aspect extension with an allocation phase transition and uniform errors.

## 1. Sources and exact scope

G. Benítez-Bobadilla, F. E. Contreras-Mendoza, S. G. Gómez-Galicia, A. Trujillo-Negrete, “Domination in token graphs of graphs with domination number two”, arXiv:2611.15124v1, 11 November 2026, latest unversioned abstract https://arxiv.org/abs/2611.15124 (single version). Direct full text https://arxiv.org/html/2611.15124v1, Thm1.5 lines87–95 and §3.2 lines679–838. They prove γ(F_3(K_{m,m}))=7m²/12+O(m) (their n=2m), and Thm3.7 the exact two-vertex-shore formula. Their Mantel/triangle supersaturation, Jensen and balanced-shore edge-label constructions are directly credited; we optimize them across every aspect ratio via a new matching-label allocation allowing both grouping and repetition.

N. Chinman, A. Cortijo, B. Pedroni, I. Seong, L. Stenger, “The domination number of the k-token graph of the complete bipartite graph K_{m,n}”, https://arxiv.org/html/2610.28936 latest, Thm1.2 gives general crude bounds for k≥3, does not evaluate this coefficient. V. Suvagiya, arXiv:2612.00048v1 https://arxiv.org/html/2612.00048v1 concerns four-token K_{2,m} and exact compatible Turán upper bound; not present theorem. Fort–Hedlund (1958) pair covering by triples, cited in source Lemma3.6 and Eq3, is imported. Fort–Hedlund primary publication DOI https://doi.org/10.2140/pjm.1958.8.709.

Current repo gate: exact source ID 2611.15124 found many existing Token-Graph-Domination papers (live connector main commit 058f09b7cc9d0033eeb276098f594da2fe94a56f when searched, including four/five-token compatible cover/repair). None in retrieved hits treats all-aspect three-token value. Exact repository searches “three-token all aspect”, “three-token unbalanced”, “3-token aspect”, “n²/4+mn/2” yielded no hits. Conventional exact source ID + unbalanced/all-aspect queries retrieve source and source-summary only; indexed WRS, trureturing, AIPW, Diderot and LTS exact-source combined search returned no relevant theorem beyond source; AFTD has finite F_3(K_{2,4})=4 (https://rainwangphy.github.io/aftd-platform/d/three_token_k2n_domination_number_four/), not new. We do not claim comprehensive registry coverage or external priority.

## 2. Statement

A k-token graph F_k(G) has k-element vertex subsets as configurations and adjacency when their symmetric difference is an original G-edge. Domination permits a configuration in the chosen family to dominate itself.

Let 2≤m≤n and m+n≥6. Write g(m,n)=γ(F_3(K_{m,n})). Define
```
Φ(m,n)=
 (m²+n²)/4 + [(n−m/2)²+(m−n/2)²]/6,   m≤n≤2m;
 n²/4 + mn/2 − 3m²/8,                    n≥2m.
```
Then for every fixed a>0, uniformly over a n≤m≤n,
```
g(m,n)=Φ(m,n)+O_a(m+n).
```
In particular, for all sequences n→∞ with m/n→ρ in (0,1],
```
g(m,n)/n²→ Ψ(ρ) =
  (1+ρ²)/4 + [(1−ρ/2)²+(ρ−1/2)²]/6,  1/2≤ρ≤1;
  1/4+ρ/2−3ρ²/8,                      0<ρ≤1/2.
```
The fixed-aspect error is actually provably uniform over all integers 2≤m≤n as follows:
```
 Φ(m,n)−C[n+min(mn,n²/m)] ≤ g(m,n) ≤ Φ(m,n)+C(m+n).
```
Thus g(m,n) = Φ(m,n)+O(n^{3/2}) uniformly over all rates, including m fixed; the displayed Ψ extends continuously at ρ=0 with Ψ(0)=1/4. In the very unbalanced regime n/m→∞ and m/√n→∞, the finer expansion g=n²/4+(1/2+o(1))mn follows. No linear-error claim uniformly over all aspect ratios, no exact finite n formula, no k≥4 or Turán-conjecture claim. The source m=n coefficient follows immediately from Φ(m,m)=7m²/12; the exact source m=2 equality is sharper than the present error there.

## 3. Lower bound

Let the two shores be A,B, |A|=m, |B|=n. For any dominating family D let x=d_{21}, y=d_{12}, u=d_{30}, v=d_{03} count configurations of the indicated shore-type. All nonnegative integers, total d=x+y+u+v.

Let F_A be the family of pairs of A appearing in some selected (2,1) configuration. The graph H_A of absent pairs on A has every triangle corresponding to a pure-A configuration not adjacent to a selected mixed configuration. Hence all such triangles are in D and u≥tr(H_A). By the same reasoning v≥tr(H_B). Source §3.2 applies classical Nordhaus–Stewart/Moon–Moser tr(H)≥e(4e−s²)/(3s), for graph on s vertices and e edges. If e> s²/4 then tr(H)≥(s/3)(e−s²/4), hence absent-pair count ≤ s²/4 +3 tr(H)/s; if e≤s²/4 conclusion immediate. Since x≥|F_A| and y≥|F_B|, obtain
```
 x≥m²/4−m/2−3u/m,
 y≥n²/4−n/2−3v/n.                 (1)
```
No nontrivial triangle assumption if m=2; inequality still valid.

For b∈B, put U_b={a∈A: some selected {a,b,b'} with b'∈B\{b}}. Then Σ_b |U_b|≤2y. If both elements of P⊂A\U_b are paired with b, that configuration cannot be dominated by a selected (1,2) configuration. It is either itself selected, or P lies in the pair shadow of a selected pure-A triple. Each pure-A triple covers at most three pairs. Thus
```
 Σ_b binom(m−|U_b|,2) ≤3nu+x.
```
The average z=(1/n)Σ_b(m−|U_b|) is ≥(m−2y/n)_+, and each variable ≤m. Jensen on squares, subtract m rather than relying on monotonicity of binomial for tiny z, yields
```
 u≥(m−2y/n)_+²/6−m/6−x/(3n).
```
Symmetrically
```
 v≥(n−2x/m)_+²/6−n/6−y/(3m).       (2)
```
Define f_{s,t}(q)=q+(t−2q/s)_+²/6 for q≥0. Then (2) gives d≥f_{m,n}(x)+f_{n,m}(y)−(m+n)/6−x/(3n)−y/(3m). Upper construction below gives g≤Cn² uniformly; choose minimum D hence x,y,u,v≤Cn².

When m≥n/2, (1) gives x≥m²/4−C'n, y≥n²/4−C'n. Both f derivatives (left/right agree at kink) satisfy f'≤1 everywhere, since the added term is nonincreasing. Therefore allowing q below the proposed lower boundary c by O(n) cannot decrease value below min_{q≥c}f(q)−O(n): if q<c use f(c)−f(q)≤c−q, otherwise trivial. Error terms from (2) O(n). Thus
```
 d≥ min_{x≥m²/4} f_{m,n}(x) + min_{y≥n²/4} f_{n,m}(y)−O(n).
```
When n≥2m, f_{m,n} has unconstrained minimum at x*=mn/2−3m²/4≥m²/4; no need use x lower bound, avoiding m in denominator of (1) for small shore. Meanwhile y≥n²/4−O(n) from (1), which is always sufficient. The (2) total error is O(n+n²/m), giving d≥Φ−O(n+n²/m).

A second lower bound in all cases is d≥y≥n²/4−O(n) from (1). For n≥2m, Φ−n²/4≤mn/2. Taking the better of these two bounds gives d≥Φ−O(n+min(mn,n²/m)). For m≥n/2 this is already covered by O(n). The minimum min(mn,n²/m)≤n^{3/2}. These lower bounds do not assume pure triple counts can be made small beforehand.

## 4. Optimize the separable expression

For f_{s,t}, derivative on q<st/2 is 1−(2/(3s))(t−2q/s), increasing in q. For q≥st/2 derivative 1. Under q≥s²/4 the minimizer is
```
 q*=max(s²/4, st/2−3s²/4).
```
If t≤2s, use q=s²/4; if t≥2s, use q=st/2−3s²/4. The latter gives residual t−2q/s=3s/2. Since m≤n, the second shore minimizer always y*=n²/4; its residual m−n/2 is positive only when n<2m. Sum these values. For m≤n≤2m this gives first Φ; for n≥2m, first f minimum mn/2−3m²/4+(3m/2)²/6=mn/2−3m²/8, second n²/4. Equal values at threshold 2m, as required. Derivative of Ψ also matches there (both 1/8); second derivative changes.

## 5. Matching-label allocation lemma

For a set S of s≥2 points, any set of q≥1 labels, there exists a family M of pairs carrying one label each (the same pair may carry several *different* labels), such that:
(i) each triple of S contains some selected pair, independent of labels;
(ii) for every point a∈S and every label ℓ, at least one selected pair containing a has label ℓ;
(iii) |M|≤max(s²/4,sq/2)+C(s+q), with universal C.

Construction: enlarge S by one dummy element if s is odd, to an even set of size s'=s or s+1. Split s' into two even parts whose sizes differ at most 2 (one may be 0 when s'=2); call sizes l_1,l_2. The union of both complete graphs admits a covering by R=max(l_1−1,l_2−1,1) perfect matchings on the enlarged set: independently one-factorize each positive even clique, synchronize their factors, and repeat factors of a smaller nonempty clique as needed to achieve R. Empty clique contributes no edges. For explicit one-factorization of size 2k, vertices ∞ and cyclic Z/(2k−1), in round j match ∞ with j and j±r for r=1..k−1. All pairs occur exactly once. Thus all within-clique pairs on original S occur, and every 3-set has at least one such pair by pigeonhole.

If q≤R, assign R matchings surjectively among the q labels, so each label receives a full matching. If q≥R, assign first R distinct labels to covering factors and repeat any full factor for remaining labels. Each selected original pair-label uses at most one copy (duplicates can be dropped). Delete dummy and its incident pair. To ensure every real point appears for each label, a given full assigned factor can miss at most one real point, so add at most one arbitrary pair containing that point per label (possible s≥2), regardless of whether already covered by another assigned factor. Total ≤max(q,R)s'/2+q. Since R≤s/2+1 and s'≤s+1, this is max(s²/4,sq/2)+O(s+q). Every condition holds, including s=2 and s=3. The family in (i) can be identified with a multicolor pair graph; selected triples in the token graph always distinct after duplicates dropped.

## 6. Achieving Φ

Choose an active subset B_1⊂B of size q_B nearest integer to
```
 max(m/2, n−3m/2)
```
and A_1⊂A of size q_A nearest integer to min(m,n/2). Both real targets lie in [1, corresponding shore size] since m≥2, n≥m. Rounding by at most one causes O(m+n) errors. Put B_2=B\B_1, A_2=A\A_1.

Apply the allocation lemma to S=A with labels B_1. Choose (2,1) configurations P∪{b} for each selected pair-label. Their count ≤max(m²/4,m q_B/2)+O(m+q_B)=x*+O(m+n). Every pure-A triple is adjacent to one of these, and every mixed (1,2) configuration having a B_1 element b is adjacent to a chosen (2,1) configuration using the same a and b. No issue if the other A point happens to coincide with another element: the original (1,2) configuration has only one A point and chosen pair contains a plus a distinct a'. Similarly choose (1,2) configurations via B with labels A_1, count ≤max(n²/4,n q_A/2)+O(n+q_A)=y*+O(m+n), covering all pure-B triples and all (2,1) configurations whose A pair meets A_1.

Remaining (1,2) configurations have both B points in B_2; choose pure B triples covering every pair of B_2. Classical Fort–Hedlund covering numbers C(s,3,2)=ceil(s/3 ceil((s−1)/2)) for s≥3 (this exact formula is not needed; their O(s) error suffices) give ≤s²/6+O(s) triples. If B_2 size 2, use one triple with any third B point (n≥3). If B_2 size 0 or1 nothing needed. Remaining (2,1) configurations similarly pair-cover A_2. A_2 can have size 2 only if m≥3 since q_A≥1; then arbitrary third A point exists. If n=2 excluded by m+n≥6. Every remaining mixed configuration adjacent to pure triple containing its same-shore pair. Thus all token configurations dominated.

Residual sizes B_2=n−q_B=(n−2x*/m)_++O(1); A_2=m−q_A=(m−2y*/n)_++O(1). Sum costs ≤x*+y*+B_2²/6+A_2²/6+O(m+n)=Φ+O(m+n). No Steiner divisibility requirement; the construction works for all integer shores.

A fully explicit elementary alternative to Fort–Hedlund for the O(s) covering error: choose order s''≥s with s''≡1 or3 mod6 and s''−s≤3, and a Steiner triple system on s'' (classical existence theorem). Restrict blocks to S and complete each remaining two-point block to an arbitrary third S point. At most O(s) deleted/dummy-adjacent blocks because bounded dummy count and each dummy has (s''−1)/2 incident blocks. Total at most s''(s''−1)/6 = s²/6+O(s), all pairs covered. This avoids reliance on exact finite covering formula if any endpoint exception.

## 7. Interpretation and unresolved directions

The allocation mechanism exploits pure triple coverage savings by raising the number of (2,1) selected configurations when the large shore exceeds twice the small. In moderate asymmetry the mixed counts stay individually Mantel-minimal in leading order. Beyond n=2m, the larger-shore label coverage by the (2,1) family increases to n−3m/2 labels, allowing its leftover pure B pair covering to depend only on m. The other mixed count stays at its large-shore Mantel floor and covers every small-shore label.

The phase formulas are exact for any positive limiting aspect ratio and the uniform additive o(n²) statement covers all growth rates. An O(n) error uniform in highly unbalanced m is not established: in (2), selected mixed configurations may dominate themselves in a way that matters at subleading scales. Do not infer arbitrary shrinking-ratio second-order terms; the mn coefficient statement only when m≫sqrt(n). No exact finite domination numbers beyond source, no new named full conjecture, and no claim about k≥4. Ready for independent source/priority and math audit.
