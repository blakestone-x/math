# Exact fourth collision threshold for random-walk graph reconstruction with arbitrary iid palettes

28 December 2026. Two independent cold internal mathematical/source audits passed. Historical priority remains provisional. This is a prior-aware extension of Tuan-Minh Nguyen, Graph reconstruction from the colours observed along a random walk, arXiv:2612.09407v2 (17 Dec 2026), https://arxiv.org/html/2612.09407v2, which already resolves the original Benjamini–Kozma–Lovász–Romik–Tardos 2006 problem for equal probabilities. We use Nguyen's deterministic good-colouring reconstruction Proposition 2.2 and four-vertex switching family §§3.1–3.3 in their full scope. No claim to first original 2006 problem resolution. The new theorem replaces the number of colours by the fourth collision probability, for unrestricted triangular arrays of iid palette laws. It includes arbitrarily dominant atoms, uneven and countably infinite palettes, and the minimax impossibility limit.

## 1. Statement

For each n let p=(p_a) be an arbitrary probability mass function on a finite or countably infinite alphabet A (which may vary with n). Independently across vertices of an unknown connected simple n-vertex graph G and independently of a simple random walk started at an arbitrary vertex rho, assign vertex colours with law p. Observe only the infinite colour trace Y_0,Y_1,..., and know n. As in Nguyen Definition 1, reconstruction is a measurable, possibly randomized rule from that trace to an isomorphism class of connected simple n-vertex graphs. Write R(n,p) for the infimum, over such rules, of the supremum of the error probability over G and rho. Put S_j=sum_a p_a^j for j>=1 and eta=n^4 S_4.

Then, for arbitrary sequences of such palettes:
* R(n,p)->0 if and only if eta->0.
* R(n,p)->1 whenever eta->infinity.
* For every epsilon>0, inf R(n,p) over eta>=epsilon is bounded away from zero for sufficiently large n, with a constant depending only on epsilon.
* There are absolute constants C,c>0 such that, for sufficiently large n,
  R(n,p)<=min(1,C[n q^{1/3}+sqrt(eta)+eta]), where q=S_4, and
  R(n,p)>=c/[1+sum_{r=1}^4 eta^{-r/4}].

In particular m_eff=S_4^{-1/3} is the exact effective palette size: consistent worst-case reconstruction holds exactly when m_eff/n^{4/3}->infinity; vanishing worst-case success holds if m_eff/n^{4/3}->0. For a uniform m-colour distribution S_4=m^{-3}, recovering Nguyen's theorem, not a new theorem in that case. No claim of exact minimax risk in a finite critical window.

## 2. Collision calculus

Let q=S_4>0. By log convexity of moments of the random variable p_A where A has distribution p, S_2<=q^{1/3}, S_3<=q^{2/3}. Also for j>=4, l^j norm <= l^4 norm, so S_j<=q^{j/4}. These inequalities apply to countably many colours by the usual monotone/integral versions of Holder. A fixed set of j distinct vertices is monochromatic with probability S_j. Disjoint sets of vertices generate independent events, without any uniform-colour assumption.

## 3. Good colourings: all nonuniform dependencies

Precisely the deterministic conditions in Nguyen Definition 2 (lines 119–136 of HTML v2) are used:

(i) every used colour has multiplicity at most 3;

(ii) there is an edge joining vertices each of singleton colour; every vertex has at least one neighbour-colour occurring exactly once among its neighbours;

(iii) for every distinct same-colour pair u,v, there is a singleton-colour vertex outside the pair adjacent to at least one of them; if they have equal neighbourhoods restricted to singleton-colour vertices, the symmetric difference of their neighbourhoods outside the pair has size at most one;

(iv) for every monochromatic triple T, each vertex in T has a neighbour outside T; every nonempty neighbour-intersection pattern with T realized by a vertex outside T is also realized by a singleton-colour vertex outside T.

We independently bound failure, choosing all fixed neighbours and witnesses from the uncoloured graph before colour sampling. All bounds uniform in the graph.

(i) union bound <=n^4 S_4.

(ii) choose one fixed edge. Either endpoint having another vertex of its colour has probability at most 2n S_2. For a vertex of degree one the second property is automatic, degree two failure probability S_2. At degree >=3 choose three distinct neighbours. If monochromatic, probability S_3. If precisely two have equal colours, the remaining colour needs an additional occurrence at a fourth neighbour for failure; three choices of pair and at most n extra neighbours, probability at most S_2^2 for each disjoint pair of equalities. If all chosen colours distinct, for failure each must be repeated by one of three further distinct neighbours, probability S_2^3 per ordered choice. Sum over vertices:
  failure(ii)<= C[n S_2+n S_3+n^2 S_2^2+n^4 S_2^3].

