# Sharp asymptotic universal integral witness bound: W(n)=3n/4+O(1)

**Theorem.** Every finite connected simple nonplanar graph G on n≥5 vertices has a positive integral edge metric with
\[
Q_w(G)=H_1(G;\mathbb Z)/\mathcal R_w(G)\cong\mathbb Z,
\qquad \max_e w_e\le \lceil 3n/4\rceil+20.
\]
The primary lower bound max{3,ceil(3(n−3)/4)} from Zhao et al., arXiv:2612.31203v1, Proposition6.2, then proves
\[
W(n)=(3/4)n+O(1),\qquad\lim_{n\to\infty}W(n)/n=3/4.
\]
This fully resolves the sharp **leading asymptotic coefficient** in the primary open problem following §6; it does not assert the exact integer W(n) equals the lower bound, nor that the additive 20 is optimal. For multigraphs, loops and parallel edges can be added redundantly as discussed at end. Independent cold proof audits passed; all foundational pieces and arithmetic recorded below.

## 1. Dependencies and division into regimes

Primary Zhao et al. *A Characterization of Planarity by Nonexpansive Circle Retractions*, arXiv:2612.31203v1, https://arxiv.org/html/2612.31203v1:
- Theorem3.1 (redundant edge completion if all tied shortest return differences lie in retract subgroup), Lemma2.1 integral calibration, edge-coordinate retract test, planar Q0 theorem.
- Sections4.1–4.3 (K5 and K3,3 Möbius witnesses, winding primitive functional β, short face retract generators, boundary D of winding 2, min nonzero-winding circle length m>ρ=ℓ(D)/2).
- Lemmas5.1,5.2,5.3,5.4 (parity of winding and ties, topology of K5-only graphs, breadth-first shortcut distance bound, minimal largest K3,3 branch geometry), Table1 and primary cut metric labeling, Proposition6.2 lower bound.

If no K3,3 subdivision exists, previous proof [../sharp-kuratowski-network-witnesses-4428/theorem.md](../sharp-kuratowski-network-witnesses-4428/theorem.md) (independently internally audited) gives exact Q=Z with max ≤max{3,ceil(3(n−3)/4)}+2, within target. It uses branch decomposition by Lemma5.2 and arbitrary Q-zero network completion.

Now take K3,3 subdivision H minimizing largest branch count K. Let J,r,q next three largest counts (repetitions), S0=K+J+r+q, v=|V(H)|, f=n−v; v≥S0+2. Primary cut metric plus BFS completion gives bound max(K,r+1)+r+s(f), s(f)=min(f,2floor(f/3)+1). If ≤ B=ceil(3n/4)+20, done. Otherwise necessarily r<K (if r=K, J=K, its bound ≤2K+1+2f/3+1<3n/4+20). Cut failure yields
\[
K+r-3J-3q>82+f/3,
\]
so K>2J+82, f<3S0, r+q<K/2, K>54.6.

Use improved one-long metric and labeling of [short-exterior.md](short-exterior.md) §4. Briefly, when second/third branch labeling permits, assign a0=AB longest, second one of a1,a2,a4,a5; third avoids a3,b2. Set b=max(r,floor((K+J−3r)/4)), c least≥q of parity opposite K, x=ceil(K/2)+1, y=floor(K/2)+b,z=K+2−2b, totals a=(K,x,y,z,y,x), b=(b,b,c). Guards b≥r, c≤b+1, 2b+c≤K+1, z≥q, all segment lengths cover branch counts and totals≤K. Direct primary Table1 substitution gives all nonfaces ≥2K+3, faces even ≤2K+2, and U-cycle odd; thus exact Q_core=Z, m>ρ=2K+2, β parity identity and diameter≤2K<ρ. If labeling impossible (second/third both disjoint from AB and adjacent in residual K2,2), all top three fit into primary two-corner cut; use baseline q. If that cut fails B as well then K≥3J+4 and choose original improved b=floor((K+J)/4), all old primary guards; same bounds below. This finite labeling/inequality argument is fully detailed in prior note §4.

