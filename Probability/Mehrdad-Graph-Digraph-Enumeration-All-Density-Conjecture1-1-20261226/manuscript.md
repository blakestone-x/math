# All-density graph/digraph enumeration: removing both logarithmic losses in Mehrdad Conjecture 1.1

**Internally independently audited proof, 26 December 2026.** This resolves the exact main conjecture in Behzad Mehrdad, *Graphs versus loopless digraphs with a given degree sequence, and convergence of uniformly random graphs at every density*, arXiv:2611.02191v1 (1 Nov 2026), with two independent mathematical audits passing on the exact frozen 16,865-byte source SHA6701bd21910f5897a78ad832160e859f71a47510ce92b2f7d25f149cd161b51a; priority remains provisional. It also makes his stated conditional random-graph convergence theorem unconditional. We retain the source's exact trail-colouring bridge and parity switch, sharpen both counting losses, and give a self-contained classical last-exit-tree proof of the needed BEST bound.

## 1. Statement

Let d=(d_1,...,d_n) be a graphical sequence of nonnegative integers, n>=1, and M=(sum_i d_i)/2. Let G(d) count labelled undirected simple graphs on [n] of degrees d. Let D(d) count labelled loopless simple directed graphs with in-degree and out-degree both d at their respective vertices; reciprocal arcs allowed, parallel arcs prohibited. Then, with x=M/n,

(1)  G(d) >= sqrt(D(d)) [(1+2x)(1+4x)]^{-n}
             >= sqrt(D(d)) exp[-4n log(2+x)].

This includes isolated vertices. When M=0 both counts are 1. The second bound is precisely Conjecture 1.1 of the source (which assumes d_i>=1); the first explicit bound is slightly stronger than the constant-4 form. The inequalities are inequalities of real numbers, not asymptotic approximations. The constant 4 is not claimed optimal.

## 2. Two graphs versus directed transitions (source Lemmas 9.1 and 9.2)

Every directed graph D with in=out=d decomposes uniquely into an undirected graph H consisting of its reciprocal pairs (both directed arcs present), and an oriented graph O of its remaining single arcs. Thus H and O use disjoint unordered pairs. Put h_v=deg_H(v), c_v=d_v-h_v; O has in=out=c_v and no loops or reciprocal pairs. Fix a possible H for now.

A directed transition system T pairs each incoming arc at each vertex bijectively with an outgoing arc there. It decomposes the arcs into a permutation of arc labels, whose cycles are edge-disjoint directed closed trails. Repetitions of vertices within a trail permitted. Exactly F_c=prod_v c_v! systems exist, with 0!=1. Let t(T) count trails.

Say D is even if every nonempty weak component of O contains an even number of arcs. For any T whose individual trails have even length, alternately colour each trail red and blue, with two choices per trail. At each vertex, each arriving arc transitions to an opposite-colour departing arc, so its red and blue undirected degrees both equal c_v. Orientations can be forgotten and H included in both resulting undirected graphs. No duplicate edges arise since O has at most one arc per unordered pair.

Conversely, given an ordered pair (R,B) of edge-disjoint undirected simple graphs avoiding H, each of degrees c, pair each red incident edge with a blue incident edge bijectively at every vertex. Each resulting alternating trail has even length, and independently orienting every trail (two choices) reconstructs the directed O and its transition system and colours. These maps are inverse, including when closed trails revisit vertices: each edge's unique occurrence, local pairings and directed successors determine all these data. The case no arcs is the empty collection, with t=0 and one choice. Thus the exact count identity for fixed H is

(2) sum_{O} sum_{T: all trails even} 2^{t(T)}
       = sum_{(R,B)} sum_{T'} 2^{t(T')},

where T' ranges over alternating local transition systems, also F_c for each pair. The left counts O with degrees c avoiding H; the right counts precisely ordered pairs of full graphs whose intersection is H, after removing H.

