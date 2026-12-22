# Near-equality rigidity of macroscopic spiders

**Theorem.** Fix w≥3. Let S_n be spiders with w arms of positive lengths L_{n,1},…,L_{n,w}, total edge count E_n. Let m_n be target lengths with m_n→∞, E_n≥m_n and E_n/m_n→1. Suppose
\[
 L_{n,i}/m_n\longrightarrow a_i>0\quad(1\le i\le w),
 \qquad \sum_i a_i=1.
\]
If S_n dominates the m_n-edge path for every n, at least w−1 of the limiting arm proportions a_i are equal. Equivalently, on every compact subset K of the positive w-dimensional probability simplex disjoint from the union of all-but-one-equal profiles, there are η>0 and m_0 such that no spider with normalized arm fractions (L_i/E)∈K, m≥m_0 and m≤E≤(1+η)m dominates the m-edge path. The constants here are existential and depend on K,w; no quantitative sharpness or universal linear threshold claimed. Both parities hold, using the top single-occupancy convention for even m described below.

This is a stability version of the exact equality-size classification. It allows repeated but insufficiently uniform macroscopic arms and a positive (possibly small) linear gap from equality. Primary forest criterion Behague–Crudele–Noel–Simbaqueba arXiv:2305.16542v2, https://arxiv.org/html/2305.16542v2 Theorem 2.15. The finite equality-core result is repository 4343; the high-component expectation bound is repository 4330. The new key is a Gronwall control excluding macroscopically empty low cuts and limiting connected-core structure.

## 1. General near-equality high-component estimate

Suppress n temporarily. Let E/m=e=1+ε, H=(m−1)/2 and use an exact folded homomorphism certificate to levels 0,…,H with top loop. Each folded nonloop edge has expected load 2e, top loop e, and every folded level occupancy at most2e. For cut i<H let C_+(i), C_−(i) count high and low preimage components (empty preimage count zero), and B_i count crossing edges. The low preimage contains in expectation at least E+1−2e(H−i)=1+e(2i+1) vertices, and exactly 2ei internal edges in expectation. Euler gives E C_−≥1+e. Since C_++C_−=1+B_i and E B_i=2e, we obtain E C_+(i)≤e. Let P_i=Pr(C_+(i)=0)=Pr(all labels≤i). Hence
\[
 {\mathbb E}(C_+(i)-1)_+\le\varepsilon+P_i. \tag{1}
\]
This also holds for even target m=2H: the top single level capacity e gives the same low bound (sum high capacities=e+2e(H−i−1)).

Write D for the source diameter. On the event all labels≤i<H, a fixed diametral path traverses D unit nonloop steps, each crossing some cut j<i. If C_path(j) is the number of high intervals on the diametral path, then twice this count is its cut crossings plus the indicators that its two endpoints are high. Hence Σ_{j<i} C_path(j)≥D/2. Each high interval belongs to a distinct high component in the full tree, since the path connecting two intervals would contain a low vertex. Therefore on this event
\[
 \sum_{j<i}(C_+(j)-1)_+\ge D/2-i.
\]
Take expectations and apply (1):
\[
 (D/2-i)P_i\le i\varepsilon+\sum_{j<i}P_j. \tag{2}
\]
Fix η>0, consider all i≤D/2−ηm with i<H. Since i≤m/2, (2) implies \(P_i\le \varepsilon/(2η)+(\eta m)^{-1}\sum_{j<i}P_j\). Induction or the elementary discrete Gronwall estimate \(P_i\le\varepsilon(1+1/(ηm))^i/(2η)\) gives \(P_i=O_\eta(\varepsilon)\) uniformly in that range. (At i=0, P_0=0 because source has an edge and no loop at 0.) Thus by (1) each expected excess and each probability C_+≠1 are O_\eta(ε).

For a spider of w arms and any cut, B_i≤2w C_+(i): intersect each high component with each arm path, obtaining at most one interval per component per arm, and charge at most two cut crossings to each interval. Each arm edge is counted once. If C_+=0 there are no crossings; if C_+≥2, then C_+≤2(C_+−1). Call cuts with C_+≠1 defective. Therefore the total number of source edges crossing defective cuts i≤D/2−ηm, i<H, has expectation
\[
 \sum_i \mathbb E[B_i\mathbf1_{\{i\ defective\}}]
 \le 4w\sum_i \mathbb E(C_+(i)-1)_+
 =O_{\eta,w}(m\varepsilon). \tag{3}
\]
We also have expected number of defective cuts O_\eta(mε). Unlike an exact equality certificate, microscopic defects can exist, but their aggregate crossing length below any strict subdiameter cutoff vanishes after scaling.

## 2. Compact continuum limit and exact connected cores

