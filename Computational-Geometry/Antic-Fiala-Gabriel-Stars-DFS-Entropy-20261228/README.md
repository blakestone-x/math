# Tree proximity violations: exact Gabriel stars, general leaf bound, and a sharp DFS entropy bound for EMST drawings

Internally audited theorem, 28 December 2026. Two independent mathematical cold audits and director reconstruction passed; external priority provisional. Scoped advances on Antić, Fiala, Glišić, Gutowski, Junosza-Szaniawski, Kratochvíl, Liotta, Saghafian, Saumell, Szilágyi, Valtr, *How Close is a Tree to a Euclidean Minimum Spanning Tree?*, arXiv:2607.20007, https://arxiv.org/html/2607.20007 and GD 2026 published https://doi.org/10.4230/LIPIcs.GD.2026.9. Source §6 Q3 explicitly proposes minimizing Gabriel bad pairs for all trees. We solve every star and give general quantitative tree bound, not claim general exact optimum or complexity. Separately strengthen source Theorem18 Δ²n log n EMST bad-pair bound using its own DFS geometric construction; the new entropy coefficient is sharp for that construction, not asserted sharp for optimal drawings. The source's original EMST stars exact theorem is credited and distinct from Gabriel.

## 1. Results and conventions

All drawings are injective noncrossing straight-line drawings of an abstract tree T on n≥2 vertices; ordered collinear edges meeting only at endpoints allowed. The closed Gabriel graph G(P) of its vertex positions has pair pq iff the closed disk with diameter pq contains no point of P besides p,q. A Gabriel bad pair is an edge of the symmetric difference E(T)△E(G(P)): missing tree edge or extra non-tree edge. This is the stated source §6 Q3 convention (“does not contain any other vertex”, including boundary). Write g(T) its minimum bad-pair number. For m-leaf stars,

g(K_{1,m}) = 0 if m≤4, and m−3 if m≥5.

For all trees with ℓ leaves and max degree Δ,

max(0,Δ−4) ≤ g(T) ≤ 2(ℓ−2).

The upper bound holds in strictly convex vertex position. For paths both bounds are zero. It is not claimed that the latter general bounds coincide.

An EMST bad pair is, as source, a nonedge pq with Euclidean distance strictly smaller than the longest edge on its tree path. Write bp(T) the minimum over drawings. The source preorder drawing, rooted at a leaf and sorting children by nondecreasing subtree cardinality, proves for Δ≥3

bp(T) ≤ B_DFS(T) ≤ [(Δ−2)/(2 log_2(Δ−1))] n log_2 n.

Source's own bound is Δ² n log_2 n, with no need to adopt its coarser entropy estimates. For Δ≤2 a path has zero bad pairs. In fact for Δ≤5 known prior already gives zero optimum; our bound applies to the particular DFS construction, and is most relevant for Δ≥6. The minimum over arbitrary drawings might be far smaller than this particular algorithm's upper bound; the coefficient is sharp only in its asymptotic DFS sense on balanced k-ary trees (k=Δ−1), as proved below.

## 2. A classical Gabriel block-degree bound, directly reconstructed

Lenhart–Liotta, *Proximity Drawings of Outerplanar Graphs*, preliminary version Brown CS-96-21, §4.1 Theorem 4.1, https://cs.brown.edu/research/pubs/techreports/reports/CS-96-21.html and direct text https://citeseerx.ist.psu.edu/document?doi=f72767177efe27caaed6a0620a16389b6e235259&repid=rep1&type=pdf#page=12, bounds the number of blocks at a cut vertex of general β-drawable graphs (in particular ≤4 in closed Gabriel). We give a self-contained argument of the precise consequence to avoid any open/closed ambiguity.

Every Euclidean MST M of a finite point set P is contained in the closed Gabriel graph: if a third point z is in the closed diametral disk of a proposed MST edge pq, both |p−z|, |q−z| are strictly smaller than |p−q| (P distinct), so one replaces pq across its deletion cut and shortens the MST. Thus G(P) connected.

