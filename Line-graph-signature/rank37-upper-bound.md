# Rank 37: unrestricted upper bound of 19

**Statement.** For every finite connected simple graph G of cyclomatic number 37, the adjacency signature of its line graph is at most 19. The separate [attainment certificate](rank37-witness/README.md) constructs a graph with signature 19.

## Inputs and notation

For a connected simple bridgeless graph U whose degrees are two and three, put O=number of degree-three vertices, R=number of degree-two vertices and represent its unit rank by
$$
r(U)=|V(U)|-c(U)+2=1+O/2+R.
$$
Here c(U)=|E(U)|−|V(U)|+1 and the degree sum gives c(U)=1+O/2.

The [completed rank-36 theorem](https://github.com/blakestone-x/math/blob/b03b83544691930213d51c71a9800994b30ec1bc/Line-graph-signature/rank-thirty-six-exact-max.md) supplies two distinct inputs: the unrestricted scalar bound f(36)≤18 and a constructive 17-edge acyclic matching in every simple connected bridgeless unit graph of represented rank 36. The bridge case uses the scalar inequality; a single-unit shortcut uses the constructive matching, not a converse from the scalar result.

Use the established scalar bounds f(j)≤floor((j+1)/2) for positive j≤35 and the **constructive** 16-edge witness for simple connected bridgeless unit graphs of represented rank 35 from the [immutable exact rank-35 result](https://github.com/blakestone-x/math/blob/134740cba053da4509016e4ac8c86cee52952fb6/Line-graph-signature/rank-thirty-five-exact-max.md) and its [literal upper/matching proof](https://github.com/blakestone-x/math/blob/134740cba053da4509016e4ac8c86cee52952fb6/Line-graph-signature/rank35-upper-bound.md#bridge-free-compression-and-its-target). Its bridge-free proof applies to every such unit graph, not just a particular compressed root. If needed one realizes a unit graph as a compression by expanding each degree-two vertex to two cubic vertices with a double link, attaching its exterior half-edges to opposite endpoints. Expansion preserves bridgelessness because both double links lie on a cycle and old edges inherit cycles, and adds one to the cycle rank per expanded unit. This observation does not infer a matching from a scalar signature bound.

## Bridge separators in arbitrary roots

Take the branch kernel of the 2-core of G after the usual removal of pendant trees and suppression of paths, and form a connected cubic expansion C by the [arbitrary-root cubic-form reduction](https://github.com/blakestone-x/math/blob/79bacce8f76c1ff187014c51cbb4e6291008cd9b/Line-graph-signature/forest-bounds.tex). It has 72 vertices and rank 37, with loops counted twice in degree. If C has a bridge, its two shores have positive ranks a,b, because a shore on n vertices has internal degree sum 3n−1 and cycle rank (n+1)/2≥1. Also a+b=37, so their parities are opposite and both are at most 36. The [bridge and rooted separator upper bound](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md) applies after contracting splitting trees. An uncontracted bridge survives or becomes a path of bridges in the original core; an expansion bridge inside one splitting tree yields a one-vertex sum. Both side cycle ranks are preserved by the contractions, by restoring the original subdivisions, and by restoring pendant trees or the allowed one-leaf border. Hence
$$
s(L(G))\le f(a)+f(b)\le \lfloor(a+1)/2\rfloor +\lfloor(b+1)/2\rfloor=19.
$$
The endpoint case 1+36 uses the verified scalar bound f(36)≤18; all others use proven smaller bounds. No unit witness is needed in the separator branch.

## Bridge-free compression and its target

Suppose C is bridgeless. A loop in a connected cubic graph of order 72 would force the remaining incidence of its vertex to be a bridge; a triple link would saturate both endpoints and form a component of order two. Neither occurs. Compress each double pair to a degree-two unit. The resulting U is connected, simple and bridgeless. To check simplicity, two exterior links of a double pair ending at one ordinary vertex would force that vertex's remaining link to be a bridge. Two exterior links directly joining the same two pairs would create a whole component of order four. Old parallel links are precisely the compressed pairs, and a loop after compression would come from an excluded loop or triple link. Bridges in the compressed graph would lift to bridges of C. Thus O+2R=72 and r(U)=37.

Acyclic matched edges in U lift to acyclic matched single links of C because at most one endpoint of each double pair is selected, so the subgraph on lifted endpoints projects to a subgraph of the induced forest in U. The cubic-form acyclic matching inequality of the pinned manuscript gives
$$
s(L(G))\le c(G)-1-\nu,
$$
where ν is the size of such a matching. It suffices to find ν≥17. We now find it in any simple connected bridgeless unit graph of represented rank 37.

If O=0, U is a cycle of length 36. Match consecutive pairs among any 34 consecutive cycle vertices; their induced endpoint graph is a path. If R=0, U is a connected cubic graph on 72 vertices, and [Fürst–Rautenbach, Theorem 2](https://arxiv.org/abs/1710.10076) gives at least 72/4=18 acyclic matching edges; its small exceptional components cannot occur.

## One removable unit

Suppose O,R>0. If a degree-two unit w has distinct nonadjacent neighbors a,b, then replace the path a–w–b by ab. This is simple, connected and bridgeless: cycles meeting w use both of its incident edges and survive by shortcutting them, and other cycles stay cycles. Ordinary cycle rank is unchanged and represented rank is 36. Take the constructive 17-edge matching there. If ab was not matched, keep every matched edge and every selected old vertex; restoring w with w unselected can only remove the old selected adjacency ab. If ab was matched, replace it with a–w and leave b unselected. The selected graph deletes b and adds a pendant w at a, preserving a forest. This covers every case in which a single unit can be removed without creating a parallel link.

## No single unit is removable

Suppress maximal degree-two paths to a connected cubic multigraph seed and label each edge by its number of intervening units. A returning chain at an ordinary vertex would use two incidences of that vertex and make its remaining link a bridge, impossible. Any chain with at least two units admits a shortcut (one may take its first unit, whose next unit already has precisely the two specified path neighbors). Thus every chain has zero or one unit. Each positive chain must have a direct companion link, since otherwise its unique unit would admit the preceding shortcut. Simplicity allows at most one direct member in each parallel bundle. If O=2 the seed is a triple bundle, allowing at most two protected units, but the represented-rank equation requires R=35. If O>2 a triple bundle is a saturated component of order two. Since R>0, at least one doubled bundle has lengths (0,1).

The [certified rank-19 local interface](https://github.com/blakestone-x/math/blob/79bacce8f76c1ff187014c51cbb4e6291008cd9b/Line-graph-signature/rank-nineteen-exact-max.md#bridge-free-cubic-expansions-and-the-rank-19-unit-witness) is portable. Its parent is a triangle u,v,w (w has degree two), with spokes ua and vb. The outside is connected because otherwise the two spokes would each attach a distinct component and be bridges. Also a≠b: a common spoke owner has either no remaining edge (the entire graph would be tiny, whereas here |V(U)|≥36), or a sole remaining edge, which would be a bridge.

* **Nonadjacent a,b.** Replace the triangle and its spokes by the fresh edge ab, reducing order by three and ordinary cycle rank by one; the child has represented rank 35. It is simple and bridgeless: the new edge is on a cycle via the connected outside, and any outside edge's former cycle using the old module can use the new edge. Use the 16-edge rank-35 witness. If ab is matched, replace it by the two matches au and bv with w unselected. Among selected endpoints this replaces ab by the path a,u,v,b. If ab is not matched, keep the child matching, add uw and leave v unselected. The new pair has at most one attachment to previously selected vertices (at a), and the old ab adjacency is gone. Both lift with one extra edge.
* **Adjacent a,b.** Both have degree three; otherwise the five-vertex region u,v,w,a,b has at most one outside edge, impossible by connectedness and bridgelessness in this nontrivial parent. Write ac and bd for their other links. Deleting the region leaves a connected exterior with c≠d, by the same two-spoke argument. Replace the whole five-vertex region by the path c,z,d with one fresh unit z. This reduces order by four and ordinary cycle rank by two, giving rank 35. Freshness makes it simple even if cd was present; the new path and outside edges stay nonbridging by the same replacement-of-bypasses argument. Use the 16-edge rank-35 witness. If cz is matched, replace it by ca and uw, leaving v,b unselected; the newly selected path c,a,u,w attaches to old selected vertices only at c. If dz is matched use db and vw symmetrically. If z is unmatched, keep all child matches, leave a,b,v unselected and add uw, which then has no external attachment. All cases lift with one extra edge.

Thus every bridge-free rank-37 compression has at least 17 acyclic matching edges. In combination with the bridge branch this proves the upper bound s(L(G))≤19.