# Independent review of the cyclic Hessian construction

28 December 2026. I verified the corrected nine-dimensional core and two-dimensional blocks in the current cyclic_check.py. The exact real and imaginary indices are $(3,4)$ for the core and $(1,0)$ for one two-dimensional block, with no nullity. My separate script va-cyclic-check.py verifies them using directional polarization followed by exact leading minors.

I initially parametrized the two-dimensional linearization kernel incorrectly in va-cyclic-barrier.tex. Its last vector must be $(-\overline w,v)^\top$. The old two-dimensional matrices gave indices $(1,1)$ and should be discarded. I corrected that scratch proof with an alternative set of matrices. The results below concern the stronger construction in cyclic_check.py using
$$
 H_0=\begin{pmatrix}-2&-3\\-3&-6\end{pmatrix},\qquad
 H_1=\begin{pmatrix}-1&2\\2&2\end{pmatrix},\qquad
 H_2=\begin{pmatrix}1&2\\2&5\end{pmatrix},
 \qquad t=256,\quad M=T=64 .
$$

## Signs and stationarity

At the three lines $e_a$, the mixed entry $c_{ab}=e_a^* A e_b$ is real and only $A=G_a$ for $b=a+1$ contributes, with value one. The diagonal coordinates of the horizontal variations vanish. At each vertex $a$, the gradient in the first three coordinates is radial. In the next six coordinates, $B_a e_{a+1}=e_a$ cancels $B_{a-1} e_{a-1}=-e_a$. Thus the first variation vanishes by summation. Individual mixed entries can have nonzero first derivative.

For horizontal $y_a$, the normalized quadratic coefficient of one squared modulus is
$$
 |y_a^* A e_b+e_a^* A y_b|^2
 +2 c_{ab}\Re(y_a^* A y_b)
 -c_{ab}^2(\|y_a\|^2+\|y_b\|^2).
$$
Writing $y_a=u_a+i v_a$, the squared first derivative has a plus sign on both real summands and a minus sign on the first imaginary summand. The mixed quadratic term has a plus sign for both $u_a^\top A u_b$ and $v_a^\top A v_b$. This agrees with both branches of core and extra. All real/imaginary cross terms vanish by reality. An identity test of weight $T^2$ is allowed by scaling all tests by $T^{-2}$ at the end, which preserves the index and the critical set. The unscaled critical value is $3$, and the rescaled one is $3/T^4$.

The new label adjoining each two-space contributes only first-derivative squares, confined to that block, because its upper-left block is zero. Every $G_a$ has no mixed blocks between the core and the two-spaces, hence its linearization lies in the core. The second derivative from $G_a$ splits with the displayed matrix blocks. The identity contributes no linearization outside the core. Thus the decomposition of the Hessian is genuine, including for several copies of the two-space.

## Independent exact calculation

My script reconstructs the core by simultaneous cyclic conjugation on three coordinate triples, then appends a two-space and a scalar coordinate with $G_a=-64$ on that coordinate. It uses all unordered pairs in increasing order, independent of the cyclic orientation in the source. For each elementary tangent and every sum of two elementary tangents, it forms the degree-two expansion of the normalized numerator and denominator using integer arithmetic, verifying the constant and linear coefficients. Polarization recovers the real Hessian, including all cross blocks. The cross blocks vanish. The leading principal minors in each block are nonzero. Their signs starting with the empty minor are

- core real, ++++++---++++++++--------
- core imaginary, ++++++---++++++---+++++++
- added real, ++++---
- added imaginary, +++++++
- scalar real and imaginary, +--- each.

By symmetric elimination the number of sign changes equals the negative index, giving $3,4,1,0,1,1$. The separate source computation by characteristic-polynomial signs also works. Descartes' rule is exact for a real-rooted polynomial without zero roots, as is seen by adding the bounds for positive and negative roots and using the degree.

For $D\ge4$ and $n\ge2D+1$, use $D-4$ two-spaces and $n-2D-1$ scalar coordinates. Taking $G_a=-M I$ on the last block gives the form $(M-2)\sum\|y_a\|^2-M\|\sum y_a\|^2$, of index two per complex coordinate for $M>2$. The total index is
$$
 7+(D-4)+2(n-2D-1)=2n-3D+1 .
$$
The tests are independent together with the identity by the three distinct nonzero upper mixed entries and the independent added-label blocks. At $n=2D+1$ the index is $D+3$, at most $2D-2$ for $D\ge5$. Hence the uniform Hessian-index argument does not reach that dimension for any $D\ge5$. This example says nothing by itself about the actual cohomology restriction or the existence of three-codes.
