# A two-input measurement that determines the geometry of depth

## Assumptions without coordinates

A finite-dimensional information carrier has a compact convex state set. States include all mixtures. Use the real space $V$ of affine functions on states, and its cone $C$ of nonnegative functions. Write $u$ for the constant function one. All effects $0\le x\le u$ are available as binary tests, with value equal to probability of yes. Equivalently start from a finite-dimensional proper cone $C$ with interior order unit $u$ and normalized dual states $\omega(u)=1$. An effect is **blind** if at least one state gives zero probability. This is equivalent to $x\in\partial C$ by compactness or a supporting hyperplane.

Assume one can jointly prepare two carriers. The probability of two yes outcomes on local effects $x,y$ is a bilinear form $\beta(x,y)$, positive on $C\times C$ and normalized at $(u,u)$. This is the usual mixture and coarse-graining rule for independent choices of local tests. Inputs to the two arms can be correlated. Replace $\beta$ by its symmetric part without changing $q(x)=\beta(x,x)$. Define the worst probability of two yes outcomes on the same blind test by
$$
\epsilon=\sup\{q(x):0\le x\le u,\ x\in\partial C\}.
$$
The exact principle says that one fixed preparation never gives two yes outcomes for any blind test. The operator can vary the test. This is strong operational input. A finite dataset alone cannot establish a universal zero.

## Theorem 1. Rigidity and a dimension-independent error bound

Suppose $D=\dim V\ge2$ and $\epsilon<1/4$. Write $h(x)=\beta(u,x)$. Then $h$ is strictly positive on the nonzero cone, $q$ has signature $(1,D-1)$, and on $W=\ker h$ the norm $|z|_M^2=-q(z)$ is Euclidean after a linear change of variables. In the resulting coordinates
$$
q(tu+z)=t^2-|z|_M^2,\qquad
\{z:|z|_M\le\sqrt{1-4\epsilon}\}
\subseteq\{z:u+z\in C\}
\subseteq\{z:|z|_M\le1\}.
$$

**Proof.** On any nonzero boundary ray choose its largest element $X$ with $X\le u$. Existence and positivity follow from closedness, pointedness and the interior condition on $u$. Then $Y=u-X$ is also on the boundary, since otherwise one could increase $X$. Put $a=q(X)$ and $b=q(Y)$, both in $[0,\epsilon]$. Polarization gives $2h(X)=1+a-b$. Thus $h>0$ on nonzero boundary points, and interior points dominate a positive multiple of $u$. For any boundary point normalized by $h=1$,
$$
q(X/h(X))=\frac{4a}{(1+a-b)^2}\le4\epsilon.
$$
The fraction increases in both variables for $a+b<1$. The base $C\cap\{h=1\}$ is compact. For each nonzero $z\in W$, the ray $u+t z$ leaves this base at a finite positive $t_0$. There $0\le1+t_0^2q(z)\le4\epsilon<1$. This proves negative definiteness and both radius bounds.

At zero leakage, $C$ is exactly the future Lorentz cone in these coordinates and $q$ is its normalized squared time separation. Conversely the Lorentz polar form in coordinates centered on $u$ is nonnegative on the cone product by Cauchy–Schwarz and qualifies as a positive normalized correlation. This proves a converse for the maximal allowed set of bilinear correlations. Some physical composites allow fewer states. The complex qubit singlet is an actual allowed example. The normalized dual state set is also a Euclidean ball at zero leakage because the Lorentz cone is self-dual in these coordinates.

For any one realized test, positivity already makes $q(x+y+z)+q(y)-q(x+y)-q(y+z)=2\beta(x,z)\ge0$. The crucial additional information is whether the zeros coincide with blind effects. At exact zero, the [chain limit](depthshape.md) satisfies $T(x)/T(u)=\sqrt{q(x)}$ by invariance of the affine sample intensity under determinant-one cone transformations. Neither an exponent postulate nor a spacetime metric was needed to derive the cone shape. The choice to identify event precedence with positive changes of effects is separate.

## Theorem 2. Exact error for arbitrary norm balls