Assign AB units, other branch segments all unit except possibly one central segment, so each subdivision vertex off AB interior reaches a nearest corner at cost ≤half its branch count, and all core segment weights fit
U=ceil(3S0/4)+3.
The following **unconditional core geometry** holds for original subdivision vertices, independent of exterior H-path lengths:
(a) any pair off AB interior is at distance ≤U unless their chosen nearest corners are precisely A,B. Indeed same branch costs ≤U (except AB endpoints A,B); distinct other branches cost at most L+(J+r)/2 ≤U, where L=max(x+b,x+c,z+b) bounds all corner distances other than A,B (include x+c when c=b+1; its extra 1 is within the explicit +3 margin in the prior note). If one vertex is A or B, its nearest corner is itself and the same bound applies; if both off-AB vertices lie on one other branch, that branch total≤U, even though J+r half bound is not needed. These facts verified in §4 prior note.
(b) for an off-AB vertex x, d(A,x)+d(B,x)≤K+c+3+J, by primary explicit corner route (10) and nearest-corner cost ≤J/2.
(c) all subdivision vertex distances ≤R=max{U,K+(J+r)/2+2}, by combining nearest corners, AB unit path, and (b) averaging for a point of AB.

If f+1<K−J, the complete short-exterior theorem in prior note §§1–4 gives B, using Lemma5.4 and one parity shortcut, with no further restrictions. Henceforth f≥K−J−1. As in prior note set T=U+ceil(3f/4)+4≤3(n−2)/4+9<B, and build unit simultaneous BFS forest F rooted at H, Y=H+F. For unassigned xy distinct roots define t=h_x+h_y; Y-distance t+d_H(πx,πy). Same-root distance ≤f<T because cut failure f<3S0, so no such edge is long (distance>T).

Any long edge has t>T−R≥3f/4+4−max(0,(K−J−r−3q)/4−1)>f/2+4, using f≥K−J−1. Thus each of its two root-to-endpoint forest portions (depths differ ≤1 by breadth-first search) has >f/4 edges. The first-child branches of F containing long portions are therefore at most three: portions in different first-child tree branches are edge-disjoint. A long edge always joins two distinct-root branches. Call an unordered pair of these long branches a *pair type* if some long edge joins them.

## 2. Fundamental new observation: at most two long pair types

Suppose three long pair types exist. Then there are exactly three distinct first-child branches B1,B2,B3 and all their pairs occur; roots u1,u2,u3 necessarily distinct. Each B_i has >f/4 edges. For any long edge of pair ij, its forest t lies in B_i∪B_j, so t<3f/4. Longity t+d_H(u_i,u_j)>T=U+ceil(3f/4)+4 implies d_H(u_i,u_j)>U. Thus the three original H roots have all mutual distances >U. We show impossibility using (a)–(b).

If none is internal on AB, (a) would force the chosen nearest corners of every pair to be A,B respectively, impossible for three vertices. If exactly one p lies internal on AB, the other two x,y have nearest corners A and B (or reverse) by (a). Using unit AB, d(p,x)+d(p,y)≤K+J<2U, contradiction to both >U. If exactly two p,q lie internal on AB, their distance along AB s>U because their H-distance >U and the direct AB segment is an available route. Order p toward A and q toward B. For the third off-AB root x, (b) gives
\[
d(p,x)+d(q,x)\le K-s+d(A,x)+d(B,x)<2K-U+c+3+J<2U,
\]
the last inequality because c≤q+1 (in this expression q denotes fourth branch count) and 3U≥9S0/4+9>2K+c+3+J. Again impossible. Finally three internal AB roots have some pair direct path distance at most K/2<U. Contradiction in every case. Therefore at most two long pair types.

