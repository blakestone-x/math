# Exact fixed-cardinality inversion mixing on every simple base graph

## Gaussian cutoff for any diverging number of edges, finite-edge profile, and full ordinary-walk parity classification

Reviewed second version, December 25, 2026. The original exact mathematical source (27242 UTF-8 bytes; SHA-256 c9c40be69940d05cdbb2400346588b5a6c05ddb114070cbbf1a898a035fb982d) passed three internal mathematical reviews: fresh director and Geometry cold audits and a separate Taranenko2 audit disclosing authorship of the antecedent complete-graph theorem. Audit receipts: Ai-Fixed-K-All-Simple-Graph-Director-Independent-Cold-Audit-20261225.md, Ai-Restricted-Fixed-K-All-Simple-Graphs-Projected-Gaussian-Cutoff-Geometry-Independent-Cold-Audit-20261225.md, Ai-Fixed-K-All-Simple-Graphs-Projection-Entropy-Independent-Taranenko2-Audit-20261225.md. The status and minor cosmetic wording changed only. This is a companion to the fixed-k complete-tournament Gaussian cutoff proof, using its robust parity tester and additive high/low incidence estimate as prior input. We extend it to all simple graph orientations, regardless of density, and classify exact ordinary-walk periodicity. The source's separate full uniform-subset inversion walk on general digraphs, and graphs with repeated arcs, are not claimed resolved. No human expert or Lean verification claimed.

## 1. Exact setup and theorem

Let G_n be any deterministic simple graph on [n], n→∞. Set g=|E(G_n)|, m=binom(n,2), and fix k≥2 independent of n, with n≥k+2. An orientation of G is encoded by its edge disagreements with a fixed initial orientation in F_2^{E(G)}. Choose uniform k-subset X of all n vertices and reverse every G-edge with both endpoints in X. Thus one step adds the projection of the complete-graph clique vector v_X onto the coordinates E(G). We consider ordinary steps or the lazy variant (half no change, otherwise such a step). Put

    p=binom(k,2)/m = k(k−1)/(n(n−1)),    γ=2 ordinary or 1 lazy.

Every individual edge has probability p of being included in a uniform clique, whether or not G is complete. Let H_G be the subgroup spanned by these projected step vectors (the initial coset before translating to zero), on which the walk is irreducible; zero start entails no loss by translation symmetry. Denote uniform law on H_G by π.

**Theorem A (periodicity).** The ordinary walk on H_G is periodic precisely in the following cases:
* k≡2 mod4 and G is complete;
* k≡3 mod4 and the simple complement of G is bipartite.

In either case the period is exactly two, with the two cosets of the unique index-two character that is −1 on every step. In all other cases the ordinary walk is aperiodic (including the trivial one-state graph). Lazy walk always converges to uniform on H_G. We specify the starting-coset uniform reference π_t in periodic ordinary cases; otherwise π_t=π. The parity functional in the k≡3 case can be represented by the restriction to G of J+δ(S), where J is the all-edge vector of the complete graph and S is a bipartition side for the complement. Different choices give the same character on H_G.

**Theorem B (all graph families with g→∞).** For every deterministic graph sequence with number of edges g=g_n→∞, no other assumptions, every c∈R, and

    t_n(c)=floor[(log g)/(2γ p)+c/p],
    z=e^(−γ c)>0,

the TV distance to the prescribed reference satisfies

    ||Law(Y_(t_n(c)))−π_(t_n(c))||_TV → 2Φ(z/2)−1.         (1)

Here Φ is the standard normal CDF, and the theorem applies to mixed graph sequences whose periodic status changes with n, by taking appropriate π_t for each. This is sharp cutoff at log g/(2γ p), window order 1/p, and exact quantile

    t_mix(ε)= (log g)/(2γ p)
              − [γ^−1 log(2Φ^−1((1+ε)/2))]/p + o(1/p),
                  0<ε<1,                                  (2)

for the adjusted reference. In the ordinary periodic cases, along any such subsequence, the unadjusted distance to π at the same times tends to

    1/2 + (1/2)Φ(u)−Φ(u−z),  u=z/2−(log 2)/z, z=e^(−2c).  (3)