For any fixed (R,B), choose its alternating transition system uniformly, i.e. independent uniform bijections at all vertices. Explore its trails, starting at an arbitrary unvisited edge with a chosen direction, traversing the locally paired edge on every arrival, stopping when the initial edge and orientation are recovered. Previously exposed pairings on a current trail cannot create a different closure because every edge has exactly two ends and the local pairings make a disjoint circuit decomposition. At each newly exposed pair at vertex v with k unmatched red and k unmatched blue incident edges, its mate is uniform among the k opposite-colour ends. Closing the current trail requires the unique starting unmatched end, if it is available at that vertex and of that colour; conditional probability at most 1/k. The values of k used at each vertex run from c_v to 1, regardless of the exploration order. If X is the indicator the current reveal closes a trail, then E[2^X | past]<=1+1/k. More formally, multiply the process by the inverses of these predictable factors: the running ratio is a nonnegative supermartingale, so E[2^t]<=prod_{v} prod_{k=1}^{c_v}(1+1/k)=prod_v(1+c_v). Consequently

(3) sum_{T'} 2^{t(T')} <= F_c prod_v(1+c_v).

This is exactly the source's Lemma 9.2, independently explained to specify its adaptive reveal.

## 3. First sharpening: a one-trail system in an even component via last exits

Let C be a nonempty weak component of an Eulerian oriented graph O. It is strongly connected: its condensation into SCCs would otherwise be a weakly connected acyclic digraph with a source having some outgoing but no incoming arc; summing in=out over that source yields a contradiction. Each vertex of C has c_v>=1. Fix a root w of C and a specific outgoing arc e0 of w. Choose one outgoing arborescence directed toward w: each v!=w has one chosen exiting arc and following chosen arcs eventually reaches w. Such a tree exists, e.g. choose an arc that decreases shortest directed distance to w.

For each vertex independently choose a linear order of its outgoing arcs, with the chosen tree arc last at every v!=w and e0 first at w. There are prod_{v in C}(c_v-1)! such collections. Start at w, repeatedly use the first as yet unused outgoing arc at the current vertex. The walk cannot get stuck away from w: used incoming minus outgoing is then one, and equality of total degrees guarantees an unused outgoing. If it stops at w before consuming every arc, unused arcs have balanced in/out at every vertex because the used walk is closed. Every vertex with any unused outgoing has its last outgoing arc unused, unless it is w (which has no unused outgoing when stopped). Follow the specified arborescence from such a vertex; each last-exit arc unused forces an unused incoming and therefore outgoing at its head. Eventually this reaches w, a contradiction. Hence the walk uses every arc exactly once and is one Euler circuit. It induces a directed transition system with one trail by pairing each entering arc with its successor in the cyclic walk, including the final arc with fixed e0.

Different order collections produce different transition systems: starting at e0 in the successor permutation recovers the entire Euler circuit, hence its outgoing order at every vertex. Consequently at least prod_{v in C}(c_v-1)! of the prod_{v in C}c_v! transition systems are single circuits. This is the lower-bound portion of the classical BEST theorem (de Bruijn, van Aardenne-Ehrenfest, Smith, Tutte); the proof above avoids requiring an external enumeration theorem or exact normalization.

If C has an even number of arcs, these single trails are even. For every even D, applying independently to each nonempty weak component and using the unique empty choice at vertices c_v=0 yields

(4) P_T(all trails even) >= prod_{v:c_v>0} c_v^{-1} >= prod_v(1+c_v)^{-1}.

Notice this applies without diameter, expansion, or maximum-degree assumptions. This improves the source Lemma 9.3 by spending no global inverse-swap factor per trail. Substituting (3),(4) in (2), retaining only even O on the left and 2^{t(T)}>=1, gives for fixed H

#(R,B) >= #even O / [prod_v(1+c_v)^2].

Sum over H, with c_v<=d_v; every ordered pair of graphs has exactly one intersection H, and every even directed graph has exactly one H. Let D_even(d) be the number of even directed graphs. Then

(5) G(d)^2 >= D_even(d) / prod_v(1+d_v)^2.

## 4. Second sharpening: component-local inversion of source parity switch

