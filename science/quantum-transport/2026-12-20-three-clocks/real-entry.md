# An initially real spectrum and no oscillatory entry after two slowdowns

In the setup of [the two-clock obstruction](two.md), one can strengthen the four-state example in two ways simultaneously.

**Proposed theorem.** There exists a four-state chain with positive rates between every pair, violating detailed balance, whose initial spectrum is simple and entirely real. After any increase in the mean holding times of at most two states, **every** entry of the transition matrix minus its stationary limit has an eventual strict sign. The signs and times from which they hold may depend on the chosen slowdown.

## 1. A small change to the four-state example

Use the same two groups $X,Y$ of two states each. Set both internal rates in $X$ to $3$, and both in $Y$ to $3+3\epsilon$. Set the rates across the groups from $X$ to $Y$ to
$$
       \begin{pmatrix}1+\epsilon&1-\epsilon\\
                       1-\epsilon&1+\epsilon\end{pmatrix}
$$
and those from $Y$ to $X$ to the same array with $\epsilon$ negated. Take $\epsilon>0$ sufficiently small. The matrix $K_\epsilon$ of negative generator entries has row and column sums zero and is asymmetric, giving the uniform stationary measure and failure of detailed balance. As before use orthonormal coordinates of sums and differences. Their two invariant blocks are
$$
       \begin{pmatrix}2&-2\\-2&2\end{pmatrix},
       \qquad
       \begin{pmatrix}8&-2\epsilon\\2\epsilon&8+6\epsilon\end{pmatrix}.
$$
Thus the initial spectrum is $0,4,8+(3\pm\sqrt5)\epsilon$.

For a diagonal holding-time multiplier $H\ge I$, with changes confined to two chosen indices, write $X_0=H^{-1}$. Compactify the two entries $x,y$ of $X_0$ at those indices to $[0,1]$ and use the continuous family
$$
          B_\epsilon=X_0^{1/2}K_\epsilon X_0^{1/2}.
$$
For positive $x,y$ this is diagonally similar to the slowed matrix $H^{-1}K_\epsilon$.

## 2. Where a complex pair can occur

Suppose $\epsilon\downarrow0$ and positive clock entries are chosen producing a nonreal pair. Holding the two indices fixed along a subsequence, let $X_0$ tend to some limiting diagonal. We claim that the pair must converge to a **repeated largest eigenvalue** of the symmetric limiting matrix.

If both changes are in one group, eliminate the other group at the nonreal eigenvalue $z$ as in [the four-state proof](two.md). Write $b=8$ or $8+6\epsilon$ for the unaltered difference diagonal. For a nonzero remaining vector $p$ with sum and difference coordinates $p_+,p_-$ the imaginary part gives
$$
          \|p\|^2\le-\frac{4|p_+|^2}{|2-z|^2}
                         +\frac{4\epsilon^2 |p_-|^2}{|b-z|^2} .
$$
Thus the pair tends to $8$, which is an upper bound on the limiting matrix by $0\le K_0\le8I$.

If one change occurs in each group, the second and third ordered eigenvalues at $\epsilon=0$ are uniformly separated on the compactified square by [the general obstruction](all.md), Section 3 with $k=l=2$. Continuity of the ordered real parts preserves this gap for sufficiently small $\epsilon$. Then the conjugate pair must occupy the top two positions since zero remains simple and the other real parts are positive for positive clock entries. The limits are equal by symmetry of the limiting matrix and conjugacy. This proves the claim.

## 3. Simplicity at the top

We now prove that the largest eigenvalue of the limiting symmetric matrix is simple except at $x=y=1$.

If both changes occur in one group the unchanged group's difference vector retains eigenvalue $8$. Attaining $8$ in the quadratic form requires vanishing at every strictly decreased diagonal entry of $X_0$ and membership in the original $8$-eigenspace. Indeed
$$
          X_0^{1/2}K_0X_0^{1/2}\le 8X_0\le8I .
$$
The original eigenspace consists of vectors of sum zero in each group. If even one entry was decreased, this leaves only the unchanged difference direction.

For one change in each group order the changed coordinate first within its group and write
$$
 B_0=\operatorname{diag}(Q(x),Q(y))-ww^T,\qquad
 Q(t)=\begin{pmatrix}6t&-2\sqrt t\\-2\sqrt t&6\end{pmatrix},
 \qquad w=(\sqrt x,1,\sqrt y,1)^T .
$$
If just one entry changes strictly, reuse the previous equality criterion. Otherwise $x,y<1$. Each $Q(t)$ has a simple larger eigenvalue at least six and a smaller one at most four, by testing the characteristic polynomial at four and six. Its larger eigenvector has nonzero pairing with $(\sqrt t,1)$. The only orthogonal direction is $(1,-\sqrt t)$, whose image is $(8t,-8\sqrt t)$, so it cannot be the larger eigenvector for $0\le t<1$.

If the two larger block eigenvalues coincide, the rank-one subtraction therefore leaves exactly one eigenvector attaining this top value. If they are distinct, the line orthogonal to $w$ inside the span of their eigenvectors has Rayleigh quotient strictly above the smaller of the two values. Meanwhile on the complement of the leading block eigenvector the quotient is at most that smaller value. Thus the largest eigenvalue remains simple in either case.

## 4. Every entry

It follows that for all sufficiently small $\epsilon>0$, clocks producing a nonreal pair must be arbitrarily close to the original ones in the following precise sense. For any fixed neighborhood of the unchanged corner, this assertion holds with a sufficiently small bound on $\epsilon$ by the sequential argument above. Near that corner and $\epsilon=0$ the eigenvalue near four is simple, real, and strictly leading among nonstationary modes. Its spectral projection is continuous and at the limiting point is
$$
             \frac14(1,1,-1,-1)^T(1,1,-1,-1).
$$
In particular no entry vanishes in a sufficiently small neighborhood, also after the positive diagonal similarity. Choose $\epsilon$ so the nonreal case is confined to this neighborhood. Every transition probability deviation then has a strictly leading real exponential with nonzero coefficient whenever a nonreal pair occurs. With all eigenvalues real, each deviation is a real exponential polynomial nonzero at time zero, so again has an eventual strict sign. This proves the theorem.
