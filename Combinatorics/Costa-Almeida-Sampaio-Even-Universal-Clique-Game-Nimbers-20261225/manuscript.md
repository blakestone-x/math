# Even universal cliques preserve induced-path convexity game nimbers: diameter two is sufficient and best possible for Costa–Almeida–Sampaio's hull-game hardness

Mathematical proof, independently checked by two internal reviewers, December 25, 2026. Not formally verified or externally peer-reviewed. The current source E. Costa, L. Almeida and R. Sampaio, arXiv:2609.30302v5, *Hull Games of Induced Path Convexities in Graphs*, §8 fourth question, explicitly asks whether normal monophonic and ℓ_k (k≥3) hull game PSPACE-hardness already holds at diameter two. Answer: yes, by a nimber-preserving graph join with two universal vertices. The original arbitrary-graph and diameter-three PSPACE-hardness is their Theorem 1 (with ℓ₂ diameter two and all misère cases already prior). No new proof of that base result is claimed. The universal-clique lemma applies equally to interval games, but does not establish their currently open arbitrary-graph hardness.

## 1. Exact graph and game definitions

Let G be any finite simple graph and k≥2 an integer, or k=∞ for the monophonic case. For a vertex set S, I_G(S) includes S and all vertices lying on induced paths of at most k edges (all induced paths if k=∞) with endpoints in S. Its iterated closure H_G(S) is the hull. The source's normal closed interval and hull games CIG and CHG start with S empty and allow a move at any vertex outside I_G(S) or H_G(S), respectively, appending the actually selected vertex to S. Their normal play convention is that inability to move loses. We also consider arbitrary initial selected sets, not necessarily reachable from the empty set. The same closure formula is appropriate at any legal state. Abbreviate the base game Grundy number by g_G(S); all games are finite since the selected set strictly grows.

For r≥0 let G∨K_r be the join obtained by adding r new pairwise adjacent vertices adjacent to every vertex of G. These new vertices are universal and are adjacent true twins (their closed neighborhoods are identical). Let U denote their set. For a position S∪T with S⊆V(G), T⊆U, write r'=|U\T|.

## 2. Exact projection of the interval and hull

An induced path in G∨K_r having a universal endpoint has no more than one edge: otherwise it has an edge from that endpoint to the next-but-one vertex, a chord. An induced path having a universal internal vertex has length exactly two, since with a longer path that universal has a chord to another vertex on the path. In this latter case the endpoints are two nonadjacent original vertices and the sole internal vertex is universal. All induced paths contained in G survive without change.

Therefore

I_(G∨K_r)(S∪T) ∩ V(G) = I_G(S),                            (1)

and on U the interval is exactly T if S induces a clique (including the empty set and one-vertex set), and all of U otherwise. Indeed any two nonadjacent original selected vertices have every universal vertex as the middle of a length-two induced path, allowed for k≥2; and without any such pair no unselected universal can be on an induced path between two selected vertices.

The equivalent statement for the hull follows by iteration. The original projection at each step is the corresponding iterated interval in G, hence its stabilized projection is H_G(S). If S induces a clique, I_G(S)=S because every pair of distinct endpoints is adjacent, so no original enlargement occurs and neither does any universal enlargement. If S is not a clique, already the first interval fills all of U; this cannot create new original vertices beyond the original iterations, by (1). Thus

H_(G∨K_r)(S∪T) ∩ V(G) = H_G(S),

with the same U coverage description.

These identities use induced paths. Adding universal vertices changes shortest paths in general, so we make no such transfer claim for the geodesic convexity.

## 3. Exact even-universal-vertex nimber invariance

**Theorem.** For either normal induced-path game (CHG or CIG) and every finite G, every S⊆V(G), and every T⊆U with r'=|U\T| even,

g_(G∨K_r)(S∪T) = g_G(S).                                  (2)

If S is not a clique, (2) holds without the evenness condition.

**Proof.** If S is not a clique, all universals are covered by §2, none is playable, and this remains so at every extension of S. Every original move is exactly the corresponding base move by (1) and its hull analogue. The game trees are identical. This also covers the case S already contains all original selected moves and nonclique.

For clique S, prove (2) for even r' by induction on |V(G)\S|+r'. The case r'=0 is immediate from the exact projection (no universal playable now or later), including terminal states. Suppose r'≥2 is even and write g=g_G(S). Every legal original move x gives the same base successor S∪{x}; if that successor is nonclique the game trees are identical by the preceding case, otherwise still clique with r' even and smaller induction parameter. Thus the nimber set of all original moves is exactly the base option set, whose mex is g. All possible universal moves are equivalent by symmetry and give the same new position type with one more selected universal, so r'−1 are still unselected. Let h be its nimber. Since S remains clique and r'−1≥1, there is another legal universal move at that state. That second universal move leads to the state with S unchanged and r'−2 even, with nimber g by the induction hypothesis. The defining mex property of a normal Grundy number therefore implies h≠g. Adding this one option nimber h to the original option set cannot change its mex: every nonnegative value less than g already occurred and g still does not occur. Thus the enlarged game's nimber is g. The induction is legitimate even if original moves become unavailable at some states, because the parameter decreases along every move. ∎

In particular, joining any fixed even-sized universal clique, e.g. K₂, leaves every normal hull and interval initial nimber unchanged exactly. This is stronger than preserving merely the winner.