Let $C=\{(t,z):t\ge\|z\|\}$ with any finite-dimensional norm and $u=(1,0)$. Optimize over all positive normalized bilinear forms. Let $d_{BM}$ be Banach–Mazur distance of the normed space to a Euclidean space, the infimum of $\max_{\|z\|=1}|z|_M/\min_{\|z\|=1}|z|_M$ over positive definite matrices $M$. Then
$$
\epsilon_* = \frac{1-d_{BM}^{-2}}4.
$$

**Proof.** Symmetrize under arm exchange and simultaneous $z\mapsto-z$. The worst probability cannot increase. The new form is $\beta((t,z),(s,w))=ts-z^\top M w$ with $M$ symmetric. Each maximal blind effect is $(1,z)/2$ with $\|z\|=1$. Thus the error equals $(1-\min z^\top M z)/4$ on that sphere. Positivity forces the maximum of this quadratic form there to be at most one. A sufficiently small positive Euclidean matrix already gives error below $1/4$, so for the optimum the matrix is positive definite. Conversely, for such matrices the maximum condition suffices by Cauchy–Schwarz. Scale the maximum to one and optimize the minimum. This is exactly the distance formula. In finite dimension the optimizing normalized matrices form a bounded closed family once the minimum is bounded away from zero.

For $m$ spatial coordinates with the maximum norm, averaging any candidate over signs and coordinate permutations gives $M=cI$. Positivity requires $c\le1/m$, and the minimum on the unit sphere for $c>0$ is $c$ at an axis. Thus $\epsilon_*=(1-1/m)/4$. This family approaches the threshold $1/4$ as $m$ grows.

## Theorem 3. Why elementary systems matter

For any measurement with effects $x_i$ summing to $u$, put $m_i=\max_\omega\omega(x_i)$, omitting zeros. The complement $u-x_i/m_i$ is a blind effect. Therefore
$$
\epsilon\ge q(u-x_i/m_i)\ge1-2 h(x_i)/m_i,
\qquad
(1-\epsilon)\sum_i m_i\le2.
$$
The supremum of the sum is the information storability of the system, related to state-space asymmetry in [Matsumoto and Kimura](https://arxiv.org/abs/1802.01162). In particular $k$ perfectly distinguishable inputs require $\epsilon\ge1-2/k$. This bound is sharp on both a classical $k$-level system and a complex quantum $k$-level system for $k\ge2$. For the quantum case use the normalized antisymmetric projector, with
$$
\beta(x,y)=\frac{\operatorname{tr}(x)\operatorname{tr}(y)-\operatorname{tr}(xy)}{k(k-1)} .
$$
It is positive and normalized. On a blind effect the numerator is the sum of ordered distinct eigenvalue products with one eigenvalue zero and all others at most one. Equality is attained on a rank $k-1$ projector. Restriction to diagonal effects gives the classical construction.

In particular $n$ independently preparable bits distinguish $2^n$ strings, so every normalized positive correlation on two copies of that **composite** has error at least $1-2^{1-n}$. Even if the elementary carrier passes perfectly, the proposed test cannot be imposed at every level of composition. It makes the choice of elementary carrier physical input.

## Scope of the connection to three dimensions

At zero leakage assume in addition that independent reversible single-wire gates can carry any pure state to any other, perhaps to arbitrarily close accuracy. The closed local group preserves the center of its ball and is orthogonal there. Its identity component remains transitive on the sphere for ball dimension $d=D-1\ge2$. Indeed a compact matrix Lie group has finitely many components. Their images of a single identity-component orbit are compact orbits of the normal identity component, and a connected sphere cannot split into several disjoint compact pieces. The ball, local binary tests and transitive controls required by [the candidate gate theorem](weakergates.md) now follow. Add the joint-system hypotheses in that theorem and one reversible operation that creates correlations from product inputs. It follows conditionally that $d=3$. With full local rotations and connected gates the gate step already follows from [Krumm and Müller, Theorem 1](https://arxiv.org/pdf/1804.05736).

This selects a four-dimensional space of effects. A spatial interpretation requires an extra model of event formation. The event model used here samples effects at constant affine density and retains precisely the ordering by domination on all possible input states. Identifying that comparison with physical precedence is a substantive and currently unverified hypothesis. It fixes an ordering yet leaves clock rates, spatial dimension, angular symmetry and the quadratic metric unspecified at the start.