It never goes below 1/2 for that subsequence; full-uniform quantiles exist for 1/2<ε<1 and are given by the unique c solving (3)=ε.

These formulas require only g→∞, allowing g much smaller than n, forests, matchings, bounded-degree families, arbitrary hubs, dense and complete graphs. In particular no relation g/n→ρ or complement connectivity hypothesis is imposed.

**Theorem C (bounded-edge subsequences).** If g_n stays a fixed g_0≥1 on any subsequence, then H_G=F_2^{E(G)} and ordinary aperiodic eventually on that subsequence. For each s≥0 and t=floor(s/p), the limiting TV distance to full uniform is

    (1/2) E | Π_(i=1)^(g_0)(1+e^(−γs) ξ_i)−1 |,           (4)

where ξ_i are independent uniform signs. This is continuous and strictly decreasing in s from 1−2^(−g_0) to zero, so no sharp cutoff in the positive nontrivial bounded-edge case; scaled mixing quantiles follow by solving (4) for tolerance below the starting value. If g=0 the chain is identically one state. Arbitrary bounded or oscillatory g sequences can be read subsequentially. This completes the fixed-k orientation-walk extension to all simple base graphs at large n.

J. Ai, *Triangular cutoff threshold for the inversion walk on tournaments and the state space of restricted inversions*, arXiv:2603.01368v3, physical p14 §7(3), explicitly asks about extension to orientations of noncomplete graphs and repeated arcs. Our result answers the fixed-k simple-base graph part. His §7(2) complete-tournament fixed-k problem is the subject of the separately audited source companion, not counted again. The full uniform-subset version of §7(3) is different and remains outside our scope.

## 2. Complete-group Fourier input and projected characters

Let U=F_2^{E(K_n)}, H=span{v_X:|X|=k}; P:U→F_2^{E(G)} is restriction to G-edges, and H_G=P(H). Use F⊂E(K_n) as a Fourier character χ_F(y)=(-1)^{|F∩y|}. Define q(F)=Pr_X(χ_F(v_X)=−1) and η(F)=min(q(F),1−q(F)). Let K=H^⊥={F:q(F)=0}, and E={F:q(F)∈{0,1}} be the constant-on-step character subspace. (The symbol E here denotes a vector space; edge sets written E(G), E(K_n).) Let C be the complete cut space δ(S) and J the complete all-edge vector. The established state-space classification gives:

    k mod4       K                     E
       0         span(J)               span(J)
       1         C+span(J)             C+span(J)
       2         {0}                   span(J)
       3         C                     C+span(J).

For clarity the full complete graph ordinary walk has period two exactly when b=binom(k,2) is odd, i.e. k≡2,3 mod4, since the eigenvalues are 1−γq(F). In those two cases let H_t be its time parity coset under χ_J, and π_t^c uniform there; for lazy or ordinary with even b set H_t=H and π_t^c uniform on H. Put A=E for ordinary odd b and A=K otherwise. Orthogonal character basis on H_t identifies F modulo A with possible sign, choose representative of each class having minimal complete-edge cardinality (arbitrary tie choice). Denote its weight r. Their eigenvalue coefficients in the full walk from zero are (1−γq(F))^t, valid also in affine parity cosets because corresponding character is a real ±1 function.

The separately audited complete fixed-k proof supplies the following quantitative estimates for each fixed k, all sufficiently large n:
    
    d_eff(F)≥c_0 p r,   |1−γq(F)|≤exp(−γ d_eff(F)),        (5)

where d_eff=q for lazy and η for ordinary. Also if r≤δ²n² for small δ>0, define high-vertex set U_F={v:deg_F(v)>δ n}, high incident F_H, low remaining F_L, weights R=|F_H|, ℓ=|F_L|. Then

    |U_F|≤2R/(δn),   r=R+ℓ,
    d_eff(F)≥p[(1−C_1δ)ℓ+c_1R]                            (6)

