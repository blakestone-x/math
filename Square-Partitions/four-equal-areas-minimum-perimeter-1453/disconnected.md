# Reduction from disconnected chambers to the two-corner calibration

Use the [finite network setting and notation of the connected case](connected.md), but now permit a label to have several open faces. We prove the same sharp lower bound, strict whenever a label is disconnected. This argument uses neither local stationarity nor a bound on the original number of faces.

We need only consider L≤L*<1.976. For each label i keep a largest face (the core) and call the other faces satellites. Write δᵢ for the total satellite area of label i and δ=∑δᵢ. We may assume δ>0. All decimals used as inequality cutoffs here are exact rationals.

## 1. The entire satellite area is less than 0.13

For each face of area b≤1/4 the sharp relative isoperimetric inequality gives perimeter at least √(πb). Every interface is counted twice, so

    ∑_{all faces} √b − 2 ≤ 2L/√π − 2 < 0.23.

Each label contributes a nonnegative excess ∑_{its faces} √b − 1/2. For numbers in [0,M] of fixed sum, the sum of square roots is minimized by filling entries to M, followed by at most one nonzero remainder: move mass from a smaller to a larger entry until one reaches an endpoint and use concavity. Thus no core has area at most 0.124, since that would cost at least 2√0.124+√0.002−1/2>0.23 for its label alone.

Set eᵢ=min(δᵢ,1/8), and h(e)=√(1/4−e)+√e−1/2 for e in [0,1/8]. Each label costs at least h(eᵢ), by combining its satellites if δᵢ≤1/8, and by the same filling argument with cap 1/8 otherwise. Since δᵢ<0.126 for all four labels, δ≥0.13 would imply ∑eᵢ≥0.126. The function h is increasing and concave on its interval with h(0)=0. Filling to the cap after reducing the total to 0.126 yields cost at least h(0.125)+h(0.001)>0.23. This proves the claim.

## 2. A repair with quantified savings

Group satellites by edge adjacency, regardless of their labels. Each such group has an interface of positive length with some core: the face adjacency graph of an embedded finite partition of the square is connected. For each group give all its faces the label of the core with which it shares greatest total interface length, breaking ties arbitrarily. This deletes all interfaces inside the group and at least a quarter of its interfaces with cores. The latter interfaces, summed over groups, give the relative perimeter of the union of the satellites. Consequently the repaired length L' satisfies

    L ≥ L' + S(δ),       S(d)=√(πd)/4,

by square isoperimetry since δ<0.13. There are now four connected chambers: every absorbed group is joined along an edge to its assigned core, and every face of a group is connected to that edge by edge adjacencies. Suppressing bends leaves a network of the same permitted form, since a triple junction has zero, two or three surviving arms. Simple closed curves are still allowed.

Let Aᵢ be the repaired areas. They satisfy 1/4−δᵢ≤Aᵢ≤1/4+δ. For p=√π/2 put

    B(d)=p−√(π(1/4−d)),       0≤d≤0.13.

Each repaired relative perimeter is at least p−B(δᵢ). Also ∑B(δᵢ)≤B(δ) by convexity and B(0)=0.

## 3. Ruling out other repaired networks

These are lower bounds on L', before adding the savings S(δ). In the table B denotes B(δ).

| Configuration | Lower bound on L' |
|:--|:--|
| A chamber off the walls | 5p/2−B |
| Three trees | 3(p−B) |
| Two trees | 2p+1/2−3B/2 |
| One tree, at least two cornerless intervals | (1+√2)p−B/√2 |
| One tree, exactly one cornerless interval | (1+(2+√2)p−√2 B)/2 |

Indeed an off-wall chamber costs at least twice its relative isoperimetric estimate by planar isoperimetry. Absent such a chamber, the interface is a forest as before. Three trees each cut the square into two faces of areas at least 1/4−δ, so each tree costs at least p−B. With two trees, one costs at least p−B and the other, considered alone, separates three faces containing respectively one, one and two of the repaired chambers. The two singleton faces cost together at least 2p−B. The double face and its complement have areas at least 1/2−δ>1/π, so its relative perimeter is at least 1. This proves the two-tree estimate, including the factor 1/2 when summing perimeters.

With a single tree, the wall-interval argument in the connected proof applies verbatim to the topology. Each cornerless interval gives a chamber with relative perimeter at least √2(p−B(δᵢ)) by reflection. If there is exactly one such interval, the two-corner chamber has relative perimeter at least 1, which incurs no area-dependent loss. Summing gives the last two bounds.

After adding S(δ), each row is concave on [0,0.13]; at zero each exceeds 2, and at 0.13 the five values respectively exceed 2.103, 2.001, 2.023, 2.106 and 1.980. Thus every row contradicts L≤L*<1.976.

## 4. The repaired double-Y

The only remaining tree has opposite terminal corners as in the connected case. For each terminal chamber i we may apply the cap estimate (1) there with a=1/4−δᵢ: this lies above 0.12, is at most Aᵢ, and is below 1−Aᵢ. Relative to the equal-area cap bound, the loss is at most

    C (1/2−√(1/4−δᵢ)) = C δᵢ/(1/2+√(1/4−δᵢ)) < 0.68 δᵢ

for δᵢ>0, and zero if δᵢ=0. Including the projected central edge gives L'≥L*−0.68δ. But S(δ)>0.68δ for 0<δ≤0.13. This contradicts L≤L*. No disconnected finite network in this class can attain or beat the candidate.
