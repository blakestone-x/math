# The sharp five-halves inequality between edges and facets of tetrahedra

Blake Stone — 1 January 2027

## Abstract

For a point $P$ in a nondegenerate tetrahedron, write $D_1(P)$ for the sum of its distances to the six **closed** edges and $D_2(P)$ for the sum of its distances to the four **closed** triangular facets. We prove the exact sharp unrestricted bound
$$
 D_1(P)\geq \frac52D_2(P).
$$
The constant remains optimal when $P$ is restricted to the interior. The main result is a stronger, dimension-free four-halfspace inequality: for any four unit vectors enclosing the origin and arbitrary nonnegative thresholds, the sum of the distances from zero to the six two-halfspace intersections is at least five halves of the sum of the thresholds. Its proof uses a finite exact rational certificate on a compact five-parameter family of normal configurations. The complete certificate checker is supplied as a short standalone JavaScript program, with no external libraries or input. Its terminal checks use integer and rational arithmetic; numerical candidate selection is not a proof premise.

## 1. Source and precise scope

Klee's 1960 Problem K18 records the three inequalities proposed by D. K. Kazarinoff, A. Shields and N. D. Kazarinoff for distances from a point of a simplex to its faces. In dimension three, the third is $D_1>2D_2$. See V. Klee, *Unsolved Problems in Intuitive Geometry*, October 1960, printed p. 50, reproduced with comments by B. Grünbaum, 2010, [primary problem PDF, PDF page 54](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=54).

