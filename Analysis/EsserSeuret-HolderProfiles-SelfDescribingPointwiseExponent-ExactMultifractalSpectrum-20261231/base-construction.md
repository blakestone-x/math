# Closed-range Baire-one prescription of all standard fiber dimensions for Hölder functions

## Source and scope
Céline Esser and Stéphane Seuret, "Prescription of Hausdorff dimension of level sets for Hölder continuous functions", arXiv:2612.26981v1 (16 Dec 2026), actual PDF p5 Theorem1.6: for 0<α<1, d≥1 and continuous Φ:[0,1]→(d−1,d−α), there exists α-Hölder f:[0,1]^d→[0,1] realizing dim_H f^{-1}(y)=Φ(y) for *every* y. The actual theorem (unlike abstract's bracket notation) is expressly away from endpoints. Their §3 p11 credits Rajala for positive critical-dimensional Hausdorff measure of every level set and finite almost every level set, giving constant critical dimension a.e.; they also prescribe critical-dimension spectra, a different problem. Their Thm1.8 permits both endpoints for merely continuous f. We extend actual Thm1.6 to every Baire-class-one profile in the full closed interval [d−1,d−α], and simultaneously prescribe Hausdorff, packing, lower/upper box dimensions. No claim beyond the subcritical/critical range for arbitrary profiles; their thin-set supercritical theorem remains distinct. Classical self-affine level sets and zigzag patterns credited to source §§3–4; innovation is bounded discrepancy variable branching without stopping gaps.

## Theorem
Let d≥1, 0<α<1 and let Φ:[0,1]→[d−1,d−α] be Baire class one (pointwise limit of continuous functions). Then an α-Hölder surjection f:[0,1]^d→[0,1] exists such that for each y∈[0,1], all four dimensions dim_H, dim_P, lower dim_B, upper dim_B of its nonempty compact level set f^{-1}(y) equal Φ(y). In d=1 f can be chosen with f(0)=0,f(1)=1 and a Hölder constant depending only on α, independent of profile/function approximants. The continuous endpoint-inclusive extension is the special case of interest in source.

## 1. Reduce to the interval and choose bounded-discrepancy crossing counts
Work first at d=1, write φ(y)∈[0,1−α] for given profile. Choose an odd integer M≥3 with log M≥((1−α)/α)log2. The increasing continuous transform
 T(b)= [b/(1−b)] (log2/logM), 0≤b≤1−α
takes values in [0,1]. For a continuous profile we may use T(φ(midpoint J)) at every dyadic vertical interval J. For general Baire-one profile choose continuous φ_j:[0,1]→[0,1−α] converging pointwise to φ (clamp any continuous real approximants to closed range). Choose integers N_j strictly increasing and tending∞ such that for n≥N_j,
 |u−u′|≤2^{−(n−1)} implies |φ_j(u)−φ_j(u′)|≤1/j.
Possible by uniform continuity on compact interval. For each n≥N_1 set j(n)=max{j:N_j≤n}; then j(n)→∞. At n<N_1 use θ_n=0. Otherwise, for a vertical dyadic interval J of generation n−1 (closed, of length 2^{−(n−1)}, identified by its binary word), put
 θ_n(J)=T(φ_{j(n)}(midpoint J)).
For every y and every nested vertical coding J_n(y) of y, |midpoint J_{n−1}(y)−y|≤2^{−(n−1)}, so by the modulus choice, pointwise convergence and continuity of T,
 θ_n(J_{n−1}(y))→T(φ(y)).              (1)
This includes dyadic endpoints, with either code.

For any vertical path to J at depth n−1, let S_{n−1}(J)=sum of θ_r(J_{r−1}) along its unique word ancestors, S_0=0. Choose full-crossing count
 k_n(J)= M^{ floor(S_{n−1}(J)+θ_n(J))−floor(S_{n−1}(J)) } ∈{1,M},
since θ∈[0,1]. Thus k_n odd. On any path length n,
 N_n=∏_{r=1}^n k_r(J_{r−1})=M^{floor S_n},
 S_n=∑_{r=1}^n θ_r(J_{r−1}), so in particular N_n≤2^{n(1−α)/α}.       (2)
The last bound follows θ≤T(1−α). Along a level y's path, Cesàro averaging (1) gives
 (log N_n)/n→ (φ(y)/(1−φ(y))) log2.      (3)
All copies of a given vertical interval of a given depth use precisely the same k_n, independent of orientation of their horizontal graph pieces.

## 2. Recursive continuous graph with prescribed full crossings
Start with f_0(x)=x, root horizontal I=[0,1], vertical J=[0,1]. Suppose at step n−1 graph is linear over a finite partition into closed horizontal intervals with disjoint interiors, each an increasing or decreasing full crossing of its labeled dyadic vertical interval J of length 2^{−(n−1)}. For each horizontal interval I, replace the linear graph by k_n(J) alternating full traversals of J, starting at its original left endpoint value. Each traversal comprises two consecutive equal-length horizontal child intervals crossing the two vertical halves of J in their oriented order. Thus the parent is partitioned into 2k_n(J) equal-length children. Because k_n odd, the final value at right endpoint is unchanged. Every child is a monotone full crossing of its labeled half, so the induction works, and shared boundary values agree exactly. All endpoints of all finite partitions are retained permanently. All future graphs remain in parent range. The sup difference between successive graphs is at most 2^{−(n−1)}; hence convergence uniform to a continuous f:[0,1]→[0,1], retaining f(0)=0,f(1)=1 and all finite boundary values. For every horizontal cylinder I at depth n, its range in f is exactly its labeled vertical J, since all deeper values lie in J while its endpoints retain distinct values of J. In particular f is onto.

For I at depth n along a vertical path, length
 L_n=2^{−n}/N_n, height H_n=2^{−n}, and by (2) H_n≤L_n^α.
Every single child-to-parent length ratio lies in [1/(2M),1/2]; maximal lengths tend to zero.

## 3. Global α-Hölder bound including adjacent unequal cylinders
Endpoint estimate: if I is any horizontal cylinder and e one of its endpoints, then for x∈I,
 |f(x)−f(e)|≤(2M)^α |x−e|^α.          (4)
If x=e this is trivial. Otherwise follow the unique nested descendant cylinders touching e from within I. Because lengths tend zero, let q be first new generation at which x no longer lies in the endpoint-touching child I_q (if x exactly its far endpoint, keep following until it leaves; eventually it must). Then x,e lie in parent I_{q−1}, and |x−e|≥|I_q|≥|I_{q−1}|/(2M). Their values lie in parent's vertical range, whose height ≤|I_{q−1}|^α. This proves (4).

For x<x′, take a horizontal parent cylinder I of maximal generation containing both (exists by finite subdivisions, root, and length→0). At next refinement they lie in distinct children I_a,I_b in left-to-right order. If an endpoint belongs to two children, choose any containing child; no child contains both by maximality. Let e be right endpoint of I_a, e′ left endpoint of I_b, so x≤e≤e′≤x′. Values of f at e,e′ agree with the next piecewise-linear graph. Its slope in absolute value is k_n H/|I|≤M H/|I| where H≤|I|^α is parent height. Hence
 |f(e)−f(e′)|≤M |I|^{α−1}|e−e′|≤M|e−e′|^α.
Using (4) for x,e and x′,e′ yields
 |f(x)−f(x′)|≤[2(2M)^α+M]|x−x′|^α.
This handles unequal cylinder sizes at deeper scales, including adjacent endpoints, without requiring a global mesh comparison. Constant depends only α through M.

## 4. Exact fibers and all four dimensions
Fix y∈[0,1]. There are at most two nested closed dyadic interval codings J_0⊇J_1⊇... containing y: for non-dyadic y unique, for dyadic interior y there is a single split at first boundary level then each continuation is unique; for y=0,1 single. For each such coding, let E_n be the union of horizontal depth-n cylinders whose vertical labels up to n follow it; every parent has exactly k_n(J_{n−1}) children of the required vertical-half label, because each full crossing traverses each half once. Hence E_n consists of N_n closed intervals with disjoint interiors, all of exactly the same length L_n=2^{−n}/N_n. Adjacent intervals may touch. All cylinders have nested descendants forever (k≥1), so E=∩E_n nonempty compact, with at least one point in every cylinder. These E are subsets of f^{-1}(y) because values in J_n and diam J_n→0.

Conversely, if f(x)=y, choose recursively nested horizontal cylinders containing x (at finite partition endpoints at least one child available); their vertical intervals contain y as f(I)⊂J. Thus their path follows one of the at-most-two codings, and x belongs to its E. Therefore fiber is union of one or two such sets, not just inclusion up to unaccounted endpoints. This addresses every dyadic boundary case, including potentially shared horizontal endpoints.

By (3),
 log N_n / |log L_n| = log N_n/(n log2 + log N_n) → φ(y)=β,
and 1/(2M)≤L_n/L_{n−1}≤1/2. Cover E by the N_n depth-n cylinders to get dim_H E≤β and upper box dim≤β (for scale δ choose n with L_n≤δ<L_{n−1}; |log δ| differs from |log L_n| by bounded constant). For lower bound, put equal conditional mass 1/k_n on each allowed child, producing a probability measure on infinite branches (product of finite uniform discrete spaces); push it to E by the nested interval limit. Every depth-n branch cylinder has mass exactly 1/N_n in branch space; pushforward may allocate boundary mass from adjacent cylinders, but any ball preimage lies in union of those branch cylinders whose image interval meets the ball. For L_n≤δ<L_{n−1}, a radius-δ ball meets at most 2δ/L_n+2≤4M+2 distinct depth-n intervals of common length and disjoint interiors. Thus
 μ(B(x,δ))≤(4M+2)/N_n.            (5)
For β>0 any 0<s<β satisfies N_n≥L_n^{−s} eventually, so μ(B(x,δ))≤C L_n^s≤C δ^s. Mass distribution principle gives dim_H E≥β. β=0 follows nonemptiness. Packing dimension lies between Hausdorff and upper box for compact sets, so all four dimensions equal β (lower box lies between Hausdorff and upper box as well). The same holds for union of at most two E's: Hausdorff lower at least one β, upper box finite-union bound ≤β; hence every dimension β. No requirement of disjoint closed cylinders, only disjoint interiors and bounded length ratios.

## 5. Higher dimensions
For given dimension d and profile Φ with range [d−1,d−α], apply d1 theorem to φ=Φ−(d−1) (Baire one) and set f(x_1,...,x_d)=g(x_1). It is α-Hölder with same constant and onto. Fiber is g^{-1}(y)×[0,1]^{d−1}. Hausdorff dim at least β+d−1 by product of Frostman measure on g^{-1}(y) of any exponent s<β and Lebesgue on cube, letting s→β; if β=0 use a point times cube. Upper box dim at most β+d−1 via separate scale-aligned coverings; all other dimensions squeezed. Thus all four equal Φ(y). QED.

## Prior
Own GitHub search "Esser 2612.26981 Hölder level sets" returned zero. Current 90d / 730d exact title, endpoint, level-set profile searches returned source actual Thm1.6 open range and Rajala adjunct (a.e. at critical constant); source abstract bracket notation is insufficient, verified actual theorem and Theorem1.8 only continuous with endpoints. Need independent historical prior incl Baire-one arbitrary profiles and registry raw author/ID. The author's explicit crossings and endpoint inequalities credited, not claim first zigzag construction. No external priority claim until independent audit.
