# Cyclic diameter graphs on eight or nine endpoints require seven endpoint distances

**Theorem.** Let \(X\) be a hypothetical 17-point counterexample to the first question in [Erdős–Pach #132](https://www.erdosproblems.com/132). Suppose its diameter graph has a cycle and the nonisolated endpoint set \(E\) has eight or nine elements. Then \(E\) determines at least seven distances.

This packet covers only the cyclic graphs, complementing the [eight-endpoint forest check](../diameter-forest-eight-endpoint-spectrum/README.md) and [nine-endpoint forest / convex-ten check](../diameter-forest-seven-endpoint-spectrum/README.md). In combination they force at least seven endpoint distances whenever \(|E|\ge8\), without a degree or acyclicity hypothesis. Seven endpoints and the surviving seven- or eight-distance geometries are not addressed here.

## 1. Why the cyclic graph is one odd cycle with leaves

The [diameter-cover theorem](../README.md) gives cover number at least four and exactly eight total distances. Use the projective support arcs from the [ordered diameter-word proof](../diameter-forest-staircase/README.md): for each diameter endpoint \(v\), the outward unit directions of its incident diameters span a short closed arc of length at most \(\pi/3\), all uniquely supporting \(v\). For a leaf the arc is a singleton. Project these arcs to the circle of unoriented directions. The interiors of distinct positive-length arcs are disjoint, and an actual diameter direction belongs only to the arcs of its two endpoints by uniqueness of support in both signs.

On a cycle, each vertex has a positive-length arc. Adjacent cycle vertices share their actual diameter direction, which must be an endpoint of both arcs: any positive-length extension of one arc into an interior point of the other would overlap interiors. The two cycle directions at each cycle vertex are distinct, so are both its arc endpoints. At each shared endpoint the two consecutive arcs extend on opposite sides. Their union over the cycle is thus open and closed in the projective circle, so covers it. Any endpoint off the cycle must have a singleton arc, otherwise its interior overlaps one of the cycle's positive-length arcs. The singleton has an actual diameter direction, and the covering arc of a cycle vertex must then belong to the other endpoint of this diameter. Hence every noncycle endpoint is a leaf attached directly to the cycle, and the graph on all diameter endpoints is connected and unicyclic.

The cycle is odd. Traverse the projective circle once using a continuous lift of the direction through an angle \(\pi\). Inside each cycle arc its vertex is consistently a unique maximum or a unique minimum in the lifted direction. Crossing a shared boundary exchanges maximum and minimum roles because the vertices are antipodal support endpoints of that diameter. After a full projective tour one is back in the starting vertex's arc with the lift negated, so the number of exchanges is odd. This also follows by applying [Amit–Claude, Lemma 8](https://hexagonmath.org/2610.00534v3) to the set of cycle vertices.

## 2. Exact classification filter

Suppose \(E\) determines at most six distances. Use the complete eight- and nine-point pattern classifications [Amit–Claude v3, Propositions 24 and 18](https://hexagonmath.org/2610.00534v3), from [this pinned source and data revision](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances). Test each color as a possible diameter: its edges must be spanning and connected, there must be exactly \(|E|\) such edges, the subgraph induced by nonleaves must be an odd cycle, and no three vertices may cover all these edges. Testing connectedness and that every body vertex has two body neighbors suffices for the cycle claim under the unicyclic condition. This leaves four eligible patterns and four color choices at order eight, and nine patterns and eleven color choices at order nine. No flexible pattern passes.

For each retained rigid pattern, test all genuine real embeddings of the exact field records, retaining eligible colors strictly larger than all others. All eight or nine anchor points are strict hull vertices, so their first three are noncollinear. Compare exact squared distances to the circumcenter of these three to test cocircularity. At order eight, there are exactly two eligible maximal embedding occurrences, both noncocircular. At order nine, there are six: three four-distance cocircular and three six-distance noncocircular. The cocircular occurrences are rejected by the [eight-cocircular theorem](../eight-circle-reductions.md).

## 3. Five exact extensions

Each of the five noncocircular core occurrences has six squared lengths, of which five are less than the known squared diameter. Every remaining point of \(X\) is an isolate, so all its incident squared lengths are strictly less than the diameter. The remaining points can use at most two lengths not present on \(E\), in addition to those five old lengths.

For a candidate point, either a squared radius to \(E\) occurs three times, furnishing a circumcenter, or at most four such radii use the two new labels. In the latter case at least \(|E|-4\) known radii exist, so a triple of noncollinear anchors with known radii determines the point by subtracting squared-distance equations and testing one original equation. The checker uses all circumcenters and a covering family of old-radius triples, verifies the covering property, and retains exactly the generated points meeting the anchor length constraints. Then it enumerates compatible subsets, tracking globally the union of novel values from all anchor and internal distances, rejecting values at least the diameter. The resulting maxima are:

| Order | Pattern / record / embedding / largest color | Candidate points | Compatible edges | Largest compatible extension |
|---:|:---|---:|---:|---:|
|8|149 / 0 / 4 / 3|1|0|1|
|8|1452 / 0 / 2 / 4|4|0|1|
|9|98 / 1 / 0 / 1|7|3|3|
|9|113 / 0 / 1 / 3|2|0|1|
|9|351 / 0 / 0 / 0|1|0|1|

The required number of distinct added points is \(17-|E|\), respectively nine or eight, so none of the cores can occur.

## Replay

Run `python verify.py /path/to/planar-distance-sets/seven-distances` at upstream commit `c2b14bc8c617fbcb1ef8eea993b1185acc4d5642`. Five source/data Git blob IDs are validated before use; the helper uses SymPy exact algebraic arithmetic. All geometry is checked exactly on the currently retained subset of the cited complete classifications, without rerunning the upstream pattern enumerations.
