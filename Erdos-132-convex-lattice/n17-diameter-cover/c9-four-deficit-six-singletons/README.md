# No diameter nine-cycle with turn-deficit multiplicities 6,1,1,1 and at most eight distances

**Theorem.** In any finite planar set with at most eight distances, a diameter nine-cycle cannot have exactly four deficits with multiplicities `(6,1,1,1)`. This excludes the nine-point core itself; no extension or point-count argument is needed.

Normalize the diameter to one. The [odd-trunk reduction](../diameter-odd-trunk-two-deficits.md) gives nine positive deficits with sum π; a directed unit edge rotates by `−exp(−it)` across a deficit t. Let A be the sixfold deficit and put `q=−exp(−iA)`. In particular `0<A<π/6`. Between the other three deficits, divide the edge sequence into three nonempty blocks. Their sizes sum to nine. Cyclic rotation and reversal allow the block sizes to be sorted, because these symmetries act as all permutations of three blocks when the singleton deficit names are immaterial. Every block of size k has edges `z,zq,…,zq^(k−1)`, where z is its first unit direction. Its sum is `z S_k`, with `S_k=1+q+...+q^(k−1)`.

## 1. Repeated and zero block sizes

A block sum vanishes only if q^k=1. Because `5π/6<arg q<π` and `k≤7`, this is possible only when k=7 and A=π/7. The other two blocks would both have size one and would have opposite directions. Any two directed edges in an odd diameter star have cumulative deficit strictly between zero and π along a proper directed path, so their directions cannot be parallel or antipodal. This rules out the zero block.

Write `B_i=z_i S_(k_i)` for the three nonzero block displacements with sum zero. The unit step from block i's last edge to block j's first edge has direction phase
```
arg(B_j/B_i) − arg S_(k_i) − arg S_(k_j).
```
Indeed `S_k=q^(k−1) conj(S_k)`. When two sizes agree, say k1=k2, their block vectors have equal lengths. The other two direction turns `B_2→B_3` and `B_3→B_1` then agree as arguments: `B_3²/(B_1 B_2)=(B_1+B_2)²/(B_1 B_2)>0` is real because B1,B2 have equal modulus and do not sum to zero. The adjacent S phases in the two boundary steps are the same. Thus two singleton steps coincide, contrary to the multiplicities. Only three triples remain:
```
(1,2,6), (1,3,5), (2,3,4).
```

## 2. One-phase reconstruction

For these sizes let `L_k=|S_k|` and `U_k=S_k/L_k`. For odd k use `L_k=cos(kA/2)/cos(A/2)`, for even k use `L_k=sin(kA/2)/cos(A/2)`. The unit phase U_k has argument `−(k−1)A/2` for odd k and `π/2−(k−1)A/2` for even k. These formulas follow from the geometric progression and all displayed numerators are positive in the physical open interval.

Rotate globally to set B1=L1, where L_i means the length of the i-th block. Put
```
c=(L3²−L1²−L2²)/(2L1L2),
B2=L2(c ± i sqrt(1−c²)),
B3=−B1−B2,
z_i=(B_i/L_i) conj(U_(k_i)).
```
Both signs are tested, including degenerate triangles. The vertex intervals come from consecutive accumulation of the nine directed edges. The exact phase cover on A uses outward fixed-point intervals with denominator 10^27, a Machin enclosure of π/6, and alternating sine/cosine bounds. A denominator not yet certified nonzero is not a reason to discard a phase. Each interval test is necessary: the triangle must close, the three singleton steps must have their physical phases, all pair lengths at most one, and the metric palette must fit. In ordinary boxes, eight pairwise disjoint enclosures of **noncycle** squared distances already contradict the budget, since a diameter chord within the odd cycle would create an even diameter cycle and the diameter is a ninth distinct label. The box verifier counts mutually disjoint intervals exactly and throws on any unresolved cell.

## 3. Uniform first-derivative guards at limiting phases

There are three types of small neighborhoods where raw distance enclosure is inefficient because many labels meet at the limiting phase. The verifier uses interval dual numbers (value and first derivative) to enclose coordinate derivatives and squared-distance derivatives on the entire neighborhood. Constants and variable initialization are exact, arithmetic uses chain, product, and quotient rules, and square-root derivative is used only when the root denominator is certified positive.

**A=π/9.** For each of the three block triples, all nine steps may be q at this phase, giving the regular nine-star and hence coincident squared labels within each star-index offset group. Its branch sign is respectively negative, positive, negative for the triples listed. This can be read from the imaginary sign of B2/B1, whose argument is `k1 arg q + arg U_(k2)−arg U_(k1)`. The exact center phase with all equal deficits is inadmissible. For nearby phases in the same branch, partition pairs into their exact baseline offset groups and certify that the four baseline groups' enclosures remain disjoint. Within a group, two squared-distance functions sharing the baseline value cannot coincide at any other A in the neighborhood if their derivative ranges are disjoint there, by the mean value theorem. The counts certify respectively 16, 15, and 15 distinct labels near this phase.

**A=π/7.** For `(1,2,6)` and `(1,3,5)`, the reconstructed boundary steps are `−1,q,−1` at the three successive joins. This is exact: take edge sequence `1,−1,−q,…,−q^7` with q a primitive seventh root. It closes by the geometric progression; the second block's imaginary sign is negative for size two and positive for size three, as used in the guard. Here vertices 0 and 2 coincide, and vertices 1 and 8 coincide. The other root positions are a regular heptagon. More explicitly the root index for (i≥1) in that regular star is `(i−1) mod 7`, and index zero has regular index one. At the exact phase the repeated zero deficits are inadmissible. For nearby phases the checker forms the groups by these exact root offsets and uses the same first-derivative argument, finding 12 distinct squared labels in each branch.

**A=0.** Only the positive `(1,3,5)` branch needs a guard here. Index the vertices 0 to 8 from the first edge in the sorted blocks. At the limit the odd blocks have L=1 and U=1; the three block first directions are 1, exp(2πi/3), exp(4πi/3). In each block the edges alternate signs, so every vertex lies at one of the three equilateral corners. In particular the pairs `(0,7),(2,6),(0,5),(2,8)` all have zero baseline distance, and `(0,4),(0,2),(1,5),(3,5)` all have baseline squared distance one. These assertions can be read off by adding the alternating unit edges with block sizes one, three, five.

For the four short pairs, their coordinate differences divided by A lie in the derivative intervals componentwise by the mean value theorem. Squaring and adding gives four disjoint enclosures for the normalized squares (near 1, 3, 4, 7). For the four long pairs use the first derivative of the squared distance: the quotient of the difference from one by A is enclosed by this derivative (near 0, −√3, −2√3, −3√3). These four intervals are disjoint, and their unnormalized distances stay far from the four short ones. Each long pair is a noncycle pair, so its length is strictly less than one in any physical trunk. Adding the unit label yields nine distinct distances on the whole positive part of the guard.

**Replay.** Run `node verify.js | diff -u replay.txt -`. It checks the five nonzero limiting derivative certificates, the zero limiting certificate, and the six directed block cases. Children overlap at each split. There is no phase mesh, unproved gap near an equality, or claimed global reconstruction outside the three displayed triples. The other four-deficit multiplicity types are not addressed.