Fix o∈P and partition P\{o} into connected components C_i of G(P)−o. Select x_i∈C_i nearest to o, with r_i=|x_i−o|>0. For distinct i,j choose a closest cross pair p∈C_i, q∈C_j. They are nonadjacent in G(P); their closed diametral disk contains a third point z. This z cannot be in C_i or C_j, since its distance to the other endpoint would be strictly smaller than |p−q|, contradicting minimum cross distance. It is either o or in a third component. Since M⊂G(P), the tree path between p and z passes through o when z≠o; its edge incident to o running toward C_i has length at least r_i. The same applies to q,z and r_j. MST cycle characterization implies any pair has distance at least every edge of its M-path; thus |p−z|≥r_i, |q−z|≥r_j. The diametral disk condition gives

r_i²+r_j² ≤ |p−z|²+|q−z|² ≤ |p−q|² ≤ |x_i−x_j|².

Consequently (x_i−o)·(x_j−o)≤0. There can be at most four planar nonzero directions with pairwise nonpositive dot products (sort their arguments, successive circular gaps ≥π/2). Hence G(P)−o has at most four components, even with degeneracies, precisely the classical closed-Gabriel cut bound.

For arbitrary target tree T, choose o of degree Δ. T−o has Δ components, removing missing edges from the remaining tree cannot reduce this count, and adding extra edges of G(P)−o can reduce it by at most one per edge. Thus total Gabriel bad pairs≥Δ−4. This uses the classical block bound, not a new prior graph theorem.

## 3. Exact Gabriel stars

Put the center at origin o=0 and write m leaves. The m≤4 cases use distinct cardinal directions on the unit circle (any subset with angles at least π/2): all central spokes are present, leaf pair disk contains origin even for angle exactly π/2, so there are no extra edges.

Let m≥5. If at least one spoke is absent from G(P), apply §2: the remaining induced leaf graph has at most four components and thus at least m−4 leaf edges (every graph with m vertices and c components has ≥m−c edges). All such leaf edges are extra, giving at least m−3 total Gabriel bad pairs after counting the missing spoke.

It remains to handle the case all spokes are Gabriel. Distinct leaves cannot be on a common ray, since the nearer one would lie in the diametral disk to the farther. Sort leaf directions cyclically. We claim every consecutive pair p,q with angular gap θ∈(0,π/2) forms a present Gabriel leaf edge. Place p=(a,0), q=b(cosθ,sinθ), a,b>0. The center is not in the disk of pq since p·q>0. Suppose another leaf z were in that disk, i.e.

(z−p)·(z−q)=|z|²−z·p−z·q+p·q≤0.

No leaf lies in the open angular wedge from p to q by consecutiveness, so z is below the p-ray line or above the q-ray line (one or both of these halfplane conditions). In the former case z_y≤0, and the spoke oz is Gabriel, hence p is outside its diameter disk, or |p|²−p·z>0. Consequently z_x<a. Since θ acute,

z·q=b(z_x cosθ+z_y sinθ)<ab cosθ=p·q.

The spoke op is also Gabriel, so z lies outside its disk, |z|²−z·p>0. Combining gives (z−p)·(z−q)=(|z|²−z·p)+(p·q−z·q)>0, a contradiction. In the other halfplane, reflect and exchange p,q and obtain the identical contradiction. This proves the claim including collinear outside-ray cases. For m>4 and all m angular gaps positive summing 2π, at most three gaps can be at least π/2. Therefore at least m−3 distinct consecutive pairs are extra Gabriel edges, yielding the same lower bound.

