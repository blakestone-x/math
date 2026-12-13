# Audit notes for the window theorem

13 December 2026 · Author's checklist

## Dependencies and scope

The local argument uses the explicit strip from the [original comparison](../../../proof.pdf), the [score remainder](../../proof.pdf), and the [shift ranges and cubic](../proof.pdf). It also uses standard projective Bézout, the blowup description of a smooth cubic surface and elementary complete-intersection facts. The global count alone invokes the previous quantitative estimate on widely separated sizes. The earlier census is a separate result.

The files give a proof proposal with exact computations. They do not give a final order bound, formal verification or priority confirmation.

## Sensitive steps

1. **Scaling.** The residual $L=V-\zeta K-\tau T$ is $3/2$ times the residual in the previous manuscript. The variable $P=J-\sqrt2 K$ is twice its old value. In these coordinates $18F=54(KC+R)$ at $T=1$. The script checks this identity as a polynomial.
2. **The cofactor argument.** Append a formal tenth row to nine independent evaluations. Expanding by that row gives integral coefficients in the original coordinates. The four forms of negative weight may have large coefficients in the new coordinates. Of these only $PL$ and $C$ involve $J$. The coefficient of $J^2$ in $C$ is nonzero. The mixed $AD$ term of every two-row minor of the symmetric matrix for $AL^2+DLT$ vanishes. Omitting this cancellation would lose a factor of $X$.
3. **Direction resultant.** The argument needs a converse to the resultant test used in the earlier height proof. If the homogeneous resultant vanishes only at the point at infinity of the intercept variable, the two leading coefficients vanish together. That would put a whole line on the smooth plane cubic at infinity. All 27 surviving slopes therefore come from lines. Since there are exactly 27 lines, the slope is a Galois-equivariant label.
4. **Good reduction.** Each affine Gröbner basis includes one modulo the reported prime. At infinity a singular point with $k\ne0$ would require $3u=4p$, $3p^2=2k^2$, $u^2=k^2$, impossible in characteristic at least seven. At $k=0$ both remaining coordinates would vanish. Smoothness and the [six-point blowup description](https://www.math.uni-duesseldorf.de/~zock/27.pdf) are used before intersecting the cubic curve with the line classes.
5. **Affine coordinates.** The determinant $D=K_1V_2-K_2V_1$ uses differences from the base point. Its absolute value lies between one and $240\lambda$ only when the projections are noncollinear. The coordinates $A,B,W,T$ are homogeneous after multiplying all four entries by $D$. The plane equation $W=0$ then has a large leading cubic but small content. Restricting to $V=0$ alone would only bound the content by a power of $C$, so the two directional derivatives are essential.
6. **Quartic.** Two coprime quadrics through a degree-four irreducible curve generate its homogeneous ideal by unmixedness and degree. The pencil contains no rank-two member even over the algebraic closure. For the three exceptional surfaces the common line of the coefficients in the cubic decomposition has two known equations. The restriction of each quadratic to the appropriate plane has small coefficients, even though the integral change of variables has large entries. The three-row minors of the symmetric pencil have no common root. Their multiples of degree five yield the explicit inverse bound. Comparing the cubic's $W^3$ and $AW^2$ coefficients then contradicts a norm bound. The denominator of $q_*$ uses the gcd dividing $D$, not the size of a single plane coefficient.
7. **One line for all shifts.** First obtain ten coplanar ties in one triple. Use the actual maximum separation $Z$ in integer parameter $t$ on the plane, rather than just its upper bound. The cofactor at $tY^2$ has $t$ exponent at most nine. The lower bound on $Z$ controls both the slope and intercept. At another shift the integer compared to $B$ is $q(2V+h')-2aK$. The two errors together are below $1$, forcing equality.

## Checks and remaining obstruction

The script exercises the symbolic identities, verifies the prime and factor degrees separately in each triple and checks the height inequalities with integer or rational arithmetic. On page 8 the exponent of $\lambda$ in $B_*D_*^4$ is $5+18\cdot16+4(1+8\cdot16)=809$. For the line count, $50{,}000$ windows cover one interval from $K$ to $K^{400}$, and $88\cdot12$ bounds the exceptions in a window without a large cluster.

A single tie makes the quadratic evaluation matrix have rank one for trivial reasons. The cofactor method gives no small height for an equation through such an isolated point. Even the simultaneous approximations in a large cluster do not yield the target height $K^{1/450}$. The earlier [uniform height theorem](../README.md) therefore cannot yet be used to finish the classification.
