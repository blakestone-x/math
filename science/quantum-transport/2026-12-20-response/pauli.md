# Pauli positivity can reduce the test to one resonance

In [the bounded-order sign theorem](two-poles.md), finite absolute moments of every order reduce the required number of resonances from two to one. Here that spectral condition follows from regularity of a physical covariance in the **drive amplitude**. This allows a nonzero phase lag a priori.

**Proposed theorem.** Fix the ordinary drive frequency $q>0$. Assume chemical phase covariance, linear harmonic response, instantaneous local flux differentiation and period-averaged energy conservation as in [the source test](source_obstruction.md). For the temperature drive alone with unit real amplitude coefficient let $C(s)$ be the incident covariance at scale $s$, for both signs near zero. In energy coordinates assume
$$
     0\le C(s)\le I,\quad C(0)=F,\qquad
     \|C(s)-F-sD\|\le |s|\rho(|s|),                               \tag{1}
$$
where $F$ multiplies by the equilibrium Fermi occupation, $\|\cdot\|$ is the operator norm on $L^2(\mathbb R)$ and $D$ is the harmonic derivative. If
$$
          \rho(t)=O((\log(1/t))^{-n})\qquad
                       \text{for every integer } n>0,
$$
then the one-resonance tests alone force the full thermal response $r(y)=y w_q(y)$ almost everywhere. In particular any positive Hölder exponent in the first derivative suffices. The conclusion requires no spectral moment hypothesis beyond the stated flux assumptions.

No single finite $n$ in that logarithmic remainder condition suffices in general. The examples below can have a continuous first derivative, even with integrable modulus at zero in the sense $\int_0^\epsilon \|C'(s)-C'(0)\|\,ds/s<\infty$. They concern sources specified for harmonic experiments at this one frequency.

## 1. An energy tail from the amplitude remainder

For a unit vector supported on $E\ge R>0$, the equilibrium expectation is at most $e^{-R}$. Evaluate (1) at $s=\pm t$. Positivity gives
$$
        |\langle f,Df\rangle|\le e^{-R}/t+\rho(t).
$$
For support on $E\le-R$ the same bound follows from positivity of $I-C(s)$, using $1-F(-R)=F(R)$. As $D$ is self-adjoint, the two compressions of $D$ to these half-lines have norm bounded by the same expression.

Write $a=q/2$. The derivative is the sum of the shift $(Bf)(E)=r(E-a)f(E-q)$ and its adjoint. The norm estimate on either half-line applies to each off-diagonal block between an input interval of length less than $q$ and its translate by $q$, both in that half-line. Only $B$ contributes to this block. Its norm is the essential supremum of $|r|$ on the interval of midpoint energies. This also follows by testing with bounded functions on finite intervals if the shift kernel was given initially only weakly. Covering the two tails by countably many intervals gives
$$
       \operatorname*{ess\,sup}_{|y|>R+a}|r(y)|
                  \le e^{-R}/t+\rho(t).                            \tag{2}
$$
The global norm of $D$ gives boundedness on the remaining intervals.

Taking $t=e^{-R/2}$ proves every absolute moment finite. If $\rho(t)=O(t^\alpha)$ with $\alpha>0$, the choice $t=e^{-R/(1+\alpha)}$ even gives an exponential tail with rate $\alpha/(1+\alpha)$. Now apply the one-pole conclusion of [the bounded-order theorem](two-poles.md). It still suffices to test widths on a sequence tending to zero.

## 2. Sharpness for finite logarithmic exponents

Fix any finite $n>0$. Use the defect in [the one-pole example](one-pole-gap.md), with $d=\varphi^{(j)}$ for an odd integer $j\ge5$ with $j+1\ge n$. We give the changes required for the proof there. The transform of $k$ is $C^j$ at zero and its derivative of order $j+1$ is piecewise integrable. Hence $k(y)=O((1+|y|)^{-j-1})$. In the large-$M$ bounds, moving $j$ derivatives onto the kernels gives
$$
     |p_\gamma*d|\le C_j\gamma M^{-j-2},
           \qquad |t_\gamma*d|\le C_j M^{-j-1}.
$$
Indeed the former kernel is a constant times $\gamma$ divided by $(x-i\gamma)(x+i\gamma)$ and the latter is $\pi^{-1}\Re(x+i\gamma)^{-1}$. When $\gamma\le1$,
$$
   (t_\gamma*d)(R)=-\frac{j!}{\pi}
        \int\varphi(y)\Re(R-y+i\gamma)^{-j-1}dy\le0
$$
for $M\ge10(j+1)$, since $j+1$ is even and the angular error is below $\pi/[2(j+1)]$ on the support. Increase the compact range in the original proof to this threshold. The proof gives strict positivity for every one-resonance quadratic test on nonzero inputs, yet the profile differs from $yw_q$.

For covariance realization at complex temperature amplitude $z$, replace the sharp cutoff in that example by
$$
        \chi((E-a)/L),\qquad L=\tfrac12\log(1/|z|),
$$
with a fixed smooth real function $0\le\chi\le1$ equal to one on $[-1/2,1/2]$ and supported in $[-1,1]$. The same support and norm bounds give Pauli positivity, and dominated convergence of the weighted kernel integrals verifies the same flux assumptions. For the real derivative in the two components of $z$, the cutoff shift and adjoint have derivative error relative to their derivatives at zero bounded by
$$
   C(1+L^{-1})\operatorname*{ess\,sup}_{|y|\ge L/2}|r(y)|
      =O(L^{-j-1}).
$$
In fact differentiating $z\chi(y/L)$ gives the cutoff itself and another term of size $O(L^{-1})$ supported where $L/2\le|y|\le L$, using $|z|\|\nabla L\|=1/2$. The derivative is continuous in operator norm away from zero by smoothness on locally bounded supports, and at zero by this estimate. Chemical phase conjugation is smooth in the potential amplitudes since the oscillatory primitive is bounded. Thus even the indicated first derivative estimate at zero holds, implying (1) with the chosen finite exponent by integration.

This establishes a distinction between arbitrarily large finite logarithmic orders and the all-orders condition. No causal extension of the examples to arbitrary drive histories is assumed.