for constants C_1,c_1>0 depending only on fixed k. These are Theorem companion's robust tester and sparse-character lemma, directly credited; they do not depend on G. The main new issue is counting only the projected characters at the much earlier possible time log g/(2γp), rather than applying complete-graph mixing as if g comparable n².

To specify exact scope of this input, the robust tester compares the parity on four k-sets sharing k−2 vertices, yielding rectangle test F_ay+F_az+F_xy+F_xz with probability of violation ≤4η; majority anchor triangle labels turn this into F within O_k(η n²) of a cut plus constant. For odd k that graph has constant clique parity; for even k hypergeometric one-hit/zero-hit bounds force a near-constant cut to have small side O_k(η n). Therefore dist(F,K)≤C_k n²q and dist(F,E)≤C_k n²η. For (6), F_H is minimum rep in its own A-coset by triangle inequality against F; thus q(F_H)≥c_0 pR on the sparse range (ordinary q<1/2 by union bound). Low-edge odd parity when sample avoids U_F has probability ≥pℓ(1−Cδ) by the pair-error inequality 1{Y odd}≥Y−2 choose(Y,2), low degrees≤δn, |U_F|≤2R/(δn) and r≤δ²n². High odd lies on event X hits U_F; interference by any low edge costs ≤pℓ |U_F|(k−2)/(n−2)≤Cδ pR. These disjoint hit/avoid contributions yield (6) with strictly positive high coefficient. Thus the estimates remain exact for every canonical representative even if its support is not contained in G. Every nonzero B∈A has support at least n−1 for large n (nonempty cut, complemented cut ≥m−floor(n²/4), or J).

## 3. Parity and density under projection

For ordinary walk on H_G, a nontrivial character with eigenvalue −1 exists exactly if some complete character supported on G is in E\K: every character of H_G extends to its ambient edge vector group, and pulling it to H gives the complete character supported on G. This yields Theorem A immediately. If k≡0,1, E=K no periodicity. If k≡2, E\K={J}, supported on G exactly if G=K_n. If k≡3, E\K=J+C, so a member is supported on G iff its restriction to the complement \bar G vanishes, i.e. every complement edge belongs to cut δ(S), exactly the bipartite condition (components may be colored independently). Distinct characters in E\K represent the same nontrivial character on H, hence on H_G if it factors. A finite abelian group walk with all nontrivial absolute eigenvalues<1 is aperiodic; if one eigenvalue −1 then period two because no other roots of unity possible among real eigenvalues. Equivalently two successive equal steps return to zero, so period divides two in nontrivial group. The one-state case is aperiodic.

The pushforward of full complete reference π_t^c is exactly the prescribed π_t on H_G. In the complete ordinary period-two case, if parity factors through P, the image of H_t is the corresponding parity coset. Otherwise the kernel of P|H contains a vector of odd parity: for if all kernel vectors were even then χ_J would define a character on H_G by taking any preimage, i.e. factor through P. With an odd kernel element, every projected point has a preimage of each parity. Thus P(H_t)=H_G and uniform pushes to its uniform law; fibers of a surjective affine linear map have equal size. Other cases immediate from uniform projection. In particular an aperiodic projected walk can descend from a periodic complete one with no parity contamination.

Write f_c for full time-t density relative to π_t^c, and f_G for projected time-t density relative to π_t. Both exist (support lies on its prescribed coset). Its pullback satisfies f_G(P(y))=E_(π_t^c)[f_c | P(y)], and TV distance to π_t is half the L¹ norm of that pullback minus one, since pushforward reference is π_t. For Fourier on complete H_t, the pullback functions span exactly the characters whose coset F+A has some representative supported entirely on G. Indeed all such characters clearly factor through projection up to constant phase, since A characters are constant on H_t. Conversely any character of the image affine coset extends (after translation to its subgroup) to a character of F_2^{E(G)}; these characters form an orthogonal basis of image functions, so pullbacks span those classes. Conditional expectation is orthogonal projection onto this space. Accordingly all selected canonical representatives F of projected characters keep the same coefficient (1−γ q(F))^t in the pullback expansion; all others vanish. Constants remain one. For any such canonical F of weight r we have r≤g because that coset has a representative supported on G.

