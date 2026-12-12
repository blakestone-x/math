# All-oblique 3+3 square residue: at least one singleton endpoint must be axial

**Theorem.** In the 17-point Erdős–Pach setting, suppose the diameter graph has four disjoint edges with midpoint partition \(2+1+1\), the paired center gives a square, and both singleton diameter edges are oblique relative to the square. A counterexample must have an axial endpoint among the four singleton endpoints: one of them must lie on an axis through square side midpoints. This note does not handle the residual with one or more axial endpoints.

The [two-label-band exclusion](../two-one-one-square-two-label-band-exclusion/README.md) requires exactly \(3+3\) near and far squared labels from singleton endpoints to the square, in addition to 4 and 8. Thus the eight allowed squared labels are already saturated. The [3+3 shape normal form](square-three-plus-three-shape-normal-form.md) gives at most two distinct nonaxial shapes. A shape is major \(X>1\) and unsigned minor \(Y>0\), not the ear assignment or signed minor. If both endpoints of a singleton use the same shape, opposite ears either make it side-parallel (equal signed minors) or put its midpoint at the square center (opposite signed minors). Neither is allowed. Thus if all four endpoints are nonaxial each singleton uses one of each of the two allowed shapes, with minor magnitudes \(0<a<b<1\). Their majors \(X_a,X_b\) have the formulas
\[
 X_a=b(2+\epsilon b)/(2a),\qquad X_b=X_a-\epsilon a,\qquad \epsilon\in\{\pm1\}.
\]

## 1. Rational polynomial geometry

Use symbolic common coordinate scale \(L=2a>0\), so the square vertices are \((\pm L,\pm L)\) in scaled coordinates. The scaled majors and minor magnitudes of the two shapes are
\[
 A=b(2+\epsilon b),\quad B=A-2\epsilon a^2,\quad Y_1=L a,\quad Y_2=L b.
\]
A square symmetry lets the first singleton have endpoints \(H=(A,Y_1)\), \(I=(-B,\eta Y_2)\) with \(\eta=\pm1\). The polynomial stipulating the squared diameter is \(F=d^2(H,I)-8L^2\). Rotate the second pair by a multiple of \(90^\circ\) from the scaled positions \((A,sY_1),(-B,\eta sY_2)\), with \(s=\pm1\). This covers every location: same diameter length forces the two pairs to have the same relative minor sign, since \((a-b)^2\ne(a+b)^2\); their opposite ear directions prescribe one of the four rotations. The resulting 32 sign/rotation profiles are the complete list. Four profiles duplicate an endpoint or identically force an unallowed diameter, and are rejected.

The two shapes determine all six near/far old values to the square, by the normal form, and the side squared length is \(4L^2\). These are the seven allowed **nondiameter** targets for all four cross-pair lengths between the two singleton edges. They are obtained directly from the scaled square and \(H,I\), in \(\mathbb Q[a,b]\), without any floating coefficients. A cross-pair cannot have the squared diameter \(8L^2\), because those four diameter edges are already stipulated. It may equal the square side level.

## 2. Exact resultant elimination and final ear guards

For each cross polynomial \(C_i\) that is not identically one of the seven target polynomials, consider the seven resultants in \(b\) of \(F\) and \(C_i-\ell\), one per target \(\ell\). A physical \(a\) must be a root of at least one resultant in each group, unless that group contains an identically zero resultant (then it gives no filtering information and is skipped). Use unions of monic irreducible factors within each group, intersections across groups. A common solution necessarily makes the corresponding resultant zero even if specialization reduces one polynomial's degree, from its Sylvester determinant. The factor \(a\) and endpoint candidates \(a=\pm1\) may be dropped since \(0<a<1\).

For each retained polynomial \(p(a)\), specialize into \(\mathbb Q[a]/(p)\) and require all four cross-palette constraints jointly. In the univariate polynomial ring in \(b\), start with \(F\) and repeatedly take the gcd with the product of \(C_i-\ell\) over the seven allowed targets, reducing the product modulo the current gcd. This gives every possible root \(b\) for that \(a\)-factor. The checker instantiates each quotient field with a fresh Dummy generator and asserts generator identity and the actual modulus \(p\), avoiding shared-symbol field caching. Comparisons en route occur in the formal field, so they transfer to every actual real root of \(p\) by the induced field embedding. The remaining gcds are linear in \(b\), giving \(b\) as a rational-coefficient polynomial in \(a\) modulo \(p\).

For each such case, isolate all real roots of \(p\) in \(0<a<1\) by rational intervals. Substitute the resulting \(b\) expression into the strict necessary inequalities \(a<b<1\), \(A,B>L\), and every fixed nondiameter level \(<8L^2\). Reduce each guard modulo \(p\); evaluate it by outward exact rational interval Horner at the isolating box. An upper bound \(\le0\) rejects a positive guard, including exact equality on a forbidden boundary. There are 32 factor/profile instances after the projected filter: 8 endpoint factors, 10 without a root in the physical \(a\) interval, and 14 rejected by a strict ear or diameter bound. Nothing survives.

The companion Python 3 / SymPy 1.14 checker and its deterministic receipt are a finite exact arithmetic replay. The graph/theorem scope is the eight diameter endpoints, not a census of full 17-point configurations. This finishes the all-four-nonaxial case.
