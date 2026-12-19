# Counting the probes that can touch a lead

The [sparse selector](selector.md) has two lead ports and one mode per probe. Let $k$ be the maximum internal probe degree and $K$ the number of probes in contact with at least one lead. The elementary radius-two packing estimate can be sharpened to
$$
 \boxed{K\le (k+1)^2+2.}                                      \tag{1}
$$
A refinement of the grid construction permits $K=2m^2$ at $k\le2m+20$ for arbitrarily large multiples $m$ of three. Thus the contact count divided by $k^2$ is at least $1/2$ asymptotically in these examples, including a cycle of internal operations. The upper bound on this ratio tends to 1. Its sharp constant remains open.

## 1. A phase cut on each internal row

Choose a common real energy with every structurally nonzero entry present. Rationality guarantees this, since the device is finite. More generally the argument needs only a common support pattern at the chosen energy and unitarity there. Reciprocity of probabilities suffices to read the graph from the columns.

Classify the $K$ contact columns by the complex line of their nonzero projection onto the two lead rows. Write $n_r$ for the size of class $r$, setting $n_{r^\perp}=0$ when its orthogonal class is absent. Normalize each column by a nonzero complex scalar so all lead projections in one class agree with one fixed unit vector. For each probe row $w$ let $m_{wr}$ count its nonzeros from contact class $r$, and put $m_w=\sum_r m_{wr}$. Loops may count once in $m_w$. Thus $m_w\le k+1$ and $\sum_w m_w\le K(k+1)$.

For distinct normalized columns $i,j$ in the same class the internal inner product is $-1$. In each common probe row measure the smaller angle in $[0,\pi]$ between the two complex entries. The sum of these angles is at least $\pi$. Otherwise the principal arguments of the nonzero terms in the inner product, together with zero, lie in a sector of width less than $\pi$ whose endpoints are strictly between $-\pi$ and $\pi$. The entire sum would lie in that sector and could not be negative real.

Conversely, within one row and class the sum of all unordered pair angles divided by $\pi$ is at most $m_{wr}^2/4$. Indeed split the complex plane by a uniformly rotated line through zero. The probability of separating any particular pair is its angle divided by $\pi$. Every split separates at most $m_{wr}^2/4$ pairs. Summing the two estimates gives
$$
 \sum_{w,r} m_{wr}^2 \ge 2\sum_r n_r(n_r-1).
$$
For distinct classes that are not orthogonal every pair requires at least one common probe row. Counting ordered pairs from different classes adds
$$
 \sum_w \left(m_w^2-\sum_r m_{wr}^2\right)
    \ge K^2-\sum_r n_r^2-\sum_r n_r n_{r^\perp}.
$$
The last sum is at most $\sum_r n_r^2$ by pairing orthogonal classes. Consequently
$$
 K(k+1)^2\ge\sum_w m_w^2\ge K^2-2K ,
$$
which proves (1). Only the signs and phases of structural nonzeros enter. No lower bound on their magnitudes is used.

For comparison, if no two contact projections are parallel, an improvement is possible. Form a graph on the $m_w$ columns of each probe row $w$, joining two columns if this is their only common probe row. Four pairwise joined columns would be orthogonal on the two lead rows and row $w$ together, an impossibility in three dimensions. By Turán's theorem the number of such unordered pairs over all rows is at most $\sum_w m_w^2/3$. At most $K/2$ unordered pairs of lead projections are orthogonal. Every remaining pair costs at least two row occurrences unless it is one of the single-row pairs. Therefore
$$
 K^2-2K \le \sum_w \binom{m_w}{2}+\tfrac13\sum_w m_w^2
 \le \tfrac56 K(k+1)^2 .
$$
The two parallel classes used by the selector are allowed in (1).

## 2. Preserving the grid sparsity up to an additive constant

Use the [selector](selector.md) notation $a,b,P,Q,u,A,D,U,S_0$. Retain the two grids, and let $m$ be a multiple of three with $m\ge 6$. The following replacement for the two layers in Section 3 of that paper permits any single edge of a specified cycle to be activated in isolation. Section 3 below explains why this suffices. These layers fix the coherent part of the grid block throughout the rational interpolation.

Split each grid coordinate into $m/3$ triples. In the tensor ordering by triple index and position within the triple set
$$
 a=a_0\otimes L_f e_1,\qquad b=b_0\otimes M_f e_1
$$
where $a_0,b_0$ are arbitrary real unit vectors in dimension $m/3$ and $L_f,M_f$ are real three-dimensional rotations. Coordinate choices of $a,b$ are still possible. In the cell $C$ consisting of triples $i,j$ in a specified grid the four vectors
$$
 \xi_{C,pq}=(e_i\otimes L_f e_p)\otimes(e_j\otimes M_f e_q),
 \qquad p,q\in\{2,3\}
$$
are supported in the nine physical positions of $C$. Extend by zero to the other grid. The whole family is orthonormal, lies in the kernels of $I_2\otimes P$, $I_2\otimes Q$, and consequently is orthogonal to both columns of $D$.

List the cells of both grids in a single cyclic order. Within each cell list the nine physical positions in lexicographic order, from $(1,1)$ to $(3,3)$. Use the resulting Hamiltonian cycle. Assign to each edge $e$ two fixed vectors from the displayed family, one for each endpoint in that endpoint's cell. Their indices stay fixed, while the vectors themselves depend on $L_f,M_f$.

