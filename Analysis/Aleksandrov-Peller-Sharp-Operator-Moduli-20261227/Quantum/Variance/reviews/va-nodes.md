# Universal discriminant for orthogonal pairs in six dimensions

Let $\mathcal A=\operatorname{Herm}(6)^4$ with real dimension $144$.
For $A=(A_1,\ldots,A_4)$ consider the compact complex variety
\[
 X_A=\{([u],[v])\in\mathbb P((\mathbb C^6)^*)\times\mathbb P(\mathbb C^6):
     uv=u A_1v=\cdots=u A_4v=0\}.
\]
Here $u$ is a row, so that $u=y^*$ in the original notation. The map
$\tau([u],[v])=([v^*],[u^*])$ is an antiholomorphic involution preserving
the equations because the matrices are Hermitian. It acts freely by $uv=0$.

Let $\Delta$ denote the set of parameters where the five differentials on
the projective product are dependent at a common zero. There is a closed
semialgebraic $E\subset\Delta$ of real codimension at least four in
$\mathcal A$ such that the following assertions hold.

* Outside $\Delta$, $X_A$ is a smooth complex complete intersection of
  dimension five.
* $\Delta\setminus E$ is a smooth submanifold of real codimension two.
  At each of its parameters $X_A$ has exactly two ordinary quadratic
  singularities exchanged by $\tau$. The independent smoothing parameter
  is complex at one node and conjugate at the other.
* The same statements hold for the unordered family after replacing the
  two nodes by one local model, with the complex structure chosen locally
  on the ordered cover.

All dimension counts are over the reals unless indicated. The proof uses
only the four given Hermitian parameters. In particular the identity
equation is never varied.

## Singular incidence

The incidence space $M=\{uv=0\}$ is a smooth complex hypersurface of
dimension nine, homogeneous under the unitary group when $u=y^*$,
$v=z$ are represented by unit vectors. A bad point is encoded by a point
of $M$ and $[\alpha]\in\mathbb{CP}^3$ such that the four sections vanish
and $d(u C v)|_{T M}=0$ in a local projective chart, for
$C=\sum_i\alpha_i A_i$. At common zeros these conditions are independent
of the choice of charts and representatives. The incidence is closed, and
its projection to $\mathcal A$ is proper.

Work at $y=e_1,z=e_2$ after a unitary change of basis, and decompose
$\mathbb C^6=\mathbb C e_1\oplus\mathbb C e_2\oplus\mathbb C^4$.
The chart
\[
 u=(1,t,x),\qquad v=(-t-xz,1,z)^T
\]
uses $x\in(\mathbb C^4)^*$ and $z\in\mathbb C^4$, with the last entry of
$v$ understood as a column. At the origin the four equalities are
$(A_i)_{12}=0$, costing eight equations. Their linear parts on $M$ are
\[
 \ell_i=a_i t+x p_i+q_i z,\quad
 a_i=(A_i)_{22}-(A_i)_{11}\in\mathbb R,\quad
 p_i=(A_i)_{3:6,2},\quad q_i=(A_i)_{1,3:6}.
\]
These $a_i,p_i,q_i$ are freely and independently variable, including the
two complex four-vectors for each Hermitian matrix. Thus the singular
condition is $\sum_i\alpha_i\ell_i=0$.

For $[\alpha]\in\mathbb{RP}^3$ this costs $1+8+8=17$ equations in
addition to the eight value conditions. Allowing the point and the real
coefficient costs $18+3=21$ parameters, giving codimension at least
$25-21=4$ after projection.

For $[\alpha]\notin\mathbb{RP}^3$, the real and imaginary coefficient
vectors are linearly independent. A real recombination permits us to use
$C=A_1+\mathrm i A_2$. The linear conditions now cost $2+8+8=18$
equations after the eight value conditions. This gives a smooth incidence
of dimension $144-26+18+6=142$. Equivalently one can see the conditions
in the matrix
\[
 C=\begin{pmatrix}
 \lambda&0&0\\
 0&\lambda&b\\
 c&0&D
 \end{pmatrix},
\]
where the opposite entry $C_{21}=0$ follows from Hermiticity of the two
original tests. All displayed variables $\lambda,b,c,D$ are free complex
variables because $A_1+\mathrm i A_2$ is an arbitrary complex matrix
before the conditions. In particular $D$ is independent of the remaining
linear equations.

## Hessian

