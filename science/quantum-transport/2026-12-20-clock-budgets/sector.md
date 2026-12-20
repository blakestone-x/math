# A quantitative three-state witness

In the [holding-time setup](../2026-12-20-three-clocks/clocks.md), let $\mathcal T$ be the maximum of (2) there over all nonreversible three-state traces. Set it to zero for a reversible chain. For $n\ge3$ let $m=n(n-1)/2$ and $C_n=(1+4n^2)m(1+2n)$. We prove
$$
          \boxed{\qquad (\chi/C_n)^{3/2}\le\mathcal T\le\chi .\qquad} \tag{1}
$$
Here $\chi$ is the norm of the skew part of the stationary generator in its symmetric energy metric, defined below. It bounds the ratio $|\Im z|/\Re z$ for **every** nonzero eigenvalue $z$ of $H^{-1}K$ at **any** positive diagonal choice of holding times, even if every state is changed.

Consequently if any such mode has ratio $r>0$, the three slowdowns in the holding-time theorem can achieve a strictly leading visible conjugate pair with ratio arbitrarily close to a value at least $(r/C_n)^{3/2}$. This uses the freely chosen triple, with the simultaneous set and finite starting-law conclusions there. The dimension constant is coarse. The exponent $3/2$ cannot be decreased, already at four states, for this comparison of trace optima to full spectral ratios. In fact the exponent is sharp even when seeking the best leading nonstationary mode by **arbitrary finite changes to all holding times**, as shown in §5.

## 1. Sector norms and traces

Write $\Pi=\operatorname{diag}(\pi)$ for the original stationary weights and
$$
          L=\Pi K,\qquad S=(L+L^T)/2,\qquad A=(L-L^T)/2 .
$$
Work on $\mathbf1^\perp$, extending inverses by zero on constants. Equivalently all potentials are defined modulo a constant. Both row and column sums of $L$ vanish. Write $a_{ij}=-L_{ij}\ge0$ for $i\ne j$, $w_{ij}=(a_{ij}+a_{ji})/2$ and $b_{ij}=e_i-e_j$. Then
$$
 S=\sum_{i<j} w_{ij}b_{ij}b_{ij}^T
$$
is positive definite on the stated subspace by connectedness. Put $T=S^{-1/2} A S^{-1/2}$ and $\chi=\|T\|_2$ in operator norm. Equivalently $\chi$ is the smallest constant such that
$$
         |x^TAy|\le\chi\sqrt{(x^TSx)(y^TSy)}
$$
for all real potentials. For a nonzero eigenvalue of $H^{-1}K$ with complex eigenvector $x$, take the product against $x^*\Pi H$ on the left. The real and imaginary parts of $x^*Lx$ give $|\Im z|/\Re z\le\chi$ by the same operator norm. Common normalization of the stationary weights does not affect $\chi$.

For a rough bound $\chi\le 2n$, decompose the balanced nonnegative directed fluxes $a_{ij}$ into weighted directed simple cycles. Repeatedly subtract the minimum edge weight along a positive directed cycle, which exists whenever nonzero flow remains by balance. On a cycle of length $k$, the unit contribution to $x^T L y$ equals
$$
                 \sum_i(x_i-x_{i_0})(y_i-y_{i+1}),
$$
where $i_0$ is any vertex on the cycle and indices run in cycle order. Each first difference is bounded by $\sqrt{k}$ times the Euclidean norm of the edge increments of $x$ on that cycle. Thus the display is bounded in modulus by $k$ times the product of the two edge-increment norms. Each squared norm is twice the cycle energy. Sum with weights by Cauchy–Schwarz, and antisymmetrize.

Write the inverse Green matrix as
$$
       R=L^{-1}=C+B,\qquad C=C^T,\quad B=-B^T .
$$
One has $C=R^T S R>0$, $B=-R^T A R$ on the quotient, so the sector norm of the inverse is the same. Also $C\le S^{-1}$, since the symmetric part of $(I+T)^{-1}$ is $(I-T^2)^{-1}\le I$.

For a triple $I$ the Schur complement of $L$ is exactly $\Pi_I M$ for $M$ in §2 of the holding-time proof. Its inverse form on centered currents is the restriction of $R$ to those supported on $I$. Indeed solving $Lx=b$ for one such current eliminates the other coordinates with zero right side, and any centered current on $I$ ignores the arbitrary constant. Thus the norm of $B$ relative to $C$ on these two-dimensional current spaces equals the sector norm of the corresponding trace, in particular no larger than $\chi$.

