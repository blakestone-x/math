# Rank36 analytic high-girth ordinary orders 38 and above

## Scope and thresholds

Let K be simple connected bridgeless cubic on even ordinary order O≥38, ordinary girth at least six. Subdivide R=35−O/2 distinct links (feasible O≤70). Then U has order N=35+O/2, size m=35+O. An ordinary six-ring with no internal mark is handled by the existing hexagon rank-drop-two transfer and the rank34 constructive sixteen-edge theorem; here assume decorated girth≥7. We prove seventeen acyclic matching edges in this high-girth scope. Square and pentagon transfers address lower triangle-free girths separately. The O36 companion is [the ordinary-order 36 proof](ordinary-order-36.md). No order below36 is claimed.

In maximum matching deficiency d, Tutte–Berge gives d≤floor(R/3) and d≡N mod2. Choose a maximum maximizing exposed ordinary count t. The quotient has h=(N−d)/2 vertices and m−h−2d−t edges; is simple triangle-free, and every square has at least two OO turns by ordinary girth six. Induced quotient forests lift. [Alon–Mubayi–Thomas](https://doi.org/10.1002/jgt.1028) gives (h+t+35)/4, hence h+t≥30 suffices. Componentwise [Shi–Xu](https://doi.org/10.1002/jgt.22104) has numerator 5(h+t+35−c) over19; the target is numerator>304, thus h+t≥26+c is sufficient without improvements. One clean suppression/leaf restoration adds four numerator units, and taking a whole tree of order n adds 4n.

Use marked reachability as in [the rank-34 high-order proof](../rank34-high-orders/README.md): reached marked graph E on ordinary set A has surplus d−t and each component positive excess; connected spanning-unicyclic rematching makes Q have exactly the connectivity of K minus the exposed ordinary vertices. For at least one exposed unit it can produce one leaf or clean degree-two OU reduction (erase a cycle link incident to branch a, orient a connected spanning unicycle in each E component, and a has only OU neighbors). For two exposed units use the prior two-clean kernel construction; its only connectivity-splitting case (three-loop star) requires ≥21 marked links, above all R in this manuscript. Clean pairs have distance≥3, so both suppressions remain triangle-free. The sole exposed unit's located shore contains at least eight retained units, since any reached component of positive excess uses at least eight ordinary vertices, all matched to retained units.

The incidence Hall deficits D satisfy D≤1,2,3,4 for R≤11,13,15,17 respectively: girth-six density gives v≥10 if e≥v+2, v≥11 if e≥13; e≥v+4 with e≤15 would force v11,e15 and an impossible ≤3 ordinary cut; e≥v+5 with e≤17 forces v≤12 and cut≤2, impossible. Augment the incidence matching without uncovering its matched units to infer t≥d−D. Ordinary cut minima at boundary 2, nontrivial 3, cyclic 4 and cyclic 5 are respectively 14,13,12,11. Exposed ordinary vertices are independent in K: a marked mutual link would have its unit exposed adjacent to them, and unmarked adjacency is already forbidden. Thus exact ordinary boundary after t deletions is 3t. K minus one ordinary is connected by cubic bridgelessness.

After two deletions c≤3, and if retained ordinary order<42 then c≤2 since three would be two-shores. For three deletions, c4 would require three two-shores under budget nine; hence c≤3 throughout O≤42. At O≤40, c3 includes a tree: three cyclic shores under boundary budget nine need ≥39 ordinary vertices (dominate their sorted cuts by (2,2,5),(2,3,4),(3,3,3)). For t4, c≤4 when retained ordinary order<42 (five needs three two-shores under budget twelve). In c4 at least one tree when retained order is 36 (three cyclic cuts under budget10 already require≥34, so with a fourth cyclic ≥40); when retained order ≤34 there are at least two trees, since if the fourth component is a tree its cut is ≥3, then three cyclic cuts use ≤9 and need ≥39.

## Numerical O42 and above

At O≥62, [Fürst–Rautenbach Theorem 1](https://arxiv.org/abs/1710.10076) gives at least ⌈(O+35)/6⌉≥17; its two small exceptions do not occur. At O60 we have R5 and h≥32, so AMT applies. For the rest:
* O58,56,54: minimum h31,31,30, respectively, AMT.
* O52: (d,h)=(1,30),(3,29), the latter t≥2, AMT. O50: (0,30),(2,29), latter t≥1, AMT.
* O48: (1,29),(3,28), latter t≥2. AMT except d1,t0, which is connected Shi–Xu.
* O46: (0,29),(2,28),(4,27). At d0 and d2,t≤1 use connected Shi–Xu, d2,t2 AMT. At d4,t≥2 by R12 Hall, t2 has h+t29,c≤3 and t≥3 AMT.
* O44: (1,28),(3,27), R13. d1 connected. d3,t≥1; t1 h+t28,c1, t2 h+t29,c≤3, t3 AMT.
* O42: (0,28),(2,27),(4,26). At d0 connected. At d2,t≤1 connected, t2 h+t29,c≤2. At d4 R14 gives t≥1; t1 h+t27,c1; t2 h+t28,c≤2; t3 h+t29,c≤3; t4 AMT.

## Exterior edge lemmas used for O38/40

For induced proper ordinary exterior graphs, use the full-host thresholds 4/7/13 edges giving 2/3/4 acyclic matches in [the rank-30 order-26 proof](../rank30-o26-complete/README.md) (in particular handle m14 without dropping host edges). Eleven edges on 10 or 11 active vertices give four by the older [the rank-30 order-28 proof](../rank30-o28-complete/README.md) small core. Twelve edges on ≥11 active vertices likewise give four: a leaf or adjacent degree-two pair exists (if minimum degree 2, n3≤2 when m12,n≥11), choose such an edge and prune costing at most five, leaving ≥7.

**Nineteen or more edges give five** for a proper induced exterior here. At ≥21, select an edge incident to a positive-degree vertex of degree≤2 (no induced proper cubic component, as K connected). Remove endpoints and prune at most two of their outside neighbors so the selected pair has at most one attachment. Cost≤8, retaining ≥13 for four more. For m19 active order≤14 or m20 active order14/15 use the exact full-host lemmas from [the rank-34 order-30 dense proof](../rank34-o30/dense-reached-shores.md). For m19 active order≥15 or m20 active order≥16: if a leaf or adjacent degree-2 pair, lose ≤5. Otherwise minimum degree2 and lows independent. There are enough low incidences to highs for some high w to have two low neighbors v,v' (2n2>n3 at these counts). Select w−v, prune v' and the other neighbor of v at loss≤7. The removed vertices are a 4-path and no retained vertex is adjacent to two of them by girth≥6, so no new isolate in this minimum degree2 case. If remainder <13 edges, it has 12 edges on ≥11 active vertices, handled above. Thus five.

Therefore ≥27 edges gives six after one ≤8 preliminary step, and ≥35 gives seven after two. The same cost≤7 reduction also shows **26 edges on 20 or 21 active vertices give six:** leaf/adjacent low loses≤5. Else min-degree2 and 2n2>n3 at these counts, so use high and two low with loss≤7 to leave ≥19 for five. Whenever outside ordinary matches are transferred through U subdivisions, replace a matched subdivided link by a chosen old endpoint matched to the unit, dropping the other old endpoint. It only introduces a leaf and no additional connection to the inside.

## O40 numerical and dense low rows

O40 gives R15 and (d,h)=(1,27),(3,26),(5,25); Hall t≥d−3.
* d1 connected. d3,t1/2/3 has h+t27/28/29 with c≤1/2/3 respectively. d3,t0 dense below.
* d5,t3 gives h+t28; c≤2 directly, c3 gets a tree and one clean over base300. At t4 h+t29: c≤3 directly, c4 gets a tree and clean over300. t5 AMT. d5,t2 dense below.

The omitted two cases have reached excess 3, v=|A|≤12; every positive-excess marked component needs at least eight ordinary vertices, so E connected. The ordinary density forces v≥11. Extra interior links k give δ=v−6−2k. For v11, δ5,k0 (δ3 on only eleven forbidden). For v12, δ6/k0 or4/k1. Take v−1 inside matches from a marked spanning tree whose omitted root covers the extra link when present. Outside m_out=(3(40−v)−δ)/2, delete b exterior port owners P leaving N with ≥m_out−3b+δ. When specified for k0, cross through a unique exterior owner p, root inside at its opposite a and match a−p, or a−unit (omit p) if marked. Omit all other owners and prune at most one of p's two N-neighbors at loss≤2 if needed to keep at most one exterior attachment; then no cross cycle.

* v11δ5: m_out41. b≤3 leaves≥37 for seven exterior, plus ten inside. b4/5 unique cross, after any pruning ≥29 for six, plus cross and ten inside.
* v12δ6: m_out39. b≤5 leaves≥30 for six, plus eleven inside; b6 unique cross preserves≥25 for five, plus cross. δ4 gives m_out40 and deletion leaves≥32 for six directly.

## O38 numerical and dense low rows

O38 gives R16, (d,h)=(0,27),(2,26),(4,25). At d0 connected; d2,t0 one connected two-clean rematching improves base300 by eight; t1 connected passes, t2 c≤2 passes. At d4,t2 use two clean, improving base at least300; t3 either c≤2 direct or c3 one clean+tree over300; t4 h+t29, c≤3 directly and c4 at least two trees over300. For t0/1 go to dense shores.

At t0 reached excess4 with v≤12 gives connected v12,e16,δ4 (v11 cut≤3 impossible). Rooted eleven inside, m_out37, port deletion yields≥29 edges for six.

At t1 reached excess3 on v≤13 is connected and v≥11. As above δ=v−6−2k; use rooted tree with one omitted root at extra link if k1, and at most two roots covering extra links when k2, extending to a spanning rooted marked forest. Thus inside count v−1 or v−2. Proceed:
* v11 δ5,k0, m_out38. b≤2 delete to≥37 for seven outside. b3/4 unique cross and ≥29 after pruning, six plus cross. b5 with a P-edge choose its endpoint for cross and no prune, giving ≥29. If P independent, N has order22,size28. If some N vertex degree≤1, choose P neighbor as cross owner and prune it (loss≤1), preserving≥27 for six. If no such low, choose any cross owner and prune its N-neighbor of N-degree exactly2, giving 21 active vertices (no isolates since N previously minimum 2) and 26 edges, whose six-edge lemma applies. Ten inside plus cross and six exterior.
* v12 δ6/4 at k0/1, m_out36/37. At δ6 b≤5 delete to≥27 for six, b6 cross retains≥22 for five plus cross. At δ4 delete to≥29 for six. Eleven inside.
* v13 δ7/5/3 at k0/1/2, m_out34/35/36; port deletion retains≥20/25/30, enough for five/five/six with twelve/twelve/eleven inside.

This completes O38 and higher without any new finite check.
