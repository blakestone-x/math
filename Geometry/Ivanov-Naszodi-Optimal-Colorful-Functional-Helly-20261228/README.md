# Optimal colorful quantitative functional Helly via a one-sided volume theorem

Internally audited theorem. External acceptance and priority remain provisional.

## Source and priority
Ivanov–Naszódi, *Helly numbers for quantitative Helly-type results*, arXiv:2409.15048v1, https://arxiv.org/html/2409.15048v1, introduction Theorem 3 gives 3d+1 finite color classes of integrable log-concave functions under the hypothesis that every colorful 2d+1 functions have minimum integral greater than 1. The preceding paragraph explicitly asks whether the number of classes can be 2d+1. Theorem 2 says the noncolorful number 2d+1 is optimal, crediting their earlier IN22a construction. Published JCTA 220 (2026), 106160, DOI 10.1016/j.jcta.2026.106160. The present result establishes their requested number, with dimension-dependent loss at most d^{O(d²)} (use D=d+1 for d=1).

Essential recent prior: G. Ivanov, *A colorful quantitative Helly theorem for volume*, arXiv:2609.25671v2, https://arxiv.org/html/2609.25671v2. This already resolves the distinct volume Conjecture 1.1 of the 2024 paper with optimal 2D colors, and proves the colorful quantitative Steinitz theorem for differently shaped origin-centered ellipsoids. We explicitly use its balanced conic covering theorem 4.1 / Lemma 4.2, Gurvits determinant estimate (Proposition 4.1 and Lemma 4.3), and two-basis lift Lemma 4.4. Its normalization Lemma 3.1 treats positive definite operators. The new steps here are a rank-one dummy operator in that normalization, the use of a freely available common polar ray to replace one selected vector, and an exact perspective transform from functions. The ordinary (unrestricted) 2D-color volume theorem is not a new result here. Another recent Ivanov paper arXiv:2609.21927, *A colorful Steinitz theorem with different centers*, concerns translations, not this one-sided volume statement.

Current priority screen: direct 2409.15048 and 2609.25671 source; current GitHub repo exact former source ID and title query no match at investigation; indexed exact functional 2d+1/one-sided quantitative volume Helly queries and Project Diderot/AI Proof Watch/Left to Solve domain gate return source and ordinary-volume prior, not the present result. This is a discovery screen, not assurance of exhaustive priority. Independent current primary-source and targeted prior searches were repeated; priority remains provisional.

## Theorem A (one-sided quantitative colorful volume)

Let D≥1. There exists c_D>0 with c_D≥(D+1)^{-O(D²)} such that the following holds. Let 2D−1 finite nonempty families of compact convex sets in R^D all contain a common point 0 and lie in a common halfspace through 0, say H={x: <x,e>≥0}, e a unit vector. If every rainbow intersection has D-volume at least v, some monochromatic total intersection has volume at least c_D v. Nonempty interiors need not be assumed. This number of colors is best possible even under the common origin/halfspace restrictions: the D=1 case is intervals [0,b]; for D≥2 use the 2D−1 individual constraints x_j≤1 and x_j≥−1 for 1≤j<D, and x_D≤1, together with the common x_D≥0 and a large bounding box. However this last ordinary-family example has to be implemented with identical families for the colorful lower bound: take all 2D−2 color classes equal to the family of 2D−1 sets; any selection misses at least one constraint. Each rainbow then has volume ≥M times a dimension constant while its monochromatic total intersection has fixed volume. Let M→∞. Thus no uniform positive factor with 2D−2 colors. D=1 directly one color is necessary and sufficient.

## Proof of Theorem A

Write κ_D for unit-ball volume. The D=1 result is immediate. We prove D≥2 and permit fixed dimension constants. All convex sets may first be thickened by epsilon ball then intersected with H. Finite monochromatic and rainbow intersections decrease to the original compact intersections as epsilon↓0. Thus it suffices to prove a uniform bound when each individual set contains a small half-ball at 0, so every total intersection has nonempty interior. Scale all sets by a common positive dilation; volume ratios are unchanged.

For a compact convex set C containing 0 write C°={y:<y,x>≤1 for every x∈C}. Each C° is closed convex, contains 0 and the entire fixed ray R_+(−e). If C_i is the total intersection of color i, polarity gives
C_i°=closure conv (union of K° over K in color i).
Indeed the polar of the right hand side is exactly C_i by bipolarity. We shall construct one polar point from each color, plus an arbitrary point on the shared ray, whose convex hull contains a large centered ellipsoid.

Take N=2D(D+1). Suppose |C_i|≤L_D, where
L_D= κ_D (2D)^{-D} [2/(N(D+1))]^{D/2}.
A John ellipsoid b+A B_D lies inside C_i and C_i lies inside b+DA B_D. Here A is positive definite, κ_D det A≤|C_i|. Since 0∈C_i, C_i⊂C_i−C_i⊂2DA B_D. Thus C_i° contains (2D)^{-1} A^{-1} B_D. The half-sized ellipsoid E_i=(4D)^{-1} A^{-1} B_D lies inside the interior of C_i° and therefore in the actual convex hull of the union of the polars, not just its closure. The latter fact follows, for any convex set X, by surrounding each interior point of closure X with a sufficiently small simplex in closure X and approximating its vertices by points of X.