Sharpness: put m distinct leaves on the unit circle in three nonempty very short angular clusters about angles 0,2π/3,4π/3, with each intercluster cyclic gap >π/2 and each intracluster gap <π/2. The chosen angular widths may be any sufficiently small positive constants. Every central spoke is Gabriel since for another unit vector z, |z|²−z·p=1−cos(angle)>0. A leaf pair of angular shorter separation ≥π/2 is blocked by o. If separation <π/2 and the shorter arc contains another leaf z then inscribed angle pzq is >π/2, hence z is inside diametral disk. The only unblocked leaf pairs are consecutive within one cluster: their angular gaps acute and there is no other point inside wedge, so previous claim applies. There are exactly (size_1−1)+(size_2−1)+(size_3−1)=m−3 such pairs. The straight stars do not cross. This attains the stated optimum in the literal closed-disk convention; open Gabriel disks would require separate treatment at right angles.

## 4. General Gabriel upper via leaf-rooted preorder

Root T at a leaf. Let v_1,...,v_n be any DFS preorder, with each vertex visited before recursively visiting its child subtrees. Assign v_i=(i,i²). These points are in strictly convex position; chords of a convex polygon cross strictly only when endpoints interleave cyclically. For any two tree edges, their endpoint intervals in preorder do not strictly interleave: descendants belonging to each child form one contiguous interval, and an edge from parent to its child spans only previously visited sibling-subtree intervals. More explicitly, if edge endpoints i<j, and another edge k<l with i<k<j<l, then k is in a child subtree of i visited before j, and l a descendant of k in that same contiguous subtree, forcing l<j, contradiction. Thus no crossings.

For any i<j<k, the diameter-disk dot test at v_j is

(v_j−v_i)·(v_j−v_k)=(j−i)(j−k)[1+(j+i)(j+k)]<0.

For z outside index interval, both coordinates are monotone increasing and the corresponding dot product strictly positive. Therefore the Gabriel graph of this point set is exactly the path of consecutive indices. Every DFS-internal vertex is immediately followed by its first child, giving exactly n−(ℓ−1)=n−ℓ+1 consecutive pairs that are tree edges (one per vertex with at least one child); no other consecutive tree edge is possible, because parent precedes child and non-first child has earlier child subtree between them. Both target T and Gabriel path have n−1 edges, hence symmetric difference has size 2[(n−1)−(n−ℓ+1)]=2(ℓ−2). This gives the claimed universal linear bound with polynomial integer coordinates.

## 5. Sharper and exact asymptotic DFS coefficient for EMST violations

The source Theorem18 uses preorder positions p_i=(3^i, ε i) with ε∈(0,1/n], and orders child subtrees by size. We use the same construction credited. These points again strictly convex in swapped coordinates, so noncrossing by preceding interval argument. Root at a leaf so all nodes have ≤k=Δ−1 children. The distance between i<j is bounded below by 3^j−3^i and above by 3^j−3^i+1. This realizes the following exact local count at each vertex v with s child subtrees of sorted sizes n_1≤...≤n_s:

B_v=Σ_{i=1}^s (s−i)n_i.

Here is an independent verification of equality, not just upper. Ancestor–descendant nonedges with endpoint indices a<b have all path indices ≤b; all path edges ending before b have length ≤3^{b−1}+1<3^b−3^a; final edge into b has parent j>a, so length ≤3^b−3^j+1<3^b−3^a. They are good. For vertices a<b in distinct child subtrees of their LCA v of index c<a, if b is the root of its later child subtree then edge c–b length≥3^b−3^c>3^b−3^a+1≥distance a,b, hence bad. Otherwise its parent index j belongs to this later subtree, j>a, and all other path edges end before b; the same inequalities make all path edges shorter than pair distance. Thus precisely later child roots paired with every vertex in earlier child subtrees are bad, counted by B_v, each unique LCA. The total actual number B_DFS(T)=Σ_v B_v.

Write N=Σ_i n_i=n_v−1 where n_v is full descendant subtree cardinality and p_i=n_i/N (nonleaves only). For any nondecreasing probability vector p_1≤...≤p_s, express p as a mixture of uniform distributions on suffixes of sizes t=1,...,s, with weights

