# Higher switch orders by alternating weighted amplitudes

The same rational certificate as for orders two through eight verifies all twelve orders from nine through twenty. Run `python3 -B high_check.py` beside the original `certify.py` and `system_eq.py` with assertions enabled. The check uses only the Python standard library. The data are [boxes9-20.json](boxes9-20.json) and the enclosure endpoints are in [high_check.txt](high_check.txt). In particular
$$
 0.99999882336224104398<R_{20}<0.99999882336224104399.
$$
Thus forty determinant poles suffice for a loss below 1.5 parts per million in the limiting switch coefficient. The certified order nineteen is below that threshold. This comparison uses the ideal **switch** coefficient $2K_*$.

## Numerical continuation

At each order the optimal polynomial pair has an alternating amplitude of equal absolute height on its two regions. This gives a way to initialize the algebraic solver using the preceding order of the same parity.

Write $u=x^2/(1+x^2)$ for $x\ge0$. Store the transformed positive roots $p_i$ of $P$, $q_j$ of $Q$, and the two variables $\log Q(0)$ and $\log\tau$, where $\tau$ is the alternating height. The roots of $P$ lie in $0<u<1/2$ and those of $Q$ in $1/2<u<1$. With $l=n\bmod 2$ we have
$$
 Y=P/Q=\frac{u^{l/2}}{(1-u)^{1+l/2}Q(0)}
 \prod_i\frac{u-p_i}{1-p_i}
 \prod_j\frac{q_j}{q_j-u}.
$$
The signed amplitude is $(2u-1)Y/((1-u)(1+Y^2))$. The breakpoints between successive extrema are the transformed roots and $1/2$. When $n$ is even include $0,1$ as extrema. For odd $n$ both are zeros. On each remaining interval locate an extremum by solving for the zero of the logarithmic derivative. Set the logarithmic heights equal to $\log\tau$. In the Jacobian of these equations the motion of an interior extremum contributes zero, since the derivative vanishes there.

The scripts start from the order-seven and order-eight root brackets and approximate the next order by inserting a root on each side of $1/2$. A damped Newton step preserves ordering. The resulting profiles seed a higher precision Newton solve of the original sparse equations. The certificate uses the polynomial data, root tests and inverse residuals only. The alternating search and numerical solve need no accuracy assumption or convergence theorem for any certified conclusion.

To regenerate candidates in a scratch copy containing the prior order files, run `python3 -B highorder.py` using NumPy, SciPy and mpmath, then repeat the integer check. The candidate solver also uses [remez.py](remez.py), whose search only supplies initial data.
