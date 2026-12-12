# Which norms admit opposed hull witnesses?

In a real normed vector space let B be the closed unit ball, fix a unit vector u, and consider the following assertion for every finite point set S. Whenever two distinct nonvertices X,Y of conv(S) have Y−X=ℓu with ℓ>0, there are hull vertices A,B' of S such that

    ||A−X||>ℓ,     ||Y−B'||>ℓ,     ||A−B'||>ℓ.

**Directional characterization.** This assertion is equivalent to u being an extreme point of the unit ball. It is not necessary that u be an exposed point. Consequently the assertion holds simultaneously in all directions for every finite configuration if and only if the norm is strictly convex.

**Sufficiency.** Consider the finite symmetric set V of all displacements (P−Q)/ℓ with P,Q in S and ||P−Q||≤ℓ. It includes ±u and lies in the unit ball. If u is extreme in the entire ball, it cannot be a nontrivial convex combination of points of V other than u. Thus u is a vertex of the finite polytope conv(V), and is its unique maximizer for some linear functional g. For example, strictly separate u from the compact convex hull of the finite set V minus u in its finite-dimensional span, then extend the linear functional to the span of S−S. Symmetry gives g(u)>g(−u), so g(u)>0. By this finite, configuration-specific exposure we have the key implication for observed displacements:

    g(P−Q)≥ℓg(u)  implies  P−Q=ℓu or ||P−Q||>ℓ.

Take hull vertices A maximizing and B' minimizing g on S. Then g(A−X)≥g(Y−X); equality of displacement A−X=Y−X is impossible since Y is not a hull vertex. This yields ||A−X||>ℓ for every maximizer, and ||Y−B'||>ℓ for every minimizer symmetrically. If the g-width is larger than g(Y−X), already ||A−B'||>ℓ for any such choice. If the width is equal, X and Y lie in the minimizing and maximizing exposed faces respectively. In particular the maximizing face has at least two hull vertices: in any representation of the nonvertex Y as a convex combination of vertices, all positive-weight vertices must maximize g. For fixed B' choose a maximizing A with A−B' different from Y−X; at most one maximizer can give that displacement. The key implication yields the third strict inequality. The proof does not ask for a global functional exposing u in the unit ball.

**Necessity.** If u is not extreme, choose distinct a,b in the ball and 0<λ<1 with u=λa+(1−λ)b. Let S={±a,±b,±u}. Its two points X=−u,Y=u are nonvertices; every pair of points of S has distance at most two, while ||Y−X||=2. No longer witness exists. This proves the directional equivalence and, since all unit vectors are extreme exactly in a strictly convex norm, the simultaneous characterization.

**Relative interior under arbitrary norms.** If X and Y are in the relative interior of conv(S), meaning its interior in its own affine hull, the three inequalities hold for ANY real norm without assuming u extreme. Choose any norming linear functional f of u on the finite-dimensional span of S−S, so f(u)=1 and f(v)≤||v||. It is nonconstant on the affine hull because f(Y−X)=ℓ>0. Its maximum is strictly larger than f(Y), and its minimum strictly smaller than f(X). Choose maximizing A and minimizing B'; each of the prescribed distances is strictly larger than ℓ by its projection. The counterexamples in the necessity argument demonstrate why permitting nonvertices on proper faces changes this statement.

No historical priority or unrestricted Erdős–Pach conclusion is asserted. The sharp angular and bounded-load theorems in the companion are Euclidean conclusions, not just consequences of strict convexity in arbitrary norms.