ω_t=t(p_{s−t+1}−p_{s−t}), p_0=0.

Weights nonnegative, sum1 by telescoping; the mixture recovers every coordinate by summing ω_t/t over suffixes containing it. For suffix-uniform of size t, the cost Σ_i(s−i)p_i=(t−1)/2 and entropy H_2(p)=log_2 t. By linearity of cost and concavity of entropy,

Σ_i(s−i)p_i ≤ c_s H_2(p),   c_s=(s−1)/(2 log_2 s), s≥2,

since c_t≤c_s for t≤s (x↦(x−1)/ln x increasing because ln x>1−1/x). The t=1 term cost and entropy zero. Equality for uniform p. Thus c_s is the sharp local coefficient, not the source's much larger Δ² coefficient. For s=1 cost0 and no entropy issue.

Multiply by N and use H_2(p)=log_2 N−N^-1 Σ n_i log_2 n_i to obtain

B_v ≤ c_k [ (n_v−1)log_2(n_v−1) − Σ_i n_i log_2 n_i ]
    ≤ c_k [ n_v log_2 n_v − Σ_i n_i log_2 n_i ],

with leaf contributions zero by convention 0 log 0=0. Sum over all vertices: child terms telescope, leaving c_k n log_2 n. This proves the improved all-tree bound, c_k=(Δ−2)/(2log_2(Δ−1)), when Δ≥3. Source construction and subtree sorting known, entropy sharpening new relative to source. Algorithm uses exponential-size coordinates as source, no polynomial area assertion.

Asymptotic sharpness for this algorithm: fix k≥2 and take the complete rooted k-ary tree of height h rooted initially at its natural top. Its maximum undirected degree is k+1, and n=(k^{h+1}−1)/(k−1). For each interior vertex all child subtree sizes equal. At every depth d<h, sum of B_v over that level is (1/2)(k^{h+1}−k^{d+1}), by direct substitution. Therefore total

B_DFS=(1/2)[h k^{h+1}−k(k^h−1)/(k−1)]
     ~ [(k−1)/(2 log_2 k)] n log_2 n

for fixed k, h→∞. If rooting at a leaf as in the bound, only vertices on the single old root-to-new-root path change their oriented descendant subtrees; at depth d on that path, old cost from its children can be O(k^{h−d+1}), sum O(n). New child sizes consist, at each changed vertex, of one potentially huge child containing the old root (placed last by sorted size once larger than any other), and remaining old sibling branches with total O(k^{h−d+1}); even if huge child is not last, then its size is at most that of one sibling, still bounded by the same. Local cost O_k(k^{h−d+1}), sum O_k(n), plus the new leaf root cost0. Thus rerooting changes total by O_k(n), insufficient to change leading term. This proves sharpness of the leading constant for the exact leaf-rooted size-sorted DFS drawing algorithm. It says nothing about best EMST drawing of these balanced trees (in particular low degrees allow EMST realization by prior).

## 6. Source and priority boundaries

Source arXiv2607.20007 §6 Q3 explicitly asks minimum Gabriel bad pairs for trees, and Theorem18 gives Δ² n log n. Its Theorem17 star computation pertains to EMST bad pairs, not Gabriel. The classical closed-Gabriel block bound is directly credited to Lenhart–Liotta, Thm4.1; we reconstructed it via MST and diameter geometry. Boca/Bose–Lenhart–Liotta older exact characterization of zero-violation Gabriel trees is also prior and untouched. The recent GD 2026 source itself cites genuine Gabriel tree degree restriction. Targeted title/ID, exact Gabriel bad-pair star, entropy improvement searches returned current source and older exact zero/EMST-star literature, not these explicit quantitative formulas; exact arXiv ID internal GitHub search zero. This is a provisional scoped contribution. No claim solving general Gabriel optimization, recognition, area requirement, or bounded-pathwidth source questions; no new count of a full named conjecture. No public edits or outreach.
