# The sharp order of an integer slowdown budget

Assume as in [the real-multiplier result](bounded.md) that the chain is irreducible and nonreversible with $n$ states and positive off-diagonal rates in $[1,R]$ after a common time normalization. Write $\chi>0$ for its [sector norm](sector.md), and let $m$ be the number of prescribed initial laws in the [simultaneous visibility theorem](../2026-12-20-three-clocks/clocks.md).

**Proposed theorem.** Three **integer** slowdowns suffice with
$$
                       1<H_i\le C(n,R,m)/\chi
$$
on the selected triple, all other multipliers one. The resulting leading simple nonstationary conjugate pair has coherence ratio at least $c(n,R)\chi$. The same simultaneous visibility and prescribed-state or prescribed-observable choices hold. For fixed $n,R,m$ the real decay rate can be taken comparable to $\chi$ in the indicated normalization. The order $1/\chi$ is necessary in general even for three states with $R=2$, even just to get a nonreal eigenvalue.

Thus when detailed balance is nearly satisfied, the bounded budget of the real-valued theorem may require accurate tuning. Here a slowdown means an integer multiple of the **mean** holding time, with the new holding time still exponential. No resolution or signal-to-noise guarantee is assumed.

## 1. The optimizing triple is normal in the stationary metric

Take the triple $I$ selected in §1 of the real-multiplier result, with trace $M$ and optimal coherence $q\ge c\chi$. Let $L$ be the diagonal chosen in §3 of the holding-time theorem so that $\operatorname{tr}(L^{-1} M)=1$ and $q$ is attained. The entries of $L$ and $L^{-1}$ are uniformly bounded for fixed $n,R$. To see this, fix a support and pass to a converging sequence of normalized rates. The trace support is constant on each fixed original support. At nonreversible limits of the trace all optimizing proportions remain strictly positive by the explicit formula. If the trace limit is reversible then its support is bidirectional and complete, since a bidirectional tree on three vertices would have been reversible all along. On complete support the strict inequalities in the optimizing formula still hold by the same argument. The compactness claim follows by finiteness of the supports.

Use the stationary metric with diagonal entries $\pi_i L_i$ on $I$. Both these weights and their inverses are uniformly bounded by the preceding observation and compactness of the original rates. Restrict $L^{-1}M$ to the orthogonal complement of constants in this metric and take a real orthonormal basis diagonalizing its symmetric part. In this basis it reads
$$
                  \begin{pmatrix}a&b\\-b&1-a\end{pmatrix},
                                    \qquad 0<a<1.
$$
Its sector norm equals $|b|/\sqrt{a(1-a)}$ and is the trace optimum $q$ by §1 of the sector comparison. But the actual eigenvalues give $q^2=4(a(1-a)+b^2)-1$ as well. Hence $4a(1-a)=1$. This proves normality and gives the uniform resolvent estimate for $T=L^{-1}M$
$$
   \|(T-zI_3)^{-1}\|\le
               C_0/\operatorname{dist}(z,\{0,(1+iq)/2,(1-iq)/2\}).
$$

## 2. Many nearby integer choices retain the complex mode

Fix a positive integer $D_0$ to be chosen below. Set $N=A/\chi$ with $A$ sufficiently large depending on $n,R,D_0$. For each $i\in I$ take any of the $D_0+1$ consecutive integers starting at $\lceil N L_i\rceil$, and take $H_i=1$ elsewhere. These choices are strict slowdowns on $I$ for large $A$ since $\chi\le2n$.

At an eigenvalue $z/N$ the reduced determinant is that of
$$
                L^{-1}M(z/N)-z L^{-1} H_I/N
                     =T-zI_3+E(z).
$$
Here $M(\cdot)$ is the analytic Schur matrix of §2 of the real-multiplier result. For $|z|\le2$ the norm of $E(z)$ is at most $C_1(1+D_0)/N$ by the uniform resolvent bound on $K_{JJ}$ near zero and the rounding estimate. The former bound follows by compactness with fixed support, then finiteness of supports.

Use circles of radius $q/8$ around $(1\pm i q)/2$, contained in $|z|\le2$ since $q\le1/\sqrt3$. On their boundaries
$$
            \|(T-zI_3)^{-1}E(z)\|\le\frac{8C_0 C_1(1+D_0)}{q N}<1
$$
by the choice of $A$ since $q\gtrsim\chi$. Thus adding any fraction of the error leaves each determinant nonzero on the boundaries. By the argument principle exactly one root remains inside each circle. These give a simple nonreal pair with real part comparable to $1/N$ in the slowed generator's decay rates and ratio at least an absolute positive multiple of $q$.

Together with zero these account for all the small eigenvalues, uniformly for large $A$. Indeed along any sequence $A\to\infty$ with fixed $D_0$, extract fixed support and retained triple and converging normalized rates. The limiting matrix has zero first three rows in the retained ordering. The remaining diagonal block $K_{JJ}$ has all eigenvalues with strictly positive real part, so the pair is strictly leading and does not meet any of the fixed zeros described in §4 of the real-multiplier result.

## 3. Hitting the visibility conditions on the integer grid

Use the nonzero resultants in §4 of that result. The number needed is bounded by
$$
                       r=4^n+(n+m)2^n+1
$$
for all ordered pairs of sets, specified starts including points against all sets, and one optional autocovariance. Each resultant has degree at most $4n$ in each of the three multipliers. Indeed the irreducible moving factor has degree at most one in each multiplier and at most $n$ in the spectral variable. The numerator has degree at most three in each multiplier, by adjugate multiaffinity and at most one extra diagonal factor on either side. Its degree in the spectral variable is at most $n-1$. Use the degree bound from the Sylvester determinant.

Take $D_0=4nr$. The product of the resultants cannot vanish identically on the grid just constructed, since it has degree at most $D_0$ in each variable and each coordinate takes $D_0+1$ distinct values. Apply ordinary polynomial interpolation successively in the three variables. At a nonzero grid point all required projections are nonzero, giving the simultaneous conclusions. The integer multipliers have the asserted size since $N=A/\chi$ and $\chi\le 2n$.

## 4. A necessary reciprocal budget already on three states

On a three-state ring use forward and backward rates $1+\epsilon,1-\epsilon$, multiplying both rates at state three by $1+6\epsilon$. Take $0<\epsilon\le1/20$. The ratio of positive rates is below two. All three forward jump probabilities equal $(1+\epsilon)/2$. Thus the sector norm equals the trace optimum $\chi=\epsilon/\sqrt3$, either by (2) of the holding-time theorem or by the uniform jump probabilities and the [affinity calculation](../2026-12-20-three-clocks/affinity.md).

For any slowdown, write $x_i$ for the new exit rates divided by their sum. The three weights $a_i$ of the holding-time calculation equal $(3+\epsilon^2)/4$. Its discriminant condition $4Q(x)>1$ for a nonreal mode gives
$$
       \sum_i(x_i-1/3)^2<\frac{2\epsilon^2}{3(3+\epsilon^2)}.
$$
In particular $x_3>0.3$ and $|x_1-x_3|<2\epsilon/3$. Therefore
$$
          1<\frac{H_3}{H_1}
                 =(1+6\epsilon)\frac{x_1}{x_3}<1+10\epsilon .
$$
If the multipliers are integers then $H_3-H_1\ge1$, forcing $H_1>1/(10\epsilon)$. This proves sharpness of the budget order.

This is an AI-assisted mathematical derivation for independent review.
