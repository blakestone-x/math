# Bipartite minimum sum bundle coloring with connected or independent partitions: constant-bundle NP-completeness

Two independent cold mathematical/source audits passed on the exact frozen proof, 28 December 2026. Source T. Ito, N. Kakimura, N. Kamiyama, Y. Kobayashi, Y. Okamoto, *Minimum Sum Coloring with Bundles in Trees and Bipartite Graphs*, arXiv:2509.15080v1 https://arxiv.org/pdf/2509.15080v1, printed p17 §5 second open question asks complexity for bipartite graphs when bundles form an independent or connected partition. Literal unrestricted number of bundles already NP-hard by their own Theorem3 (independent partition on paths), and connected partition includes every-singleton bundle ordinary sum coloring, NP-hard on bipartite graphs by Bar-Noy–Kortsarz 1998 cited as their [3]. We explicitly credit these and do NOT claim a first answer to that trivial unlimited-bundle reading. Instead sharpen their meaningful fixed-number analysis (Theorems10–13): hardness with a constant number of partition bundles even under connected/independent restrictions, using an explicit two-shore palette construction. We do not claim optimal thresholds on number of bundles. Direct source and current author site as in companion §5-first FPT manuscript; exact title/connected partition/fixed number searches found source and no matching strengthening, repo exact identifier empty. Priority provisional. Source's own Theorem10 reduces bipartite 3-list coloring with auxiliary palette paths, credited; distinct new gadgets keep disjoint connected or independent bundles and force both-shore palette.

## Theorem

Minimum Sum Coloring with Bundles (proper positive-integer coloring, cost Σ_B w_B max_{v∈B} c(v)) on connected simple bipartite graphs with a partition into bundles is NP-complete under each condition:
- connected partition, exactly 5 bundles, weights in {1,4};
- connected partition, exactly 7 bundles, all weights 1;
- independent partition, exactly 8 bundles, weights in {1,5};
- independent partition, exactly 18 bundles, all weights 1.
The same NP-hardness holds for each fixed larger number of bundles in the respective case, by adding cost-one singleton leaves as specified below. These are sufficient constants, not proven sharp. The decision problem is in NP even for arbitrary weights in binary by compressing used color labels into [n], which preserves properness and never increases cost.

All constructions reduce Bipartite 3-List-Coloring, NP-complete as cited in source p14 following Golovach–Paulusma and Jansen–Scheffler. Input G with given bipartition (L,R) (compute if needed) and each vertex allowed set L(v)⊆{1,2,3}. Empty lists immediately yield NO, can map to fixed impossible budget instance with same bundle restriction; actual construction also works with empty lists since all three anchors forbidden in converse. We avoid using an arbitrary high palette: budgets force exact 1/2/3 caps.

## 1. Common palette skeleton and list wiring

Use fresh vertices with given bipartition roles. A-type anchor a on left and B-type anchor b on right, each singleton bundle; sometimes duplicate a_i,b_i. A palette P-copy is an edge p_L p_R with p_L left, p_R right, and connect p_L to ALL B-type anchors b_i. Palette Q-copy is q_L q_R with q_L left, q_R right, and connect q_R to ALL A-type anchors a_i. A P- or Q-copy is either one size-two connected bundle (connected-partition versions), or two endpoint singleton bundles (independent-partition versions).

If at least one A- and one B-anchor are color1 and some P-copy has both colors at most2, then that P-copy has p_L=2,p_R=1, forced by edge to b=1 and its internal edge. Similarly a Q-copy with both colors at most2 has q_L=1,q_R=2. In independent version, the sufficient condition is sum of its two singleton colors =3 (positive unequal integers necessarily1,2). Call such a palette copy good.

