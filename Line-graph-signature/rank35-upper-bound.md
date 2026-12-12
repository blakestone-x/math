# Rank 35: unrestricted upper bound of 18

**Statement.** For every finite connected simple graph G of cyclomatic number 35, the adjacency signature of its line graph is at most 18. The separate [attainment certificate](rank35-witness/README.md) constructs a graph with signature 18.

## Inputs and notation

For a connected simple bridgeless graph U whose degrees are two and three, put O=number of degree-three vertices, R=number of degree-two vertices and represent its unit rank by
$$
r(U)=|V(U)|-c(U)+2=1+O/2+R.
$$
Here c(U)=|E(U)|−|V(U)|+1 and the degree sum gives c(U)=1+O/2.

The [completed rank-34 proof](https://github.com/blakestone-x/math/blob/ea093c62d4d71270a3aca80e7ecf2a8d46a1ffd9/Line-graph-signature/rank-thirty-four-exact-max.md) supplies (i) the unrestricted scalar upper bound f(34)≤17 and (ii) a **constructive** 16-edge acyclic matching in every such U of represented rank 34. For (ii), apply the unit-scope [rank-34 structural reduction](https://github.com/blakestone-x/math/blob/ea093c62d4d71270a3aca80e7ecf2a8d46a1ffd9/Line-graph-signature/rank34-reduction/README.md#first-two-ordinary-orders) to U: its large-order, long-chain and doubled-bundle branches give the witness directly, and the completed proof's short-seed table and sterile-triangle induction give the rest. This is the matching part of the rank-34 theorem, not a converse inference from the scalar bound.

Use the established scalar bounds f(j)≤floor((j+1)/2) for positive j≤33, and the **constructive** 15-edge witness for simple connected bridgeless unit graphs of represented rank 33, from the bridge-free portion of the [immutable rank-33 proof](https://github.com/blakestone-x/math/blob/79bacce8f76c1ff187014c51cbb4e6291008cd9b/Line-graph-signature/rank-thirty-three-exact-max.md). Its unit scope is literal: any simple connected bridgeless U of minimum degree two and maximum degree three is the compression of a bridgeless cubic multigraph of rank r(U), by replacing each degree-two vertex with an ordinary double pair whose outside links attach to opposite endpoints. That expansion adds one vertex and two edges per unit, keeps all ordinary degrees cubic, and is bridgeless: every old edge stays on a cycle via one member of each relevant double pair, and both links within a new double pair lie on its two-edge cycle. Adjacent original units cause no exception. In the 33 case it is the previously proved matching part, not its scalar signature theorem, which supplies 15 edges.

## Bridge separators in arbitrary roots

Take the branch kernel of the 2-core of G after the usual removal of pendant trees and suppression of paths, and form a connected cubic expansion C by the [arbitrary-root cubic-form reduction](https://github.com/blakestone-x/math/blob/79bacce8f76c1ff187014c51cbb4e6291008cd9b/Line-graph-signature/forest-bounds.tex). It has 68 vertices and rank 35, with loops counted twice in degree. If C has a bridge, its two shores have positive ranks a,b, because a shore on n vertices has internal degree sum 3n−1 and cycle rank (n+1)/2≥1. Also a+b=35, so their parities are opposite and both are at most 34. The [bridge and rooted separator upper bound](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md) applies after contracting splitting trees. An uncontracted bridge survives or becomes a path of bridges in the original core; an expansion bridge inside one splitting tree yields a one-vertex sum. Both side cycle ranks are preserved by the contractions, by restoring the original subdivisions, and by restoring pendant trees or the allowed one-leaf border. Hence
$$
s(L(G))\le f(a)+f(b)\le \lfloor(a+1)/2\rfloor +\lfloor(b+1)/2\rfloor=18.
$$
The endpoint case 1+34 uses the exact scalar bound f(34)≤17; all others use proven smaller bounds. No unit witness is needed in the separator branch.

## Bridge-free compression and its target

Suppose C is bridgeless. A loop in a connected cubic graph of order 68 would force the remaining incidence of its vertex to be a bridge; a triple link would saturate both endpoints and form a component of order two. Neither occurs. Compress each double pair to a degree-two unit. The resulting U is connected, simple and bridgeless. To check simplicity, two exterior links of a double pair ending at one ordinary vertex would force that vertex's remaining link to be a bridge. Two exterior links directly joining the same two pairs would create a whole component of order four. Old parallel links are precisely the compressed pairs, and a loop after compression would come from an excluded loop or triple link. Bridges in the compressed graph would lift to bridges of C. Thus O+2R=68 and r(U)=35.

Acyclic matched edges in U lift to acyclic matched single links of C because at most one endpoint of each double pair is selected, so the subgraph on lifted endpoints projects to a subgraph of the induced forest in U. The cubic-form acyclic matching inequality of the pinned manuscript gives
$$
s(L(G))\le c(G)-1-\nu,
$$
where ν is the size of such a matching. It suffices to find ν≥16. We now find it in any simple connected bridgeless unit graph of represented rank 35.

If O=0, U is a cycle of length 34. Match consecutive pairs among any 32 consecutive cycle vertices; their induced endpoint graph is a path. If R=0, U is a connected cubic graph on 68 vertices, and [Fürst–Rautenbach, Theorem 2](https://arxiv.org/abs/1710.10076) gives at least 68/4=17 acyclic matching edges; its small exceptional components cannot occur.

## One removable unit

Suppose O,R>0. If a degree-two unit w has distinct nonadjacent neighbors a,b, then replace the path a–w–b by ab. This is simple, connected and bridgeless: cycles meeting w use both of its incident edges and survive by shortcutting them, and other cycles stay cycles. Ordinary cycle rank is unchanged and represented rank is 34. Take the constructive 16-edge matching there. If ab was not matched, keep every matched edge and every selected old vertex; restoring w with w unselected can only remove the old selected adjacency ab. If ab was matched, replace it with a–w and leave b unselected. The selected graph deletes b and adds a pendant w at a, preserving a forest. This covers every case in which a single unit can be removed without creating a parallel link.

## No single unit is removable

Suppress maximal degree-two paths to a connected cubic multigraph seed and label each edge by its number of intervening units. A returning chain at an ordinary vertex would use two incidences of that vertex and make its remaining link a bridge, impossible. Any chain with at least two units admits a shortcut (one may take its first unit, whose next unit already has precisely the two specified path neighbors). Thus every chain has zero or one unit. Each positive chain must have a direct companion link, since otherwise its unique unit would admit the preceding shortcut. Simplicity allows at most one direct member in each parallel bundle. If O=2 the seed is a triple bundle, allowing at most two protected units, but the represented-rank equation requires R=33. If O>2 a triple bundle is a saturated component of order two. Since R>0, at least one doubled bundle has lengths (0,1).

The [certified rank-19 local interface](https://github.com/blakestone-x/math/blob/79bacce8f76c1ff187014c51cbb4e6291008cd9b/Line-graph-signature/rank-nineteen-exact-max.md#bridge-free-cubic-expansions-and-the-rank-19-unit-witness) is portable. Its parent is a triangle u,v,w (w has degree two), with spokes ua and vb. The outside is connected because otherwise the two spokes would each attach a distinct component and be bridges. Also a≠b: a common spoke owner has either no remaining edge (the entire graph would be tiny, whereas here |V(U)|≥34), or a sole remaining edge, which would be a bridge.

* **Nonadjacent a,b.** Replace the triangle and its spokes by the fresh edge ab, reducing order by three and ordinary cycle rank by one; the child has represented rank 33. It is simple and bridgeless: the new edge is on a cycle via the connected outside, and any outside edge's former cycle using the old module can use the new edge. Use the 15-edge rank-33 witness. If ab is matched, replace it by the two matches au and bv with w unselected. Among selected endpoints this replaces ab by the path a,u,v,b. If ab is not matched, keep the child matching, add uw and leave v unselected. The new pair has at most one attachment to previously selected vertices (at a), and the old ab adjacency is gone. Both lift with one extra edge.
* **Adjacent a,b.** Both have degree three; otherwise the five-vertex region u,v,w,a,b has at most one outside edge, impossible by connectedness and bridgelessness in this nontrivial parent. Write ac and bd for their other links. Deleting the region leaves a connected exterior with c≠d, by the same two-spoke argument. Replace the whole five-vertex region by the path c,z,d with one fresh unit z. This reduces order by four and ordinary cycle rank by two, giving rank 33. Freshness makes it simple even if cd was present; the new path and outside edges stay nonbridging by the same replacement-of-bypasses argument. Use the 15-edge witness. If cz is matched, replace it by ca and uw, leaving v,b unselected; the newly selected path c,a,u,w attaches to old selected vertices only at c. If dz is matched use db and vw symmetrically. If z is unmatched, keep all child matches, leave a,b,v unselected and add uw, which then has no external attachment. All cases lift with one extra edge.

Thus every bridge-free rank-35 compression has at least 16 acyclic matching edges, completing the upper bound s(L(G))≤18. Together with the separately checked attainment certificate, this identifies the exact maximum.