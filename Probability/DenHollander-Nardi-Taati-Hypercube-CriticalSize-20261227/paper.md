# Exact critical size and metastable barrier on every hypercube: closed binomial sums, including all rational-field ties

Two independent internal mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional, December 27 2026. No external acceptance claim.

## 1. Main result and exact source

Den Hollander–Nardi–Taati, Metastability of hard-core dynamics on bipartite graphs, Electron. J. Probab. 23 (2018), paper 97, DOI 10.1214/18-EJP210, https://arxiv.org/pdf/1710.10232, published version §6.4 Question 6.5, printed p.35/65, asks for the maximizer and maximum of the vertex-isoperimetric function of the hypercube minus α(s−1), for 0<α<1. The earlier preprint pagination gives §8.4 Question 8.5, physical PDF p.37. The source calls the smallest positive maximizing integer the critical size, and applies its Theorems 1.1–1.2 to the doubled cube, which is the next-dimensional cube. Source Proposition 5.8 (preprint 7.8) gives the full pointwise profile recursively; it does not give the maximizing size or value. Here both have explicit sums, with every maximizing size characterized.

Let Q_m = {0,1}^m, m≥1, with Hamming-distance-one edges, and let
\[
 D_m(s)=\min_{|A|=s}|\partial_v A|,\quad
 G_m(s)=D_m(s)-\alpha(s-1),\quad 1\le s\le 2^m.
\]
Write
\[
 S_j(r)=\sum_{i=0}^{r-1}{j\choose i},\quad B_j(r)={j\choose r}-\alpha S_j(r),\qquad 0\le r\le j.
\]
Set
\[
 r_j^-=\left\lceil \frac{j+1}{2+\alpha}\right\rceil-1,\qquad
 r_j^+=\left\lfloor \frac{j+1}{2+\alpha}\right\rfloor \quad(j\ge1).
\]
These agree unless the ratio is an integer, when they differ by one.

**Theorem.** For each m≥1 and real 0<α<1,
\[
 \boxed{\max_{s\ge1}G_m(s)=1+\sum_{j=1}^{m-1}
 \left[{j\choose r_j^-}-\alpha \sum_{i=0}^{r_j^- -1}{j\choose i}\right].}
\]
The smallest maximizing s is
\[
 \boxed{s_m^*=1+\sum_{j=1}^{m-1}\sum_{i=0}^{r_j^- -1}{j\choose i}.}
\]
The complete set of maximizing sizes is
\[
 \boxed{\left\{1+\sum_{j=1}^{m-1}S_j(r_j):\ r_j\in\{r_j^-,r_j^+\}\right\}.}
\]
Thus the largest maximizing size uses all upper ties and the maximizer is unique if none of the indicated ratios is an integer (in particular for irrational α). The description of the set permits repeat sums; we do not need injectivity. Empty sums vanish, so m=1 gives s*=1, barrier 1. For the isolated 0-dimensional vertex cube, if desired, the separate trivial values are s*=1 and barrier 0.

For the source's hard-core model on Q_{m+1}, split vertices by parity, delete the last coordinate to identify both parity classes with Q_m. The bipartite neighbors of a set correspond exactly to its closed Q_m neighborhood: flipping the last bit gives the same projected vertex, and flipping any earlier bit gives its ordinary neighbor. Consequently its bipartite isoperimetric excess is D_m(s). The displayed formulas supply precisely the exponent in source Theorem1.1, i.e. crossover time λ^{max G_m+o(1)} when the rates scale as therein; Theorem1.2 already supplies asymptotic exponentiality. This is not a proof of prefactor, critical gate or Question6.6/8.6. For m=0, the two-vertex hard-core model has the direct trivial barrier; the source question is ordinary cube vertex boundary.

All formulas are finite binomial sums and require only O(m²) arithmetic operations on O(m)-bit integers and the given field comparisons (bit-polynomial rational input). No optimization over the 2^m possible sizes is needed.

## 2. Exact Harper profile and layer maximum recursion

Identify a vertex with its coordinate subset of [m]. The simplicial order is by increasing cardinality, then ordinary lexicographic order of increasing lists (sets containing 1 first, within each class recursively lexicographic). Harper's classical vertex-isoperimetric theorem gives a minimum external vertex boundary at every initial segment. This is exactly the order used by the primary source's Proposition5.8, including the outer upper-shadow recursion.