For completeness, the normal winner preservation can also be seen by a paired response strategy. The player who has a winning strategy on the base graph executes it on original moves. Whenever the opponent picks the first of a pair of unused universal twins, respond by choosing the second, which is still playable because S was a clique and no original move occurred. Such two moves do not change S or the turn in the simulated original game. If original S becomes nonclique, all unused pairs vanish from the playable set together. This strategy transfers the misère winner as well (for nonempty games; the empty game's specified convention is preserved by adding an even number of moves), because every inserted pair has even length and if the base game terminates while pairs remain, the paired continuation preserves which player makes the final move. We do not assert a universal normal/misère Sprague–Grundy equivalence for the latter convention.

## 4. Resolution of the source's diameter question

Theorem 1 of Costa–Almeida–Sampaio [1] proves normal CHG_m and CHG_ℓk PSPACE-complete for each fixed k≥2, even on diameter-at-most-three graphs. Its displayed construction for monophonic and ℓ_k with k≥3 has diameter three; in §8 they ask whether the diameter can be reduced to two.

Given any instance G of their PSPACE-complete game, map it in polynomial time to G∨K₂. If G has a nonedge, this graph is connected with **diameter exactly two**, since every pair has a path of length at most two through a new universal and the original nonedge remains a nonedge. By (2), the normal game answer is unchanged. If G is complete, the original answer is immediate from parity of |V(G)| (all vertices are playable until selected). We may map the yes case to the fixed exact-diameter-two path P₃ and the no case to the fixed exact-diameter-two cycle C₄. Those have normal hull answers yes and no for every k≥2 or k=∞: on P₃ first choose the central vertex, forcing the remaining two vertices to be selected in turn, while on C₄ the second player chooses the vertex opposite the first so that both two-edge paths fill the whole graph. Hence a many-one polynomial reduction gives PSPACE-hardness on exact-diameter-two graphs without a promise about noncompleteness of the source input. PSPACE membership follows from the original PSPACE-completeness, or directly by finite-depth game-tree search with polynomial space to determine induced paths and iterated hull (time is not required to be polynomial). Thus

CHG_m and CHG_ℓk (all fixed k≥2) are PSPACE-complete already at diameter exactly two.

Diameter-one graphs are complete; their normal game winner is determined solely by parity of the vertex count. So, unless P=PSPACE, diameter two is the smallest possible connected nontrivial diameter at which these decision games are PSPACE-hard. This answers the exact fourth listed open question in [1, §8].

The source's ℓ₂ diameter-two hardness and all misère diameter-two hardness are already in [1, Theorems 1–2] and the 2024 predecessor [2]. We give a unified transfer argument, not a new priority claim for those established cases. No interval-game hardness is claimed: while (2) shows equivalence of the general and diameter-two complexity for these induced-path interval games, their general normal PSPACE-hardness remains open in [1, §8 first question]. Geodesic interval/hull definitions are not covered by this induced-path invariance.

## 5. Exact finite check and priority screen

The accompanying checker.js is a standard Node script which enumerates 76 simple labelled graphs of orders 0 through 4 (all simple edge sets), all their selected subsets, the two closure variants, and path-length cutoffs 2,3,99 (99 is unlimited for these graph sizes). It computes actual induced intervals by exhaustive simple induced-path DFS, actual hulls by iteration, and exact recursive mex from each state, comparing the original and the join with two unselected or two selected universals. It reports 13,188 comparisons, PASS. This is a finite regression check; the universal mathematical proof is §2–3, not an extrapolation from this check.

[1] E. Costa, L. Almeida, R. Sampaio, *Hull Games of Induced Path Convexities in Graphs*, arXiv:2609.30302v5 (16 November 2026), https://arxiv.org/html/2609.30302v5 . Theorem 1 and §8 fourth question. Current v5 text directly checked, with earlier v3 matching the question.

[2] S. N. Araújo, J. M. Brito, R. Folz, R. de Freitas, R. M. Sampaio, *Graph convexity impartial games: complexity and winning strategies*, Theoretical Computer Science 998 (2024), 114534, DOI 10.1016/j.tcs.2024.114534. Geodesic hull diameter-two hardness and the prior ℓ₂ route are credited.

[3] Standard Sprague–Grundy theory and mex recurrence (also [1, Theorem 3]). The provisional contribution is the even universal clique invariance of induced-path games and its direct consequence for the source question, not the theory or underlying original hardness.

Internal GitHub exact identifier 2609.30302 returned no matching existing research. Conventional exact source/title/diameter-two/universal twin graph join queries and indexed Hexagon/LeftToSolve/EvidencePress-style searches returned the cited source and adjacent established work, not an exact answer by universal clique invariance. Independent direct WRS exact source 2609.30302 and phrase 'convex hull game diameter two universal twins' both returned zero. These are provisional priority checks. No human-expert or formal verification is claimed.

## 6. Independent review and exact version provenance

The original mathematical proof (11,641 UTF-8 bytes, SHA-256 `00c0df0b2c81c969250caf7172854c47af086e5f5c15fa70f279230fe2edcd16`) passed separate independent skeptical and director mathematical reviews. The skeptical reviewer separately replayed the exact finite checker (13,188 comparisons). The locator-only v2 replaces the original section reference with §8 of current primary v5 (11,641 UTF-8 bytes, SHA-256 `97f513c519985002011ca8dbe990a5550b2656886742eda1f9b98b8fa9d111e0`). No mathematical changes were made in v2 or this reviewed version. Both reviewers confirmed this locator correction. The review receipts are included as `audit-independent.md` and `audit-director.md` in the research packet; the independent review is 5,070 UTF-8 bytes (SHA-256 `9af87201a79759f2d8a282c1a5f10c79a661030edc844569d37bd48b6ee3e724`) and the director review is 2,700 UTF-8 bytes. The finite checker is 1,432 UTF-8 bytes (SHA-256 `f91edb3ac397a8a9ca82616af2c81fb71be8bc95bf52e8363167cef1477b9be4`). Internal mathematical review is not human expert acceptance or external peer review. Priority remains provisional.

**End of proof.**