The trace norm is precisely the coherence optimum there. In its notation the stationary weights $\pi_i d_i$ for the jump matrix are proportional to $a_i=1-p_{jk}p_{kj}$ by the diagonal cofactors of $I_3-p$. Normalize them to equal $a_i$ in this paragraph. The trace's symmetric form in potential coordinates with the third vertex fixed at zero has diagonal $a_1,a_2$ and off-diagonal $-(a_1+a_2-a_3)/2$ by the zero row sums. Its determinant is $D/4$. Its skew form has off-diagonal magnitude $|a_1 p_{12}-a_2 p_{21}|/2=|F-G_-|/2$ by expansion. In two dimensions the sector norm is the latter magnitude divided by the square root of the symmetric determinant, by the transformation law for a skew form. This is (2) there, also giving zero in the reversible case. Here $D>0$ follows directly from positivity of the grounded symmetric form.

In particular, whenever two edges $e,f$ share a vertex,
$$
           |b_e^T B b_f|\le
              \mathcal T\sqrt{(b_e^TC b_e)(b_f^TC b_f)} .         \tag{2}
$$
Edges here may be any pairs irrespective of transition rates. For any pair we have $b_{ij}^TC b_{ij}\le R_{ij}^{\rm eff}=b_{ij}^T S^{-1} b_{ij}$, the symmetric effective resistance. It is at most $1/w_{ij}$ for a positive edge. More generally it is bounded by the sum of inverse weights on any joining path, by telescoping and Cauchy–Schwarz.

## 2. Two edges separated by a small cut

Fix positively weighted edges $e=(i,j),f=(k,l)$ on opposite sides of a vertex cut $E,E^c$, both endpoints of $e$ in $E$ and both endpoints of $f$ outside. Let
$W=\sum_{p\in E,q\notin E}w_{pq}$.
We claim
$$
              |b_e^T R b_f|\le W/(w_e w_f).                       \tag{3}
