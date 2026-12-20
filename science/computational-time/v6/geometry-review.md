# Curvature recovery after arbitrary losses

**Audit and proposed improvement.** The local differential model in release 5 permits a new extremal estimate. For arbitrary patterns of surviving pair measurements, the candidate upper bound on the number of observations compatible with an undetectable curvature direction drops from $178N$ to $11.2N+O(1)$. The lower example for squared times has $7N-28$ observations. The leading constant in Stone VIII remains open. The argument uses two small rank witnesses and vertex removal. The final section examines the physical interpretation.

## 1. Setting and result

Take $N$ generic positions $x_i$ in four-dimensional tangent space and unknown perturbations $u_i$. Set $d=x_i-x_j$ and $\eta=\operatorname{diag}(-1,1,1,1)$. Each edge reports
$$
   -2\eta(d,u_i-u_j)+K_R(x_i,x_j).
$$
Here $R$ is one algebraic curvature tensor, with 20 components. For scaled squared proper times use $K_R(x,y)=R(x,y,x,y)/3$. For scaled square roots of interval volumes subtract the additional term
$$
 \eta(d,d)\left[ S\eta(d,d)+6\operatorname{Ric}(d,d)\right]/360
$$
from that kernel. Work with either observable throughout. The observations are linear in $u,R$ and polynomial in the leading positions. Their interpretation and expansion are given in [gravity.md](../v5/gravity.md). Generic means outside a proper algebraic set of leading positions. Such rank statements remain generic within the open chamber of chronologically ordered timelike landmarks.

**Proposed theorem.** If a nonzero $R$ can be hidden by the perturbations on a generic graph placement, its edge count $m$ satisfies both bounds
$$
 m\le \frac{68}{5}N+371,\qquad
 m\le \frac{56}{5}N+19323.                                     \tag{1}
$$
These bounds concern local curvature identification when leading positions are given. They do not require identifying the perturbations. The additive constants are deliberately loose. The second bound improves the leading coefficient by allowing a bounded exceptional set.

## 2. Two tests with complete bipartite graphs

Write $r(G)$ for the generic rank of the joint matrix in all perturbations and the curvature. For $s\ge5$ sites the position rank is at most $4s-10$, by the ten infinitesimal isometries. In a graph admitting a hidden nonzero $R$, the curvature columns therefore add at most 19, giving $r(G)\le4s+9$. Nonidentification passes to every subgraph under restriction of the same kernel vector. We may take the original coordinates algebraically independent over the rationals and hence simultaneously generic for all graph rank tests.

Two finite facts drive the proof.

1. On $K_{8,12}$ the generic position rank is 70 and the joint rank is 90. Hence no nonzero curvature can be hidden.
2. On twenty vertex-disjoint copies of $K_{5,11}$, with one shared curvature tensor, the generic position rank is $20\cdot54$ and the joint rank is $20\cdot54+20$. Again the curvature is identifiable.

The companion [geometry_check.py](geometry_check.py) certifies both facts by integer minors, independently of prior code. For each of twenty pairs of integer covectors $p,q$ it forms a tensor
$$
       R_{abcd}=F_{ab}F_{cd},\qquad F=p\wedge q.
$$
The Bianchi identity holds by decomposability. Its Ricci term on $d$ is the squared inverse-metric norm of $F(\cdot,d)$ and its scalar is twice the inverse-metric Gram determinant of $p,q$. The script scales the curvature columns by 3 or 360, changes position variables by the invertible metric factor and reduces modulo the prime 65537. For the second fact each copy contributes 54 position pivots and one row with zero position part. The twenty remaining rows have rank twenty for either observable. Permuting position columns into blocks makes this the elimination of the full union. Rank cannot exceed the displayed values by the infinitesimal isometries on each component and the dimension of the curvature space. Thus the witnesses establish equality over the reals. Full rank of the curvature contributions also proves that the chosen twenty tensors span. The integer placements here only witness nonzero polynomial minors.

## 3. What a fifth independent equation costs

Fix one nonzero hidden tensor $R$ and corresponding perturbations for the entire graph on generic positions. Call a subset of existing vertices **extendible** if one can place a new vertex at a generic position $y$ and choose its perturbation to satisfy the readings to all those vertices, leaving the given $R$ and old perturbations fixed. More precisely, the four new perturbation coordinates must solve the equations for all $y$ in a nonempty polynomial open set. This property passes to smaller subsets.

No eight-vertex set is extendible. If it were, add twelve generic new positions independently and choose their perturbations separately. This contradicts the first rank test. The old anchors are generic, so the nonzero minor defining the bipartite rank is a nonzero polynomial of the new positions after fixing the anchors. Its nonvanishing is compatible with the twelve open restrictions even if those depend on the selected perturbations. Likewise twenty disjoint extendible five-sets are impossible by adding eleven new leaves to each and using the second test with the same $R$. Consequently a maximal disjoint family of extendible five-sets has union $H$ of size at most $19\cdot5=95$, meeting every extendible five-set.

Reveal any induced subgraph one vertex at a time, always including all edges among revealed vertices. If the next vertex has $k$ earlier neighbors the joint rank increment is at least $\min(k,4)$ by its own perturbation columns. When $k\ge4$ and this increment equals four, its earlier neighbor set must be extendible for our fixed solution. To prove this, keep the old positions fixed and vary only the last coordinate vector $y$. The old rank is unchanged and the new matrix still has rank increment four on a polynomial open set, because the original placement is generic. On this set the four new columns on the appended rows have full rank. After eliminating them, all remaining appended rows lie in the span of the old rows. Every vector solving the old system, in particular our restricted vector, can therefore be extended to the new vertex. This argument does not assume that the chosen perturbations are independent of $y$ in the original graph. They are held at their original values while only the new equations are varied.