Return to the sequence. Work on a fixed compact metric spider X having arms of lengths a_i joined at the hub. Identify vertices of source arm i by linear rescaling of its depth to [0,a_i], and interpolate each folded map linearly along the small edge intervals, rescaling labels by m_n. The resulting random continuous functions F_n:X→[0,1/2] have Lipschitz constants ≤max_i(L_{n,i}/(m_n a_i))→1. By Arzelà–Ascoli their laws have a weakly convergent subsequence in the space of continuous functions with uniform norm, with random limit F which is 1-Lipschitz. Set b,c to second-largest/largest limiting arm lengths and q=(b+c)/2<1/2 (all other limiting arms positive). Source D_n/m_n→b+c=2q.

For full clarity, use the standard Skorohod representation for random elements of a compact metric space to realize a further subsequence with F_n→F uniformly almost surely; deterministic meshes and original vertex labels can be recovered from F_n. By (2)–(3), diagonal subsequence selection and Markov/Borel–Cantelli, we may additionally assume almost surely that for every rational cutoff z<q, the fraction of defective cuts and number of source edges crossing them below zm_n tend to zero. Indeed choose η>0 with z<q−2η; eventually zm_n≤D_n/2−ηm_n. Expectations divided by m_n tend to zero, and one can extract summable tail probabilities over a countable sequence of cutoffs. Likewise (2) excludes max F<z almost surely by summability for every rational z<q (if max F<z, eventually all discrete labels ≤zm_n). Thus max F≥q.

We now establish deterministic properties on every limit realization satisfying these convergences. For any real z<q, the closed high set C_z={F≥z} is nonempty and connected. Nonempty follows max F≥q. If points x,y in C_z had an intermediate point along their unique tree path with label below z, choose a nonempty interval of cut heights lying strictly between that lower label and z, with upper endpoint <q. Uniform convergence and fine mesh ensure that for every cut in this interval the discrete high preimage has at least two components (the high points near x,y are separated by the low point). This yields order m_n defective cuts below some rational cutoff <q, contradiction. Thus C_z connected.

For x exterior to C_z, let c_z be the first point of C_z on the nearest path toward it. The path from x to c_z has labels strictly below z up to c_z, where continuity gives F(c_z)=z. Fix y on that path strictly before c_z. The compact segment [x,y] has maximum label strictly below z. In the discrete approximants, choose nearest mesh vertices on the same path segment. Along it every edge label increment is +1 or −1 (no top loop below z). A downward crossing toward c_z necessarily crosses a defective cut: the high vertex just before crossing is separated from the vertex near c_z (also high on that cut by the strict margin) by the low vertex just after crossing. All these cuts are below a fixed rational cutoff less than q. Their total downward crossing count is o(m_n) by (3). Thus the net scaled label increase from x to y tends to the scaled source path length dist_X(x,y). Let y→c_z; uniform convergence and continuity yield
\[
 F(x)=z-\operatorname{dist}(x,C_z).
\]
In particular all points of X are within distance z of C_z.

Take z↑q. The compact connected nonempty sets C_z are nested, with intersection \(C=\{F\ge q\}\), also connected/nonempty. Distances to nested compact sets increase to the distance to their intersection (choose subsequences of nearest points by compactness). For x with F(x)<q, take z>F(x) approaching q in the previous identity:
\[
 F(x)=q-\operatorname{dist}(x,C).
 \tag{4}
\]
So C is q-dominating on the continuum spider.

## 3. Exact continuum occupation measure and distance shells

At finite n, the sum over folded levels of capacity minus expected occupancy is exactly e_n−1=ε_n (each difference nonnegative), since capacities sum to e_n(m_n+1)=E_n+e_n, while source vertex count is E_n+1. Consequently for any continuous test φ,
\[
 \frac1{m_n}\mathbb E\sum_{v\in S_n}\phi(f_n(v)/m_n)
 \longrightarrow 2\int_0^{1/2}\phi(y)\,dy .
\]
This follows by Riemann sums, the bound on summed deficits, and e_n→1. In the even-m convention the top capacity is e_n instead of 2e_n, changing only one endpoint term and preserving the same total slack. The scaled vertex sum approximates the length integral over X of φ(F_n), with o(1) error uniformly in the maps: on each arm the mesh size scales to1/m_n, uniform continuity controls the piecewise-linear interpolation, endpoints/hub counted finitely many times, and L_{n,i}/(m_n a_i)→1. Uniform a.s. convergence and bounded convergence yield
\[
 \mathbb E\int_X\phi(F(x))\,d\ell(x)
 =2\int_0^{1/2}\phi(y)\,dy,
\]
where dℓ is arc length. Hence expected pushforward length measure is precisely Lebesgue measure of density2, and in particular \( \ell\{x:F(x)=q\}=0\) almost surely (nonnegative random atom with mean zero).