Introduce z_L left and z_R right. Connect z_L to every p_R and every q_R, and z_R to every p_L and every q_L. If there exists one good copy of each, then z_L has neighbors1,2 and z_R has neighbors1,2. At main cap≤3 in both sides they must be color3; even before such cap, their colors ≥3. Desired exact palette is therefore:
  Left: q_L color1, p_L color2, z_L color3.
  Right: p_R color1, q_R color2, z_R color3,
using all copies when constructing a YES coloring. To impose list L(v) on any original vertex, for each forbidden color c∈{1,2,3}L(v), join v to all opposite-shore palette anchor copies for that color (z opposite is unique). Thus if correct palette exists and v color≤3, its color must be in L(v). Conversely a proper list coloring of G extends to these edges when all copies take desired colors. Keep all original G edges. All edges cross declared bipartition.

The main vertices comprise original vertices, z_L,z_R, any auxiliary path interiors defined below, and connectivity fillers. For connected partition versions use ONE main bundle containing all main vertices. For independent versions use TWO main bundles separating main left and right vertices (nonempty since z_L,z_R). All other vertices belong uniquely to indicated singleton/edge bundles, so partition exact.

Connectivity without disturbing a prescribed 1/2/3-coloring: after creating main vertices, for every main vertex v≠z_L add a fresh path from v to z_L of length2 if they lie on same shore and length3 if opposite shores; all new internal vertices are also main, and paths otherwise disjoint from each other and old graph. These paths preserve bipartition and make the induced main subgraph connected, containing an edge and vertices on both shores. Any prescribed colors in {1,2,3} on endpoints of a path of length≥2 extend to a proper 3-coloring: length2 choose middle color avoiding both, length3 choose first interior color different from first endpoint then second interior color different from first interior and last endpoint. Thus these paths never restrict the original coloring. All palette and singleton anchors connect to the main component through their z-neighbor and palette edges or edges to palette ports. Hence full graph connected, not merely main. No parallel edges or loops: all auxiliaries new, repeated edges in original graph excluded, and list edges unique by distinct endpoints. Construction polynomial size (copy numbers constants).

## 2. Five weighted connected bundles

Take one anchor of each type and one P and Q copy. The four nonmain bundles (two singleton anchors, two palette edge bundles) have weight4 each. Main bundle has weight1. No further anchor paths needed. Budget C=27 =4(1+1+2+2)+3.

Every singleton cap≥1, palette edge cap≥2, so nonmain cost≥24. Any increase by one in a nonmain cap adds ≥4, impossible with budget27 even if main cost were only1. Thus all nonmain caps at their minimum, both anchors color1 and both palettes good. Consequently z_L,z_R≥3, while main cap≤3 by remaining budget, so exact color3 and all original vertices ≤3. List wiring yields a valid input coloring.

Conversely valid input list coloring extends with a=b=1, p_L=2,p_R=1,q_L=1,q_R=2,z_L=z_R=3 and connectivity paths 3-colored. Then cost exactly27, palette edge bundles connected, main connected, singleton anchors connected by convention. This proves equivalence.

## 3. Seven unweighted connected bundles

Take two A-anchor copies a_1,a_2, two B-anchor copies b_1,b_2; each singleton bundle. One P and one Q copy (edge bundles), and one main bundle. All weights1. In addition to common skeleton, for EVERY pair a_i,b_j add a fresh path of length3 from a_i to b_j, with the two internal vertices belonging to main (a_i−x_R−y_L−b_j). Include these interiors in the later connectivity construction. Budget C=11 =4+2+2+3.

Nonmain baseline sum 8 (four singletons min1 and two edge bundles min2). Main contains an edge, hence cap≥2. Any feasible coloring at cost≤11 has nonmain excess over 8 at most1. Since two anchors of each type, if both of one type were ≥2 their excess≥2, impossible. Thus at least one anchor a_i and one b_j color1. Their connecting length3 path has two adjacent interior vertices both adjacent to a color1 endpoint, so they have distinct colors≥2, one at least3. Main cap≥3. Therefore nonmain excess zero, all anchors color1, palettes good, main cap exactly3. Same list extraction works.