Write E_i=T_i B_D. Each of its signed axis endpoints ±T_i e_j is a convex combination of at most D+1 points from the union of color i polars (Carathéodory). For each such representation collect the summands λx as indexed vectors in the color, padded with zeros to D+1 summands. Every λx lies in the same individual polar as x, because the polar is convex and contains 0. Across the 2D representations there are N indexed vectors, their sum is zero, and their average second moment Q_i satisfies
Q_i=(1/N)sum_z zz^T ≥ [2/(N(D+1))] T_i T_i^T.
This follows by Cauchy-Schwarz on each group of D+1 summands, then summing over ± axis endpoints. In particular det Q_i>0, and
(det Q_i)^{1/2} ≥ [2/(N(D+1))]^{D/2} det T_i
≥ [2/(N(D+1))]^{D/2} κ_D/((4D)^D |C_i|).
To avoid a factor 2^D in the chosen threshold, henceforth take the smaller threshold L'_D=2^{-D}L_D. Then every Q_i has determinant at least 1.

Add one dummy color with two indexed vectors +e,−e, and second moment Q_*=ee^T. Unlike actual colors, this color is artificial. Its two vectors are not presumed to lie in a particular original polar.

### Common normalization with one rank-one operator

Consider all 2D operators Q_i, including the dummy. Minimize
F(H)=sum_i log tr(H Q_i)
over symmetric positive definite H with det H=1. This is precisely the construction of Ivanov v2 Lemma 3.1, but one operator is singular, so coercivity must be checked. Let λ be the largest eigenvalue of H, hence λ≥1. Every actual Q_i is positive definite and tr(H Q_i)≥λ_min(Q_i) λ. The dummy factor e^T H e≥λ_min(H)≥λ^{−(D−1)}. Consequently
F(H)≥constant_inputs+[(2D−1)−(D−1)] log λ
=constant_inputs+D log λ.
Thus sublevel sets have bounded eigenvalues above and, by det H=1, away from zero; the minimum exists. By differentiating in symmetric directions with log det constraint, then pairing with H,
sum_i Q_i/tr(H Q_i)=2 H^{-1}.
Set A=H^{1/2}, B_i=A Q_i A /tr(H Q_i). Then tr B_i=1 and sum_i B_i=2I. Replace every indexed vector z in color i by A z/sqrt(tr(H Q_i)). All colors are balanced and have second moment B_i. Actual scaling contractions are legitimate because tr(H Q_i)≥D(det Q_i)^{1/D}≥D. Thus every normalized actual vector still belongs to A times its labeled individual polar. The normalized dummy consists of ±e' with e'=Ae/|Ae|. Every normalized vector has norm ≤sqrt N (from trace one and at most N indexed points).

### Two rainbow bases and one freely available direction

Ivanov v2 Lemma 4.4 applies exactly to these normalized indexed colors. Importantly its hypotheses need only trace-one second moments, sum 2I and balance, not positive definiteness of each individual second moment. For clarity, lift every color to both orthogonal D-blocks in R^{2D}, retaining the color label. Second moments become diag(B_i,B_i)/2, have trace one and sum I. Gurvits mixed discriminant inequality applies to these positive semidefinite matrices; expansion by colorful Cauchy–Binet implies there is a rainbow lifted basis of determinant at least δ=((2D)!/(2D)^{2D})^{1/2}. It must select D vectors in each block. Both block determinants are at least
a_D=δ N^{−D/2}
because the other block determinant is at most N^{D/2} by Hadamard. This partitions colors into two rainbow groups of size D. One group contains the dummy, the other consists solely of actual colors.

Keep the selected basis r_1,...,r_D in the group with dummy, replacing its dummy vector by −e' whether or not its original sign was negative. Absolute determinant is unchanged, so it remains ≥a_D. This replacement is the core freedom: −e' belongs to A K° for EVERY original individual set K, since −e' is on their transformed common ray. There is therefore no need for a real color to pay for this column.

Let u=−sum_{j=1}^D r_j. The other group's balanced colors possess a rainbow basis of determinant ≥a_D. By Ivanov v2 Theorem 4.1 (balanced conic covering with determinant control), there is a rainbow basis s_1,...,s_D of this group and nonnegative coefficients t_j such that u=sum_j t_j s_j, with absolute determinant ≥a_D/N^D and t_j≤N^D (sqrt N)^{D−1}|u|/a_D. The theorem explicitly permits arbitrary u, degeneracy and repeated indexed points; zero coefficients are allowed. Since |u|≤D sqrt N, we have t_j≤T_D=D N^{3D/2}/a_D.