Let O=E(K_n)\E(G), the nonedges, with spanning forest T_O of the complement \bar G (at most n−1 edges, including isolated vertices). For every selected canonical rep F, its outside pattern F∩O equals the restriction to O of some A-vector (because F plus that vector is supported on G). In the cut-space cases this is a cut on the complement graph, or complemented cut, depending on A. Given the flag specifying whether J added and the bits of F on T_O, the entire outside pattern is determined: any cut on a graph is determined by its edge crossing values on a spanning forest (propagate vertex colors in each component), and for complemented cut first flip all forest bits. For A={0} or span(J) the same conclusion holds trivially (forest bits redundant; at most one flag). We will exploit this polynomial restriction on outside patterns both for entropy and low-weight terms.

## 4. Sharp projected entropy bounds

We count chosen canonical representatives, using their outside restriction and r≤g. Let Q=g+|T_O|≤g+n. There is an absolute factor at most two for the flag (at most one if A does not include both possibilities). A pattern of total weight r is determined by its bits on G∪T_O and that flag. At most r ones lie in this recording set, so number of such representatives is at most

    2 Σ_(j=0)^r binom(Q,j) ≤ 2 (2Q)^r/r!,                (7)

since Q≥r, sequence Q^j/j! increases to j=r, and r+1≤2^r for r≥1 (r=0 also fine). We use this only when g≥n/3, giving Q≤4g. 

In sparse decomposition (6), high vertex choice h≤2R/(δn), choice of its incident edge pattern (all complete edges) in at most n^h 2^(hn) ways, and summing possible h yields exp(C_2R/δ) as in the complete proof. For each choice fix full high-edge pattern F_H. The remaining low edges in recording set G∪T_O not incident to U_F include at most ℓ ones. Those bits together with F_H bits on that set and the flag determine F uniquely by the outside-pattern property. Therefore for g≥n/3,

    #{F with given (ℓ,R)} ≤ 2 exp(C_2 R/δ)(8g)^ℓ/ℓ!.     (8)

Indeed use Σ_{j≤ℓ}binom(Q,j)≤(2Q)^ℓ/ℓ!, since ℓ≤r≤g. This counts upper bounds, regardless of whether arbitrary bit choices yield valid minimum representatives. The high choice when R=0 has only U_F empty and no incident edges, factor exp(0)=1. No complement density needed.

For g<n/3 and n sufficiently large, every selected canonical rep actually lies in G. To verify this, if a complete cut δ(S) is nonzero, its restriction to O has size at least n−1−g>g. A complemented cut has complete size at least m−floor(n²/4), so its restriction to O has size at least m−floor(n²/4)−g>g for large n; the same inequality for J. Since any projected representative F has total size r≤g, the outside pattern must be empty. (A=0 is immediate.) Thus (7)–(8) are valid with the same displayed upper bounds for all g: in this sparse base case simply count inside edges choose(g,r), or choose(g,ℓ) after high pattern fixed. Crucially the entropy scale in the low part is always g, not m.

## 5. Uniform Fourier tails at log g cutoff window

Take g→∞, fixed c, t=t_n(c). Then

    2γ t p=log g+2γ c+o(1),                               (9)

and t=O_k(n² log g). Choose δ=A_0/log g with fixed large A_0 depending only on k, so all required smallness bounds eventually hold. For representatives r>δ²n², (5),(7),(9) give squared coefficient ≤exp[−c_0 r(log g+2γc+o(1))] and count ≤2(8e g/r)^r. Since g≤m, log(8e g/r)≤O(log log g) here, using r>δ²n². Thus the sum over dense reps tends to zero as log g→∞; explicitly for large n each weight contribution ≤2exp[−(c_0/2) r log g], and summing the geometric tail (or all r≥1) gives o(1). If no reps satisfy dense range the sum is zero.

For sparse r≤δ²n², (6),(8),(9) bound contribution of parameters (ℓ,R) by

    2 exp(C_2R/δ) (8g)^ℓ/ℓ!
       × exp[−(log g+2γc+o(1))((1−C_1δ)ℓ+c_1R)].