This is the key structural resolution: although there are up to three long forest branches, their pair graph cannot form a triangle. The high-weight central segment placement ensures the claimed metric geometry for **original vertices**; arbitrary points inside edges need not satisfy the same triple bound.

## 3. Zero or one long pair type

If zero, assign every remaining edge its Y-distance; old shortest ties have zero β (forced forest parts, H geodesics have equal winding), so primary Thm3.1 completes.

If one pair type, use fully proved cheap-shortcut result [cheap-shortcut.md](cheap-shortcut.md). It chooses one g with roots u,v, local d=d_H(u,v), depth sum t_g, parity-compatible length among {max(1,d−t_g+1), plus1}. Hence alternate path S via g from u to v has length >d, and maps nonexpansively to chosen core shortest path P (forest subbranches collapse). Exact Q=Z after adding g by private-edge retract and calibration. Every other long edge same pair has corresponding forest path total ≤2f−t_g−t_xy. Using t>T−d and d≤R≤U+f/4+9/4, cheap g makes all returns ≤T by the two alternatives w_g≤2 or w_g≤d−t_g+2 (arithmetic in that note §2). Tied final returns preserve quotient, by parity if T<ρ, otherwise projection comparison onto at most three core geodesics (see §5 common parity bound below). Thus all remaining lengths their Z-distances fit T.

## 4. Two long pair types: expensive parity shortcuts on a cluster forest

There must now be three long first-child branches, with pair graph a two-edge path (possibly its two terminal branches have same H root; no long edge joins same root). Select one long edge g for each pair type. For g=ab set d=d_H(πa,πb), and choose w_g∈{d+2,d+3} with parity w_g≡d+h_a+h_b mod2. These lengths ≤T since R−U≤f/4+9/4 and T−U≥3f/4+4 (f≥K−J−1≫1).

Let Z=Y plus the two shortcuts. For any other long xy in pair type ij, select its corresponding g. Each pair of corresponding upward forest portions overlaps (there is a shared first-child edge). The union of those four portions lies in B_i∪B_j, with edge count <3f/4 because third branch has >f/4. Thus the sum of two corresponding endpoint-to-endpoint forest paths is <3f/2−t_g−t_xy. Both t_g,t_xy>T−d (same root pair). Via g return distance <3d+3f/2−2T+3≤T, because
3d+3f/2+3≤3U+9f/4+39/4<3T
(using R≤U+f/4+9/4 and T≥U+3f/4+4). Nonlong returns only decrease.

It remains to prove Q(Z)=Z and zero-winding final ties. Collapse F to H roots and send each shortcut to a chosen shortest H route between its roots at constant speed, fixing H. Since w_g>d this yields nonexpansive retraction p:Z→H. Define β'=β p_*.

**Shortest-path separation.** Every shortest path in Z (or a subgraph deleting a shortcut) that touches H uses no shortcuts. Indeed consider a subpath from an endpoint x to first H touch r (or any consecutive H-touching segment using shortcuts). Suppose it crosses k≥1 shortcuts, from a_i to b_i. All intervening forest path lengths telescope to at least
h_x+Σ_i(h_{b_i}−h_{a_i})≥h_x−k
because each shortcut is an original graph edge and depths differ by at most1. Shortcut lengths ≥d_i+2, where d_i their root H-distances. Consequently this subpath has length ≥h_x+Σ_i d_i+k≥h_x+d_H(πx,r)+k, strictly longer than direct forest path from x to πx followed by H geodesic to r. Reverse argument for suffix; for between successive H touches use h_x=0. This proves separation.

For each shortcut g, endpoints lie in different components of the shortcut-cluster graph with g deleted. Indeed the cluster graph is a tree, and forest paths avoiding H cannot join different first-child branches. Thus any return in Z−g touches H, and a shortest one uses no other shortcut by separation. Hence C_g=g+shortest Y return is a private-edge retract in Z (shortest return unchanged) and β'=0 because p(g) and its return core geodesic have equal winding. Core face retractions extend by p. These three groups of circles (faces and two private C_g) generate kerβ' because the shortcut coordinates can be killed independently by their private circles, reducing to H1(Y)=H1(H).