$$
Indeed put $u=R b_f$. Its oscillation $\max u-\min u$ is
$b_f^TC b_f\le 1/w_f$ since its maximum and minimum occur at the source and sink. This last fact follows from averaging at all other vertices and irreducibility. Reorder $i,j$ to have $u_i>u_j$ (equality is trivial). Take $D'=\{p\in E:u_p\ge u_i\}$. By row and column balance,
$$
   0=\sum_{p\in D'}(Lu)_p
     =\sum_{p\in D',q\notin D'}
       [a_{qp}(u_p-u_i)+a_{pq}(u_i-u_q)] .
$$
Terms with $q\in E$ are nonnegative and include $a_{ij}(u_i-u_j)$. Negative terms with $q\notin E$ cost at most $W$ times the oscillation since the oriented total leaving $E$ is $W$. Reverse the potentials and exchange $i,j$ to get the same bound for $a_{ji}(u_i-u_j)$. Averaging proves (3). By exchanging sides this holds also with $R^T$ and hence $B$ in place of $R$.

## 3. Comparison on arbitrary edges

Put $\tau=\mathcal T$. We may assume $0<\tau\le1$, by the nonreversible triple theorem and the bound $Q(x)\le\sum_{i<j}x_i x_j\le1/3$ there. For positively weighted edges $e=(i,j)$ and $f=(k,l)$ write
$$
         r=R_{ik}^{\rm eff},\qquad w=w_e\le w_f
$$
after interchanging edges if necessary. Expand $b_e=b_{ik}+b_{kj}$ against $b_f$. Both terms have a shared endpoint. By (2), the triangle inequality in the $C$ norm, and the resistance bounds,
$$
           \sqrt{w_e w_f}\,|b_e^T B b_f|
                       \le \tau(1+2\sqrt{w r}).
$$
When $wr\le n^2\tau^{-2/3}$ this is at most $(1+2n)\tau^{2/3}$.

Otherwise consider the graph with only weights strictly above $(n-1)/r$. Vertices $i,k$ cannot be joined there, since a simple path would give resistance strictly less than $r$. Both $e,f$ are retained. Thus the component of $i$ gives a cut as in (3) with $W\le m(n-1)/r$. Now
$$
        \sqrt{w_e w_f}\,|b_e^T B b_f|
              \le m(n-1)/(wr) \le n \tau^{2/3}.
$$

Let $D_1$ have rows $\sqrt{w_e}b_e^T$ for the positive undirected edges. Then $D_1^T D_1=S$, so $D_1 S^{-1/2}$ is an isometry on centered vectors. Consequently
$$
      m(1+2n)\tau^{2/3}\ \ge\ \|D_1 B D_1^T\|_2
            =\|S^{1/2}B S^{1/2}\|_2
            =\|T(I-T^2)^{-1}\|_2
            \ge \frac{\chi}{1+\chi^2}.
$$
Use the entry bounds, the skew part of $(I+T)^{-1}$, and a maximal singular mode of the real skew matrix $T$. Combining with $\chi\le2n$ proves (1).

## 4. Sharpness of the exponent

Take four states split into two pairs. The internal jump rates are one in both directions. In the two-dimensional coordinates within each pair put $u=v=(1,-1)^T/\sqrt2$. Use cross rates
$$
       \epsilon(1+u_i v_j),\qquad
       \epsilon(1-u_i v_j)
$$
in the two orientations from the first to the second group and back. The chain has equal stationary weights, normalized here to one, and all rates are positive. Embed $u,v$ on the disjoint pairs. In orthonormal centered coordinates
$$
       s=(1,1,-1,-1)^T/2,\quad u,\quad v,
$$
the matrix $L$ acts by $4\epsilon$ on the first and by the block
$$
             \begin{pmatrix}d&-\epsilon\\\epsilon&d\end{pmatrix},
                   \qquad d=2+2\epsilon,
$$
on the other two. Thus $\chi=\epsilon/d$ is already achieved by a mode of the original chain.

On the current space of any three vertices, take contrasts within the complete pair and across the two groups at a common endpoint. Up to signs these vectors have coordinates $\sqrt2\,u$ and $s+(u-v)/\sqrt2$, allowing exchange of the two groups. In the inverse form $C$ the diagonal is $(1/(4\epsilon),a,a)$ with $a=d/(d^2+\epsilon^2)$. The absolute skew pairing of the contrasts is $\epsilon/(d^2+\epsilon^2)$ and the symmetric Gram determinant is $a/(2\epsilon)+a^2$. Therefore
$$
       \mathcal T=\frac{\epsilon/(d^2+\epsilon^2)}
                         {\sqrt{a/(2\epsilon)+a^2}}
                    \asymp \epsilon^{3/2}
                    \qquad(\epsilon\downarrow0).
$$
This proves the claimed optimal exponent.


## 5. The same sharp exponent even when all clocks can be changed

In the example of §4 allow **arbitrary positive diagonal** holding multipliers $H$ on all four states. Let $z$ be any nonstationary eigenvalue of $H^{-1}L$ of smallest real part $r>0$ among those modes. We claim
$$
                           |\Im z|/r=O(\epsilon^{3/2})              \tag{4}
$$
uniformly in $H$. Thus the loss in exponent applies to the optimal leading-mode problem itself. By the trace construction, order $\epsilon^{3/2}$ is attainable with at most three slowdowns, including the visibility requirements.

Let $m_1,m_2$ be the group sums of the diagonal entries of $H$, relabeling so $m_1\ge m_2$. Use
$$
       L_H=H^{-1/2} L H^{-1/2},\qquad S_H=H^{-1/2} S H^{-1/2}
$$
on the orthogonal complement of $H^{1/2}\mathbf1$. That subspace reduces both matrices, and the sector bound there is still at most $\chi$ by substitution of potentials. The smallest eigenvalue $\sigma>0$ of the restricted $S_H$ satisfies
$$
              \sigma\le 4\epsilon(1/m_1+1/m_2)\le8\epsilon/m_2
$$
by testing on $H^{1/2}$ times a groupwise constant potential of $H$-weighted sum zero. Moreover
$$
        \frac{3}{r}\ \ge\ \operatorname{tr}(L_H^{-1})
            \ \ge\ \frac{\operatorname{tr}(S_H^{-1})}{1+\chi^2}
            \ \ge\ \frac1{(1+\chi^2)\sigma}.
$$
The first inequality sums real parts of the three reciprocal eigenvalues with multiplicity. The second follows as in §1 since the symmetric part of the inverse in energy coordinates is $(I-T_H^2)^{-1}\ge I/(1+\chi^2)$ for the corresponding skew matrix $T_H$. In particular $|z|m_2\lesssim\epsilon$, using $|z|\le r\sqrt{1+\chi^2}$.

For a corresponding complex eigenvector $x$ in the original coordinates set
$$
         Lx=zHx,\qquad E=x^*Sx
                 =4\epsilon|s^Tx|^2+d(|u^Tx|^2+|v^Tx|^2).
$$
Here $v$ belongs to the smaller-mass group and the sign of the skew block may have changed. Since $\mathbf1^T Hx=0$, every coordinate of $x$ is bounded in modulus by the diameter of its four entries, hence by $C\sqrt{E/\epsilon}$ using the displayed energy. Projecting onto $v$ gives
$$
        d|v^Tx|\le\epsilon |u^Tx|+|z|m_2\max_i|x_i|
                              \lesssim\sqrt{\epsilon E}.
$$
This extra square-root factor now yields
$$
         \frac{|\Im z|}{r}
             =\frac{|x^* A x|}{E}
             \le\frac{2\epsilon |u^Tx|\,|v^Tx|}{E}
             \lesssim\epsilon^{3/2},
$$
as claimed. The estimate permits a tie for smallest real part and puts no restriction on the relative changes of the holding times.

This is an AI-assisted mathematical derivation for independent review.