For the connected core C of (4), let N_C(s) count points outside C at distance exactly s, for 0<s<q. It is at most w. Apart from finitely many distances corresponding to the hub/tips, each exterior arm component maps by slope ±1 under distance-to-core. Integrating (4) on the exterior gives, for test functions supported below q, expected occupation density equal to expected N_C(q−y). Therefore
\[
 \mathbb E N_C(s)=2 \quad\text{for Lebesgue-almost every }0<s<q.
 \tag{5}
\]
This is the exact continuum analogue of the 4343 shell condition, despite positive finite-size excess ε_n.

## 4. Recover the equality multiplicity classification in the limit

### Repeated maximum b=c=q

Any q-dominating connected C contains the hub, since otherwise another longest tip would have distance q+positive. Then N_C(s) counts exterior arm tails of lengths at least s, a nonincreasing function. By (5), random profiles have no drops at any interior s∈(0,q) almost surely: for a countable dense subset of the full-measure expectation-two set, each expected nonnegative drop between any two such distances is zero. Thus every arm tail is either zero or q. Only maximal arms can be omitted entirely, and all retained arms belong entirely to C. Let Z count the omitted maximal arms and M their total multiplicity in the limiting spider. Then E Z=2, Z≤M, by (5).

We require the high-component count above level q. On Z>0, the hub F=q by exterior formula (4) and continuity along an omitted arm. Each retained arm lies in C, has positive length and F≥q, and must contain a point with F>q since total length at label q is zero a.s. On Z=0 the whole source lies in C, and some point is above q for the same reason. For a fixed small δ>0 with q+2δ<1/2, define
\[
 Z_\delta=
 {\bf1}_{Z>0}\#\{\text{retained arms on which }\max F>q+2\delta\}
 +{\bf1}_{Z=0}{\bf1}_{\max F>q+2\delta}.
\]
Uniform convergence ensures that the discrete high-component count at cut floor((q+δ)m_n) has liminf at least Z_δ: on Z>0 the hub label is below this cut and each indicated arm has a high vertex, yielding disjoint components; on Z=0 at least one high vertex if indicated. These cuts are <H_n eventually. Fatou and the general E C_+≤e_n give E Z_δ≤1. Let δ decrease to0 and use monotone convergence:
\[
 1\ge\mathbb E[(w-Z){\bf1}_{Z>0}]+\Pr(Z=0)
 =1+(w-1)\Pr(Z>0)-2.
\]
Thus Pr(Z>0)≤2/(w−1). Since 2=E Z≤M Pr(Z>0), we get M≥w−1.

### Unique maximum c>b

Put h=q−b>0. Any core missing the hub lies entirely in the unique longest arm, since otherwise its maximal tip distance exceeds q. Its closest point to the hub is at distance s≤h, so the shell count in the inward direction is one until s, then one per nonmax arm until distance s+a_i; plus one on the outward long-arm tail until it ends. The only possible positive jump is at s≤h, and all hub-containing core profiles are nonincreasing. Thus all profiles N_C(z) are nonincreasing on h<z<q. By (5) and the countable-dense-set argument, no positive-probability profile can have a drop strictly between h and q.

Consider the limiting shell count as z↑q. If C contains the hub or misses it with s<h, every nonmaximal leaf is at distance strictly less than q, hence the limiting shell count is at most one. By (5) and bounded convergence along a sequence of expectation-two levels z↑q, the mean limiting count is two. Thus there is positive probability of an off-hub core with s=h. On that event any nonmaximal arm with a_i<b produces a strict drop at distance h+a_i∈(h,q). All other contributions are nonincreasing there, so this violates the no-drop property. Therefore every nonmaximal arm has the same limiting length b.

This proves the rigidity. For the compact-set corollary, if no η,m_0 existed, choose feasible spiders with m_n→∞ and E_n/m_n≤1+1/n and arm fractions in K. Compactness gives a subsequence converging to a vector in K with all coordinates positive. Rigidity contradicts disjointness from the all-but-one-equal union.

## Scope and validation

The new Gronwall inequality (2) and contraction/crossing estimate (3) apply generally to trees with bounded leaf count (cover edges by boundedly many fixed root-to-leaf paths instead of arms). The limiting multiplicity classification here is specifically spiders with fixed w and all macroscopic positive arms. No assertion for vanishing arm proportions, growing w, or near-universal constant-two threshold. The proof is analytic compactness, not approximate computation. No external priority claim; independent internal audit passed both parities, connected-core compactness, zero-atom and shell arguments. The constants are existential.