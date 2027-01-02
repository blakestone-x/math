# Exact Stern–Wolkowicz decomposition characterizes Lorentz cones among strongly curved smooth cones

January 2, 2027. A finite-dimensional geometric obstruction theorem, not a claim about arbitrary nonsmooth proper cones.

## Abstract

Let \(C\subset\mathbb R^N\) be a closed, pointed, full-dimensional convex cone, \(N\ge3\), with compact affine base having \(C^{2,1}\) boundary and everywhere strictly positive principal curvatures. Write \(\pi(C)\) for cone-preserving linear maps, \(\Sigma(C)\) for cross-positive maps, and \(LL(C)=\Sigma(C)\cap(-\Sigma(C))\) for Lyapunov-like maps. The Stern–Wolkowicz identity
\[
\Sigma(C)=\pi(C)+LL(C)
\]
holds if and only if \(C\) is linearly isomorphic to a Lorentz cone. The essential new mechanism is interpolation of a prescribed tangent vector by a cross-positive infinitesimal generator: cancel its first-order contact defect and repair the residual quadratic defect with a single positive rank-one map. Any Stern–Wolkowicz decomposition then forces the prescribed velocity to lie in the projective automorphism orbit. The global identity therefore forces transitivity on the boundary. The conclusion uses classical projective convexity rigidity; a separate short argument using the positive-curvature projective escape theorem is supplied.

## 1. Problem and precise scope

For any proper cone \(C\) in a finite-dimensional real space \(V\), define
\[
\begin{split}
\pi(C)&=\{P\in\operatorname{End}(V):P(C)\subset C\},\\
\Sigma(C)&=\{A:s(Ax)\ge0\text{ whenever }x\in C,\ s\in C^*,\ s(x)=0\},\\
LL(C)&=\Sigma(C)\cap(-\Sigma(C)).
\end{split}
\]
Here \(C^*\) is the nonnegative dual cone. The classical Schneider–Vidyasagar exponential characterization is that \(A\in\Sigma(C)\) if and only if \(e^{tA}C\subset C\) for every \(t\ge0\). Consequently \(LL(C)\) is exactly the Lie algebra of the closed Lie subgroup \(\operatorname{Aut}(C)\subset GL(V)\): membership means both positive and negative time flows preserve \(C\). The inclusion \(\pi(C)+LL(C)\subset\Sigma(C)\) is immediate.

