# Equality in the three-body reflected Godbersen inequality in the plane

Internally audited mathematical theorem, 28 December 2026. Source Shiri Artstein-Avidan, Arnon Chor, Yaron Ostrover, *New Godbersen-type inequalities and their relatives*, arXiv2612.40030v1 Dec23, https://arxiv.org/html/2612.40030v1 §1 lines43–52. Theorem1.1 establishes general n-dimensional inequality |K| V(L[j],−M[n−j]) ≤ binom(n,j)V(K[n−j],L[j])V(K[j],M[n−j]), and expressly does not attempt complete equality characterization. Here we give complete equality classification for all full-dimensional planar bodies, using two elementary independent inequalities. Higher dimensions remain open in this packet.

THEOREM. For arbitrary convex bodies K,L,M in R² (positive areas), with mixed area V, equality in
 |K| V(L,−M) ≤ 2V(K,L)V(K,M)
holds if and only if K,L,M are positive homothetic copies of one triangle (independent translations allowed). In fact two intermediate bounds hold:
 |K| V(L,−M) ≤ |K|[V(L,M)+sqrt(|L||M|)] ≤ 2V(K,L)V(K,M).
The first has equality exactly when L,M are positive homothetic triangles. The second has equality in the triangle case iff K is homothetic to them.

Proof. Write h_A as the support function of a planar convex body, parametrized on unit circle by θ. Support functions are Lipschitz, hence H¹ periodic. Classical mixed area identity extends to signed differences and sums of support functions by bilinearity:
 B(f,g)=(1/2)∫_0^{2π}(fg−f'g')dθ,
 with B(h_A,h_B)=V(A,B).
This identity follows for smooth support functions from area measure h+h'', and for general convex bodies by smooth circular convolution approximation (convergence H¹ from convolution approximate identity, mixed area continuous under uniform support convergence). Fourier expansion shows B has one positive direction (constant), radical span cosθ,sinθ (translations), negative definite on orthogonal complement of modes 0,1. Consequently after quotient by linear first harmonics, the form is Lorentzian, and the B-orthogonal complement of any positive direction is negative definite. Explicitly, let e=h_K/sqrt(|K|) so B(e,e)=1. With standard decomposition into constant coordinate e0 and negative harmonic part e−, B has diagonal +1 and negative weighted ℓ²; B(e,e)=1 implies e0²=1+||e−||². For x orthogonal to e, x0=e−·x−/e0, hence B(x,x)≤−||x−||²/e0²≤0, equality only zero class. Thus negative of B on e-perp is an inner product and Cauchy–Schwarz applies.

First inequality. Decompose h_L=e_L+o_L with e_L(θ)=(h_L(θ)+h_L(θ+π))/2 and o_L(θ)=(h_L(θ)−h_L(θ+π))/2, likewise for M. Even and odd parts are B-orthogonal by translation θ↦θ+π, and h_{−M}=e_M−o_M. The form −B restricted to odd functions is positive semidefinite with radical only first harmonics. Therefore
 V(L,−M)−V(L,M)=−2B(o_L,o_M)
 ≤2 sqrt(−B(o_L,o_L)) sqrt(−B(o_M,o_M))
 =sqrt([V(L,−L)−|L|][V(M,−M)−|M|]).
The planar Rogers–Shephard difference-body inequality says |L−L|=2|L|+2V(L,−L)≤6|L|, with equality for full-dimensional triangles only (and similarly M); it follows that the last expression is ≤sqrt(|L||M|). This proves V(L,−M)≤V(L,M)+sqrt(|L||M|).

Since areas positive, equality here requires both Rogers–Shephard bounds equalities, so L and M are triangles. Their corresponding odd seminorms are nonzero, and equality in Cauchy requires o_L−c o_M in the first-harmonic radical for some c>0. In distribution sense apply 1+∂²_θ: the area/curvature measures satisfy S_L−S_{−L}=c(S_M−S_{−M}). For a nondegenerate triangle, no two edge outward normals are antipodal (no two edges parallel). Its area measure S_L has exactly three atoms, one at each outward normal with weight the corresponding Euclidean edge length; S_{−L} has disjoint opposite atom set. Hence the positive part of the signed measure is exactly S_L. Taking positive parts yields S_L=c S_M. Identical oriented edge normals and proportional lengths give L=c M+translation (alternatively planar Minkowski uniqueness). Conversely positive homothetic triangles reach equality by RS and proportionality.

Second inequality. Put k=|K|, A=|L|, D=|M|, e=h_K/sqrt k, a=B(e,h_L), b=B(e,h_M). These are positive by the positive mixed area of full-dimensional bodies. Write h_L=a e+f, h_M=b e+g with B(e,f)=B(e,g)=0. Then A=a²−||f||², D=b²−||g||², where norm induced by −B on e-perp quotient. Thus
 V(L,M)=ab+B(f,g)≤ab+sqrt((a²−A)(b²−D)).
By usual Euclidean Cauchy for vectors (sqrt(a²−A),sqrt A) and (sqrt(b²−D),sqrt D),
 sqrt((a²−A)(b²−D))+sqrt(AD)≤ab.
Combining gives V(L,M)+sqrt(AD)≤2ab=2V(K,L)V(K,M)/|K|. This is the second bound. If equality in whole chain, previous paragraph gives L=cM+translation. Then V(L,M)=sqrt(AD) and second inequality equality implies V(K,L)^2=|K||L|. Minkowski mixed-area equality for positive area bodies (or B decomposition f=0 above) forces K homothetic to L with positive scale. Conversely homothetic triangle K,L,M attain both, so classification complete.

All support identities are invariant under translation and central reflection, and no smoothness assumption on K,L,M is needed. No degeneracy statements for zero area. The odd-area inequality and Lorentzian divergence sharpen the source planar reflected inequality into a direct two-gap factorization; these methods classical, no claim a novel general mixed-area form.

Prior/scope: source Theorem1.1 is already the inequality; present result is equality characterization only in n=2. Existing Godbersen single-body equality Friedland–Putterman–Szusterman arXiv2610.04527, Fryš–Kotrbatý–Mouamine–Wang arXiv2610.06806 v2 higher-order same-body equality, Kotrbatý–Mouamine arXiv2607.20387v2 mandatory but distinct. Rogers–Shephard 1957 equality, classical planar Fourier mixed area/Lorentz form and Minkowski uniqueness explicitly credited. Source prior checker confirmed WRS ID/Godbersen zero, both own repos exact source ID and author triple zero, indexed searches no exact 2D rigidity; source v1 openly excludes equality classification, nextrxiv designated higher-dimensional equality question with no result. Priority provisional; two independent cold mathematical audits passed. No n≥3 statement; no public edits.