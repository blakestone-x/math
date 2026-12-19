# A directional improvement at one prescribed resonance

For the directional model in [the prescribed-location theorem](one.md) the sharp worst-case orders are **square roots** of those in the reciprocal model. Fix the states, modes, prescribed pole $\zeta=a-i\gamma$ and an attainable current vector $m$. For all sufficiently small $\epsilon>0$, one can realize **exactly** $(1-\epsilon)m$ with
$$
 d=O(\epsilon^{-1/2}),\qquad
 \sup_E\lambda_{\max}(-iS^\dagger S')=O(\epsilon^{-1/2}).
$$
Here $d$ counts determinant poles with multiplicity, all at $\zeta$. Both orders are necessary in the worst case. The input may be doubly stochastic at mode level. No change of any thermodynamic state or addition of any modes is required.

The argument uses sorting in two independent bases. One network sorts incoming occupations and the other sorts output prices. An inaccurate comparator is charged only in proportion to the difference of its two keys. This gives quadratic accuracy in integrated reward even when multiple ties occur at nearby energies. A continuous choice in the prices gives exact currents by a topological argument.

## 1. Outward support is enough

Use the product body $K'$ obtained by the splitting of Section 2 of [the prescribed-location proof](one.md). Its factors now use all permutations of their own modes. The vector $m/2$ has a closed ball of radius $\rho>0$ in $K'$ relative to $X=\operatorname{span} K'$. If $X=\{0\}$ simply reflect. For $0<\epsilon\le1/2$, the vector $m_\epsilon=(1-\epsilon)m$ has a relative ball of radius $2\rho\epsilon$ there by taking the convex combination with weights $1-2\epsilon,2\epsilon$ of $m$ and the first ball.

Let $h(\lambda)=\max_{y\in K'}\lambda\cdot y$. We construct a continuous map on the closed unit ball of $X$ into currents $m_N(\lambda)\in K'$ of rational networks, with all determinant poles at $\zeta$, degree $O(N)$ and
$$
 0\le h(\lambda)-\lambda\cdot m_N(\lambda)\le C/N^2 .            \tag{1}
$$
Choose $N$ of order $\epsilon^{-1/2}$ so the right side is strictly below $2\rho\epsilon$. For $\|\lambda\|=1$ we obtain $\lambda\cdot(m_N(\lambda)-m_\epsilon)>0$. Therefore $m_N$ hits $m_\epsilon$. Otherwise the continuous map
$$
 \lambda\longmapsto\frac{m_\epsilon-m_N(\lambda)}
                           {\|m_\epsilon-m_N(\lambda)\|}
$$
of the ball into itself would have a fixed point by Brouwer's theorem, contradicting the strict inequality at that unit vector. The prescribed-pole trace formula of the companion paper gives the claimed delay bound. The argument applies also to any target having a relative ball of radius $r$ inside the product body, at cost $O(1+r^{-1/2})$ for these fixed states, modes and location.

## 2. Two lists of keys on the circle

Work within each group on the circle $z=(E-\bar\zeta)/(E-\zeta)=e^{i\theta}$, with $J=dE/d\theta=((E-a)^2+\gamma^2)/(2\gamma)$. Repeat occupations and prices for every mode at the same terminal. For price coefficients $\lambda$ and their affine functions $p_i(E)$ define the real keys
$$
 A_i=\frac{p_i(E)}{1+E^2},\qquad
 B_i=(1+E^2)J(f_i(E)-f_{\rm ref}(E)),
$$
where $f_{\rm ref}$ is any one occupation in the group. Assign zero to both lists at infinity. They are bounded and Lipschitz on the circle with constants independent of $\lambda$ in the unit ball. The second assertion follows from exponential tails of the Fermi differences and their derivatives. The first list consists of rational functions of $E$ with a removable value at infinity.

Using the same letters for diagonal matrices, the integrated price reward in that group is
$$
 \int\big(\operatorname{tr}(AB)-
          \operatorname{tr}(A S B S^\dagger)\big)\,d\theta .
$$
The common reference term cancels by row normalization. By the rearrangement inequality, or by interchanging inverted pairs, the pointwise minimum of the second trace over doubly stochastic routing is $\operatorname{tr}(A^\downarrow B^\uparrow)$, the decreasing prices paired with increasing occupations. Sorting with a finite tie rule is measurable. Integrating and summing the groups gives $h(\lambda)$.

Choose fixed finite comparator networks sorting the two lists into those orders, for instance by adjacent comparisons in bubble sort. For each comparator fix its two input keys $u,v$ **from the exact sorting algorithm** at that stage. Orient their difference $g$ so that $g>0$ calls for a swap. Each exact intermediate key is obtained from the original keys by finitely many minima and maxima. It is Lipschitz in angle with a uniform constant and continuous in $\lambda$, even when a tie switches the label. The networks act on the two diagonals separately. We will approximate their actions on these matrices without requiring a continuous choice of the sorting permutations.

## 3. One comparator costs order $N^{-2}$

An ideal comparator interchanges its two diagonal entries for $g>0$. We replace it by a rational two-mode gate, embedded on all modes of the group. For the fixed occupation list use the indicator $I=\mathbf1_{\{g>0\}}$. For the price list start instead with the continuous ramp
$$
 I=\operatorname{clip}_{[0,1]}\left(\frac12+\frac{g}{2\delta_N}\right),
                  \qquad \delta_N=N^{-2}.
$$
Take $\delta_N=0$ for the occupation list in the estimates below. For both lists replace $I$ by $I'=\nu+(1-2\nu)I$, $\nu=N^{-4}$, $N\ge2$. Convolve $I'$ with the normalized positive kernel from Section 4 of [the prescribed-location proof](one.md) to obtain a trigonometric polynomial $F$ of degree at most $6(N-1)$ in $[\nu,1-\nu]$. The price polynomials have coefficients continuous in $\lambda$. The fixed occupation polynomials require no continuity in a parameter.

There is a uniform finite bound on the number of components of $\{|g|>\delta_N\}$ for every comparator. For the occupation list the comparisons depend only on the signs of the pairwise occupation differences. Each pair has at most one finite zero unless identical. For the price list split at the finitely many crossings of the original affine prices, ignoring identical pairs. On each resulting interval each intermediate key is a fixed original key, and $g=\pm\delta_N$ has at most two roots for either sign after clearing $1+E^2$. These bounds do not depend on the sizes of price gaps, slopes or distances between crossings.

Use the spectral completion with $\phi=\pi/2$ of the prescribed-location proof. Up to a common scalar phase the two-mode block is
$$
 R=(1-F)I_2+i(F X+cY+dZ),\qquad c^2+d^2=2F(1-F),
$$
with the three Pauli matrices. The realization is rational inner after multiplying the whole group by the prescribed scalar power. Since $F$ stays strictly interior even at infinity, the spectral factors are continuous on the whole price ball, including at constant polynomials. The determinant degree is $O(N)$ with no other pole.

Let $D$ be the incoming exact diagonal list and $D'$ the ideal diagonal after this comparator. In operator norm the error under conjugation is bounded by
$$
 \|R D R^\dagger-D'\|\le C |g|\sqrt{|F-\mathbf1_{\{g>0\}}|}.  \tag{2}
$$
Indeed on the affected pair subtract its scalar mean, leaving norm $|g|/2$. The block is within a constant times the square root in (2) of the desired identity or $iX$. The scalar phase and the other coordinates do not affect this estimate.

Where $|g|\le\delta_N$ the integrated cost is $O(\delta_N)$. On the remaining intervals let $r$ denote distance to the nearer endpoint. The indicator agrees with the ramp on the whole interval and is constant there. By the kernel tail estimate,
$$
 |F-\mathbf1_{\{g>0\}}|\le\nu+C(1+Nr)^{-11}.
$$
Moreover $|g|\le\delta_N+C r$ by the Lipschitz bound and continuity at the endpoints. All keys vanish at infinity, so this also applies to intervals ending there. The integral of (2) on any interval is at most a constant times
$$
 \sqrt\nu+\int_0^\pi(\delta_N+r)(1+Nr)^{-11/2}\,dr
       =O(N^{-2}).
$$
Summing the bounded number of intervals gives the claimed cost. Treating the conjugated diagonal as the quantity to approximate is important. Approximation of the permutation entries alone would ordinarily yield only order $1/N$ after integration.

## 4. Composition and exact synthesis

Write $U_A,U_B$ for the two ordered products of the rational comparator gates. At every step unitary conjugation preserves the norm of the discrepancy at input. Add the error on the exact input diagonal from (2), then sum over the fixed list. Thus
$$
 \int\|U_A A U_A^\dagger-A^\downarrow\|\,d\theta
  +\int\|U_B B U_B^\dagger-B^\uparrow\|\,d\theta
   \le C/N^2 .
$$
Take
$$
 S=U_A^{\mathsf T} U_B .
$$
The transpose preserves analyticity and contractivity. Its use here gives
$$
 \operatorname{tr}(A S B S^\dagger)
   =\operatorname{tr}\left(
       \overline{U_A A U_A^\dagger}\,U_B B U_B^\dagger\right)
$$
on the real axis. The target price diagonal is real, and both keys have uniformly bounded norms. Hence the trace differs from the sorted minimum by $O(N^{-2})$ in integrated absolute value. Combining the groups proves (1). Continuity of the price-dependent gates and dominated convergence give the continuous moment map needed in Section 1.

The construction uses separate unitaries on the two sides. It need not have reciprocal probabilities. This freedom permits the improved worst-case order.

## 5. Sharpness

Take just two one-mode terminals with distinct temperatures and equal chemical potentials zero. Give the hotter terminal particle price one, the other zero, and both energy prices zero. Maximization uses transmission $W=\mathbf1_{\{E>0\}}$, since $f_H-f_C$ has the sign of $E$. Take this design's vector $m$. A realization of $(1-\epsilon)m$ loses exactly $\epsilon\int_0^\infty(f_H-f_C)\,dE$ in that objective. Every two-mode unitary, even directional, has equal transmission probabilities in the two directions. The occupation gap has a simple zero, so on either side of zero between distances $B\sqrt\epsilon$ and $2B\sqrt\epsilon$ the mean probability error is $O(B^{-2})$. With $B$ sufficiently large a continuous transition of fixed magnitude must occur on length $O(\sqrt\epsilon)$. Thus $\sup |W'|\gtrsim\epsilon^{-1/2}$ and $\sup\|S'\|\gtrsim\epsilon^{-1/2}$. This is the peak proper delay, and at the prescribed pole the trace bound forces the same order of determinant degree.