Since δ log g=A_0, choosing A_0 with C_2/A_0<c_1/4 makes this at most

    2 exp(K_c ℓ)/ℓ! × g^(−c_1 R/2)                        (10)

for large n, with K_c finite depending on fixed c,k. This follows by comparing coefficients of R log g, and for ℓ cancel the log g factor with low count, leaving log8+C_1A_0−2γc+o(1). The high-tail R≥1 sum tends to zero by geometric series in g; summing ℓ≥0 exponential series finite. On R=0, ℓ=r and factorial bound. Hence for fixed integer L,

    limsup_(n→∞) Σ_(projected canonical F: |F|>L)
                   |1−γq(F)|^(2t)
             ≤ 2 Σ_(r>L) exp(K_c r)/r! →0 as L→∞.         (11)

This proves the correct Fourier tail for any diverging g, even g arbitrarily slowly growing, without assuming the full complete walk near its own cutoff at time t.

## 6. Low-weight outside patterns are negligible

The main coefficient count at bounded r comes from representatives entirely in G. We show for every fixed integer r≥1 that the number of projected canonical reps of weight r having at least one outside edge is o(g^r). 

If g/n→∞ along a subsequence, a pattern with outside weight h≥1 is determined by flag and its forest bits, at most h of which are one. Thus the number of possible outside patterns of weight h is ≤2 Σ_(j≤h) binom(n−1,j)=O_r(n^h); possible inside patterns of weight r−h at most g^(r−h). Summing h=1,...,r gives O_r(g^r Σ_(h=1)^r (n/g)^h)=o(g^r). We do not assume that every allowed bit pattern can be extended; only an upper bound.

If g/n stays bounded along a subsequence, say g≤B n, complemented-cut outside patterns or a nonzero restriction of J cannot have bounded size: their sizes at least m−floor(n²/4)−g or m−g, both diverge. Only cut outside patterns remain (or none). If a cut has outside size ≤r and its smaller side S has cardinality h≤n/2, then h(n−h)≤g+r, hence h≤2(g+r)/n=O_B,r(1). For every vertex v∈S, at most r of its cross edges can be nonedges of G, so deg_G(v)≥n−h−r≥n/2 for large n. The set of vertices with G-degree≥n/2 has size ≤4g/n≤4B by summing degrees. Thus all possible smaller sides lie inside a fixed-size set, giving O_B,r(1) outside patterns of size≤r on this sequence. An outside weight h≥1 then leaves at most g^(r−h) inside choices, total O_B,r(g^(r−1))=o(g^r). This also covers g=o(n) without relying on any stronger connectivity claim. Every subsequence has a further subsequence with g/n bounded or tending to infinity; the o(g^r) assertion follows for the full sequence.

Every r-edge subset F of G with r bounded is itself the unique canonical representative of its projected class for n large: any different representative of no larger weight differs by a nonzero A-vector of size≤2r<n−1. Thus all the usual low-weight inside characters are present with no ties.

## 7. Inside Hermite likelihood and exact Gaussian profile

For every fixed r and any complete r-edge set F, inclusion-exclusion gives q(F)=rp+O_(k,r)(n^−3) uniformly. Expected sampled count rp and difference from odd-parity probability is at most twice expected pair count; pair inclusion probabilities bounded O_k(n^−3). At fixed r all eigenvalues positive for large n. With θ_n=(1−γ p)^t, (9) and p²t→0 imply

    √g θ_n→z=e^(−γ c),
    (1−γ q(F))^t=θ_n^r (1+o(1))                           (12)

uniformly at each fixed r, since the log difference from r log(1−γp) is O_(k,r)(n^−3) and t=O(n² log g)=O(n² log n). Therefore the sum of squared Fourier coefficients at fixed r from outside patterns is o(g^r)×O(g^−r)=o(1), by §6. For inside patterns coefficient replacement θ_n^r causes squared L² error o(1) by choose(g,r) θ_n^(2r)=O(1). Parseval in complete reference π_t^c, restricted to projected pullback characters, now yields

    lim_(L→∞) limsup_(n→∞) ||f_G(P(y))−P_(n,L)(y)||_2=0,
    P_(n,L)= Σ_(r=0)^L θ_n^r Σ_(F⊂E(G), |F|=r) χ_F(y),   (13)