We now count a deterministic map from all directed D to even D. The number of arcs of the oriented part O is sum_v d_v-2|E(H)|=2M-2|E(H)|, even. Hence an even number of its weak components have odd arc counts. The nonempty weak components are Eulerian and strongly connected as above. Pair the odd components by deterministic rule, for example order by least vertex and pair consecutive; each odd component used once. For each paired components C_1,C_2 choose suitable oriented arcs a->b in C_1 and c->e in C_2. Cross unordered pairs between C_1 and C_2 can only be empty or reciprocal (otherwise O joins the components). We claim arcs can be chosen so cross pairs {a,e} and {b,c} have equal type (both empty or both reciprocal).

Indeed take Euler circuits (a_0,...,a_L=a_0) and (c_0,...,c_J=c_0) of odd lengths L,J, counting occurrences with multiplicity when vertices repeat, and let z_{ij} be 0 or 1 according as unordered cross pair {a_i,c_j} is empty or reciprocal (indices cyclic). If every pair of arcs were incompatible, z_{i,j+1}=1-z_{i+1,j} for every i,j. Thus z_{i+1,j-1}=1-z_{i,j}. Iterate LJ times; indices return and LJ is odd, impossible. Therefore at least one compatible pair exists. Select it by a deterministic ordering.

If both cross pairs are empty, replace arcs a->b,c->e by a->e,c->b. This preserves each in- and out-degree and creates neither repeated arcs nor loops. If both cross pairs reciprocal, replace the arcs b->c,e->a by b->a,e->c. The latter were absent since a->b and c->e belong to O, so again no repeats and degrees are preserved. In the reciprocal case the two original oriented arcs become reciprocal pairs, while the cross pairs become singly oriented a->e,c->b. Thus in both cases the resulting oriented part O' is obtained by deleting a->b,c->e and inserting a->e,c->b.

It has exactly one weak component on the union of the old C_1,C_2: cut the chosen arc out of an Euler circuit of each original component, leaving trails b to a and e to c through all remaining arcs; concatenate b to a->e to c->b. The resulting closed trail uses exactly their original total number L+J of oriented arcs, even. All other weak components of O are unchanged. Changes to H involve only vertices in this union. In particular, switches for distinct pairs of odd components act on disjoint vertex sets and can be performed in any order. The newly formed component is even and never used again. This is the switch of source Lemma 9.5, with the pairing made explicit.

For a fixed final even directed graph D', write C_1',...,C_s' for the nonempty weak components of its oriented part, with oriented arc counts m_1,...,m_s; s<=n and sum_i m_i<=2M. We reconstruct all possible preimages under the deterministic map by a decision made separately inside each final component. It was either unchanged, or produced by exactly one switch on two formerly odd components. In the latter case, identify the two newly oriented arcs a->e,c->b in that final component and record whether the original cross pairs were empty or reciprocal. At most 2m_i^2 choices suffice (even if the arcs were ordered; pairs sharing vertices can simply be discarded). In the empty-type inverse delete a->e,c->b and add a->b,c->e. In the reciprocal-type inverse delete b->a,e->c from their reciprocal pairs (leaving a->b,c->e singly oriented) and add b->c,e->a (making the cross pairs reciprocal). The inverse therefore specifies every affected directed arc of D, both singly oriented and reciprocal, and no other arc can have changed. Cross arcs outside a final component are untouched. A candidate inverse may be invalid, or not reproduce the deterministic choice, but this only overcounts. Each preimage is recovered by at least one set of local decisions. Consequently the maximum inverse multiplicity is at most

(6) prod_{i=1}^s (1+2m_i^2)
    <= prod_{i=1}^s (1+2m_i)^2
    <= (1+4M/n)^{2n}.

The last inequality pads to n components by m_i=0 and applies the arithmetic-geometric mean inequality to 1+2m_i; mean <=1+4M/n. This is precisely where the source's crude global inverse counting could cost an extra log n: different switches never need to be located in the same final component. Empty oriented component list yields multiplicity one.

Since every D maps to an even D' and (6) bounds its entire preimage, we have

(7) D_even(d) >= D(d) (1+4M/n)^{-2n}.

No integrality of a separate undirected construction needed; in fact if all d_i nonnegative integers with even sum and some such D exists, the switch and alternating colouring also show that d is graphical. The statement only needs the given graphical assumption.

## 5. Conclusion and consequences

