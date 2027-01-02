# A negative answer to Soltan's Problem 8.11 as stated

## Abstract

The homothety conclusion in Soltan's Problem 8.11 (2024) fails in every dimension \(n\ge3\). A solid elliptic cone and a solid elliptic hyperboloid with the same Lorentz quadratic form satisfy every translated-boundary hyperplanarity hypothesis but are not homothetic. The two boundaries are already convex quadrics, so the counterexample does not refute the separate weaker quadratic-boundary conclusion.

## Exact statement

Valeriu Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, DOI 10.17398/2605-5686.39.2.135, printed p.158, Problem 8.11, asks whether two line-free convex solids in \(\mathbb R^n\), \(n\ge3\), are homothetic and have convex quadric boundaries when every translate of the second, other than one coinciding with the first, has boundary intersection with the first contained in a hyperplane. We inspected the actual author PDF, pp.157–158: https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf . There is no smoothness assumption and no compactness requirement in this literal problem.

The problem follows Theorem 8.9 (the already proved compact-body theorem of Goodey) and Theorem 8.10 (the line-free single-body homothetic-copy theorem). Also Soltan's 2015 *Convex hypersurfaces with hyperplanar intersections of their homothetic copies*, J. Convex Analysis 22, 145–159, actual Proposition 2.3, printed p.150, equations (7)–(8), explicitly subtracts two quadrics in the known homothetic-copy case to get an affine linear equation for the intersection. See https://journalofconvexanalysis.com/articles/jca22008/jca22008.pdf . We credit this elementary quadratic subtraction mechanism; the point here is applying it to **different, nonhomothetic types** of convex quadrics in the literal 2024 question.

## Counterexample in all dimensions

Write \(x=(z,t)\in\mathbb R^{n-1}\times\mathbb R\), and take the solids
\[
                K_0=\{(z,t):t\ge |z|\},\qquad
                K_1=\{(z,t):t\ge\sqrt{1+|z|^2}\}.
 \tag{1}
\]
Both are closed and convex: the respective epigraph functions are the Euclidean norm and the Euclidean norm of \((z,1)\). Both have interior, and are line-free. Indeed if a complete affine line \((z_0,t_0)+s(v,w)\), \(s\in\mathbb R\), lay in either, it would satisfy \(t_0+sw\ge |z_0+sv|\) for all real \(s\). Letting \(s\to+\infty\) and \(s\to-\infty\), respectively, gives \(w\ge |v|\) and \(-w\ge |v|\), hence \(v=w=0\), contradicting a nonconstant line.

The two boundaries are the future convex cone nappe and the future sheet of the two-sheeted elliptic hyperboloid, with equations
\[
             Q(x)=0,\quad t\ge0;\qquad
             Q(x)=-1,\quad t\ge1,\qquad
             Q(z,t)=|z|^2-t^2.
\]
Write \(B_Q\) for the associated nondegenerate symmetric bilinear form, so \(Q(x-a)=Q(x)-2B_Q(a,x)+Q(a)\). If \(x\in\partial K_0\cap(a+\partial K_1)\), then
\[
                   Q(x)=0,\qquad Q(x-a)=-1.
\]
Subtracting gives exactly
\[
                         2B_Q(a,x)=Q(a)+1.
 \tag{2}
\]
For \(a\ne0\), the coefficient functional \(x\mapsto B_Q(a,x)\) is nonzero by nondegeneracy of the Lorentz form, so (2) is a genuine affine hyperplane. For \(a=0\) the boundary intersection is empty, and is contained in any hyperplane. This proves the required containment for every translate.

Nevertheless the solids are not homothetic, even by a negative nonzero factor. The boundary of \(K_0\) contains nontrivial line segments (indeed boundary rays from the apex), whereas the boundary of \(K_1\) contains no nontrivial line segment: the Hessian of \(\sqrt{1+|z|^2}\) is
\[
             \frac{I}{\sqrt{1+|z|^2}}-
                    \frac{zz^t}{(1+|z|^2)^{3/2}},
\]
strictly positive definite, with radial eigenvalue \((1+|z|^2)^{-3/2}\) and all perpendicular eigenvalues \((1+|z|^2)^{-1/2}\). Hence this graph is strictly convex. Homothety is an invertible affine map and preserves nontrivial boundary segments. In particular the solids are not translates, either.

Thus (1) is a counterexample to the homothety assertion in Problem 8.11 as stated, in every stated dimension. No regularity of the cone apex was required by the question.

## Precise scope and possible reformulation

The examples already have convex quadric boundaries. Thus the counterexample establishes a negative answer to the question's conjunction; it leaves open the possibility that every pair satisfying its hypothesis has convex quadric boundaries. It also suggests that a corrected classification, if available, should permit different levels of the same homogeneous quadratic form, rather than require homothety. In particular the cone (level zero) and two-sheeted hyperboloid (nonzero level) cannot be made homothetic by rescaling.

Our separate positive results for pairs with \(C^2\), and then locally \(C^{1,1}\), boundary in dimensions \(n\ge4\) do not conflict with (1), since the cone apex has no \(C^1\) boundary. The arbitrary-boundary one-ellipsoid and one-paraboloid cases are also distinct. No generic new quadratic subtraction identity is claimed.

## Verification and source receipt

The exact 5,113-byte mathematical text was cold-checked HARD by the director and discovery. The prior reviewer independently reconstructed the same algebraic counterexample with the opposite Lorentz-sign convention, and directly verified the literal 2024 problem. The actual 2015 Proposition 2.3 on printed p.150 was read and is expressly credited for its classical subtraction mechanism for a known homothetic pair. Current direct queries and fresh dual normalized prior screens (WRS 14,045 titles; AIRR 5,391 titles/abstracts) did not identify this mixed cone/hyperboloid counterexample to Problem 8.11. Scope is the literal conjunction only; the example does not disprove a weaker quadratic-boundary classification. These are internal independent checks and scoped prior screening, not external peer review or exhaustive priority.
