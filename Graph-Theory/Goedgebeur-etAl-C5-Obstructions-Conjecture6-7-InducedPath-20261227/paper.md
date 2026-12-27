# A sharp induced-path bound for the Goedgebeur–Jooken–Okrasa–Rzążewski–Schaudt obstruction graphs (Conjecture 6.7)

Private proof candidate, 27 December 2026. Independent math and priority audit required before release. No claim of first priority or external acceptance.

## Source and theorem

Jan Goedgebeur, Jorik Jooken, Karolina Okrasa, Paweł Rzążewski, Oliver Schaudt, *Minimal obstructions to C5-coloring in hereditary graph classes*, arXiv:2404.11704, https://arxiv.org/pdf/2404.11704, §6.1 printed pp18–19 defines circulants G_(q,p), for q≥3 odd and p≥1 integral. They are a generalization of Pokrovskiy's older 3-color obstruction construction, explicitly credited by source. Lemma 6.2 shows these are minimal obstructions to homomorphisms into any target with odd girth q and no C4. Lemmas 6.5–6.6 show they have no induced matching with q edges, hence no induced path P_(3q−1), among other forbidden structures. Conjecture 6.7, §6.4 printed p23, asks whether G_(q,p) has no induced P_(3q−2) for all such q,p. Source Lemma 6.8 constructs P_(3q−3) for p≥2q+1, establishing sharpness if the conjecture holds. Source explicitly credits earlier Chudnovsky et al. [6] for the q=3 case. We credit all these results; only the sharper general upper bound is proved here.

**Theorem.** For every integer q≥3 and integer p≥1, the graph G_(q,p) defined by the source modular adjacency formula has no induced path on 3q−2 vertices. This proves Conjecture 6.7 in full (odd q), and in fact its purely circulant upper statement for even q as well. For odd q and p≥2q+1, the source's Lemma 6.8 shows the bound 3q−3 is attained. The q=5, P13-free infinite family was already established in the same source (§6.3, Corollary 6.4 and the computer search, Theorem 1.3); q=3 is also prior from Chudnovsky et al. The new uniform proof reaches the remaining odd q≥7 and the even modular extension. No general characterization of all minimal C5-coloring obstructions is asserted.

**Priority check.** Direct current arXiv PDF and institutional version https://lirias.kuleuven.be/retrieve/3a7af387-bcc4-461c-b26a-60b91a9cc9a3#page=23 both display the exact conjecture and sharp construction. MathDB dedicated entry https://mathdb.com/p/362785/the-induced-path-conjecture-for-the-graphs-g-q-p still displays no posted solutions in retrieved record. Current live default-branch repo exact searches 2404.11704, Goedgebeur Jooken Okrasa, Pokrovskiy induced paths circulant, and broad induced path minimal obstructions C5 coloring, at snapshot 64faf03b15d42e7f7fd3a89b81bf58f09fea36ae, produced no exact file; broad result only unrelated archived index snippets inspected. Exact conventional author/source/Conjecture6.7 and specialist-index queries (Hexagon, itsdavis, aiXiv, What AI Found) identified no exact resolution. This is a provisional negative search, not priority assurance.

## 1. Delete the wrap exception by translation

Put n=qp−2. Source circulant on labels 0,...,n−1 has neighbor differences ±1 and qj−1 for j=1,...,p−1, computed modulo n. This gives a symmetric set of nonzero differences (negative of qj−1 modulo n is q(p−j)−1) except trivial tiny cases, which cannot contain the requested path. Translation modulo n is an automorphism. Suppose an induced path v_0,...,v_(3q−3) exists. If n<3q−2 there are too few vertices. If n=3q−2 the whole circulant would be an induced path on at least seven vertices, impossible because the graph is regular and such a path is not regular. Hence n>3q−2 and some label is omitted. Translate the graph and path so that 0 is omitted.