using tail (11). Norm measured under π_t^c, equivalently π_t for pullback functions. This is the key projection adaptation; it does not simply substitute g for m in the full-chain theorem.

For the reference signs ξ_e=χ_{ {e} } on e∈E(G), every fixed subset of h distinct edges is independent fair signs for large n, because no nonzero complete A-vector has ≤h edges. This remains true on affine parity cosets by character orthogonality; there is no assertion of global independence of edge coordinates on the constrained reachable group. Thus Z_n=g^−1/2 Σ_(e∈E(G)) ξ_e ⇒ standard normal with convergence of all fixed moments: each moment eventually agrees with the independent-sign sum, and g→∞. 

The degree r inside sum in (13) is the elementary symmetric function E_r(ξ). Newton identities r E_r=Σ_(j=1)^r (−1)^(j−1)E_(r−j)P_j with P_j=g for even j and P_j=√g Z_n for odd j, after division by g^(r/2), show inductively that g^−r/2 E_r(ξ) jointly converges for finite degree range to H_r(Z)/r!, where H_r are probabilists' Hermite polynomials (only j=1,2 terms survive). By (12), P_(n,L)⇒Σ_(r≤L) z^r H_r(Z)/r!. Its L² norm bounded uniformly at each fixed L by orthogonality: squared norm Σ_(r≤L)choose(g,r)θ_n^(2r). The Gaussian Hermite generating identity and orthogonality give L² convergence of the limiting partial sums as L→∞ to exp(zZ−z²/2). Consequently (13), fixed-L convergence and uniform integrability give

    (1/2) E_(π_t) |f_G−1| → (1/2)E|exp(zZ−z²/2)−1|
                         = 2Φ(z/2)−1.

Here the first expectation is equivalent on complete pullback, and passage between likelihoods uses ||f−1|−|g−1||≤|f−g|, L² bound implies L¹. The Gaussian equality is TV between standard normal and its mean-z shift; their densities cross at z/2. This proves (1). 

If projected ordinary walk is periodic (Theorem A), its full law π is half π_t on its support, and full TV is 1−E_(π_t)min(f_G,1/2). The same Lipschitz and truncation argument gives 1−E min(exp(zZ−z²/2),1/2), which equals (3) by breaking at u and exponential normal tilt. Derivative in z equals φ(u)/2>0 (use φ(u−z)=φ(u)/2, φ standard normal density), limits 1 as z→∞ and 1/2 as z→0. This confirms unadjusted obstruction and intermediate quantiles. If projected aperiodic, even if the complete walk periodic, π_t already equals stationary full π by §3; no spurious period floor.

TV contraction under the transition, which sends uniform on its appropriate parity coset to next uniform, gives monotonicity for all stated references; full uniform stationary also contracts. Continuous strictly decreasing profile in c from one to zero (or one to half) and bracketing with t(c±δ) for each fixed δ>0 give exact formula (2) or corresponding unique full-distance quantile. Ratio of cutoff location to window (log g)/(2γ)→∞, proving sharp cutoff. This completes Theorem B.

## 8. Bounded-edge case

Suppose along a subsequence g_n=g_0≥1 fixed. For n large, no nonzero complete K or E-vector can be supported on ≤g_0 edges, since every such nonzero vector has size at least n−1. Thus every edge-coordinate character supported on G is nontrivial on reachable H_G unless it is empty, proving H_G=F_2^{E(G)} by duality, and ordinary −1 characters absent, hence aperiodic. (The graph itself may vary; coordinates always g_0.) At t=floor(s/p) for fixed s≥0 and fixed r≤g_0, the inclusion-exclusion estimate in §7, namely q(F)=rp+O_(k,g0)(n^−3), gives coefficient tending to e^(−γ s r), including s=0. There are only 2^g_0 characters, so the exact finite Fourier sum converges uniformly on the reference sign space to Π_i(1+e^(−γs)ξ_i). This is the density of independent biased signs relative to independent fair signs. TV gives (4).