The original strict yes/no questions have already been settled, and are not new claims here. In particular, the recent source maintained by The-Anh Vu-Le, [Shields and Kazarinoff inequalities, in Lean 4](https://github.com/vltanh/lean4-shields-kazarinoff), explicitly states that the exact unrestricted optimum for the closed-edge to closed-facet ratio is open, and establishes
$$
 9/4<\kappa_{\rm optimal}\leq5/2.
$$
Its [precise results map](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/results.md) records the sharp bound on edge-supported observation points, the interior obstruction above $5/2$, and an unevaluated positive uniform gap above $9/4$. Its [nine-quarters proof](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/research/edge_face_nine_quarters.md) proves the enclosing-normal halfspace inequality with coefficient $9/4$. Its [five-halves angle certificates](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/research/five_halves_angle_certificates.md), Sections 1 and 9, gives exact sufficient angle conditions using rational pair allocations, but explicitly says that they do not cover all configurations. The same source records a coefficient $5/2$ certificate when one pair of normals has inner product at most $-23/25$.

We credit that halfspace and pair-allocation framework and the near-antipodal region. Our contribution is a compact exact parametrization of the entire remaining family, a complete finite exact certificate of the remaining regions, and hence closure of the sharp unrestricted coefficient in this explicitly stated residual problem. This is not a claim of a first answer to the original three inequalities, or a first restricted five-halves bound. The result here concerns distances to actual closed faces, not distances to the infinite supporting planes.

## 2. A dimension-free statement

Let $u_1,u_2,u_3,u_4$ be unit vectors in a real inner-product space with
$$
 0\in\operatorname{conv}\{u_1,u_2,u_3,u_4\}.
$$
Let $h_i\geq0$. For each distinct pair define the extended-real quantity
$$
 q_{ij}=\inf\{\|x\|:\langle u_i,x\rangle\geq h_i,
                         \langle u_j,x\rangle\geq h_j\},
 \qquad \inf\varnothing=+\infty .
$$
Only the span of the four normals matters.

**Theorem 1.** Under these assumptions,
$$
 \sum_{i<j}q_{ij}\geq \frac52\sum_i h_i.                 \tag{1}
$$

The coefficient is sharp in this larger class as well. This follows, for example, from the sharp tetrahedral family in Section 6, since its associated distances $q_{ij}$ are at most the actual edge distances, and (1) supplies the opposite lower bound on the ratio.

A useful sufficient condition, exactly as in the antecedent above, is a system of nonnegative directed allocations $\ell_{ij}$, one at each endpoint of each unordered pair, such that
$$
 \sum_{j\ne i}\ell_{ij}\geq5/2\quad(i=1,2,3,4),\qquad
 \ell_{ij}^2+\ell_{ji}^2+2c_{ij}\ell_{ij}\ell_{ji}\leq1,
 \quad c_{ij}=\langle u_i,u_j\rangle .                   \tag{2}
$$
Indeed every feasible point for pair $ij$ has
$$
 \|x\|\geq\langle \ell_{ij}u_i+\ell_{ji}u_j,x\rangle
 \geq\ell_{ij}h_i+\ell_{ji}h_j .
$$
Taking infima and summing proves (1). Infinite $q_{ij}$ cause no difficulty.

If $c_{12}\leq-23/25$, choose both allocations on pair (12) to be $5/2$. On each of the four cross pairs put allocation 1 at the endpoint in $\{3,4\}$ and 0 at the endpoint in $\{1,2\}$. On pair (34), put $1/2$ at either endpoint. The four row sums are exactly $5/2$; the first squared norm is $(25/2)(1+c_{12})\leq1$, and the remaining constraints follow from the triangle inequality. Relabeling handles any such pair, including exactly antipodal normals. We therefore need only consider configurations with all $c_{ij}>-23/25$.

## 3. Exact compact normal parametrization

Choose nonnegative balancing coefficients $\alpha_i$ with sum one and $\sum_i\alpha_i u_i=0$. Relabel so that (12) has largest angular separation among all six pairs, equivalently $c_{12}\leq c_{ij}$ for all pairs. The vector
$$
 v=\alpha_1u_1+\alpha_2u_2=-(\alpha_3u_3+\alpha_4u_4)
$$
is nonzero: if one pair has two positive weights and zero resultant, those two normals are antipodal; if both weights vanish, the complementary pair has nonzero total weight and zero resultant, again forcing antipodality. No antipodal pair remains in the case at hand.

Use $e_0=v/\|v\|$ as an axis. The two normals in the first pair have components along $e_0$ of the form $\cos A,\cos B$, and transverse components of sizes $\sin A,\sin B$ along opposite directions $e_1,-e_1$. Their angular separation is $A+B\leq\pi$, because $v$ is a nonnegative combination of two nonantipodal vectors. Similarly the complementary pair has axis $-e_0$ with transverse components along opposite directions $e_2,-e_2$, at angles $C,D$. These representations also hold when one balancing coefficient is zero or a transverse component vanishes: the nonzero-weight normal then lies along its resultant axis, and the direction of the other transverse vector can be chosen as needed. If a pair has both transverse components zero, one may choose its unused transverse direction after adjoining an orthogonal dimension if necessary. Such an enlargement changes no inner product.

Swap the first pair if needed so $A\leq B$, and swap the second pair if needed so $t=\langle e_1,e_2\rangle\in[0,1]$. Thus
$$
\begin{array}{ll}
u_1=\cos A\,e_0+\sin A\,e_1,&u_2=\cos B\,e_0-\sin B\,e_1,\\
u_3=-\cos C\,e_0+\sin C\,e_2,&u_4=-\cos D\,e_0-\sin D\,e_2.
\end{array}
$$
Here
$$
 0\leq A\leq B,\qquad C,D\geq0,\qquad
 C+D\leq A+B\leq\pi,\qquad 0\leq t\leq1.              \tag{3}
$$
Moreover, all four individual angles are bounded above by the largest pair angle $A+B<\arccos(-23/25)$.

Use rational half-angle parameters
$$
 a=\tan(A/2),\quad b=\tan(B/2),\quad
 c=\tan(C/2),\quad d=\tan(D/2).
$$
The angle bound gives $a,b,c,d<\sqrt{24}<5$, and $A\leq B$, $A+B\leq\pi$ give $a\leq1$. Therefore every configuration not already handled lies in the compact box
$$
 (a,b,c,d,t)\in [0,1]\times[0,5]^3\times[0,1].          \tag{4}
$$
This compact box is deliberately larger than the true parameter set. The necessary constraints used to discard subboxes are $a\leq b$, $ab\leq1$, $cd\leq1$, and the smallest-inner-product property of pair (12).

The six inner products, ordered $12,13,14,23,24,34$, are
$$
\begin{aligned}
c_{12}&=\cos(A+B),\qquad c_{34}=\cos(C+D),\\
c_{13}&=t\sin A\sin C-\cos A\cos C,\\
c_{14}&=-t\sin A\sin D-\cos A\cos D,\\
c_{23}&=-t\sin B\sin C-\cos B\cos C,\\
c_{24}&=t\sin B\sin D-\cos B\cos D.                    \tag{5}
\end{aligned}
$$
Each sine and cosine of an individual angle is rational in its half-angle parameter:
$$
 \cos A=\frac{1-a^2}{1+a^2},\qquad
 \sin A=\frac{2a}{1+a^2},                               \tag{6}
$$
and likewise for the other three. Thus no trigonometric numerical approximation is needed for the cover.

## 4. What the checker proves

The complete standalone checker accompanies this paper. It uses $Q=2^{17}$ for dyadic box endpoints, $S=2^{20}$ for scaled interval bounds on all six inner products, and $D=2^{15}$ for rational allocation denominators. All five input coordinates are represented by intervals with endpoints integer multiples of $1/Q$. The initial box is exactly (4); it is split into two closed subboxes along a coordinate at an integer midpoint. Overlap at the split boundary is harmless. The splitting priority is only a heuristic.

### 4.1 Exact interval arithmetic

For an input endpoint $a=m/Q$, the two exact rational values in (6) are
$$
 \frac{Q^2-m^2}{Q^2+m^2},\qquad
 \frac{2mQ}{Q^2+m^2}.
$$
The routine `ratbounds` returns their lower and upper integer bounds at scale $S$, using BigInt division with the correct outward rounding also for a negative numerator. The cosine is decreasing on $[0,\pi]$; the sine is increasing up to angle $\pi/2$, decreasing thereafter, and has its peak at half-angle parameter 1. Thus the endpoint routine `sincos` gives valid enclosures over each whole interval.

For a pair of half-angle parameters $m/Q,n/Q$ whose angle sum is at most $\pi$, the cosine of that sum is exactly
$$
 \frac{(Q^2-m^2)(Q^2-n^2)-4mnQ^2}
 {(Q^2+m^2)(Q^2+n^2)}.                                  \tag{7}
$$
When the largest possible sum in a box exceeds $\pi$, the lower bound is safely replaced by (-S) at scale $S$, since inputs under consideration satisfy (3). The minimum possible sum is admissible whenever its product is at most one. If even the minimum product exceeds one, there is no admissible point in the box. These monotonic bounds justify `paircos`.

Scaled interval multiplication computes the minimum and maximum of all four endpoint products, then rounds outward after division by $S$. Products here involve integers with magnitude at most $S^2=2^{40}$; these products, and their dyadic quotients, are exact in the binary64 Number type. The subsequent addition/subtraction and integer bound comparisons are likewise exact. The coordinate products used for initial-domain exclusions are at most (25Q^2<2^{40}), also exact. The individual trig endpoint and pair cosine rational arithmetic use BigInt throughout. The resulting enclosures for each pair in (5) are therefore rigorous integer interval bounds, not evaluations at sample points. Clamping their upper bounds to $[-S,S]$ is valid for an inner product of unit vectors.

### 4.2 The three permitted leaf types

Every terminal box is disposed of by one of the following checks.

* **Domain exclusion.** One of the necessary conditions is impossible throughout the box: $a\leq b$, $ab\leq1$, $cd\leq1$, or $c_{12}\leq c_{ij}$ for all pairs. For the last check, the upper bound on another cosine is strictly below the lower bound on $c_{12}$. These use only exact integer comparisons.
* **Near-antipodal certificate.** Some integer upper bound $U_{ij}$ on $S c_{ij}$ satisfies $25U_{ij}\leq-23S$. The explicit allocation in Section 2 works for every normal configuration in the box.
* **Rational allocation certificate.** The checker finds twelve nonnegative integers $L_{ij}$. It checks the four exact row inequalities
$$
 2\sum_{j\ne i} L_{ij}\geq5D
$$
and the six exact pair inequalities
$$
 S(L_{ij}^2+L_{ji}^2)+2U_{ij}L_{ij}L_{ji}\leq SD^2.       \tag{8}
$$
The latter are evaluated by BigInt. Hence $\ell_{ij}=L_{ij}/D$ satisfies (2) uniformly on the whole box, because $\ell_{ij}\ell_{ji}\geq0$ and $U_{ij}/S\geq c_{ij}$.

The candidate generator uses short floating-point iterations: it rescales each candidate pair toward its ellipse and increases underfilled row sums, with a small surplus target, then rounds to integers. It also tries a few recent successful integer arrays. These choices, including numeric preliminary rejection tests, are heuristics and are **not** proof conditions. In particular, a floating-point error can lead to a rejected candidate or unnecessary subdivision, but cannot accept an incorrect allocation: the final six inequalities (8) are checked independently using exact BigInt. A preliminary Number norm computation in this candidate verification can exceed the exact-integer range; it is strictly a rejection filter and is never used to accept a leaf. All accepted leaves pass the separate exact test. The row sums, tested as Numbers, are sums of small bounded integer candidates and are exact.

If none of the three leaf conditions holds, the checker subdivides. It aborts rather than asserts a theorem if a predetermined finite node or depth cap is exceeded, or if no integer subdivision is possible. Consequently, a run exhausting the stack proves that every admissible input in the initial box satisfies (2).

### 4.3 Completed exact run

The recorded run completed with the following counts:
$$
\begin{array}{lr}
\text{visited nodes}&515475\\
\text{domain exclusions}&37941\\
\text{near-antipodal leaves}&7307\\
\text{rational allocation leaves}&212490\\
\text{subdivisions}&257737\\
\text{maximum depth}&37\\
\text{unresolved boxes}&0
\end{array}
$$
The counts satisfy the full binary-tree identities
$$
 515475=2(257737)+1,\qquad
 37941+7307+212490=257737+1.
$$
The script, **KleeKazarinoffShields-FiveHalves-ExactCover.js**, can be executed with Node.js 18 or later:
```
node KleeKazarinoffShields-FiveHalves-ExactCover.js
```
It uses no external library, input data, or network connection. Every box accepted by the run is covered by the exact certificates above. This completes Theorem 1. The proof is finite computer-assisted exact arithmetic, not a Lean formalization and not an inference from random sampling.

## 5. Transfer to closed tetrahedral faces

**Theorem 2.** Let $T=\operatorname{conv}\{v_1,v_2,v_3,v_4\}\subset\mathbb R^3$ be nondegenerate, and $P\in T$. For its closed edges and closed triangular facets,
$$
 D_1(P)\geq\frac52D_2(P).                                \tag{9}
$$

We give the transfer explicitly, including enclosure by the actual nearest-closed-facet normals. By translation suppose $P=0$, first strictly interior. Write $F_i$ for the closed facet opposite $v_i$, and $p_i$ for its unique closest point to zero. Put
$$
 h_i=\|p_i\|>0,\qquad u_i=p_i/h_i.
$$
The projection inequality for a closed convex set yields $\langle u_i,x\rangle\geq h_i$ for every $x\in F_i$, including when the nearest point is on an edge or vertex rather than in the relative interior of the facet.

These four unit normals enclose zero. To see this, choose the strictly positive barycentric coordinates $\beta_j$ of zero; thus $\sum_j\beta_j v_j=0$. Form the real matrix $M_{ij}=\langle u_i,v_j\rangle$. For $j\ne i$, $M_{ij}\geq h_i>0$, and $M\beta=0$. Therefore $G=M\operatorname{diag}(\beta)$ has strictly positive off-diagonal entries and row sums zero. Its diagonal entries are strictly negative. For sufficiently small positive $\epsilon$, the matrix $I+\epsilon G$ is strictly positive and row-stochastic. Its positive stationary left vector $\alpha$ satisfies $\alpha^TG=0$, hence $\alpha^TM=0$, as every $\beta_j>0$. The existence of this vector is the elementary finite-state Perron–Frobenius theorem. Since the tetrahedral vertices span $\mathbb R^3$ linearly, $\sum_i\alpha_i u_i=0$. Normalizing $\sum_i\alpha_i=1$ proves enclosure.

The edge $F_i\cap F_j$ is contained in the two closed halfspaces $\langle u_i,x\rangle\geq h_i$, $\langle u_j,x\rangle\geq h_j$. Its distance from zero is therefore at least $q_{ij}$. Applying (1) yields (9). For a boundary point of $T$, approximate by strictly interior points; distance to each fixed compact face is continuous (indeed 1-Lipschitz). This establishes the same closed-face inequality throughout $T$.

## 6. Sharpness, including interior observation points

For $L>1$, consider the nondegenerate tetrahedron with vertices
$$
 A=(-L,0,0),\qquad B=(L,0,0),\qquad
 C=(0,1,1/L),\qquad D=(0,1,-1/L)
$$
and observation point $P=0$, the midpoint of its edge $AB$. The edge $AB$ has distance zero, and $CD$ has distance one. For each of the remaining four edges, the distance from zero to its supporting line is
$$
 \frac{L\sqrt{1+L^{-2}}}{\sqrt{L^2+1+L^{-2}}}\longrightarrow1.
$$
The closest point lies within the segment (the perpendicular line parameter from the endpoint of norm $L$ is $L^2/(L^2+1+L^{-2})\in(0,1)$), so these are actual closed-edge distances. Thus $D_1(P)\to5$.

The faces $ABC$ and $ABD$ contain $P$, and their distances are zero. The other two faces contain the segments from $A$ or $B$, respectively, to the midpoint $E=(0,1,0)$ of $CD$. Their distances are each at most one because they contain $E$; they are each at least $L/\sqrt{L^2+1}$, the distance from zero to their respective supporting planes $y=1+x/L$ and $y=1-x/L$. Thus $D_2(P)\to2$, and the ratio tends to $5/2$.

For each fixed $L$, move $P$ an arbitrarily small distance to a strictly interior point, for example toward the tetrahedral centroid. The ratio is continuous there since $D_2(P)>0$ at the midpoint. Taking an interior perturbation sufficiently small compared with the desired accuracy, then $L\to\infty$, proves sharpness on the strict interior as well.

Combining (9) and the example,
$$
\boxed{\kappa_{\rm optimal}=\frac52}
$$
for both the closed tetrahedron and its interior. This resolves the exact unrestricted coefficient left open in the cited Vu-Le source.

## References and audit scope

- V. Klee, *Unsolved Problems in Intuitive Geometry*, 1960, K18, printed p. 50, [reproduced source](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=54).
- D. K. Kazarinoff, “A simple proof of the Erdős–Mordell inequality for triangles,” Michigan Math. J. 4 (1957), 97–98.
- N. D. Kazarinoff, “D. K. Kazarinoff's inequality for tetrahedra,” Michigan Math. J. 4 (1957), 99–104.
- The-Anh Vu-Le (maintainer), [Lean 4 Shields–Kazarinoff project](https://github.com/vltanh/lean4-shields-kazarinoff), [optimal-coefficient results map](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/results.md), [analytic nine-quarters proof](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/research/edge_face_nine_quarters.md), and [five-halves angle certificates](https://github.com/vltanh/lean4-shields-kazarinoff/blob/main/docs/research/five_halves_angle_certificates.md); directly consulted 1 January 2027. Credits above distinguish its already-settled historical inequalities, known sharp obstruction, pair-allocation method, near-antipodal region, and explicit statement of the remaining unrestricted problem.

The accompanying exact checker completed all 515,475 nodes with zero unresolved boxes. The standalone checker was independently replayed in Node.js 24, exiting successfully in 20.104 seconds and reproducing all seven counts, including zero unresolved boxes. Independent cold mathematical reviews reconstructed the normal parametrization, exact interval arithmetic and accepted-leaf logic, barycentric enclosure and sharpness example. Current primary-source and bibliographic/catalogue checks found no matching unrestricted sharp coefficient beyond the explicitly credited restricted results; no claim of external review or formal proof is made. This manuscript makes no claim about higher-order face-sum optimal constants for general simplices.

