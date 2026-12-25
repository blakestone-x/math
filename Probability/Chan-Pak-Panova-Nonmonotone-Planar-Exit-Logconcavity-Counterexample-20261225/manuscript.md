# A nonmonotone simply connected lattice region with non-log-concave exit probabilities

**Mathematical candidate, 25 December 2026.** Independent proof review required; priority remains provisional. 

## 1. The exact question

S. H. Chan, I. Pak, and G. Panova, *Log-concavity in planar random walks*, Combinatorica **42** (2022), Supplement 1, 1011–1026, DOI 10.1007/s00493-021-4860-7, arXiv:2106.10640v2, Theorem 1 and §4.5 (https://arxiv.org/pdf/2106.10640), prove log-concavity of the first-hit law on the right vertical boundary of a simply connected lattice region with x-monotone top and bottom paths. Section 4.5 explicitly asks for a formal counterexample if the monotonicity condition is removed. Here is a finite rational certificate. It stays inside the strip between the two vertical boundaries, starts at an interior point of the left interval, and works whether one uses edges contained geometrically in the polygon or the nearest-neighbor graph induced by its lattice vertices.

As a separate elementary complement, we give a weighted Motzkin bridge log-concavity lemma for the case mentioned in their Remark 11; it uses only the classical convolution closure of log-concavity, rather than attempting to extend their lattice-path injection across mid-edge intersections.

## 2. The polygon and exact certificate

Let Γ be the closed orthogonal polygon whose successive vertices, in cyclic order, are
```
(0,-2), (8,-2), (8,6), (4,6), (4,2),
(6,2), (6,0), (2,0), (2,6), (0,6).
```
It is the 8×8 square [0,8]×[-2,6] with a single open-to-top notch, described equivalently as the union of closed unit cells having lower-left corner (x,y), where 0≤x≤7, −2≤y≤5, excluding the cells for which
```
(floor(x/2), floor((y+2)/2)) ∈ {(1,1),(2,1),(1,2),(1,3)}.
```
The polygon boundary is a simple closed rectilinear curve. Its left interval α = {0}×[-2,6] and right interval β = {8}×[-2,6] are both full vertical segments. The lower path is the straight bottom edge. The upper path from (0,6) to (8,6) follows (2,6),(2,0),(6,0),(6,2),(4,2),(4,6), hence moves leftward from x=6 to x=4, and so is not x-monotone. The region is simply connected and contained in 0≤x≤8. The starting point O=(0,0) belongs to the relative interior of α. All lattice edges joining allowed adjacent vertices lie in Γ: this can be verified directly from the row description below, or by the checker listing all unit-cell boundary edges. There is no ambiguity of induced versus geometric lattice paths.

At each step, choose one of the four nearest-neighbor directions with probability 1/4, kill the walk if the attempted step exits Γ, and stop on its first arrival in β. This is exactly the killed-walk convention in the source's Theorem 1. Write p(k) for the probability of first arrival at (8,k), counting trajectories killed first as unsuccessful.

The 64 non-target lattice vertices T have the following row sets:
```
 y=-2,-1,0: x=0,1,2,3,4,5,6,7
 y=1:      x=0,1,2,6,7
 y=2,...,6:x=0,1,2,4,5,6,7
```
Every point of β is present. Sort T by increasing y and then x. Let A denote its symmetric adjacency matrix for unit grid edges, and M=4I−A. Let e_O be the unit column at O. The killed transition matrix on T is A/4; repeated east steps for nine steps force an exit or target hit from every state (with probability at least 4^−9), so its spectral radius is strictly below one. The expected visit column before killing or target absorption, starting at O, is therefore g=(I−A/4)^{-1}e_O=4M^{-1}e_O. The symmetry of A identifies the column with the row-start Green function. The only possible incoming edge to target (8,k) from T is from (7,k), so
```
p(k)=g(7,k)/4=(M^{-1}e_O)(7,k).
```

For the following exact denominator D and 64-vector v in the above order, the displayed checker verifies all integer equations Mv=D e_O:
```
D = 41680938825632405800029248688412881
v =
1655240783772025164633845568036760
1640639097738240242713396735436529
1133055889388896419388967700926988
656190932551135736282074764337104
347390014487597661170128483303084
174839001795405495123724643602192
83921724774372644581879100122684
33826648248281079662872552380751
4980324037349860415821985536710511
3774259717792039386830773672782368
2235393527266209698560399303934319
1144317826328048864569202873118344
558530123603849413274714525273040
268044267919651674742890990983000
127021249053804003540919204507793
51384868218751674069611109400320
14491795647835377111823322906022916
6240682208813847190227313115048113
2889940675555854123452652968909576
1127156721891000610159622898928913
474368385680099452616635753687732
211786697225547787032205590548975
104734135302440020769295617525168
44691575572921613074652680712736
5065237519545395041214744283920159
3806732794072118138802502912477592
1956530244252358994863276557726959
35437019357486679429404994331168
22647298770494757459703995925456
1962421636274084914233151317180128
1964481203676871328904677693215137
1129447507381463717197950349520668
1672056081395246856397393428480
4989461756826222134743899267968
14366643357011939488620363874048
10460600151570737334758308657920
819967821874073286813183291585216
959322876979818545385106193682160
596778581596624545023847147140576
1698762568754765290845674445952
3919147588897702193957839769344
6579492162164119055574253239136
4828458478776252390708874832176
358126774242389687634475655478576
456063900771705020798716642787711
298343942025215917512332045359476
1203846604726112113027464585984
2408873867845702294667532124320
3203719223970582149009934480976
2273741601370153172502937431648
156475374323780442926002687541377
208462009839395932662952676630632
140533285732534104226764391509617
707749982303980866596651773664
1308782053788412722674889660976
1552769264502354073295015128800
1062788702733778150292940413440
59312713213336151406582418056300
80775478529564162700326984683823
55327191065524566731772844048360
318371270701398630684252847696
565735100501613656140359617120
635787077516643271202295959808
424643945062605355373809093312
```
Every entry is positive. The checker does not need a numerical matrix inversion or a floating-point comparison. By invertibility, M^{-1}e_O=v/D exactly.

In particular,
```
D p(2) = 10460600151570737334758308657920
D p(3) = 4828458478776252390708874832176
D p(4) = 2273741601370153172502937431648
D² [p(3)² − p(2)p(4)] =
-470690458659033946097808255875149639007678148510174448957184 < 0.
```
The ratio p(3)²/(p(2)p(4)) is about 0.9802103695, but the strict inequality is entirely integer-certified. Thus the source's log-concavity conclusion fails on this simply connected polygon once the x-monotonicity of one lateral boundary is dropped. Normalizing the law by total successful-hit probability would not fix the inequality, since the same positive factor cancels.

The standalone accompanying checker is `checker.py`.
3542 UTF-8 bytes, SHA-256 8832b2632def7e08ba7ea67396094503f5ae59530877dfa63bad9f71c4ba77ae.
The coefficient vector was computed by fraction-free Bareiss/Cramer integer elimination and all 64 row residuals replayed exactly using arbitrary-precision integers. The exact accompanying Python 3 checker was executed from its frozen source with exit code 0, confirming all 64 equations and the stated negative integer numerator; the ratio is only a display value. No claim of a smallest possible polygon, of failure for every nonmonotone region, or of a complete characterization of regions supporting log-concavity is made.

## 3. Elementary Motzkin supplement

Let a finite directed bridge have steps (1,−1),(1,0),(1,1), start at (0,a), end at (n,b), and be constrained at time i to integer heights in an interval I_i (possibly a singleton or unbounded). At step i, allow nonnegative respective weights w_i(−1), w_i(0), w_i(1) whose sequence is log-concave and has interval support, with outside weights zero. A path's weight is the product of step weights. Optionally multiply by an arbitrary nonnegative log-concave height weight h_i(k) with interval support at each layer, including an indicator of I_i. All finite bridge sums below are finite since the step set is finite. Uniform Motzkin paths between two x-monotone Motzkin boundaries are the special case of unit step weights and corridor indicators.

Then, for any intermediate time ℓ, the weighted number N_ℓ(k) of paths through (ℓ,k) is a nonnegative log-concave sequence in k having interval support (or is identically zero). In particular it obeys
```
N_ℓ(k)^2 ≥ N_ℓ(k−1) N_ℓ(k+1).
```
This also holds for the normalized height law if the total weight is positive.

Here is the complete elementary proof. A nonnegative two-sided finite sequence f supported on an integer interval is log-concave iff its Toeplitz matrix T_f(i,j)=f(j−i) is totally positive of order 2, including zeros outside its support. The adjacent inequality implies monotonicity of ratios on the positive interval and hence the inequalities for any 2×2 minor by multiplying ratios; if either cross entry outside support the inequality is automatic, and if both cross entries positive the diagonal entries lie between their indices and hence in support. Conversely adjacent minors recover the original inequalities. If f,g have this property, T_{f*g}=T_f T_g. Cauchy–Binet for any two-row/two-column minor is a sum of products of nonnegative 2×2 minors; all sums are finite, by finite supports. Their convolution is therefore log-concave, and its support is exactly the sum of the two support intervals unless a factor is zero. Pointwise multiplication by any nonnegative log-concave sequence with interval support also preserves the property by multiplying the adjacent inequalities and intersecting support intervals. This argument permits unbounded support h_i because the other factor is finite.

Starting from F_0(k)=h_0(a)1_{k=a} (or the delta at a if there is no time-zero weight), form the forward path-weight totals F_i(k) including the layer-i height weight. A zero endpoint factor gives the identically zero bridge; otherwise that factor preserves log-concavity. The recursion is F_i(k)=h_i(k) ∑_s w_i(s) F_{i−1}(k−s). Induction by convolution and pointwise multiplication gives log-concavity and interval support. Starting backwards from delta at b, define B_i(k) to be the total continuation weight from height k at time i, excluding the height weight at time i but including all later height weights. Then B_i(k)=∑_s w_{i+1}(s) h_{i+1}(k+s) B_{i+1}(k+s). This is convolution with the reflected log-concave step weights, after pointwise height multiplication, and again preserves the same property. The full bridge through (ℓ,k) splits into independent prefix/continuation contributions of product weight, so N_ℓ(k)=F_ℓ(k)B_ℓ(k) is log-concave with interval support. This directly covers the unit-step Motzkin case where the original path-switching argument was unavailable from midpoint intersections.

The closure under convolution is classical (S. G. Hoggar, 1974, *Chromatic polynomials and logarithmic concavity*, J. Combin. Theory B 16, 248–254, among other classical sources on Pólya frequency sequences). We claim no priority for generic log-concave convolution, nor for the elementary Markov bridge argument independent of the source's Remark 11. The primary potentially distinct contribution of this manuscript is the explicit finite killed-walk counterexample to the nonmonotone-boundary question.

## 4. Prior and limitations

Direct primary source: Chan, Pak and Panova arXiv:2106.10640v2, particularly Theorem 1 and §4.5's final paragraph preceding Example 14; it explicitly asks for a formal counterexample. The source's Remark 11 states its injection does not immediately cover Motzkin steps. Conventional exact title/author/phrase queries surfaced the primary and adjacent unrelated work, not a published explicit counterexample. Independent direct WRS exact source ID returned zero matching works; broad Motzkin bridge and planar boundary exit returned four and nine unrelated results respectively. Internal exact source ID and title/phrase screens showed no matching candidate. Direct Hexagon search of its 9,515-work catalog returned zero works for exact source ID 2106.10640, exit probabilities log concavity, and Motzkin bridge. The planar random walks query returned one unrelated title on the escape rate of favorite sites. Direct Evidence Press structured index (https://evidencepress.org/api/papers.json, schema 1.6, 454 papers) contained zero records matching 2106.10640, DOI suffix s00493-021-4860-7, planar random walk, exit probabilities, Motzkin bridge, or the combined author terms. These searches are provisional. No established priority, external referee acceptance, or Lean formalization is claimed.