Define the type t(x)=x mod q of a numerical label x. The source Observation 6.1 (which also follows immediately from the modular formula and works for all q≥3) gives the following exact edge rule for labels a<b:
- b=a+1; or
- t(b)=t(a)−1 modulo q; or
- a=0 and b=n−1.

The last exception can no longer occur on our path. In particular, every remaining edge joins consecutive types on the cyclic type graph C_q. For any labels a of type s and b of type s+1 (modulo q), the rule reduces to

ab is an edge iff b≤a+1.  (1)

Indeed b<a gives descending types in numerical order, b=a+1 gives a consecutive edge, and b>a+1 gives neither possibility (q≥3 ensures the ascending and descending type directions are distinct). Thus every nonedge between these respective types requires b>a+1.

**Independent transversal obstruction.** No independent vertex set avoiding 0 can contain a vertex x_s of every type s. Otherwise by (1) we obtain x_(s+1)>x_s+1 for every cyclic index, an impossible cyclic chain of strict inequalities. This simple observation is the final contradiction below.

## 2. Edges of each unordered type pair occupy just one short contiguous block

Let e_s denote the unordered type pair {s,s+1} modulo q. These q pairs are distinct for q≥3, including q=3.

There cannot be an induced matching of two edges of the same pair e_s, a fact directly related to source Claim6.5.1. For an independent verification, let edges ab and a'b' have respective types (s,s+1), with all endpoints distinct. By (1), b≤a+1 and b'≤a'+1. The absence of the two cross edges would require b'>a+1 and b>a'+1. Together these imply both a'>a and a>a', contradiction.

Write T_i=e_s when the edge v_i v_(i+1) has pair e_s. If two occurrences have indices i<j with j−i≥3, the two path edges themselves form an induced matching with four distinct endpoints and no cross edge, because the original path is induced and index sets separated by at least two. This is forbidden by the preceding paragraph. Thus all occurrences of one pair lie within an interval of at most three consecutive edge indices. Moreover if the same pair occurs at indices i and i+2, the middle pair must be the same. Indeed a type walk crosses e_s from one endpoint to the other; a different edge at the next step leaves that endpoint for the other cyclic neighbor, outside e_s, so e_s could not be traversed at the third step. Thus each used pair appears in one contiguous block, of length 1, 2, or 3.

Let k be the number of blocks in the path, with lengths ℓ_0,...,ℓ_(k−1). Distinct blocks use distinct pairs, so k≤q. The path has 3q−3 edges, so k≥q−1.

If a block is interior (has both a preceding and a following block), its length must be odd: a block of even length returns to the same type from which it started. Its preceding and following pair would then necessarily be the other single incident pair at that type in C_q, hence equal each other, violating distinctness of blocks. Therefore every interior block has length 1 or 3.

Consecutive blocks must consequently follow the same cyclic direction among pair labels. More explicitly, the first two pairs are adjacent in the cycle of pairs, since the type walk moves between them at a common type. Every subsequent pair is adjacent to its predecessor and not equal to the one two steps before, by block distinctness; thus traversal continues in that cyclic direction. This argument works also when q=3. Reverse the path if needed so the block sequence is e_s,e_(s+1),...,e_(s+k−1). For notation subtract s from types only (not from numerical labels), writing the sequence of types modulo q as e_0,e_1,...; the independent-transversal property is unaffected by cyclic renaming.

For interior block e_i the walk enters at its type i and exits at type i+1. The first block necessarily exits at 1; it starts at 0 if ℓ_0 odd and 1 if ℓ_0 even. The last block enters at its lower cyclic type i and exits at i+1 if its length is odd and at i if even. This follows directly because neighboring pairs e_(i−1),e_i share i and e_i,e_(i+1) share i+1. At a vertex index inside block e_i, an offset h from its start has type obtained by alternating i and i+1, starting as just described.

## 3. Every third vertex is an impossible independent transversal

The q vertices of the path at indices

