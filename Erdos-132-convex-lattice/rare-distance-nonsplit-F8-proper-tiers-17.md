# Proper valuation thresholds in the unramified nonsplit residue-F8 norm

**Reduction, not a closure.** Suppose an Erdős–Pach #132 counterexample on 17 points has a dyadic completion \(K\) with residue \(\mathbb F_8\) whose metric algebra is an unramified nonsplit quadratic field \(L/K\). Every nonempty proper valuation threshold contains the diameter and has at most two actual squared colors. Equivalently its colors are the diameter alone or the diameter together with one frequent color. The all-one-valuation case, diameter-alone deeper case, and this two-color case are not excluded here. There is no restriction on the ramification of the base \(K/\mathbb Q_2\), nor is the global ratio field assumed sextic.

## 1. The norm is a tree, not the split rook board

Use the [pinned counterexample core bounds](https://github.com/blakestone-x/math/blob/2b92b8db91779ada722ac49530e4080cd150fa98/Erdos-132-grid/rare-distance-core-exclusions.md): there are eight squared colors, the diameter is the sole rare color, it occurs on four through ten pairs, and the other seven colors are frequent of multiplicity at least 18. With the usual Gram normalization, represent all points by elements of \(L\) whose difference norms are a common scalar times the actual squared distances. Write \(v_L\) and \(v_K\) in integer normalizations. The local quadratic extension is unramified, so \(v_K(N_{L/K}z)=2v_L(z)\); a uniformizer of \(K\) also works in \(L\). An actual squared color belongs to one difference-valuation level.

For integer \(j\), the pairs with \(v_L(z-w)\ge j\) are precisely the within-cluster pairs in the congruence partition modulo \(\pi^j\). A **proper threshold** means its set of actual squared colors has size \(c\) with \(1\le c\le7\). All occurrences of those \(c\) colors are in the threshold clusters and all pairs within the threshold clusters use those colors. No split-coordinate row and column arguments are available. At a given occupied level, two points in a parent are adjacent in the graph of that level exactly when their child digits in \(\mathbb F_{64}\) differ; this is a complete multipartite graph in the children. Its squared norm residue is \(N_{\mathbb F_{64}/\mathbb F_8}(a-b)=(a-b)^9\) after dividing by the common uniformizer factor.

For reference, a fixed nonzero norm-residue graph on the 64 possible child digits of a parent is a \(4\times4\times4\) Hamming graph: its steps form a scalar multiple of \(\mu_9=\mathbb F_4^\times\cup\zeta\mathbb F_4^\times\cup\zeta^2\mathbb F_4^\times\), where \(\zeta\) has order nine. Since \(\zeta\notin\mathbb F_4\) and \([\mathbb F_{64}:\mathbb F_4]=3\), \(1,\zeta,\zeta^2\) is a basis over \(\mathbb F_4\). Thus two sites in a fixed residue graph differ in precisely one of the three coordinates in a suitable basis. This observation describes the board but is not used to claim any exclusion at the remaining root levels.

## 2. General threshold count

There is no regular pentagon in \(K\)'s ratio field: its squared ratio gives \(\sqrt5\), and \((1+\sqrt5)/2\) is integral with residue a root of \(X^2+X+1\), impossible over \(\mathbb F_8\). For \(c=1,2,3,4\), elementary bounds and the [Erdős–Fishburn theorem](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf) give cluster caps \(3,4,7,9\); cap four at \(c=2\) uses the pentagon exclusion. For \(c=5,6,7\) the pinned counterexample cores give caps \(11,12,13\). Convex packing of 17 vertices into disjoint groups at each cap yields:

| \(c\) | Cluster population cap | Maximum within-pairs | Required without diameter | Required with diameter |
|---:|---:|---:|---:|---:|
| 1 | 3 | 16 | 18 | 4 |
| 2 | 4 | 24 | 36 | 22 |
| 3 | 7 | 45 | 54 | 40 |
| 4 | 9 | 64 | 72 | 58 |
| 5 | 11 | 70 | 90 | 76 |
| 6 | 12 | 76 | 108 | 94 |
| 7 | 13 | 84 | 126 | 112 |

For the maximum, move a vertex from a smaller nonempty group to a larger group below the cap until all groups but at most one reach the cap. The lower bound is \(18c\) without the diameter, and \(18(c-1)+4\) with it. Thus every proper threshold includes the diameter and has \(c\le4\).

## 3. Three colors are impossible

A seven-point three-distance cluster would be a regular heptagon or a regular hexagon with center by Erdős–Fishburn. The heptagon would put a primitive seventh root of unity in the complex metric field, via the quotient of consecutive oriented side differences. Its image in \(L\) is also primitive, and ordinary complex conjugation sends it to its inverse. In the local setting all seventh roots already lie in \(K\): the seven roots in \(\mathbb F_8^\times\) lift by Hensel's lemma, and exhaust the roots of \(X^7-1\). The nontrivial involution of \(L/K\) fixes each of them, contradicting this conjugation of a primitive root. Thus any size-seven cluster is a centered regular hexagon.

If a centered hexagon occurs, normalize its three old squared colors to \(\{1,3,4\}\). Because the threshold includes the diameter and the hexagon uses all three colors, 4 is the diameter and 3 must be frequent. But in **any** cluster using these three values, each point has at most two neighbors at distance \(\sqrt3\). Indeed their mutual directions on the circle of radius \(\sqrt3\) have smaller angular gaps with cosines \(5/6,1/2,1/3\), corresponding to their mutual distances \(1,\sqrt3,2\). Put \(\alpha=\arccos(5/6),\beta=\pi/3,\gamma=\arccos(1/3)\). All such direction angles lie in an arc of length at most \(\gamma\): relative to one direction they are in \([-\gamma,\gamma]\), and since \(2\gamma<\pi\), the two extremes themselves must have gap at most \(\gamma\). For three directions in the arc, the two successive gaps and their sum all belong to \(\{\alpha,\beta,\gamma\}\). No successive gap can be \(\beta\) or larger, since \(\cos(\alpha+\beta)=(5-\sqrt{33})/12<1/3\), so both would be \(\alpha\); but \(\cos(2\alpha)=7/18\) is not an allowed cosine. Hence the degree bound holds. Over all 17 points the mid-color contributes at most 17 pairs and is not frequent.

Without a size-seven cluster, all old clusters have size at most six; the maximum old count is \(40=\binom62+\binom62+\binom52\), attained only by \(6+6+5\). The lower bound 40 forces that partition and exactly four diameter pairs. A group of six needs at least two diameter pairs, since with at most one we can remove one vertex meeting any such edge and leave five points at at most two colors. A group of five needs at least one diameter pair for the same reason. Two size-six groups and one size-five group thus need at least five, impossible. This excludes \(c=3\).

## 4. Four colors are impossible

The lower bound is now \(D_j\ge58\), where \(D_j\) is the number of within-cluster pairs at this threshold. If no cluster has size nine, cap eight gives at most \(56\) pairs. If a size-nine cluster has no size-eight companion, at most seven of the remaining eight points are in one cluster, giving at most \(\binom92+\binom72=57\). Thus the only possibility is exactly two clusters of sizes nine and eight.

The size-nine cluster uses exactly four colors, since \(g(3)=7\), and therefore uses all the threshold colors, including the global diameter. Each of the eight others sees it using at most four squared colors, each strictly shorter than the global diameter and not equal to any of the old colors. A point seeing nine anchors in at most four values has some radius repeated at least three times, by pigeonhole. Three distinct anchors at a common positive radius are noncollinear, and the point is their unique circumcenter. Thus this outsider check has only \(\binom93=84\) initial triples per labeled geometry.

The [pinned complete nine-point four-distance slice](https://github.com/blakestone-x/math/blob/2b92b8db91779ada722ac49530e4080cd150fa98/Erdos-132-grid/rare-distance-ramification-parity-17.md#1-inputs-and-the-complete-nine-point-four-color-slice), from [Amit–Claude v3, Section 8](https://hexagonmath.org/pdf/2610.00534v3), gives exactly IDs 61, 97, 123, 330. We cover all four, in particular **do not assume ID 123 impossible** when the base is ramified:

| Catalog record | Real shape / parameter | Permissible outsiders |
|---|---|---:|
| 61 | Triangular-lattice template, old squares \(1,3,4,7\) after scaling | 4 |
| 330 | Other triangular-lattice template, same old palette | 7 |
| 97 | Regular nonagon | at most 1 |
| 123 | Two real embeddings of the \(\mathbb Q(\sqrt3)\) record | 4 in each embedding |

For a nonagon any noncentral point meets its circumcircle in at most two anchors at each distance, thus at least five distances; only its center could pass. The [standalone checker](verify_nonsplit_F8_four_old_colors_17.js) checks the raw four-pattern slice, verifies the shapes and reruns the circumcenter count exactly for both triangular templates and both \(\sqrt3\) models. For ID 97 it verifies the cyclic ordering and chord identities; in circumradius squared \(1/3\) the parameter \(t=(2-2\cos(2\pi j/9))/3\) for \(j=1,2,4\) accounts for all three real roots, and the remaining squared values are \(1,4t-3t^2,2-5t+3t^2\). For ID 123 the generator is \(t=7\pm4\sqrt3\) with palette \((1,(1+t)/2,(1+t)/4,t)\). Using the unit edge between labels 0 and 1, label 3 has height \(1/2\) in either embedding; the whole labeled realization is reconstructed by subtracting squared radii, and all 36 squared lengths are checked. All noncollinear triples are tested and deduplicated over exact \(\mathbb Q(\sqrt3)\) arithmetic, not numerical tolerances. In every case the count is below eight, completing \(c=4\).

Thus the only possible nonempty proper thresholds have \(c=1\) or \(c=2\), and necessarily include the diameter. This note does not interpret that necessary condition as realization of any candidate.

## Replay and inputs

Run with Node.js 18 or later and the two raw files (unmodified bytes) from immutable upstream [commit c2b14bc8c617fbcb1ef8eea993b1185acc4d5642](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances):

    node verify_nonsplit_F8_four_old_colors_17.js L9.json solutions9.json

The names correspond to \(\texttt{seven-distances/certificates/L9.json}\) (Git blob \(\texttt{1af9e30a2612fa9bbd7264b56d7a6e232ee03d31}\)) and \(\texttt{seven-distances/fifteen/solutions9.json}\) (Git blob \(\texttt{5ce4dbc4d289fea9be3faa707068c88035da2a5d}\)). The checker verifies both hashes. The upstream completeness classification is an explicit input, not a classification newly proved by this check.