Combining (5) and (7), then using prod_v(1+d_v)<=(1+2M/n)^n by arithmetic-geometric mean, proves the first bound of (1) upon taking square roots. Since for x>=0 both 1+2x and 1+4x are <=(2+x)^2, the claimed constant C=4 follows. This establishes the exact all-density conjecture.

For an entropy corollary use Mehrdad Theorem 6.1: for d with positive entries, if g*(d) is the maximum independent-edge entropy at expected degree d then
D(d) >= exp[2g*(d)] (7e)^{-n} prod_v(1+d_v)^{-1}.
Thus the exact identity G(d)=exp[g*(d)] pi(d) of his Theorem 4.2 yields
-log pi(d) <= n log(1+2M/n)+n log(1+4M/n)+(n/2)log(7e)+(n/2)log(1+2M/n)
= O(n log(2+M/n)).
Isolated vertices can be removed and entropy and counts are unchanged; if m<=n remain, m log(2+M/m)<=n log(2+M/n) since t log(2+M/t) increases for t>0 (derivative log(2+y)-y/(2+y)>0). This establishes the equivalent anti-concentration assertion in Theorem 6.2; reliance on source Theorem 6.1 is explicit. The graph-vs-digraph theorem (1) itself is elementary and independent of that analytic theorem.

For strictly graphical sequences as in source Corollary 10.4, let G_d be uniform over fixed-degree simple graphs and W* maximum-entropy independent-edge matrix. Put rho=2M/n^2. The source Theorem 10.3 states that if M/n->infinity and -log pi(d)=o(M), then normalized cut norm ||W_{G_d}-W*||_square/rho->0 in probability. The new bound gives -log pi(d)/M <= O(log(2+M/n)/(M/n))->0 for every diverging average degree. Thus source Corollary 10.4's conditional improvement now follows unconditionally. For completeness, conditional uniformity follows because edge odds factor as x_i x_j and graph mass depends only on d; for a fixed cut pair S,T each independent centered edge contributes coefficient 0,1 or 2 so variance <=4M, absolute bound 2. Bernstein at 2 epsilon M (0<epsilon<=1) gives failure probability <=2 exp(-epsilon^2 M/3); union over <=4^n cut pairs and divide by pi(d). For every fixed epsilon this tends to zero under the above hypothesis. No bounded-degree, tame, or positive-density hypothesis is introduced. We claim only convergence to its own maximum-entropy model, not every proposed asymptotic graph count or sparse limit in companion papers.

## 6. Source and priority scope

Primary source directly inspected 26 Dec 2026: https://arxiv.org/pdf/2611.02191 (v1). Conjecture 1.1 at PDF page 2, lines 65–68; definitions at page 1 lines 52–61. Source §9 Lemmas 9.1–9.2 state trail bijection and moment bound, Lemma 9.3 loses an additional log n using global swaps, Lemma 9.5 proves the compatible odd-component switch and counts inverse choices globally by M^2 per switch; §9.10(c) explicitly identifies global merge inverse cost as the source of extra log n. We credit these exact prior mechanisms, not claim them as new. The proposed distinct synthesis is the elementary BEST last-exit-tree bound in §3 and the disjoint-final-component inverse count in §4, which together eliminate both losses simultaneously. Source Theorems 4.2,6.1,6.2,10.3 and Corollary 10.4 are explicitly used only for consequences.

Indexed searches for exact source ID, title + BEST theorem, author + Euler odd-component comparison, and equivalent graph/digraph count conjecture on 26 Dec found source and generic indexes, no matching subsequent resolution. GitHub exact ID 2611.02191 returned no local files, which is a preliminary duplication gate. Direct current WRS source/title/author screening completed; no exact matching proof located, not a guarantee of priority. The author links 2026 companion preprints [11] *Open problems on graphs with a given degree sequence and on sparse graph limits* and [12] *Switchings, smoothing and swap dynamics for graphs with a given degree sequence*. Their exact public versions were not located; no external novelty assertion is made. Two independent mathematical audits passed on the exact frozen proof and prior source mechanisms are credited. Priority remains provisional. The component-local inverse count is separately machine-checked under explicit finite validity hypotheses, not the entire conjecture or BEST argument. No external peer review.
