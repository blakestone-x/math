# Explicit synthesis with optimal delay order

This product uses one variable rotation and two independently controlled symmetric blocks. It applies the geometry of the [17-resonance design](../2026-12-19-few-poles/paper.md) with an extra controlled gap in the central swap. The advantage is a prescription in terms of real polynomial roots and fixed mixers. Its upper pole count exceeds the [sharp leading count](cost.md) by a factor $9/7$.

## 1. Two kinds of gate

Let $0<\xi\ll1$ and $L=\log(1/\xi)$. For each interval below map its ends affinely to $-1,1$, calling the result $q$. Small movements of the ends are allowed. Put
$$
 j=1,\quad T=L \quad\text{for the full changes},\qquad
 j=2,\quad T=L/2 \quad\text{for the single changes}.
$$
Set $\delta=e^{-T}$. Adapt [the quantile construction](../2026-12-19-delay/joint.md) with density
$$
 \rho(v)=(j v+2\log(1+v))/\pi^2,\qquad v\ge0 .
$$
For every positive integer $k$ with $\int_0^{v_k}\rho=k$ and $v_k\le T$ include $\alpha=\delta e^{v_k}$. Add $\lceil\rho(T)+2\rceil$ copies of $\alpha=1$. Write
$$
 P=q^2\prod_\alpha ((1+\alpha)q^2-1+\alpha),\qquad
 Q=\prod_\alpha (1+\alpha-(1-\alpha)q^2).
$$
Use the rotation
$$
 R=\frac1{\Delta}
 \begin{pmatrix}P&Q\\-Q&P\end{pmatrix},
$$
where $\Delta$ is the lower spectral factor of $P^2+Q^2$ with positive leading coefficient. The determinant of $R$ has degree
$$
 n=2+2\#\{\alpha\}= jT^2/\pi^2+O(T\log T).
$$
The roots of $P^2+Q^2$ are simple on the unit circle in $q$, by the strictly increasing phase of $P/Q$ there. Exactly as in Section 4 of the quantile proof, there are $O(1+k)$ nodes with $\log(\alpha/\delta)\in[k,k+1)$ in each integer bin. Thus the sum of reciprocal pole heights is $O(1/\delta)$ and the peak delay is $O(1/\delta)$. All real affine rescalings used here have slopes in a compact subset of $(0,\infty)$.

Modulo phase, $R$ approximates identity outside its interval and a signed interchange inside. Write $e$ for its probability error, the squared modulus of a wrong entry. For distance $r$ to the nearer end in $q$,
$$
 e\le C\frac{(\delta/r)^j}{(1+\log(r/\delta))^2}\qquad(\delta\le r\le1).
$$
Indeed, $y=|q^2-1|/(q^2+1)$ is comparable to $r$ there. For $y\ge\delta$ apply inequality (1) of the quantile proof with $u=T+\log y$. Its argument uses only that $\rho(0)=0$, $\rho$ is increasing and 1-Lipschitz, and the stated endpoint padding. It bounds the smaller odds squared by $C e^{-ju}(1+u)^{-2}$, using inversion $q\mapsto1/q$ inside. When $y<\delta$ the constant absorbs bounded $r/\delta$. Away from both endpoints $e=O(\xi)$ uniformly, including the exterior tail. Consequently on a bounded interval the probability error integrates to $O(\delta)$ and the error weighted by $r^{j-1}$ integrates to $O(\delta^j)=O(\xi)$. The squared logarithmic denominator removes the borderline logarithm.

## 2. Routing

Use four gates:
$$
 R_0\text{ on }[z,t],\quad
 R_1\text{ on }[h_{HB},c_{HB}],\quad
 R_2\text{ on }[h_{AC},c_{AC}],\quad
 R_3\text{ on }[c_{BA},h_{BA}].
$$
Only $R_0$ uses $j=1$. Reuse all displaced endpoints in every occurrence. Let $X$ denote interchange. Form
$$
 V= (X R_0)_{BC}\oplus I_{\{H,A\}},\qquad
 J=(R_1 X)_{HC}\oplus(R_2 R_0 R_3 X)_{AB},
 \qquad S=V J V^{\mathsf T}.
$$
The subscript specifies the pair of ports on which a block acts. A product of rotations in this notation is a scalar times a real rotation on the line. Multiplication by $X$ makes it symmetric. Thus $S$ is symmetric, unitary on the line and rational inner by the factor construction. The rotations are diagonalized by the same fixed circular basis with two scalar all-pass responses $(P\pm iQ)/\Delta$.

With the ideal gates, $V$ interchanges $B,C$ outside the central interval. Inside it leaves them in place. The first block of $J$ swaps except in the first gap. The second swaps except when an odd number of gates $2,0,3$ are open. Thus after congruence the correct permutation is obtained, including the return at the far end.

Replacing one gate by its phased ideal changes the operator norm by at most $2\sqrt e$, by choosing the sign of its dominant entry. A telescoping sum bounds the squared amplitude error by a constant times the sum of all gate probability errors. At a single endpoint, the only gate that need not be near a phased permutation is the one that switches there. Keeping that gate actual and replacing all the others affects amplitudes by $O(\sqrt\xi)$. The resulting matrix acts as a phased permutation outside the switching block. By unitarity and symmetry the corresponding probability errors outside that block are $O(\xi)$. Within the block the total probability error relative to the ideal is $O(e+\xi)$ for the one gate there. At a full jump use the global sum bound. Exponential decay of the Fermi differences controls both tails.

By Section 1 the moment errors are $O(\sqrt\xi)$. The [five-coordinate correction](balance.md) gives exact feasibility at fixed state by moving the endpoints $O(\sqrt\xi)$. The same reward comparison as in [Section 4 of the projection proof](sharp-delay.md) gives $0\le P_0-P=O(\xi)$, including the shifts. The determinant degree and peak proper delay obey
$$
 \begin{aligned}
 d&=3 n_0+n_1+n_2+n_3=(9/(2\pi^2)+o(1))L^2,\\
 D&=O(1/\xi).
 \end{aligned}
$$
The first identity follows by multiplication of scalar inner determinants. The second follows by differentiating the product on the real axis, using unitarity and the gate bounds. Taking $\xi$ a sufficiently small constant times the desired loss proves the stated delay order.