(iii) For a fixed pair u,v with at least two vertices in the union of its outside neighbourhoods, choose two such vertices x,y. If its first condition fails, the colour of u equals that of v and both x,y have non-singleton colours. Likewise if the symmetric difference has at least two vertices, choose x,y from that difference; under the same-colour and singleton-neighbourhood equality premises both necessarily have non-singleton colours. We bound these events with x,y prechosen per pair and distinct from u,v.

If x,y have equal colours, this event has probability S_2^2 by disjointness from the pair. Otherwise select one duplicate partner x' for x and y' for y. These two partners are distinct, outside {x,y}, and cannot both belong to {u,v} because u,v are required to have the same colour while x,y have different colours. If neither belongs to {u,v}, the six distinct vertices give three independent pair equalities with probability S_2^3; there are at most n^2 ordered selections. If exactly one belongs to {u,v}, the equality classes have sizes three and two on disjoint vertex sets, probability S_3 S_2; at most 4n selections. Thus the bound, after summing both witness choices and all u,v, is C[n^2 S_2^2+n^3 S_3 S_2+n^4 S_2^3]. This avoids conditioning on the values of a monochromatic pair, which would bias the palette.

It remains for the first condition to handle pairs with exactly one outside neighbour x; at least one outside neighbour exists by connectedness and n>=3. Adjacent u,v then have degrees <=2, there are at most n such edges, and monochromatic probability S_2. Nonadjacent u,v are leaves with common neighbour x.

Write L_x for the leaf-neighbour set of x and s_x=|L_x|, sum_x s_x<=n (each leaf has unique neighbour). Need to bound probability that x has non-singleton colour AND L_x contains a monochromatic pair. Union over a duplicate partner z !=x for x. Split into two cases:

(A) There is a monochromatic pair entirely in L_x \ {z}. The event that this set contains a monochromatic pair is independent of the colours of x,z, even if z does not belong to L_x. Thus for each z probability <=S_2 min(1,s_x^2 S_2), yielding at most n S_2 min(1,s_x^2 S_2) for all z. Summing x and using min(1,t^2)<=t gives <=n^2 S_2^{3/2}.

(B) A monochromatic pair in L_x involves z. In that case x,z and the other leaf have one common colour, probability S_3 for each ordered choice (<=s_x^2). Summing x gives <= n^2 S_3.

These cases cover all failure events, including when there are multiple possible partners and when a hub's colour is biased toward the observed leaf colour. Altogether
 failure(iii)<=C[n S_2+n^2 S_2^2+n^3 S_3 S_2+n^4 S_2^3+n^2 S_2^{3/2}+n^2 S_3].

(iv) First property: choose one neighbour per vertex before sampling. At most n(n-2) triples contain a vertex and its chosen neighbour; bound n^2 S_3. For a fixed triple T choose at most one outside representative vertex x for each distinct nonempty subset of T appearing as a neighbour pattern, at most seven. Failure of second property implies that T is monochromatic and some chosen x has duplicate partner z. If z belongs to T there are <=3 choices, making four distinct monochromatic vertices, probability S_4. Otherwise there are <=n choices, giving disjoint triple and pair classes, probability S_3 S_2. The union bound is
 failure(iv)<=C[n^2 S_3+n^3 S_4+n^4 S_3 S_2].

Combining and using q<=1 and n>=3 yields a uniform bound C[n S_2+n^2 S_2^{3/2}+n^2 S_3+n^4(S_2^3+S_3 S_2+S_4)]. Since eta=n^4 q, these terms are bounded by C[eta^{1/3} n^{-1/3}+sqrt(eta)+eta^{2/3} n^{-2/3}+eta].
Since n^2 S_3<=sqrt(eta) (q<=1), the asserted finite-sample upper bound follows. All terms tend to zero if eta->0.

## 4. From good colouring to measurable recovery, unlimited trace

Nguyen Proposition 2.2 is deterministic: if G is connected simple n>=3 and the colouring is good, the exact stationary frequencies of words of lengths one through four determine its uncoloured isomorphism class. No conditional distribution of colours appears in its deterministic proof. The source may assume finite alphabet but an assignment on n vertices uses at most n colours. When comparing two candidate assignments over a countable alphabet, their union of used colours is finite; apply the identical deterministic statement on that finite alphabet.

For fixed graph, fixed assignment and arbitrary start, finite irreducible Markov-chain ergodic theorem on overlapping vertex words gives convergence of these frequencies almost surely. Periodicity does not obstruct time averages. Countably many colour words of lengths <=4 permit a simultaneous probability-one event. Candidate graphs/assignments on fixed labeled n vertices form a countable set even for countable alphabets. Enumerate them and take first good assignment matching all stationary frequency limits, when one exists; all such candidate graphs are isomorphic by the prior proposition. This is measurable (countably many measurable tests). On a good actual assignment, the correct graph is a candidate and the rule succeeds almost surely. This proves the upper bound uniformly over G and starting vertex. The rule itself need not know p, only n and its alphabet.

