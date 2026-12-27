# Bicircular Stanley–Yan equality: small rooted ratio witnesses and the full conditional complexity conjecture

AI-assisted manuscript dated 27 December 2026. Two internal mathematical audits passed; no claim of settled priority.

## 1. Source and scope

Swee Hong Chan and Igor Pak, Equality cases of the Stanley–Yan log-concave matroid inequality, https://arxiv.org/pdf/2407.19608v2 (September 2026), Theorem 1.2 p. 2 and Conjecture 14.1 p. 34 (PDF pages counted from one). Earlier author PDF https://www.math.ucla.edu/~pak/papers/MatEquality15.pdf labels this Conjecture 15.1 p. 31. The conjecture asks for the extension of Theorem 1.2 to bicircular matroids. The actual theorem is conditional: for any fixed k≥1, EqualitySY_k in PH implies that PH collapses to a finite level, even for a=1, c_1=r−2. It is not an unconditional separation. Source §1.2 defines the normalized count by the multinomial coefficient with entries a,c_1,...,c_k,r−a−sum c_i.

The source explicitly suggests its bicircular conciseness Conjecture 6.1 of arXiv:2308.10214 as a starting point, then a ratio analogue of Lemma 1.14. The concurrent looped-path conciseness candidate (same research program) uses the Stern–Brocot recurrence on rooted pseudoforest counts and Kravitz–Sah prime continued fractions. This manuscript proves the stronger ratio tool and the entire conditional complexity consequence directly, without relying on the independent conciseness manuscript as a black box.

Graphs are finite undirected multigraphs with loops and parallel edges, edges individually distinguished. Bicircular matroid independence means every component of the spanning subgraph is a pseudoforest (at most one cycle). This is the standard graph presentation in the source. We make no claim about restricting the input to simple graphs, nor about the separate k=0 coNP-completeness conjecture.

## 2. Precise result

Theorem A. Given positive integers A,B and integer n≥1 with 1/n≤A/B≤n, there exists a connected planar multigraph H with a distinguished graph-loop e at its root, whose bicircular matroid M satisfies

