# The obstruction on the rank-defect locus in dimension eleven

Internal partial reduction, 28 December 2026. I do not have a proof of vanishing. Suppose the rank strata are transverse in the smooth two-code manifold, as expected generically by varying the complementary blocks independently of the scalar equations at a fixed plane.

Write $S$ for the tautological plane and $B$ for the space of two-codes. Remove the strata with kernel dimension at least two of the map $S^{\oplus4}\to S^\perp$ of complementary blocks. Their real codimensions in $B$ are $2d(d+1)$ at defect $d$, and in the smooth incidence $F$ are $2d^2$ after allowing a line in the cokernel. Deletion preserves cohomology through degree five. Write $B_0,F_0$ for these open spaces, $L\subset B_0$ for defect one, $K$ for the kernel line there, and $W$ for the rank-two cokernel. The normal bundle $N$ of $L$ is $K^*\otimes W$. The transverse Schur complement identifies the inverse image $E$ with $\mathbb P(N)$, using the image line in $W$, perpendicular to the line $x$ in the question. Its normal line is the tautological line. Write $p:F_0\to B_0$, $j:E\to F_0$, $r:E\to L$, and $i:L\to B_0$.

By the blowup splitting and $H^3(B_0)=0$, the sphere class is
$$g^*u=j_*r^*\beta,\qquad \beta=r_*j^*g^*u\in H^1(L;\mathbb F_2).$$
On each loop in $L$ form the closed unit three-ball bundle of qubit density matrices on $W$. The expectation difference is affine on each ball, nonzero on the sphere bundle if there is no three-code. The periods of $\beta$ count crossings of the origin by the interiors. Indeed the relative degree of this four-dimensional ball family is the mod-two degree on the boundary, exactly the fiber integral above. Any interior zero requires injectivity of the linear part, since otherwise its affine fiber reaches the boundary. The zero is then unique and the linear part embeds $\operatorname{Herm}_0(W)$ into $\mathbb R^4$. A small transverse perturbation of the translation gives a smooth hypersurface representative without changing the sphere class. On this hypersurface the oriented complementary real line is trivial, so
$$c_1(W)\bmod 2=w_2(\operatorname{Herm}_0(W))=0.$$
The equality follows by splitting $W$ into two lines. Thus $c_1(N)\beta=c_1(W)\beta=0$ automatically.

Writing $\xi$ for the mod-two hyperplane class on $E$, the Thom formula gives $0=Sq^2(g^*u)=j_*(\xi r^*\beta)$. Pushing forward by $p$ gives $i_*\beta=0$ in $H^5(B_0)$. The other blowup component is precisely $c_1(N)\beta$, already forced above. Injectivity of $i_*$ on these mixed-state periods would suffice.

Winding can occur for abstract qubit blocks. On a trivial bundle over a circle let the affine difference be $(v-(1+\epsilon\cos t)e_1,\epsilon\sin t)$ for $v$ in the unit three-ball and $0<\epsilon<1$. The sphere has no zeros, but there is one transverse interior zero at $t=\pi$. Any proof eliminating the period must use additional structure of the incidence or the fixed ambient observables.