At s=0 this density represents all plus signs and TV 1−2^(−g_0); at s→∞ it tends to 1 hence TV→0. Continuity follows finite sum. Strict decrease for finite s follows also from semigroup: the independent sign process with biases e^(−γs) is the product continuous-time two-state sign-flip chain. For any positive elapsed time, its matrix has strictly positive transitions, so it strictly contracts TV toward uniform for every nonzero signed probability difference (e.g. all positive and negative parts have common overlap after applying such a positive matrix). Thus for every tolerance in (0,1−2^(−g_0)) the scaled mixing time p t_mix converges to the unique finite s solving (4), by bracketing. Distinct such tolerances have distinct positive scaled limits, precluding sharp cutoff with shrinking relative window. For tolerances≥starting TV mixing time zero. The empty graph is trivial. This proves Theorem C.

## 9. Primary source and prior scope

[1] J. Ai, *Triangular cutoff threshold for the inversion walk on tournaments and the state space of restricted inversions*, arXiv:2603.01368v3, https://arxiv.org/pdf/2603.01368v3. Theorem1.4 gives the complete restricted-inversion state-space subgroup. Proposition6.2 gives classical lazy k=2 hypercube. Physical p14 §7(2) explicitly asks fixed-k tournament restricted walk mixing and cutoff; §7(3) explicitly raises other digraph families including orientations of noncomplete graphs and repeated arcs. Our result is the fixed-k restriction extension for simple graph orientations. The unrestricted uniform-subset version and repeated arcs are not addressed, and the graph may be arbitrary deterministic but k fixed.

[2] The independently internally audited companion *Exact Gaussian cutoff profiles for every fixed-cardinality tournament inversion walk*, exact first mathematical source SHA256 0a7f8b2d05e6aee3bfa5c9171147269631fbb4e79cc6101c97d094c6096c8230, establishes complete graph robust parity expansion, additive high/low incidence estimate, and Hermite Gaussian profile, including all ordinary parity cases. Different author (present author independent cold auditor); input estimates (5)–(6) are explicitly credited. We use them for projected characters and add complement-spanning-forest entropy bounds, low outside pattern negligibility, and exact general parity classification. The complete case and classical hypercube are prior specializations, not newly counted.

[3] N. Alon, E. Powierski, M. Savery, A. Scott, P. Wilmer, *Invertibility of digraphs and tournaments*, SIAM J. Discrete Math. 38 (2024), 327–347. Original inversion operations and distance questions. [4] Classical Fourier analysis of finite abelian walks, hypercube cutoff, and Hermite normal likelihood expansions are established tools, not novelty claims.

Independent direct WRS supplemental catalogue search (12,447 works) returned zero for “restricted inversion walk arbitrary graphs”, “inversion walk arbitrary graph cutoff”, “clique flips random walk graph”; “fixed k inversion graph Gaussian cutoff” one unrelated weak rectangulation paper. Exact source ID already checked for complete fixed-k companion and no matching external prior found there. This extension was specifically checked against our own complete-tournament source; no duplicate claim. Conventional direct indexed primary query verifies open §7(3) and adjacent complete walk literature. Internal repository targeted arbitrary-graph inversion walk queries returned only broad unrelated entries; no exact new projection counterpart found. An auxiliary finite parity checker, Ai-All-Simple-Base-Graph-Projected-Parity-GF2-Elimination-Checker-20261225.js (1374 bytes, SHA-256 7a9b9afd8e8117a6b007cffdb8e83d8ef15b8c5c2c7ced82b4e2e14376041cfa), solves all projected generator character equations over F₂ for every simple base G with 4≤n≤6 and 2≤k≤n−2. Actual output 100416 cases, zero parity mismatches. This is a finite parity check only, not asymptotic verification. Priority remains provisional, with no human-expert acceptance or formal machine verification claimed. All mathematics concerns a finite-state combinatorial walk, arbitrary simple graphs, and fixed k; no physical-system claim.
