# Four by four: saturation and isotropic lines

This file treats the last case from [Products](products.md): $b_2=0$, with four selected parameter points in each group. We use the notation of [the main file](theorem.md). The arguments are over $\mathbb C$ and use bilinear, not Hermitian, pairings.

In the first group use indices $i$ and write $U_i,Q_i$ for the two-dimensional supports and nonsingular forms on their duals. In the second group write $U'_j,Q'_j$. Each group consists of four distinct supports. In either group no three selected **parameters** are collinear, and the joining pencil of any two selected parameters is not identically of rank at most two, by [Gram nets](geometry.md).

## 1. Saturation separates the rank-four directions

For a selected cross product write $M_{ij}$ for its mixed moment tensor map on $W$. It takes values in the four-dimensional space $U_i^*\otimes (U'_j)^*$, identified with the bilinear forms on $U_i\times U'_j$. It is the restriction of the common bilinear form
$$
                    \sum_a w_a s_{+a}s_{-a}^{\mathsf T}
$$
to these two spaces. By (3) of the main file, the compression of the product is the pullback by $M_{ij}$ of the nonsingular symmetric form $4Q_i\otimes Q'_j$.

Mark the four-by-four table with $0$ for zero compression and with $A,B,C$ for nonzero multiples of $P_A,P_B,P_2$ respectively. These projections have ranks $4,4,2$ and complementary ranges $E_A,E_B,E_2$. All three marks occur by [Products, §4](products.md). In any row, each nonzero mark that occurs must occur at least twice: the four second-group parameter vectors satisfy a linear dependence with **all four coefficients nonzero**, so their four images satisfy the same dependence, and the three projection directions are independent. The same holds in any column.

At an $A$ cell, rank four forces $M_{ij}$ onto the entire four-space. By nonsingularity its kernel is exactly the compression radical $E_B\oplus E_2$. It therefore maps $E_A$ onto the four-space. The analogous statement holds for $B$.

No row can contain both $A$ and $B$. Otherwise fix an $A$ cell $(i,j)$ and two $B$ cells in its row, with columns $k,l$. For $w\in E_A$ the bilinear form in that row vanishes on $U_i\times(U'_k+U'_l)$ by the two $B$ cells. Since $U'_k,U'_l$ are distinct, their sum has dimension at least three and meets $U'_j$ nontrivially. Vanishing there contradicts surjectivity of $M_{ij}$ on $E_A$. The column argument is identical with the two groups interchanged.

Consequently the row sets occupied by $A$ and $B$ are disjoint and each has size at least two, hence exactly two. The same holds for the column sets. The repetition rule now forces a full two-by-two $A$ block and a full two-by-two $B$ block, on disjoint rows and columns. A $C$ cell must occur in one of the two off-diagonal blocks and forces that entire block to be $C$ by row and column repetition. We do **not** require the opposite off-diagonal block to be $C$.

Interchange $A,B$ if needed, and fix a full $C$ block with two $A$ rows $i_1,i_2$ and two $B$ columns $j_1,j_2$.

## 2. A common tensor line in every cell of that block

At a $C$ cell put $D_{ij}=M_{ij}(W)$. The tensor pairing restricted to $D_{ij}$ has rank exactly two, since its pullback has rank two and $M_{ij}$ is onto its image. Thus $\dim D_{ij}\le3$: the entire four-space has nonsingular pairing of rank four. Its radical has dimension at most one and contains
$$
                         M_{ij}(E_A+E_B) .                      \tag{1}
$$
This inclusion uses only that $E_A+E_B$ is the compression radical; the image on that radical need **not** be zero over $\mathbb C$.

Fix either row $i$ of the chosen block, and let $S'=U'_{j_1}+U'_{j_2}$. The common mixed form restricted to $U_i\times S'$ as $w$ ranges through $E_A$ has image of dimension at most two: its two constituent restrictions each have rank at most one by (1) and together determine the form. We have $\dim S'\ge3$. If it were four, a restriction to any $A$ target in the row could not have rank four. Hence $\dim S'=3$ and
$$
                           L'=U'_{j_1}\cap U'_{j_2}
$$
is a line. Every $A$ target in that row meets $S'$ nontrivially. Evaluating on a fixed nonzero vector of such an intersection gives all of $U_i^*$ as $w$ ranges through $E_A$, by the rank-four statement at the $A$ cell. Therefore the image of the form on $U_i\times S'$ has dimension exactly two.

In particular each of the two constituent $C$ restrictions on $E_A$ has rank one, and their scalar coefficient functionals on $E_A$ are independent. The restrictions agree on $U_i\times L'$, so they both vanish there: a common nonzero tensor value as a function of $w$ would make these coefficient functionals proportional. This holds in both rows.

By the same argument in both columns, this time on $E_B$ using a $B$ cell in the column, $L=U_{i_1}\cap U_{i_2}$ is a line and the two $C$ restrictions in the column each have rank one on $E_B$, vanishing on $L\times U'_j$.

At any one of the four $C$ cells the two nonzero images on $E_A,E_B$ lie in the **same** at-most-one-dimensional radical by (1). Their common tensor line therefore vanishes both on $U_i\times L'$ and on $L\times U'_j$. These two vanishings determine a unique one-dimensional tensor space:
$$
               \operatorname{ann}_{U_i^*}(L)\ \otimes\
                    \operatorname{ann}_{(U'_j)^*}(L').        \tag{2}
$$
Since the line lies in a radical, it is isotropic for $Q_i\otimes Q'_j$.

## 3. The annihilator lines cannot all be isotropic

Consider the two source supports $U_{i_1},U_{i_2}$. Choose a basis $e_0,e_1,e_2$ of their sum so that $e_0$ spans $L$ and the two supports are spanned by $(e_0,e_1)$ and $(e_0,e_2)$ respectively. Here each $e_a$ is a linear functional on the original coordinate space. If both annihilator lines of $L$ were isotropic for their respective forms, the coefficients of $e_1^2$ in the first quadratic and $e_2^2$ in the second would both vanish. Every combination would then involve only $e_0^2,e_0 e_1,e_0 e_2$, so its matrix has rank at most two. This contradicts the no-joining-pencil property.

Thus at least one of the two source annihilator lines is nonisotropic. The identical argument on the two target supports gives at least one nonisotropic target annihilator line. Choose the row and column independently. At their intersection, the tensor in (2) has nonzero self-pairing for a nonzero generator, since the self-pairing is the product of the two nonzero values. This contradicts isotropy at that $C$ cell.

The four-point zero gate is therefore impossible. Together with [Products](products.md) and [Gram nets](geometry.md) this finishes the [main theorem](theorem.md).