If a simple retract circle C in Z has β'(C)≠0, its length ≥m>ρ by projection and core minimal nonzero-winding length. A calibration α of C annihilates all core faces (shorter than C), hence α restricted to H is kβ for integer k. For every shortcut g used in C, the return C−g is not a shortest Z−g return (otherwise, separation and tied H paths make β'(C)=0). Thus C_g is strictly shorter than C, so α(C_g)=0 for every used g. Subtract the shortcut coordinates of C using only these used C_g; residual lies in H1(H) and has same winding. Consequently α(C)=kβ'(C)=1, so k≠0. Evaluating calibration on D gives ℓ(C)≤ℓ(D)/2=ρ, contradiction. Therefore R(Z)=kerβ', Q(Z)≅Z.

Parity on all integral flows in Z holds from old H parity and the two even fundamental C_g (w_g+t_g+d even). For any tied shortest returns their β' difference is even. Both returns touching H use no shortcuts; projection is H-shortest path with forced trees, winding difference zero. Both avoiding H traverse the unique path in the shortcut-cluster tree between their endpoint branches: simple shortest paths cannot repeat an edge, so their shortcut sequences and orientations agree; projection differences zero. If exactly one touches H, projected difference consists of at most two chosen shortcut H geodesics and one H shortest return geodesic, total flow norm ≤3R. If endpoint belongs no selected cluster, H-free return just stays inside its own rooted tree, projection constant, same conclusion. Use common parity bound §5 to deduce zero winding. Assign all remaining edges their Z-distances≤T. Primary Thm3.1 preserves Q.

## 5. Common parity bound and final conclusion

For all previous cases T<ρ, even β' differences of tied returns of length≤T have zero winding by ρ|β'(z)|≤N(z) (projection plus primary period/norm), since norm≤2T<2ρ. When T≥ρ, the projection comparisons above need only 3R<2ρ. This follows from cut failure:
T≤3(S0+f)/4+9 and T≥ρ=2K+2 imply S0+f≥(8K−28)/3. But f<3(K+r−3J−3q)−246 implies S0+f<4K+4r−8J−8q−246≤4K−4J−8q−246. Therefore J+2q<K/3−59, and
R=max(U,K+(J+r)/2+2)≤max(5K/4+4,4K/3−57), so 3R<4K+4=2ρ because K>54.6. All possible ties therefore impose only zero-winding relations.

The no-K3,3 and cut-success cases were already complete; short exterior handled by §4 prior theorem; all remaining long exterior cases reduced to zero, one, or two pair types and handled above. All edge lengths positive integral and ≤B. Hence exact Q_w(G)≅Z, and comparison with primary lower example gives sharp asymptotic W(n).

If multigraphs allowed in W(n) (primary introduction permits them), pass to connected underlying simple graph; it stays nonplanar iff original does, as loops and parallel edges can be drawn locally. Having a metric on underlying graph, add loops of unit length (trivial return) and parallel copies with the same length as original edge. Need check possible tied shortest returns for parallels: if original edge not shortest relative underlying graph, choose length of original edge (≥ its endpoint distance); any two tied shortest returns can differ by a relation already in R(G), since old edge plus any shortest alternative path, when old edge not itself on shortest route, is a retract by primary coordinate test (delete old edge, all shortest returns remain). If old edge itself is shortest, each other tied route together with that old edge also retracts (edge coordinate, shortest route excluding edge, ties attain same length). Thus all tie differences lie in old R; adding parallels redundantly preserves quotient. Unit loops likewise by trivial return. Cap unchanged.

No external peer review, exact additive constant not claimed. This is a full asymptotic answer, not merely a structural partial theorem.
