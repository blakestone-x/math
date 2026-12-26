# Sharp degree-preserving regularization of the Dinitz–Schapira–Valadarsky simple expander sequence

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `87e140fe4b1104eee59159afee74086114af1a0441a779126f4eacab0a957bb3`. Global source slack proof, exact 4.5d+6 edge bound; still centralized explicit not distributed/near-Ramanujan.


Companion to 10609B SHA9c7ef39fad8fad0c3a607fccb158230200d0db37b75ab4684b1a368bf26b3aac. Same source open question DSV arXiv:1507.01196 https://arxiv.org/pdf/1507.01196 §7 “Expanding Simple Expanders.” The companion removes the previous additive +2 degree slack, reduces initial size from O(d²) to O(d), and improves the proved worst-case edit bound from 10.5d+O(1) to 4.5d+6 using actual DSV interpolation structure. Same overall result, not extra named count. Classical regular supergraph and switching prior, and Cohen–Cohen CCC2023 stronger nonexplicit regular near-Ramanujan existence/explicit irregular multigraph spectral theorem credited as parent. This is an explicit simple regular **edge expanding** family, not near-Ramanujan claim. Live main source-ID/title/author before freeze unchanged zero exact.

Theorem: for each even d≥6, the underlying simple graph sequence of DSV's multigraph construction can be completed on the same growing vertex sets [n], n≥48d+97, to an explicitly deterministically constructed sequence H_n of simple exactly d-regular graphs, containing every underlying edge, with
   |E(H_{n+1})△E(H_n)| ≤ (9/2)d+6,
   h(H_n) ≥ d/6−o(d).
The expansion lower is source's asymptotic uniform in n, thus yields positive constant times d for all sufficiently large even d; no quantitatively positive small-d bound beyond inherited source bound asserted. The completion construction exists also for d=6,8 etc. This preserves original degree and one vertex per update, initial size linear d and O(d) update cost, same asymptotic scales as source multigraph theorem. No sharp optimal edit constant or distributed claim.

## 1. Global edge slack of the actual DSV interpolation

Consider an interpolation stage between original BL doubled graph on m base vertices of degree d and its 2-lift on 2m vertices. The underlying base simple BL graph is (d/2)-regular. Let S be the subset of s base vertices already split, U remaining base vertices; current graph vertex count n=m+s. Write e_SS,e_UU,e_SU for counts of base ordinary edges within S, within U, crossing. The actual source Lemmas3.1 and3.2 and construction steps2–4 determine multiplicities:
- Each base U–U edge contributes one edge of weight2 to current multigraph.
- Each base S–S edge contributes two matching edges of weight2 (one per lift fiber copy).
- Each base S–U edge contributes two edges of weight1.
- Each split base vertex v has sibling edge of weight t_v=number of U-neighbors in base, absent if t_v=0.
These follow directly by examining when neither/one/both endpoints split, with 2-lift property and sibling lemma. All non-sibling edges exactly as specified; no other edges. Let G_n be underlying simple graph, replacing positive weights by1. Define total edge-copy slack
   L_n = dn/2−|E(G_n)| = Σ_{present e}(weight(e)−1).
Using above exact enumeration,
   L_n=e_UU+2e_SS+Σ_{v∈S,t_v>0}(t_v−1)
       =e_UU+2e_SS+e_SU−r,
where r=#{v∈S:t_v>0}≤s≤m. Since base edge total e_UU+e_SS+e_SU = d m/4,
   L_n ≥ (d/4−1)m ≥ (d−4)n/8 ≥ dn/24 (d≥6).       (1)
At both stage endpoints the same formula applies, and all DSV n lie in some stage. Thus even though individual underlying vertices can be degree d (zero local slack), globally any d-regular supergraph containing protected subset F⊆E(G_n) has at least L_n≥dn/24 unprotected edges. The previous companion's uniform two-slack-per-vertex hypothesis can be replaced by (1) for this special source.

## 2. Single-edge repair with possible coincident old endpoints

Let H be simple d-regular on n vertices, F⊆E(G_n)∩E(H) currently protected; want to force missing uv∈E(G_n)\E(H). Because max degree G_n≤d and uv missing, F has at most d−1 incident edges at u and v. Thus at least one unprotected edge ua and one unprotected vb can be chosen. Here a,b may coincide, unlike previous parent argument relying on ≥2 unprotected degree. Since uv absent, a,b distinct from u,v, and neither old edge equals other. Let Z={u,v,a,b}∪N_H(a)∪N_H(b), size≤2d+4. At most d(2d+4) edges of H touch Z; by (1) unprotected count≥dn/24>d(2d+4) whenever n≥48d+97. Choose an unprotected edge xy both endpoints outside Z. Remove ua,vb,xy; add uv,ax,by. If a≠b, usual 3-switch. If a=b, that single old neighbor loses two edges and gains two distinct edges to x,y, so still degree preserved. All added edges absent before, no loops or multiplicities, all old removed unprotected and distinct. Thus forcing one missing target edge always ≤6 edits, preserving d-regularity on same vertices and previous protected set. Initial construction from any d-regular circulant by forcing all G_n edges works with this slack bound throughout.

## 3. Vertex insertion and improved source addition count

At update n→n+1 protect common underlying edges F=E(G_n)∩E(G_{n+1}) in H_n. At least L_n unprotected H edges by (1). A greedy maximal matching in their graph has at least L_n/(2d−1)>n/48 edges, enough for d/2 because n≥48d+97. Split d/2 matching edges by the one new vertex x=n+1 as in parent, cost3d/2. This produces simple d-regular graph on [n+1] preserving F. Force all missing newly required G_{n+1} edges via §2, now using slack bound at n+1.

Count newly required simple edges exactly from original source Steps2–4:
- For each unsplit *base* neighbor v of split vertex u, old edge u-v of weight2 becomes weight1 (still present), new u′-v of weight1 appears.
- For each already split *base* neighbor v with pair v,v′, old edges u-v,u-v′ both weight1. One increases to2 (still present), other deleted, and new u′ edge to corresponding other neighbor appears with weight2. Their sibling edge weight reduces by1, cannot create new simple edge.
- If at least one unsplit base neighbor, new sibling u-u′ appears; otherwise no sibling edge.
Thus **all newly present simple edges are incident to the new vertex**, and their count equals d/2+1_{unsplit base neighbor exists}, because base has d/2 neighbors. No other positive edge gains by source construction. In particular a_n≤d/2+1. Steps preserving old common edges ensure only these a_n edges might be missing after insertion; at most six changes each. Total cost ≤3d/2+6(d/2+1)=9d/2+6. Every completed H_n contains G_n, so inherits source §7 expansion h(G_n)≥d/6−o(d). Deterministic polynomial(n) explicitness as parent. Initial n linear degree, exactly retained original simple underlying edges, no extra vertices or degree padding.

This proof uses global spare-edge count instead of per-vertex spare guarantee; saturated vertices never need an unprotected incident edge unless an additional required edge is missing, in which case one is forced by degree bound. The coincident a=b case is necessary and fully checked. No first existence claim and no sharpening Cohen–Cohen near-Ramanujan result. Independent source/proof audit required.