* For an edge inside a cell assign labels from $\{2,3\}$ to the two endpoints' row indices, giving the same label exactly when those indices coincide. Do the same independently for their column indices. The two vectors so obtained are distinct.
* For an edge crossing between cells, use $\xi_{C,33}$ at the departing endpoint and $\xi_{C',22}$ at the arriving endpoint.

For any one edge there are signed permutation rotations $L_f,M_f$ making its two assigned vectors physical coordinate vectors up to sign. For example, map the assigned row labels to the requested row indices, completing the permutation arbitrarily, and choose signs for determinant one. The analogous column choice is independent. These choices only need to work one edge at a time.

With assigned vectors $\xi,\xi'$ put
$$
 d_e=(\xi-\xi')/\sqrt 2,\qquad
 V_e=I+(\omega_e-1)d_e d_e^\top,\qquad |\omega_e|=1.
$$
Let $V_{\rm in}$ be a fixed ordered product of all within-cell factors and $V_{\rm cross}$ the product of all crossing factors. Set $V=V_{\rm in}V_{\rm cross}$ and use the same congruence of $S_0$ as in the selector. At an isolated internal swap set $\zeta=1$, $U=I$, use the rotations just described, take $\omega_e=i$ and set all other phases to one. Then $VV^\top=I-2d_ed_e^\top$ exchanges exactly the requested endpoints up to phases. On external bands take all $\omega_e=1$.

For the degree estimate there is no restriction to isolated settings. Every factor fixes the ranges of both grid projections, as does its transpose. Hence $VD=D$ and
$$
 V(I_2\otimes A)V^\top=I_2\otimes A+VV^\top-I .
$$
The vectors $d_e$ of crossing edges are mutually orthogonal even when their edges meet the same cell, as the arriving and departing labels there are different. Thus
$$
 V_{\rm cross}V_{\rm cross}^\top
 =I+\sum_{e\ {\rm crossing}}(\omega_e^2-1)d_e d_e^\top.
$$
Both sides of this block are multiplied only by matrices preserving each cell when forming $VV^\top$. Its row support is contained in the given cell and the two adjacent cells, at most 27 positions. The grid row and column cover $2m-1$ positions including five in the given cell. Removing the diagonal leaves
$$
                      k\le (2m-1)+27-5-1=2m+20.             \tag{2}
$$
This bound is on the union of the supports over all settings.

The rotations and vectors above require only the selector's scalar controls. A quarter-turn in a coordinate plane realizes the corresponding transposition with signs. Finite products implement all required permutations up to sign. Choose fixed slots for the factors, with unused slots off on any given band. The transpose and orthogonality identities remain exact at intermediate control values, so Fejér interpolation followed by the scalar pole cancellation preserves (2). Each selected pair of external ports has a band of positive measure in the ideal schedule. Convergence in local $L^1$ leaves every such port active for sufficiently large order.

## 3. Separate thin bands without losing any moment controls

Use the [ring construction](../2026-12-19-ring/ring.md) in $x=E-v_m$, with the cyclic list just defined. As in Section 5 of the selector, use mesh parameter $L$ of order $m^2$ and duplicate the contact labels at the common cuts of the two leads. This gives $m^2$ paired contact intervals and $n=2m^2$ active probes. Keep the four grouped intercept shifts.

Recall that at slope scale $\theta$ edge $i$ must carry the scaled moments $(J_i(\theta),K_i(\theta))$. At zero scale these are $(J_i,\omega)$, with $J_i>0$, and the gap $g_i(s,0)$ is strictly positive near $s_i=\omega/J_i>0$. No separation among different $s_i$ is needed. For each edge choose two positive numbers
$$
 s_i^-<s_i<s_i^+
$$
in that neighborhood so all $4m^2$ numbers are pairwise distinct. Hold them fixed. Use full swaps of physical widths $w_i^-,w_i^+$ centered at $s_i^-/\theta,s_i^+/\theta$ respectively. The sum of the scaled contributions is
$$
 \sum_{\sigma\in\{-,+\}}\int_{-w_i^\sigma/2}^{w_i^\sigma/2}
 (1,s_i^\sigma+\theta t)\,g_i(s_i^\sigma+\theta t,\theta)\,dt.
$$
At zero scale the derivative columns in the widths are the independent vectors $(1,s_i^\sigma)g_i(s_i^\sigma,0)$. The target is a strictly positive combination of these columns, because its slope $s_i$ lies strictly between their slopes. The implicit function theorem continues the two positive finite widths with nonsingular derivative for all sufficiently small positive $\theta$. At that fixed mesh size, all centers escape the bounded contact bands and all pairwise separations in physical energy tend to infinity. Thus every internal swap can be isolated, including under sufficiently small subsequent width changes. The bands are thin relative to their separation.

The two width controls per edge give the same invertible two-moment block as the center and width controls in the single-band proof. In particular they may be retained on the edges of any spanning tree for the selector's exact restoration of the balances. The new endpoint count is still $O(m^2)$. The argument imposes no uniform lower bound on bandwidth and no uniform upper bound on the centers, temperatures or rational order.