Hence the D first vectors and D second vectors have a nonnegative balance
sum_j r_j+sum_j t_j s_j=0,
with all first basis coefficients exactly 1. No lower bound on the second coefficients is needed.

### Balanced hull inclusion

Put S=D+sum t_j≤D(1+T_D). For any w, write x_j=<r_j,w> and x_{D+j}=t_j<s_j,w>. Their sum is zero. If h=max_j(<r_j,w>,<s_j,w>), then h≥0 and sum of positive x_j≤S h (the negative sum is its opposite). Thus sum x_j²≤2 S² h². In particular
h≥[sum_j <r_j,w>²]^{1/2}/(sqrt2 S).
By support-function inclusion, the selected convex hull contains the centered ellipsoid (RR^T)^{1/2}B_D/(sqrt2 S), R=[r_1 ... r_D]. Its determinant (volume/κ_D) is at least
b_D=a_D/[sqrt2 D(1+T_D)]^D.
The actual 2D−1 selected vectors have one label in each actual original color. Their transformed labeled polar sets all contain −e', so the convex hull just obtained lies in the convex hull of the union of these transformed polars. Undoing the common A (det A=1) yields an ellipsoid of determinant at least b_D in the polar of the corresponding actual rainbow intersection. Taking polars again bounds that rainbow intersection's volume above by κ_D/b_D=:U_D.

We proved: if every monochromatic intersection has volume ≤L'_D, then some rainbow intersection has volume ≤U_D. Scaling proves the ratio statement with c_D=L'_D/U_D: if all monochromatic volumes strictly smaller than c_D v, rescale by a common dilation so all become ≤L'_D while every rainbow has volume >U_D, contradiction. All constants are strictly positive and elementary estimates on N, δ, a_D, T_D give log(1/c_D)=O(D² log(D+1)), including cancellation of κ_D. The initial thickening may now be removed by continuity from above. QED.

## Theorem B (optimal colorful functional Helly)

For each d≥1 there is a constant γ_d≥(d+1)^{-O(d²)} such that, for 2d+1 finite nonempty families of integrable log-concave functions on R^d, if the pointwise minimum of each rainbow selection has integral greater than 1 then some monochromatic total minimum has integral at least γ_d. The number 2d+1 is optimal by the prior ordinary sharp lower bound cited in source Theorem 2. Indeed replicate any ordinary sharpness family 2d times as identical colors: a rainbow contains at most 2d distinct functions, all have minimum integral bounded below, while total family minimum can be arbitrarily small relative to that bound. No new ordinary lower-bound assertion is made.

Proof. Set D=d+1. For an integrable log-concave function f, define the perspective body before closure by
P_f={(x,y)∈R^d×R: y>0, y^D≤ f(x/y)}.
It is convex: on y>0, its defining condition can be written y log f(x/y)−D y log y≥0. The first term is the concave perspective of the extended concave log f, and the second is concave. This also works when f vanishes, with log 0=−∞. The volume is exactly
|P_f|=∫_{R^d} ∫_0^{f(u)^{1/D}} y^d dy du = (1/D)∫ f(u)du,
using x=yu and dx=y^d du. The transform preserves finite intersections exactly (before closure): P_{min f_j}=∩ P_{f_j}. Every individual function has positive integral under the rainbow hypothesis (extend it to one rainbow), so P_f is convex with positive finite volume, hence full-dimensional and bounded. Its closure K_f is compact convex, contains 0 (choose u with f(u)>0 and take y↓0), and lies in H={y≥0}. Closure adds only a subset of the convex boundary of volume zero. In particular for any finite family, the volume of the intersection of the K_f equals the volume of the intersection of the P_f, by the finite union of their boundary-null differences, whether or not the intersection is full-dimensional. Therefore the exact identity above holds for every rainbow and every monochromatic intersection of the K_f.

Apply Theorem A with D=d+1, 2D−1=2d+1, and v=1/D. Some monochromatic K_f intersection has volume ≥c_D/D, so the corresponding pointwise minimum has integral ≥c_D. Choose γ_d=c_{d+1}. This is the requested 2d+1 statement in Ivanov–Naszódi, with quantitative loss exp(O(d² log(d+1))), stronger asymptotically than the published 3d+1 loss exp(O(d^6)). QED.

## Scope and audit checklist

No claim of a better unrestricted ordinary volume color count: the common boundary point/halfspace is indispensable in this proof. The prior Ivanov v2 theorem alone, via the same perspective lift, would give only 2d+2 colors. The singular dummy normalization and fixed negative ray close exactly the last color. Independent cold mathematical/source audit and separate coordinating reconstruction passed the rank-one normalization, Gurvits PSD and labeled contraction, sign switch, conic coefficients, degeneracy/closure and source hypothesis. Recent Ivanov volume theorem and source ordinary functional lower bound explicitly credited; external review remains pending.