Stern and Wolkowicz, *Trust region problems and nonsymmetric eigenvalue perturbations* (SIAM J. Matrix Anal. Appl. 15 (1994), 755–778), Theorem 4.2 and Remark 4.2, proved equality for ellipsoidal and polyhedral cones and asked about general cones. The author-hosted primary text is [here](https://www.math.uwaterloo.ca/~hwolkowi/henry/reports/trust.pdf). Gritzmann, Klee and Tam, *Cross-positive matrices revisited*, Linear Algebra Appl. 223/224 (1995), 285–305, DOI [10.1016/0024-3795(93)00364-6](https://doi.org/10.1016/0024-3795(93)00364-6), proved that the general equality is false. Their Lemma 5.2/Section 5 covers strictly convex or smooth cones whose Lyapunov-like space consists only of scalars, and Theorem 5.5 establishes generic failure. Thus neither the first counterexample nor generic failure is claimed here. The issue addressed is an exact characterization in a geometrically natural regular class without any restriction on the automorphism group. Tam's recent *Lyapunov ranks of convex cones revisited*, [S0024379526002855](https://www.sciencedirect.com/science/article/pii/S0024379526002855), explicitly reviews these earlier results.

A compact affine base of \(C\) is a section by a linear functional \(\ell\in\operatorname{int}C^*\) at \(\ell=1\); after affine coordinates in that hyperplane, write
\[
C=\{t(z,1):t\ge0,\ z\in K\}
\]
where \(K\subset\mathbb R^d\), \(d=N-1\), is a convex body. Strong positive curvature is measured in the ordinary Euclidean structure of that affine chart. The assumption is that \(\partial K\) is locally a graph of class \(C^{2,1}\) (second derivatives locally Lipschitz) and every principal curvature is positive. In particular every compact \(C^3\) positive-curvature base qualifies. No assertion is made here for all strictly convex cones or for bodies whose curvatures vanish.

**Theorem 1.** In this class the following are equivalent:

(i) \(\Sigma(C)=\pi(C)+LL(C)\).

(ii) \(K\) is an ellipsoid.

(iii) \(C\) is linearly isomorphic to the Lorentz cone \(\{(z,t):t\ge|z|\}\).

The dimensions \(N=1,2\) are elementary: every proper cone there is simplicial, and in dimension two every proper cone has interval base and is linearly Lorentz. Our argument below concerns \(N\ge3\).

## 2. Tangent interpolation by a cross-positive generator

This is the central local construction. Let \(x\in\partial K\). Use the notation \(\widehat z=(z,1)\). The outward Euclidean unit normal at \(z\in\partial K\) is \(\nu(z)\). The supporting covector, viewed as an element of the homogeneous dual, is
\[
s_z=(-\nu(z),\,\nu(z)\cdot z),\qquad
s_z(\widehat y)=\nu(z)\cdot(z-y).
\]
Thus \(s_z\in C^*\) and \(s_z(\widehat z)=0\). Every nonzero dual covector annihilating \(\widehat z\) is a positive multiple of \(s_z\), by smoothness of the boundary. Every nonzero contact pair \((X,s)\) in the definition of \(\Sigma\) has \(X=t\widehat z\) for some \(t>0,z\in\partial K\), since nonzero dual covectors are strictly positive on \(\operatorname{int}C\).

Let \(T_x=\{\tau\in\mathbb R^d:\nu(x)\cdot\tau=0\}\).

**Lemma 2.** For every \(w\in T_x\), there exists \(A\in\Sigma(C)\) satisfying \(A\widehat x=(w,0)\).

**Proof.** Put \(v=(w,0)\). Choose a linear map \(B:\mathbb R^{d+1}\to\mathbb R^{d+1}\) satisfying
\[
B\widehat x=v,\qquad
s_x(B(\tau,0))=-D s_x[\tau](v)\quad(\tau\in T_x). \tag{1}
\]
Here \(D s_x[\tau]\) is the derivative of the covector field along the boundary. The choice is always possible: \(\widehat x\) is independent of the \(d-1\) dimensional subspace \(T_x\times\{0\}\) since its last coordinate is 1. Pick \(q\) with \(s_x(q)=1\) and define \(B(\tau,0)=-D s_x[\tau](v)\,q\) on the tangent subspace. Extend linearly to a basis of the remaining dimension.

Consider the scalar contact defect
\[
F_B(z)=s_z(B\widehat z).
\]
It vanishes at \(x\), since \(s_x(v)=-\nu(x)\cdot w=0\). The derivative of \(F_B\) at \(x\) in direction \(\tau\in T_x\) is
\[
D F_B(x)[\tau]=D s_x[\tau](v)+s_x(B(\tau,0))=0.
\]
The \(C^{2,1}\) graph assumption makes the unit normal, and hence \(s_z\), of class \(C^{1,1}\) in local boundary coordinates. Taylor's formula with Lipschitz first derivative therefore gives a neighborhood \(U\) of \(x\) and constant \(M\) such that
\[
|F_B(z)|\le M|z-x|^2\quad(z\in U\cap\partial K). \tag{2}
\]
For precision, a local graph over \(T_x\) has coordinate \(\xi\) and graph distance at least \(|\xi|\); the coordinate Taylor estimate \(M|\xi|^2\) implies (2).

On the other hand, strict positive curvature gives a quadratic supporting gap:
\[
s_x(\widehat z)=\nu(x)\cdot(x-z)\ge c |z-x|^2
\quad(z\in U\cap\partial K) \tag{3}
\]
after possibly shrinking \(U\). Indeed in tangent graph coordinates the inward normal displacement has vanishing first derivative and positive-definite Hessian at the contact point. Taylor's formula and comparability of graph and tangent distances give (3). The exposed face of \(K\) at \(x\) is exactly \(\{x\}\): if another point belonged to the supporting plane, the segment joining that point to \(x\) would contradict (3) near \(x\). In particular \(s_x(\widehat z)>0\) on the rest of the boundary away from \(x\).

Fix \(u\in\operatorname{int}C\). The rank-one linear map
\[
P=u\otimes s_x,\qquad P X=s_x(X)u
\]
belongs to \(\pi(C)\), annihilates \(\widehat x\), and has defect
\[
F_P(z)=s_z(u)s_x(\widehat z).
\]
Every \(s_z(u)\) is strictly positive, and the continuous field \(s_z\) ranges over a compact set of nonzero covectors. Hence their values on \(u\) have a uniform positive minimum. It follows from (3) that \(F_P(z)\ge c'|z-x|^2\) near \(x\), and by compactness its minimum on \(\partial K\setminus U\) is strictly positive if that set is nonempty. The continuous \(F_B\) is bounded on all of \(\partial K\). Choosing a finite sufficiently large \(\gamma\ge0\) therefore makes
\[
F_{B+\gamma P}(z)\ge0\quad(z\in\partial K).
\]
The earlier reduction to these contact pairs shows that \(A=B+\gamma P\in\Sigma(C)\). Also \(A\widehat x=B\widehat x=v\), as required. \(\square\)

The local lemma has a useful more general interpretation. Smoothness is only needed near \(x\), together with (2) and (3); off that patch one may quantify over all unit contact covectors, whose pair set is compact. Thus the same result holds for a proper cone with one such locally strongly curved point, without any smoothness assumption elsewhere. We use the globally smooth class in the theorem because it gives the local conclusion at every boundary point.

## 3. Decomposition forces full boundary tangent orbits

Assume (i). Apply Lemma 2 to \(x\in\partial K\), \(w\in T_x\). Decompose the resulting generator as
\[
A=P_1+L,\qquad P_1\in\pi(C),\quad L\in LL(C).
\]
Because \(L\) and \(-L\) are cross-positive, \(s_x(L\widehat x)=0\). Thus
\[
s_x(P_1\widehat x)=s_x(A\widehat x)-s_x(L\widehat x)=0.
\]
But \(P_1\widehat x\in C\), and the exposed face at this contact is just the ray \(\mathbb R_{\ge0}\widehat x\). Consequently \(P_1\widehat x=\alpha\widehat x\) for some \(\alpha\ge0\), and
\[
L\widehat x=(w,0)-\alpha\widehat x. \tag{4}
\]
The projective velocity of \(e^{tL}\) on the base in the chart \(\ell=1\) is the derivative of \(\frac{e^{tL}\widehat x}{\ell(e^{tL}\widehat x)}\) at \(t=0\); it is \(L\widehat x-\ell(L\widehat x)\widehat x=(w,0)\).

Therefore every tangent vector at every boundary point is induced by some element of the automorphism Lie algebra. This conclusion is stronger than merely producing a nontrivial automorphism. In particular, failure of full infinitesimal orbit dimension at any one strongly curved \(C^{2,1}\) point gives a cross-positive generator outside \(\pi(C)+LL(C)\), by the explicitly constructed \(A\) in Lemma 2.

The group \(\operatorname{Aut}(C)^0\) acts smoothly on the boundary as projective transformations of the compact base. The orbit map at each boundary point has surjective derivative by (4). To see its open-orbit consequence without additional assumptions on the orbit, choose \(d-1\) Lie algebra elements spanning the tangent and compose their small-time exponentials; the ordinary inverse function theorem in a boundary chart gives a neighborhood of \(x\) in its orbit. All orbits are thus open in \(\partial K\). Since \(\partial K\) is homeomorphic to \(S^{d-1}\) and \(d\ge2\), it is connected; distinct disjoint open orbits cannot exist. We conclude that the identity component acts transitively on the entire boundary.

## 4. Transitivity and ellipsoid rigidity

The classical projective-transitivity theorem, due to Auerbach (1940), states that a convex body whose projective symmetry group acts transitively on its boundary is an ellipsoid. The exact primary reference is H. Auerbach, *Sur une propriété caractéristique de l'ellipsoïde*, Studia Math. 9 (1940), 17–22. A direct modern formulation appears as Theorem 13.3 of V. Soltan, *Characteristic properties of ellipsoids and convex quadrics*, Aequationes Math. 93 (2019), 371–413, [DOI 10.1007/s00010-018-0620-1](https://doi.org/10.1007/s00010-018-0620-1). This applies directly to the conclusion of Section 3.

For completeness one may instead use the following argument, requiring only the positive-curvature projective escape property. It is separately proved in the companion [Feldman projective categoricity, positive-curvature case](https://github.com/blakestone-x/math/blob/b9590397278d8359b81788bdb69320bd561e9d92/Geometry/Feldman-ProjectiveCategoricity-AllC2PositiveCurvatureAndDivisibleDomains-RationalOrbitClosure-20270102/proof.md). The geometric property used there, independent of the model-theoretic results, is:

*For a bounded convex body with \(C^2\) boundary and everywhere positive curvature, a sequence of its projective symmetries taking interior basepoints that approach the boundary to one fixed interior point forces the body to be an ellipsoid.*

Here are the two cases that reduce the present transitivity statement to that property.

First, write the projective symmetry group as \(G\). If \(G\) is noncompact, take a sequence \(g_j\) leaving all compact subsets. Fix \(o\in\operatorname{int}K\) and \(q_j=g_j^{-1}o\). A subsequence of \(q_j\) converges to a point of \(K\). If it converged to an interior point, the projective maps would be relatively compact. To verify this last assertion explicitly, translate domain coordinates by \(q_j\) and range coordinates by \(o\). The transformed maps fix \(0\), hence have form \(z\mapsto A_jz/(1+b_j\cdot z)\). Both source and target contain a common small ball \(rB\) and are contained in a common \(RB\). The denominator has positive sign on the source and its value at 0 is 1, so \(|b_j|\le1/r\). Applying the same reasoning to the inverse gives bounded inverse denominator coefficients. Evaluating at \(\pm ru/2\) for unit \(u\) bounds \(\|A_j\|\), and the inverse evaluation bounds \(\|A_j^{-1}\|\). Thus subsequential limits are genuine projectivities. The limiting denominator cannot vanish at a source point because then the nonzero limiting numerator would contradict the uniform bounded target images; the inverse argument proves preservation of \(K\). Thus a subsequence converges in \(G\), contrary to escape. Therefore \(q_j\) must converge to the boundary, and the quoted positive-curvature escape property gives an ellipsoid.

Second, suppose \(G\) is compact. Its projective matrices have unique cone-preserving representatives \(T\) with \(|\det T|=1\): among the two signs only one maps \(C\) to itself, and the magnitude is uniquely fixed. This choice is a continuous group homomorphism, giving a compact group of linear automorphisms. Average an interior dual functional under it to obtain an invariant interior dual functional \(\ell_0\), and average an interior primal vector to obtain an invariant interior vector. Normalize the latter to \(v\in C\cap\{\ell_0=1\}\). Both averages remain interior because the compact orbits lie a positive distance from the boundary and the cones are convex. The new compact affine base \(K_0=C\cap\{\ell_0=1\}\) has center \(v\) fixed by the group. Translate \(v\) to zero in this affine chart and average any Euclidean inner product under the group, making it act orthogonally. Transitivity on the old boundary is equivalent to transitivity on the new boundary. Thus all boundary points of \(K_0\) have the same length in this invariant inner product. Each ray from 0 intersects the boundary once, so \(K_0\) is a ball for that inner product. The original body is projectively equivalent to a ball and compact in its affine chart, hence an ellipsoid: the homogeneous quadric equation cuts a bounded full-dimensional convex component, whose affine quadratic part is positive definite after the sign is chosen so the interior point has negative value. Alternatively the bounded chart has hyperplane at infinity disjoint from the projective quadric, which gives the standard ellipsoid classification.

This proves (i)\(\Rightarrow\)(ii) either by the classical theorem or by the indicated positive-curvature escape property.

Finally (ii)\(\Leftrightarrow\)(iii) follows by an affine center and linear-axis normalization lifted to a linear homogeneous map. Stern–Wolkowicz Theorem 4.2 gives (iii)\(\Rightarrow\)(i), and the identity is invariant under invertible linear cone isomorphisms (dual contact pairs transform contragrediently). Thus Theorem 1 is proved.

## 5. Explicit witness principle and nonclaims

For a nonellipsoidal strongly curved \(C^{2,1}\) base, the reasoning gives a concrete finite-dimensional prescription for a nondecomposable generator. Choose a boundary point where the infinitesimal projective automorphism orbit is proper in the tangent space; such a point must exist by Section 3 and boundary-transitivity rigidity. Choose \(w\) outside its orbit tangent. Solve the linear constraints (1), use the positive rank-one contact correction of Section 2, and obtain \(A\in\Sigma(C)\). Equation (4) rules out every decomposition. No numerical search or dimension bound for the stabilizer is required.

A simple supplementary corollary follows from the local version of Lemma 2: if an arbitrary proper cone has compact projective symmetry group, a nonellipsoidal base, and at least one strongly positively curved \(C^{2,1}\) boundary point, then the decomposition fails. Indeed its orbit through that point is compact. Were its infinitesimal tangent full, it would contain a relative boundary neighborhood at that smooth point. Since every orbit point shares that smoothness by the projective action, the orbit would be open as well as closed in the connected boundary, hence transitive. The invariant-chart argument in Section 4 would make the base an ellipsoid. This corollary does not require regularity of the rest of the boundary.

The theorem is not a full classification of cones satisfying the Stern–Wolkowicz identity. Polyhedral cones satisfy it and are deliberately excluded by the curvature assumption. The smoothness assumption gives quadratic control of the first-order contact interpolation; without Lipschitz derivative of the normal the same construction only gives an unspecified little-oh remainder, so the proof as given does not extend to arbitrary \(C^2\) bases or to all strictly convex cones. The PSD cones of matrix rank at least three are a different, already treated setting (Kuzma–Omladič–Šivic–Teichmann, *Exotic one-parameter semigroups of endomorphisms of a symmetric cone*); no first claim about Damm's PSD question is made.

## References

- H. Schneider and M. Vidyasagar, *Cross-positive matrices*, SIAM J. Numer. Anal. 7 (1970), 508–519, [author PDF](https://people.math.wisc.edu/hans/ssagar.pdf).
- R. J. Stern and H. Wolkowicz, *Trust region problems and nonsymmetric eigenvalue perturbations*, SIAM J. Matrix Anal. Appl. 15 (1994), 755–778, Theorem 4.2 and Remark 4.2, [author PDF](https://www.math.uwaterloo.ca/~hwolkowi/henry/reports/trust.pdf).
- P. Gritzmann, V. Klee and B.-S. Tam, *Cross-positive matrices revisited*, Linear Algebra Appl. 223/224 (1995), 285–305, [DOI](https://doi.org/10.1016/0024-3795(93)00364-6), especially Section 5.
- B.-S. Tam, *Lyapunov ranks of convex cones revisited*, Linear Algebra Appl. (2026), [publisher](https://www.sciencedirect.com/science/article/pii/S0024379526002855).
- Positive-curvature projective escape theorem, [immutable companion](https://github.com/blakestone-x/math/blob/b9590397278d8359b81788bdb69320bd561e9d92/Geometry/Feldman-ProjectiveCategoricity-AllC2PositiveCurvatureAndDivisibleDomains-RationalOrbitClosure-20270102/proof.md).