## 5. Arbitrary palettes: common law and overlap variance

Use Nguyen §3.1 graph family G_t with a common hub starting vertex rho, index set T_n containing Theta(n) consecutive integers, and distinct nonisomorphic G_t. For either sign, an admissible switching set S consists of one signed vertex from each of four types. Every type/sign pool has size >=c n uniformly in t. Switching a monochromatic plus set S on G_t gives G_(t+1), up to an isomorphism fixing rho which maps S to any prescribed minus set S' of G_(t+1); the conditional law of its observed colour trace agrees before and after switching. These deterministic and distributional facts are exactly the source §3.2.1–3.2.2 construction: fixed colouring equality of trace laws (Eq.(14)), common conditional law after isomorphism (Eq.(17)). They require iid colour assignment, preserved under every vertex isomorphism, and condition only that all four colours coincide. The common conditional colour has arbitrary tilted law p_a^4/S_4; it is identical on both sides, not assumed uniform.

For sign and t, let Z count monochromatic admissible sets. E Z=|\mathcal S| q. Tilt the full colouring-and-walk measure by Z/E Z. Its trace law is the average of the conditional trace laws over admissible S, by expanding Z; all sets have the same conditioning probability q. Thus neighboring graphs have equal tilted trace laws for the respective signs.

Choose S,S' uniformly independently from the same collection, independently of colours, and R=|S intersect S'|. Exactly as source §3.2.3, matching r specified types has probability <= (C/n)^r. Hence P(R=r)<=C_r n^{-r} for every r. For R=0 the joint monochromatic probability is q^2 by independence. For r>=1 the union must be monochromatic, probability S_(8-r). Thus
 Var(Z)/(EZ)^2 = sum_{r=1}^4 P(R=r)[S_(8-r)/q^2-1]
 <= C sum_{r=1}^4 n^{-r} q^{-r/4}
 = C sum_{r=1}^4 eta^{-r/4}.
Unlike the uniform palette, the r=1 term need not vanish. Our use of S_(8-r)<=q^{(8-r)/4} controls it without restrictions on p_max. All these moments exist even with countably many palette atoms (Z is finite).

Now write mu_t for the genuine trace law and nu for common tilted law of two neighbors G_t,G_(t+1). For any reconstruction rule (allowed independent randomization) let f_t(y) in [0,1] be the probability assigned to class [G_t] at observed trace y. Since class labels differ, f_t+f_(t+1)<=1. Therefore sum of the two tilted failure expectations >=1. For each, Cauchy–Schwarz under its full genuine measure gives tilted failure <= [(E Z²/(E Z)^2) * genuine failure]^{1/2}, using (1-f_t)^2<=1-f_t. Hence worst genuine failure is at least
 [4(1+C sum eta^{-r/4})]^{-1}.
This gives uniform positive obstruction whenever eta bounded below and proves necessity of eta->0 for consistency.

If eta->infinity, trace-law TV between genuine and tilted measures is <=(1/2)sqrt(Var(Z)/(EZ)^2)=o(1), uniformly in t and sign (data processing for TV from full measure or direct centered Cauchy–Schwarz). By the common law, genuine adjacent trace laws differ by o(1) in TV. Pick L fixed consecutive t (possible for every fixed L for sufficiently large n). Triangle inequality makes all L genuine laws o(1) from the first. On any observation sum of L success assignment probabilities <=1. Thus mean genuine success <=1/L+o(1), and some graph has failure >=1-1/L-o(1), uniformly over rules. Let L->infinity after n. This proves R->1.

## 6. Priority and exact distinction

Primary source arXiv:2612.09407v2 abstract/Thm1.1, §§2–3 and direct Lean source https://github.com/tuan-minh-nguyen/Graph-Reconstruction, credited completely. Source itself is already the first question answer in its uniform palette context as far as we rely on it; no first claim here. aiXiv https://aixiv.online/abs/2612.02817 records same author proof, no new variation. Current indexed own repo at 6e93c49 exact source ID returned zero. Direct live WRS archive (13,686 papers) exact ID 0, graph reconstruction random walk 0, and Diderot (330 papers) ID/graph reconstruction 0. Conventional current source and nonuniform palette searches only returned the Nguyen uniform paper/card and its mirrors. These screens are not exhaustive and do not establish priority. No external acceptance, no claim to Lean formalization of this extension; source's deterministic theorem already has its own formal proof. New ingredients are the exact fourth-Renyi collision threshold and nonuniform collision bounds, especially the size-biased hub duplicate event and r=1 overlap term.