0,3,6,...,3(q−1)

are pairwise nonadjacent because the path is induced. We now verify that their types are all q different residues. No graph-specific case enumeration in q or p is needed.

### Case k=q−1

Since the sum of lengths is exactly 3q−3 and each ≤3, all lengths are 3. Each block advances one cyclic type. Thus the sampled vertex at position 3i has type i for i=0,...,q−1. This is an independent transversal, contradiction.

### Case k=q

Now the total deficit from length-three blocks is

Σ_{i=0}^{q−1}(3−ℓ_i)=3.

Every interior deficit is even (zero or two), each endpoint deficit lies in {0,1,2}. Exactly the following four possibilities exist:
1. (ℓ_0,ℓ_(q−1))=(1,2), all interiors 3.
2. (ℓ_0,ℓ_(q−1))=(2,1), all interiors 3.
3. (ℓ_0,ℓ_(q−1))=(2,3), exactly one interior singleton at index h, other interiors 3.
4. (ℓ_0,ℓ_(q−1))=(3,2), exactly one interior singleton at index h, other interiors 3.

Indeed without interior deficit, the endpoint deficits must be 2+1; with one interior deficit 2, the endpoint deficits must be 1+0. Two interior deficits would already exceed three.

Let B_i=Σ_{j<i}ℓ_j be the starting vertex index for block e_i. The following exact table evaluates the sampled vertex at index 3i for i=1,...,q−1; when offset equals block length it denotes the final vertex shared with the next block, if any. The final column records its type. Each row follows by adding the preceding block lengths and alternating through the current pair, whose initial type is i for i≥1.

| Case | B_i | Offset 3i−B_i | Sampled type |
| --- | --- | --- | --- |
| 1 | 3i−2 | 2 | i |
| 2 | 3i−1 | 1 | i+1 |
| 3, i≤h | 3i−1 | 1 | i+1 |
| 3, i>h | 3i−3 | 3 | i+1 |
| 4, i≤h | 3i | 0 | i |
| 4, i>h | 3i−2 | 2 | i |

All offsets are admissible, including offset one at singleton in case 3, offset three at subsequent full triples, offset zero at singleton in case 4, and offset two at its last block. The first sampled vertex at index zero has type 0 in cases 1 and 4 (first block odd), type 1 in cases 2 and 3 (first block even). Therefore sampled types are exactly 0,1,...,q−1 in cases 1 and 4, and 1,2,...,q−1,0 in cases 2 and 3. This again gives an independent transversal of the cyclic types, contrary to Section 1.

All possibilities for a hypothetical induced P_(3q−2) have led to a contradiction. The theorem follows.

## 4. Sharpness, diagnostic and scope

Source Lemma 6.8 directly supplies a path with 3q−3 vertices for p≥2q+1 and odd q, so the upper bound is exact on the stated large-p range. The present argument does not claim the longest path for each small p. The proof did not use oddness of q, so the same upper bound holds for the source's modular graph formula extended to even q≥4, but the homomorphism obstruction results in the source depend on odd q and are not extended here.

As an auxiliary reproducibility diagnostic (not a proof), generate all admissible block-length cases above for q=3,...,200, form the deterministic alternating type sequence, and check that every third position yields q distinct types. Exact integer loops passed all 39,996 cases. Pseudocode:

For q=3 to 200:
  cases = [ q−1 blocks all length 3 ]
  append the four classes of q blocks listed in Section 3, all singleton positions
  for lengths in cases:
    u = 0 if first length odd else 1
    types = [u]
    for i in block indices:
      repeat length[i] times:
        u = (i+1) mod q if u == i else i
        append u to types
    assert len(types) == 3q−2
    assert size(set(types[0],types[3],...,types[3(q−1)])) == q

The actual proof is the exact table and independent-transversal argument, not computational exhaustion. No other conjecture about graph coloring or homomorphisms is claimed resolved. 