For YES extension all anchors1, desired palettes, z both3, valid list coloring; color every length3 anchor path internal by2,3 in order, then extend all connectivity filler paths. Cost11 exactly. This uses seven disjoint connected bundles. No weight simulations increasing bundle count with n.

## 4. Eight weighted independent bundles

Take one A and one B anchor singleton. One P and one Q copy, but put EACH palette endpoint in its own singleton bundle. Thus six nonmain singleton bundles. Group main by shore into two independent bundles. Weight5 on each nonmain singleton, weight1 on each main shore. Budget C=46=5(1+1+3+3)+3+3.

For each palette pair its endpoint singleton color sum≥3, by positive proper coloring, and anchors≥1 each, so nonmain color-sum baseline8, cost≥40. Both main shore bundles nonempty, each max≥1. Nonmain excess≥1 costs5 so even minimum remaining main2 would yield≥47>46. Hence anchors1, each palette pair sum3 (good); z_L,z_R≥3, which forces both main caps≥3. Remaining budget6 gives both exactly3. List extraction as before.

For YES extend desired palette, original colors, and filler paths with ≤3; both shore z force cap3. Nonmain baseline8, total46. Every bundle independent (singleton or all main vertices of one global shore). Exactly eight nonempty bundles, all weights1 or5.

## 5. Eighteen unweighted independent bundles

Take FOUR A-anchor singleton copies and FOUR B-anchor singleton copies. Take TWO P palette copies and TWO Q copies, EACH endpoint separate singleton. Thus 8+8=16 nonmain singleton bundles. Add two main shore bundles as before. All weights1. Add every A-to-B anchor pair length3 path with fresh internal main vertices as in §3 (16 paths, constant number); connect main using common filler paths. Budget C=26 =8 +4×3 + 3+3.

Nonmain baseline color-sum 20 (8 anchor singleton minima and four palette pairs sum≥3). Main shore caps sum≥3 because some main edge lies between the shore bundles (anchor paths contain main edge). Therefore nonmain excess over20≤3. If all four anchors of one type were ≥2, their excess≥4, impossible; hence at least one A and one B anchor1.

Their length3 path interior vertices belong to opposite main shore bundles and must be adjacent distinct colors each≥2, so main caps sum≥5. Now nonmain excess≤1. With two palette copies of each type, at least one P pair and one Q pair have baseline sum3 (otherwise each pair of that type exceeds3 and combined excess≥2). These good palette pairs are correctly oriented because their specified port connects to all opposite anchor copies, including one color1. Thus z_L,z_R≥3, so main caps sum≥6. Budget forces equality6 and both caps exactly3; nonmain excess0 implies all anchors1 and all palettes good. Again list extraction.

For YES extend all anchors1, intended palette copies, valid original list colors and z both3, all anchor paths interior2,3, all short main fillers 3-colored. Nonmain cost20, both main caps3, total26. Partition independent by shore and singleton, exactly eighteen bundles.

## 6. Larger fixed bundle counts and source scope

Each construction remains hard with any fixed additional number d of singleton bundles: add d fresh leaves adjacent only to an existing palette p_L (desired color2), each its own singleton weight1, budget increased by d. For input YES all leaves color1, no effect; any feasible extended coloring restricts to old graph with cost≤old budget because every new singleton costs≥1. This preserves bipartite connectedness and partition type; additional leaves singleton independent and connected. All four families therefore exact sufficient constant thresholds for NP-completeness, not optimal palette count. Existing source unrestricted families have lower thresholds 4 unweighted/3 weighted; gap between those and our partition constants is left open. The literal §5 second question with no bound on bundle count already follows from their independent-partition path hardness and classical singleton bipartite sum-coloring hardness, and is fully credited. The above stronger constant-bundle result is the actual contribution. No external acceptance or priority claim.