For r≥1 and 0≤t≤C(m,r), an initial segment of size s=S_m(r)+t contains every set below layer r and the first t sets of layer r. Let P_m(r,t) be the first t r-sets and U_m(r,t) their upper shadow. The closed neighborhood of the lower complete layers already contains every layer≤r. The only additional vertices are U_m(r,t); therefore exactly
\[
 D_m(S_m(r)+t)={m\choose r}-t+|U_m(r,t)|.
\]
At overlapping layer endpoints this formula agrees for both representations. The r=0 case merits care: its t=0 is the empty set with D_m(0)=0, not C(m,0)=1, and t=1 is a singleton, D_m(1)=m. We only use the shadow formula for r≥1 and introduce a virtual value below to handle the recursion. (If the source's displayed shadow recurrence is read literally at r=0,t=1 it also needs the natural singleton base for that shadow.)

Write H_m(s)=G_m(s)-α=D_m(s)-αs for s≥1. Temporarily assign the virtual value H_m(0)=1, used only in algebra at the r=0 endpoint. Define layer maxima
\[
 T_m(r)=\max_{0\le t\le {m\choose r}}
 H_m(S_m(r)+t),\qquad 0\le r\le m,
\]
and for bookkeeping at r=0 the same expression with virtual zero endpoint. For m≥2, the singleton H_m(1)=m−α>1 and no artificial endpoint can be a global maximizer. In particular T_m(0)=m−α. For 1≤r≤m the exact expression is
\[
 H_m(S_m(r)+t)=B_m(r)+|U_m(r,t)|-(1+\alpha)t.
\]

**Layer peak recursion.** For m≥3 and 1≤r≤m−1:
\[
 \boxed{T_m(r)=B_{m-1}(r)+\max(T_{m-1}(r-1),T_{m-1}(r)).}
\]
Here and below a peak inherited from a child of size s' has size exactly
\[
 s=S_{m-1}(r)+s'.
\]

Proof. Put L=C(m−1,r−1) and c=1+α, and split the lex layer into its first L sets containing coordinate 1 and its remaining sets not containing 1. Remove coordinate 1 and identify the remaining ground set with [m−1]. When t≤L, every set in the upper shadow contains 1 and corresponds exactly to the upper shadow of the t first (r−1)-sets on [m−1]. For r>1 this immediately gives, using Pascal B_m(r)=B_{m−1}(r)+B_{m−1}(r−1),
\[
 H_m(S_m(r)+t)=B_{m-1}(r)+H_{m-1}(S_{m-1}(r-1)+t).
\]
For r=1 the child layer is the two endpoint sizes0,1; the equality holds with the virtual empty H_{m−1}(0)=1 and actual singleton H_{m−1}(1)=m−1−α, since the shadow of the unique empty set has m−1 vertices. This explicitly resolves the endpoint without treating a virtual value as actual boundary cost.

If t≥L, write u=t−L. Having included all r-sets containing 1, the upper shadow already includes every (r+1)-set containing 1 (there are C(m−1,r)); the other upper-shadow members are precisely the upper shadow of the u first r-sets not containing 1, and nothing else. Thus
\[
 H_m(S_m(r)+t)=B_m(r)+{m-1\choose r}-cL+|U_{m-1}(r,u)|-cu.
\]
Since B_{m−1}(r)=B_{m−1}(r−1)+C(m−1,r)−cL, this becomes
\[
 H_m(S_m(r)+t)=B_{m-1}(r)+H_{m-1}(S_{m-1}(r)+u).
\]
Both branches have exactly s=S_{m−1}(r)+s' by Pascal for cumulative counts. They cover the entire layer. Taking maxima proves the recursion, including every inherited peak size.

## 3. Single-peaked row values align along one admissible path

For 0≤r<j, the row increments are
\[
 B_j(r+1)-B_j(r)={j\choose r}
 \left[\frac{j-r}{r+1}-(1+\alpha)\right].
\]
The bracket is strictly decreasing in r and is nonnegative just when r+1≤(j+1)/(2+α). Hence the row maximizing indices are exactly r_j^- and r_j^+, and the row value M_j=B_j(r_j^-) equals B_j(r_j^+). For j≥2, both indices are at least1 (strict α<1), and at most j−1. Also M_j≥B_j(1)=j−α>1. For j=1 the sole row maximizer is r=0, M_1=1.

The key fact is that row-maximizing indices can be picked independently: for every j≥2, any choice x∈{r_j^-,r_j^+} and y∈{r_{j+1}^-,r_{j+1}^+} obeys y−x∈{0,1}. To see this, the real numbers q_j=(j+1)/(2+α) increase by δ∈(1/3,1/2). If neither is integral, the assertion is ordinary floors. If q_j is integral k, the next q is in (k,k+1) and its sole index is k; the preceding two choices k−1,k work. If q_{j+1} is integral k, the preceding q is in (k−1,k) and its sole index is k−1; the next choices k−1,k work. Both cannot be integral for this increment.

Let A_m=max_{s≥1}H_m(s). In dimension2 the exact boundary sizes at s=1,2,3,4 are 2,2,1,0, so A_2=2−α uniquely at s=1. This size has a layer-1 representation t=0 (and an overlapping layer-0 representation t=1). At m≥3, all interior layer maxima satisfy T_m(r)≤M_{m−1}+A_{m−1} by the recursion; virtual empty child is harmless because A_{m−1}>1. The r=0 layer is bounded by m−α, strictly below M_{m−1}+A_{m−1} because M_{m−1}≥m−1−α and A_{m−1}≥m−1−α, so their sum minus m−α is at least m−2−α>0. The r=m layer includes only sizes2^m−1 and2^m, with boundary1 and0 respectively, so cannot maximize either.

For the reverse inequality choose all row maximizing indices r_j arbitrarily, j=2,...,m−1. In dimension2 begin with s=1 in its layer1. Because r_2=1, the recursion from m=2 to3 is feasible. Inductively the peak inherited at dimension ℓ is in layer r_{ℓ−1}; the next row choice r_ℓ is equal to that index or exceeds it by one. It therefore permits exactly the corresponding child branch in the above layer peak recursion. At each step this realizes M_{ℓ}+A_ℓ and gives
\[
 A_m=2-\alpha+\sum_{j=2}^{m-1}M_j,\qquad
 s=1+\sum_{j=2}^{m-1} S_j(r_j).
\]
Conversely every global maximizer for m≥3 lies in an interior layer, and its recursion must achieve equality in both separate bounds B_{m−1}(r)≤M_{m−1} and child H≤A_{m−1}. Hence it comes from this very construction, unwinding to the unique m=2 size. The inclusion of virtual zero never creates a maximizing peak. This yields all maximizing sizes, not just a candidate or upper bound. Since S_j is increasing, choosing each lower tie gives the smallest size. Restoring G_m=A_m+α and inserting j=1 (M_1=1,S_1(0)=0) proves the claimed sums for m≥2, and the m=1 case is checked directly.

## 4. Exact finite replay

An independent implementation of the explicit simplicial order constructs the actual closed neighborhood incrementally by XOR flips, not the derived recurrence. For dimensions1 through13, 16,382 prefixes, and each α=a/b with 2≤b≤15, 1≤a<b (including repeated fractions), exact integer-scaled scores were compared over all positive sizes. All 1,365 dimension/field cases agree with the closed binomial value and with the complete predicted set of maximizing sizes, including every tested rational tie. A self-contained exact finite checker is saved separately. This test is supplementary; the proof above works for all dimensions.

## 5. Prior scope

The explicit source is the published Question6.5 and preprint Question8.5. The source's Proposition5.8 / preprint7.8, Harper's simplicial order, the reduction of doubled Q_m to Q_{m+1}, and the crossover-time theorem are all prior. The exact new candidate mechanism is the layer-peak recursion rather than pointwise shadow recurrence, plus the simultaneous alignment of all binomial row maximizers along admissible child transitions. This yields closed sums, including all rational field ties. Conventional direct search of the question title, all three authors and hypercube metastability, arXiv, Hexagon, Zenodo and LeftToSolve-related results returned the original question and distinct edge-isoperimetric Ising model results, not this vertex-boundary formula. Current repository exact query 1710.10232 returned no file; broad search hypercube/critical size/isoperimetric produced only irrelevant archived index matches. Shared research-note exact arXiv ID search also returned no match. This is a provisional priority screen, not assurance of novelty or human acceptance. No claim about the open critical-gate question, exact prefactor or fields outside the stipulated 0<α<1.