ρ(M,e)= (#bases excluding e)/(#bases including e)=A/B,

and with O(n² log(B+2)[loglog(B+3)+1]²+n²) edges (absolute implicit constant). Isolated vertices may be removed except the root, and the graph is a pair of looped paths identified at one endpoint, followed by adding the marked root loop; in the small-denominator cases a single path suffices. The distinguished element is neither a matroid loop nor a coloop. There is a polynomial-time verifiable description of such a ratio witness, requiring no factoring or search over exponentially many possibilities by the verifier.

In particular, if B≤A≤2B, there is a witness of O(log(B+2)[1+loglog(B+3)]²) edges, matching the size order of source Lemma 1.14.

Theorem B. For graph-presented bicircular matroids, every fixed k≥1, even with a=1 and c_1=r−2, membership of EqualitySY_k in PH implies PH=Σ_m^p for some finite m. Thus the precise conditional extension in Conjecture 14.1 (v2), formerly 15.1 (v1), follows.

## 3. Rooted counts and addition

For a rooted graph H let U(H) count spanning subgraphs in which every component is unicyclic. Let T(H) count spanning subgraphs in which the root component is a tree and all other components are unicyclic. Here isolated vertices count as tree components. Use these counts even when H has no cycles; the terminology is purely component-level.

Start with one vertex and one graph loop, giving T=U=1. Two operations preserve connectedness and planarity:
* add a new root graph loop at the existing root: (T,U)→(T,U+T);
* attach a new vertex by one bridge to the existing root and make the new vertex the root: (T,U)→(T+U,U).

For the first rule a subgraph newly counted by U must use the new loop in a previously tree root component, and T cannot use it. For the second rule every U-subgraph uses the bridge (otherwise the new isolated vertex is a tree), and the old root component was unicyclic. For a T-subgraph the new bridge is either selected with old root tree, or omitted with all old components unicyclic. These are disjoint bijections, proving the two exact rules.

Thus every positive reduced fraction q=p/d is U/T for some rooted looped path with T=d,U=p: starting from (d,p), repeatedly subtract the smaller component from the larger until equal. Gcd stays one, so the endpoint is (1,1); reverse the steps by the two graph operations. If s(q) is the sum of ordinary simple continued-fraction partial quotients, including integer part, the number of subtractions is s(q)−1 (Euclidean quotient blocks with final block stopping at equality). Initial graph has one edge, every operation adds one edge, so precisely s(q) edges suffice. The convention for rational continued fractions uses terminal quotient ≥2 unless the fraction is an integer; either representation has the same quotient sum. Nonreduced input is reduced before construction; s applies to the rational value.

Now take H_1,H_2 with disjoint vertices and edges, identify just their roots, calling the result H. Every component not meeting this root must already be unicyclic in its original graph. The unique merged root component is a tree iff both old root components are trees, and unicyclic iff exactly one was unicyclic and the other a tree. A root union adds cycle ranks because it is a one-vertex identification. Consequently

T(H)=T(H_1)T(H_2),
U(H)=U(H_1)T(H_2)+T(H_1)U(H_2).

In particular U(H)/T(H)=U(H_1)/T(H_1)+U(H_2)/T(H_2). This exact sum law is the missing bicircular analogue of the source graphical Hajós construction, but it requires neither planar duality nor its graph-edge surgery.

Finally append a distinguished new graph loop e at the common root. The graph is connected and contains a cycle. Its bicircular matroid has full rank |V|: a spanning tree plus one graph loop is a size-|V| independent set. A pseudoforest has ≤|V| edges with equality precisely when every component is unicyclic. Thus bases without e are exactly U(H); bases with e have e removed and are exactly T(H). Both positive in our recipes. Hence the desired matroid ratio equals U(H)/T(H), regardless of whether contraction of a graphical loop is directly defined on a given graph representation.

## 4. All-residue continued-fraction estimate

We use Larcher 1986, Corollary 2 as given in the primary Chan–Pak source v2 Theorem 6.1, p. 15. For integer d≥9 and L≥2, the number of reduced residues 1≤u<d satisfying
s(u/d)> L (d/φ(d)) log d loglog d
is at most 4φ(d)/sqrt(L). Here φ is Euler's totient. The same source invokes the classical asymptotic bound d/φ(d)≤C(1+loglog(d+3)); enlarge C to cover finite small d.

For m≥2 arbitrary, define Ψ(m)=log(m+2)[1+loglog(m+3)]². There is an absolute C_0 such that for all L≥2,
#{0≤u<m : s(u/m)> C_0 L Ψ(m)} ≤ 4m/sqrt(L),
where s(0) is defined as zero for this estimate only. Indeed partition nonzero u by the reduced denominator d=m/gcd(u,m); each d|m, d≥2, has exactly φ(d) corresponding residues. For d≥9 the Larcher bound and monotone upper function Ψ(m) give at most 4φ(d)/sqrt(L) failures; for d≤8 all quotient sums are bounded by an absolute constant and there are none after enlarging C_0. Sum using ∑_{d|m}φ(d)=m. This explicit gcd partition is important: Larcher's stated theorem is for coprime residues, not automatically all residues. It also ensures the estimate is uniform for composite denominators.

For B≤8n, apply the single path construction straight to A/B. Its quotient sum is at most A+B (subtractive Euclidean algorithm strictly decreases the positive sum at each step); A≤nB implies O(n²). Now suppose B>8n and let J={1,...,min(A−1,B−1)}. Since A≥B/n, |J|≥B/n−1≥B/(2n). For m∈J the numerator A−m is positive, and m<B. The maps m↦m and m↦(A−m) mod B are each injective into residues modulo B. Choose L=(32n)², so each of the two bad sets in J, measured by the preceding quotient estimate, has size ≤B/(8n). Exclude also the at most one m whose second residue is 0. The total excluded is ≤B/(4n)+1<|J|, since B>8n. Therefore some m∈J has both residue quotient sums bounded by C_0 L Ψ(B), and both are positive. In particular,
s(m/B)≤C_0 L Ψ(B),
s((A−m)/B)≤n+C_0 L Ψ(B).
The second estimate follows by separating the nonnegative integer part floor((A−m)/B)≤n from its strictly positive fractional part; their continued-fraction quotient sums add.

Construct two looped paths for these fractions, identify their roots, append e. Their sum equals A/B. The total edge count meets Theorem A. The fixed interval [1,2] case uses n=2 and gives the logarithmic size order. The proof works for unreduced A,B, although verification will reduce them first.

The description is either one continued-fraction path or the two paths plus the split integer m. Given m in binary, compute the Euclidean algorithm in polynomial time and check the sum-of-quotients size bound before unrolling it. A verifier need not know the analytic constant C_0 effectively: one may use any fixed integer bound C chosen large enough from the preceding theorem; its existence suffices for class containment. The actual rational sum can be checked by exact integer arithmetic, so no candidate of the wrong ratio is accepted. All constructed graphs have polynomial-size descriptions whenever the right-hand size bound is polynomial in input length.

## 5. Verification for arbitrary bicircular inputs

Let M be given by a graph with N edges and let x be a nonloop matroid element. Every graph edge is independent as a singleton for bicircular matroids; thus all actual graph edges are nonloops. Let b_0,b_1 be the numbers of bases respectively omitting and containing x. Then b_1>0. Check whether x is a coloop in polynomial time by rank computation on the deletion; if so b_0=0. Otherwise b_0,b_1 are positive.

For any matroid with a nonloop noncoloop x, the basis exchange property gives b_0≤N b_1 and b_1≤N b_0. To see the first, fix a basis containing x; for each basis omitting it choose a deterministic exchange partner y in that basis replacing y by x. The output is a basis containing x plus y; the pair determines the input. For the second, apply the same argument to the dual (complementary bases), where x remains a nonloop noncoloop. This uses duality solely for a numerical bound; it never requires that a dual matroid be bicircular. Thus all positive feasible ratios are in [1/N,N].

Given proposed rational A/B (positive reduced denominator), reject impossible signs, sizes or bounds; true reduced numerator and denominator are at most 2^N, hence have at most N+1 bits. Ratio 0 is tested by rank. Otherwise Theorem A with n=N supplies a witness graph with O(N² Ψ(B)+N²) = O(N³[1+log(N+2)]²) edges. Guess the split and certify the Euclidean paths and sum as above, or guess the construction word of polynomial length and compute its ratio directly by the rooted recurrences. Then compare ρ(M,x) with the witness ρ(K,e). This last comparison can be done by one EqualitySY_1 query, as next proved. Every accepted witness yields the prescribed value, so there are no false positives. A correct ratio always has some witness of the polynomial bound.

Rank of a bicircular graph's edge subset equals the sum, over its components, of v−1 if it is a tree and v if it contains a cycle. For a cyclic component take a spanning tree plus one extra edge, and for a tree all edges; the corresponding upper bounds follow from independence. Isolated vertices contribute zero. This is polynomial-time computable and suffices for the preceding checks.

## 6. Exact equality reduction (the source reduction inside the bicircular class)

This is Chan–Pak §4, Lemmas 4.1–4.3, specialized to explicit disjoint unions of graphical bicircular presentations; no binary representation is used. Let inputs be M,x and K,e with positive b_0,b_1 and d_0,d_1 their respective omit/include counts. Form their direct sum L by disjoint graph union, with rank r_0. Put X=b_1 d_0, Y=b_0 d_1. They count exactly the bases of L containing just x, respectively just e, of the distinguished pair. Then X=Y iff the two ratios agree.

Append another disjoint single vertex with two distinguishable graph loops u,v. Its bicircular matroid is U_{1,2}; every basis chooses exactly one loop. Let Q be the resulting direct sum, rank r=r_0+1. In the source EqualitySY_1 input use
R={x,u}, S_1=E(L)\{x,e}, a=1, c_1=r_0−1=r−2.
The remaining set is {e,v}; all prescribed sets are disjoint. A contributing basis must choose exactly one of x,e (the rank of L and c_1 enforce this), and exactly one of u,v. Consequently the cardinality counts for a=0,1,2 are respectively Y, X+Y, X. The multinomial normalization in §1.2 is r(r−1)/2 for a=0 or 2 and r(r−1) for a=1. Hence the exact normalized defect is
  [(X+Y)^2−4XY]/[r²(r−1)²]=(X−Y)^2/[r²(r−1)²].
So EqualitySY_1 holds exactly when the ratios coincide. Since the original two matroids each have at least one edge, the ranks in this reduction are positive and r≥3. All graph sizes are polynomial; no deletion or contraction graph is required by this equality construction itself. For any fixed k>1 append empty S_i and c_i=0. This leaves every count and multinomial denominator unchanged. Thus the ratio verifier lies in NP with an oracle for EqualitySY_k on the promised parameter choices.

## 7. Self-reduction of exact counts, including contraction of graph loops

Source Lemma 8.2 is a rank-decreasing ratio self-reduction for binary matroids, and requires care here because contraction of a graph loop is not the usual graph contraction. Bicircular matroids of ordinary multigraphs have no matroid loops; contraction can create them, but matroid loops can be discarded without changing any basis count. We exhibit polynomial graph presentations of the contracted matroid after this discard.

If x is an ordinary graph edge between distinct vertices, identify the endpoints and delete x, keeping all other edges, including newly formed graph loops. For any remaining edge subset F, its component containing the identified vertex corresponds to the component of F∪{x} containing x. Contraction lowers that component's vertex and edge counts by one, preserving its cycle rank; all other components agree. Thus F independent in the new bicircular graph iff F∪{x} independent originally. This is exact matroid contraction of a nonloop.

If x is a graph loop at vertex v, delete v and x, discard every other graph loop at v, and change every nonloop edge vw incident at v into a graph loop at w, retaining its label. Keep all edges not incident at v unchanged. Every other loop at v is a matroid loop after contraction (two original loops violate pseudoforest independence). For a remaining subset F, examine connected components C in the subgraph on vertices other than v using the unmodified edges selected by F. Let k_C count the selected original v-incident edges meeting C. If k_C=0, the component is unchanged and must be a pseudoforest. If k_C>0, in F∪{x} the components with k_C>0 are all joined to v and contain the loop x. That joined component has cycle rank
  1 + Σ_{C:k_C>0}(cycle_rank(C)+k_C−1).
Each summand is nonnegative, so it is a pseudoforest iff each such C is a tree and k_C=1. In the new graph each C acquires exactly k_C loops, giving precisely the same condition for a pseudoforest when k_C>0. This proves the contracted independence relation after discarding matroid loops. No assertion of ordinary bicircular minor closure including matroid loops is used.

Beginning with any graph M, repeatedly choose a current edge x (every ordinary graph edge is a matroid nonloop), contract as just described, and discard induced matroid loops. Each step reduces rank by one and never adds edges. Stop at rank zero, whose unique basis is empty. The graph sequence is deterministic and polynomial, e.g. choose smallest surviving original edge label at each step. Let M_i be the loop-free contracted matroids. The number of bases obeys
  B(M_i)=(1+ρ(M_i,x_i)) B(M_{i+1}).
Indeed the number containing x_i equals B(M_{i+1}) by contraction, and the other number is the ratio times this. This identity also holds for coloops with ratio zero, interpreted as omission count zero. It refers only to counts of bases of the original rank, not the intrinsic lower-rank basis count of a deletion of a coloop.

Thus a polynomial-time nondeterministic machine with an EqualitySY_k oracle can guess all true reduced ratios, verify each by §5-6 (or check rank for zero), and compute B(M_0) as the exact product. The product involves at most N rationals of O(N) bits and has polynomial-size intermediate numerators and denominators. Every accepted collection of guesses gives the same true count, and at least one collection exists. It follows that the language asking whether any specified output bit of the exact basis count equals 1 belongs to NP^EqualitySY_k. The same reasoning covers rank zero trivially.

## 8. Complexity conclusion

Giménez–Noy, On the Complexity of Computing the Tutte Polynomial of Bicircular Matroids, CPC 15 (2006) 385–395, DOI https://doi.org/10.1017/S0963548305007327, proves #P-hardness at (1,1), which is the basis count. Direct published abstract https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/on-the-complexity-of-computing-the-tutte-polynomial-of-bicircular-matroids/8B45505EDDDF91337E62D45B143EC5E5 excludes the hyperbola (x−1)(y−1)=1 and possible x=0 or −1 cases, none of which contains (1,1). The rank test above implies membership in #P, so the basis count is #P-complete under polynomial-time counting reductions. This classical input is explicitly credited in Chan–Pak §14.2 and is not new here.

By §7 any oracle call to exact basis counting can be simulated with polynomially many calls to its bit language in NP^EqualitySY_k. Hence Toda's theorem gives
PH ⊆ P^#P ⊆ P^(NP^EqualitySY_k).
If EqualitySY_k belongs to PH, choose m with EqualitySY_k∈Σ_m^p. Then NP^EqualitySY_k⊆Σ_{m+1}^p and P^(NP^EqualitySY_k)⊆Σ_{m+2}^p (the latter deliberately loose standard containment is enough). Consequently the whole PH is contained in one finite level and collapses. This is exactly the implication required, with a=1 and c_1=r−2 throughout. There is no unconditional claim that PH does not collapse.

## 9. Priority and limitations

Source v2 dated September 4, 2026 directly retains Conjecture 14.1. Author-hosted earlier 36-page PDF still lists 15.1. Author papers page https://sites.math.rutgers.edu/~sc2518/papers.html and Pak's https://math.ucla.edu/~pak/papers/research.htm were checked from current search, as were exact open/conjecture/ratio searches in arXiv and indexed WRS/AI Proof Watch. No exact bicircular extension was found; the searches are provisional, not priority certification. Live blakestone-x/math code searches for 2407.19608, bicircular matroids, and Stanley–Yan returned no hits at the check. The same research group has already developed the related conciseness candidate, preserving its attribution and not counting that prerequisite twice.

The two central new steps relative to the explicitly credited source method are the rooted bicircular ratio addition law and the polynomial realization of all feasible rational ratios using the all-residue gcd-partition estimate. The complexity transfer mirrors the source's original direct sum, equality and self-reduction structure, verifying closure by explicit graph operations. Larcher, classical totient estimates, Toda, and the exact basis-count hardness are entirely prior. The claimed theorem is for all graph-presented bicircular matroids, not arbitrary succinct independence-oracle classes, simple-only graphs, unconditional hardness outside PH, or k=0.