Use $C,C^*,A_3,A_4$ as the four complex sections. Their remaining
linear parts are
\[
 x b^*+c^*z,\quad a_3t+xp_3+q_3z,\quad a_4t+xp_4+q_4z.
\]
Exclude $a_3=a_4=0$, two real conditions. Recombine the last two matrices
over $\mathbb R$ to arrange $a_3=1,a_4=0$. Exclude failure of independence
of either pair $b^*,p_4$ or $c^*,q_4$. Each failure costs at least six
real conditions, by the rank-one locus of a complex four-by-two matrix.
These are local dimension bounds over fixed point and coefficient,
so they hold on the incidence. On what remains, the three forms are
independent, giving a unique projective multiplier. Solve the three
corresponding equations by the implicit function theorem. The tangent
space to the resulting complex six-manifold is
\[
 t=-xp_3-q_3z,\qquad x b^*+c^*z=x p_4+q_4z=0 .
\]
The quadratic part of the remaining equation $uCv=0$ on it is
\[
             x(D-\lambda I)z+t b z-t x c .
\]
There is no extra quadratic term from solving the three equations since
the differential of $u C v$ already vanishes on $M$. Independent linear
changes of the $x$ and $z$ coordinates carry the two pure linear equations
to $x_1+z_1=x_2+z_2=0$. The space of bilinear terms $xDz$ is unchanged.
In these coordinates $\sum_{j=1}^4 x_j z_j$ restricts to
$-x_1^2-x_2^2+x_3z_3+x_4z_4$, nondegenerate on the six variables.
Consequently the determinant of the six-dimensional Hessian is a nonzero
holomorphic polynomial in the independent complex matrix $D$ (take a
large scalar multiple of that bilinear term). Its vanishing costs at least
two real conditions. This proves that all incidences failing uniqueness
of multiplier, rank three, or ordinary nodality project to dimension at
most $140$. One can use just these intrinsic failures and the real
multipliers when defining the exceptional image.

## Smoothing and multiple nodes

At an ordinary node solve the same three equations with parameters and
write the last one as a holomorphic function in six variables smoothly
depending on $A$. The critical point continues uniquely by invertibility
of the Hessian. Its critical value $s(A)$ has derivative
\[
           ds(\dot A)=\sum_i \alpha_i y^*\dot A_i z
\]
up to an irrelevant nonzero complex chart factor. This follows since
the singular combination has zero differential along $M$. Each
$y^*\dot A_i z$ is an arbitrary complex number from a Hermitian variation,
so $ds$ is onto $\mathbb C$. The ordinary holomorphic Morse lemma with
parameters gives the local model $\sum_{j=1}^6 \xi_j^2+s(A)=0$.
For example, after translating the critical point, express the remaining
function as $\xi^T H(\xi,A)\xi$ by integrating its Hessian on the radial
segment. Use a fixed complex linear change making $H(0,A_*)=I$, then
the analytic matrix square root near $I$ to obtain local coordinates.
The swapped neighborhood has the conjugate model by $\tau$.

To see that two distinct unordered pairs of ordinary nonreal nodes impose
four independent conditions, identify real covectors on $\mathcal A$
with Hermitian tuples by the real trace pairing. At a chosen node any
nonzero covector in the normal plane is $\Re(\eta\,ds)$, $\eta\ne0$.
Its $i$-th matrix is
\[
        \tfrac12(\eta\alpha_i z y^*+
                   \overline{\eta\alpha_i}\, y z^*).
\]
As $[\alpha]$ is nonreal, these four matrices span precisely the real
two-plane of off-diagonal Hermitians in the ordered orthonormal basis
$y,z$, extended by zero on their orthogonal complement. The two-plane
determines the unordered pair. Its common support is $\operatorname{span}(y,z)$
and its common isotropic lines in that support are exactly $\mathbb C y$
and $\mathbb C z$, as seen from the two real and imaginary cross terms.
Hence a nonzero common normal covector is impossible for distinct pairs.
The two smoothing maps together are submersive to $\mathbb C^2$, proving
the local codimension-four claim. Here one works in the incidence of
two specified points with disjoint swap orbits. Locally each point is the
unique continued critical point, so the dimension bound also holds for
this incidence and hence for its projection.

Take $E$ to be the closure of the projected bad incidences and the
projected incidence of two distinct unordered nonreal ordinary nodes.
All these sets are semialgebraic by the real algebraic charts and rank
conditions, so taking closure does not increase dimension. Outside $E$,
a singular fiber has exactly the single swapped pair, and properness of
the singular incidence excludes other branches in a neighborhood.
This proves the claims. In fact the codimension-two part is nonempty.
The rank and Hessian argument above exhibits nonempty ordinary incidence,
whose image contains a local sheet of real dimension $142$ by the
smoothing calculation. It cannot be covered by the lower-dimensional
exceptional set.

## Pullback over a three-manifold

For a smooth family over a real three-manifold transverse to a finite
smooth stratification compatible with $E$ and $\Delta$, the pullback of
$E$ is empty and the remaining discriminant is a smooth one-manifold.
Transversality to its codimension-two sheet makes the two real components
of $s$ local coordinates transverse to that curve. Thus the unordered
total space is smooth near its singular fibers, and locally the projection
is $(\xi,r)\mapsto(-\sum \xi_j^2,r)$, $\xi\in\mathbb C^6$, $r\in\mathbb R$.
For any submersion to a real path coordinate whose restriction to the
curve has a nondegenerate extremum, the induced critical point on the
thirteen-dimensional total space has index six at a minimum of that
restriction and seven at a maximum. Indeed the normal Hessian is the real
part of a nonzero complex multiple of $\sum \xi_j^2$, of signature $(6,6)$,
and the remaining real direction has the sign of the extremum. This last
statement concerns only the open six-dimensional-complement locus. It
does not assert control at the poles or at jumps of the complementary
space.