It follows that the rank increment is at least five whenever $k\ge8$ or at least five of the earlier neighbors lie outside $H$. Both statements apply to every ordering and to every induced subgraph.

## 4. Averaging over orderings and peeling

For a vertex of degree $d$ in a random uniform ordering, the earlier neighbor count is uniform on $0,\ldots,d$. Thus at $d\ge8$ the expected rank increment is at least
$$
 \mathbb E[\min(k,4)+\mathbf1_{k\ge8}]=5-18/(d+1).
$$
If an induced subgraph has $s>9$ vertices and minimum degree $a\ge8$, summing and using $r\le4s+9$ gives
$$
                  a\le17+162/(s-9).                             \tag{2}
$$

For the second bound order $H$ first, restricted to the subgraph, then order the other vertices uniformly. Assume the minimum degree is at least 15. For a vertex outside $H$ write $h$ for its neighbors in $H$ and $j$ for its earlier neighbors outside $H$. Now $j$ is uniform on $0,\ldots,d-h$. The increment is at least
$$
 \min(h+j,4)+\mathbf1_{\{h+j\ge8\ \text{or}\ j\ge5\}}.
$$
For $h\ge8$ this is five. For $0\le h\le7$ the sum of deficits from five over the possible $j$ is respectively
$$
                      15,11,8,6,4,3,2,1.
$$
Dividing by $d-h+1$ bounds the expected deficit by $15/16$ in each case. Thus $r\ge(4+1/16)(s-95)$, implying $s\le65\cdot95+144=6319$. Every larger subgraph has a vertex of degree at most 14.

Repeatedly remove a vertex of minimum degree, accounting for rank by reading this order backwards. Each degree $a$ contributes $a$ removed edges. For $a\le7$ the rank contribution $\min(a,4)$ pays for those edges at either price $17/5$ or $14/5$ edges per rank unit. For $a\ge8$ it contributes at least five rank units. At price $17/5$ the total unpaid excess from (2) is at most
$$
 \sum_{s=18}^{171}\max\{0,\min(s-1,17+\lfloor162/(s-9)\rfloor)-17\}=340 .
$$
At price $14/5$ at most $3\cdot6319$ additional edges go unpaid. Thus $m\le(17/5)r+340$ and $m\le(14/5)r+340+3\cdot6319$. Substituting $r\le4N+9$ and rounding up gives (1), with smaller graphs trivial. For $M=\binom N2$ the usual difference argument in [linear.md](../v5/linear.md) gives curvature correction for $e$ erased and $b$ arbitrarily corrupted readings whenever $M-e-2b$ exceeds either bound.

## 5. Checks of the previous drafts and publication assessment

- **Local response.** The small-diamond volume formula in [Gibbons and Solodukhin](https://arxiv.org/abs/hep-th/0703098) gives the stated signs after taking the square root, using timelike signature $(-,+,+,+)$. The clock part follows by integrating the quadratic normal-coordinate term along a chord. The pair statistic in [Roy, Sinha and Surya](https://arxiv.org/abs/1212.0631) gives $-1/210+2/180=2/315$ for the normalized scalar term and $1/21-2/30=-2/105$ for the Ricci term. The field equation in gravity.md follows *conditional* on the added observer constraint, conservation law and assigned coupling. It supplies no derivation of the physical postulate.
- **Finite reconstruction.** Projecting the flat distances onto affine dependencies twice removes first-order position errors. The 11-landmark witness is consistent with an independent rank-54 example here using different coordinates and basis. For twelve landmarks the new example checks a seven-edge star deletion. The exhaustive enumeration of 175 types is in [the original program](../v5/erasure_check.py). The induction to larger configurations uses four remaining independent differences. The sharper finite threshold concerns simultaneous position and curvature inference. Conditioning is a serious practical limitation.
- **Large graphs.** The stress transformation in linear.md preserves the left kernel by diagonal rescaling. The diagonal terms must be retained in its volume calculation. The compatibility count in [ambient.md](../v5/ambient.md) uses the six independent symmetric squares seen from each of seven anchors. The residual term for an ambient tensor can be absorbed in the position perturbations with the sign stated there. The independent seven-anchor, 20-site clock matrix has rank 89, exactly one below full joint rank. The volume matrix has rank 90 at that example. This distinction supports keeping the two conjectural thresholds separate.
- **Statistical assumptions.** Probe positions for the count-based variance calculation must be chosen independently of the counting sample, as in the draft's sample split. The conformal two-point lower bound preserves causal order, and has Poisson divergence of order $\rho h^{10}$ and scalar separation of order $h$. It tests the scalar rate in the stated regularity class. It yields no lower bound for Weyl curvature alone. The curvature fit from graph times requires squared-time errors smaller than order $h^4$ along the shrinking scale. Uniform convergence without rates only justifies the successive limits.
- **Prior work.** [Brewin](https://arxiv.org/abs/gr-qc/9708039) already treats curvature extraction from local lattice measurements. [Madsen](https://arxiv.org/abs/2610.36695) reports reconstruction of the full Riemann tensor from order and counts. Any priority comparison needs to distinguish the measurement model, number of probes, accuracy and orientation assumptions. The defensible preprint target is the finite observation design, its erasure bounds and the new rank argument. The broad recovery of geometry from causal data has substantial precedent.

The proposed mathematical results still require external review. This audit and the modular checks are internal work. They provide no empirical evidence for any microscopic theory of gravity.
