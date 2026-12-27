# No sharp corner in a fixed-area optimal convex polygon for the least biharmonic Steklov eigenvalue: the regular pentagon is not optimal

27 December 2026. Two independent internal mathematical/source audits passed. No external acceptance, publication, experimental, or settled priority claim.

## 1. Source and exact theorem

P. R. S. Antunes and F. Gazzola, *Convex shape optimization for the least biharmonic Steklov eigenvalue*, ESAIM Control Optim. Calc. Var. 19 (2013), 385–403, DOI 10.1051/cocv/2012014, exact published primary PDF https://numdam.org/item/10.1051/cocv/2012014.pdf. The source Eq. (1.5) on printed p386 defines the least biharmonic Steklov eigenvalue
```
d_1(Ω)=min_{u∈H²(Ω)∩H¹_0(Ω), ∂νu≠0} ∫_Ω(Δu)² / ∫_{∂Ω}(∂νu)².
```
This is the eigenproblem Δ²u=0, u=0 and Δu=d_1 ∂νu on the boundary (Eq. (1.6)), in its exact weak sense. The harmonic dual quotient is their §2.2, Fichera principle, Theorem 2.3. The area-minimizing convex body exists by Bucur–Gazzola (Milan J Math 79, 2011, 247–258), the disk was already disproved by Kuttler in 1972, and Antunes–Gazzola §5.2 p395 conjecture the regular pentagon is the absolute minimizer among convex planar domains of a fixed area, based on numerical optimizations including polygons with up to eight vertices. Their conjecture is reiterated by A. K. Lüke, *Minimization and the associated gradient flow of the dirichlet and the biharmonic Steklov eigenvalue on convex polygons*, dissertation RWTH Aachen 2023, online 2024, DOI10.18154/RWTH-2023-11747, https://publications.rwth-aachen.de/record/974990/files/974990.pdf, physical PDF p18 (printed p4), and p134 (printed p120), where comparison with polygons having more vertices is left as an important direction. The same dissertation Outlook Question 6 (printed p. 182) asks about special or saddle roles when adding vertices; the present theorem supplies a descent direction for genuine angles below 120 degrees, not a full saddle classification.

**Theorem.** Let P be a bounded open convex planar polygon of positive area A with a genuine vertex of interior angle α<2π/3 (strictly less than 120 degrees). Then P is not even a local minimizer of d_1 among convex domains of area A for Hausdorff convergence of closures. Specifically, let P_ε be obtained by removing the small triangle at this vertex whose two adjacent sides have length ε along the original polygon edges, then dilating about any fixed point by the factor (A/|P_ε before dilation|)^{1/2}. For every sufficiently small ε>0 this produces a convex polygon with area A, one extra vertex, and
```
d_1(P_ε) ≤ d_1(P) − [d_1(P) sin α/(4A)] ε² + o(ε²).
```
In particular the coefficient of the definite quadratic decrease is positive. Every convex polygon with 3,4 or 5 vertices has at least one such angle, by the angle sum; indeed each has average angle at most 108 degrees. Thus every polygon with at most five genuine vertices can be strictly improved while adding one vertex. In particular the regular pentagon is beaten by arbitrarily close same-area convex hexagons, and hence is not the minimizer in the source's original unrestricted convex domain problem, nor among polygons with up to eight sides. One may also clip all five pentagon corners symmetrically to obtain dihedrally symmetric same-area decagons with strict improvement. No assertion identifying the global minimizer, no statement concerning optimal regular polygons among regular polygons, and no perimeter-constrained statement. The angle 120 degrees is the exact cutoff of our sufficient strict clipping argument, not asserted optimal or necessary in general.

The main device is the harmonic dual quotient: keep its actual harmonic optimal function fixed when clipping a corner, in contrast to deforming a biharmonic eigenfunction whose zero Dirichlet condition would fail on the cut. The dual function vanishes at this corner sufficiently rapidly that the new boundary contribution is smaller than the area-scaling gain.

## 2. Dual eigenfunction and its all-finite-Lp regularity

Write d=d_1(P)>0 and take a real minimizer u of the source primal Rayleigh quotient. Existence on convex polygons is stated in the source Eq1.5 discussion. Its weak eigenvalue equation is
```
∫_P Δu Δz = d ∫_{∂P} ∂νu ∂νz   for all z∈H²(P)∩H¹_0(P).
```
Define h=Δu∈L²(P) and g=d∂νu on ∂P. In particular h is harmonic distributionally and smooth in the interior. Its boundary value is g in the precise transposition sense: for arbitrary f∈L²(P), take z solving Δz=f with zero Dirichlet trace. The standard convex-polygon H² estimate ensures z∈H²∩H¹_0, and the weak equation gives ∫ h f=∫ g∂νz. Unique harmonic transposition solution with boundary g follows by the surjectivity of Δ on this Dirichlet space. This is the sign convention with Δz=f, equivalent to the conventional minus-Laplacian formula. For actual continuous boundary g the harmonic Dirichlet solution agrees with this transposition solution, by density and Green's identity (details below). With z=u, the weak equation also gives
```
∫_{∂P}g² = d²∫_{∂P}(∂νu)² = d∫_P h².
```
Thus h is a harmonic dual minimizer once its boundary value is classical, as follows. We do not need a sign or simplicity assumption.

Since u∈H², the traces of its two first derivatives lie in H^{1/2} on each straight side, and hence in L^p for every finite p by the one-dimensional fractional Sobolev embedding on each bounded interval. Multiplying by the piecewise constant outward unit normal shows g∈L^p(∂P) for every finite p; no assertion of H^{1/2} compatibility of the scalar normal trace at corners is required.

We justify h∈L^p(P) for every finite p≥2, in a way valid even at polygon corners. Let τ solve −Δτ=1 with zero Dirichlet trace. This torsion function belongs to H²∩H¹_0, and its outward normal derivative satisfies 0≤−∂ντ≤diam(P)/2 almost everywhere on the sides. Indeed at any side use the inward distance x to its supporting line. Convexity places P in a strip 0≤x≤L of width L≤diam(P); compare τ by the weak maximum principle with the nonnegative function x(L−x)/2 having −Δ=1 and nonnegative values on all of ∂P. At the given side both vanish, so the inward derivatives compare, away from vertices where standard straight-side regularity holds. Positivity gives lower bound.

For any smooth continuous boundary datum g_j, let h_j be its harmonic solution and H_j the harmonic solution with boundary |g_j|^p (continuous datum suffices). By the subharmonic comparison principle |h_j|^p≤H_j. The transposition Green identity for the harmonic solution with f=1 and z=−τ gives
```
∫_P |h_j|^p ≤ ∫_P H_j = ∫_{∂P}|g_j|^p (−∂ντ) ≤ (diam(P)/2)∫_{∂P}|g_j|^p.
```
For additional precision this identity holds first for H^{1/2} boundary data and H¹ harmonic extensions by ordinary Green's identity with τ∈H²; continuous data may be uniformly approximated by boundary Lipschitz functions, and harmonic functions converge uniformly by maximum principle. Smooth here can mean restrictions of ambient smooth functions, dense in L^p boundary by compact polygonal curve and standard approximation of continuous functions. Applying the same inequality to differences of harmonic extensions, g_j approximation to g in L^p gives h_j Cauchy in L^p(P). For p≥2 and finite area also L² convergence. Their limit satisfies the transposition identity (all f∈L², H² Dirichlet z with ∂νz∈L² boundary), so it is exactly h by uniqueness. This proves the asserted all-finite-Lp interior integrability, with no hidden regularity assumption about h.

## 3. Corner Hölder decay

We use established sharp polygonal Poisson regularity, not a new corner spectral theorem. Exact reference: T. Apel, M. Mateos, J. Pfefferer, A. Rösch, *On the regularity of the solutions of Dirichlet optimal control problems in polygonal domains*, SIAM J Control Optim 53 (2015) 3620–3641, DOI10.1137/140994186, arXiv:1505.00413v2, https://arxiv.org/pdf/1505.00413. Lemma 1 physical p5 (printed p4), following Eq2.2–2.3, quotes Grisvard Theorem 4.4.3.7 and gives the Dirichlet Poisson solution with RHS f∈L^p as a W^{2,p} regular part plus finitely many cut-off corner powers r^{mπ/α_j} sin(mπθ/α_j) whose exponent is below 2−2/p, excluding the finitely many critical p values. Its physical p6 Eq2.4 transposition identity and Theorem 4 establish the corresponding L² harmonic boundary solution. All polygons here convex, so α_j<π for genuine vertices; remove any redundant straight-angle vertices.

First choose p_0>2 sufficiently close to2 that 2−2/p_0<min_j π/α_j, and away from critical exponents. By the preceding Lp result, RHS h∈L^{p_0}. The cited decomposition applied to Δu=h shows all singular terms absent, hence u∈W^{2,p_0}(P). By the Sobolev-Morrey embedding on the Lipschitz polygon (which has a W^{2,p} extension operator), ∇u extends continuously to closure and is Hölder continuous of some positive exponent. At every vertex v the two different side tangent derivatives vanish since u vanishes on the boundary sides. Their limits are the dot products of the common gradient value at v with those two nonparallel directions, so ∇u(v)=0. Consequently the scalar normal derivative g=d∂νu is continuous even across vertices when defined as zero there. The harmonic function h must therefore equal the continuous classical harmonic extension of g: every point of a polygonal convex boundary is regular for Dirichlet, the continuous solution satisfies the unique transposition identity as in §2. Hence h is bounded on closure and dual Rayleigh quotient is d. This establishes continuity at corners independently of any sharp Hölder rate there.

Now focus the designated vertex v with β=π/α>3/2. Choose finite p>4 satisfying 2−2/p<β (possible since β>1.5), avoiding all critical exponents of the finitely many corners. Apply the same Poisson decomposition to u with h∈L^p(P). All singular terms supported near v are absent because mβ≥β>2−2/p for every integer m≥1. The other-corner cutoffs may be chosen with disjoint supports. Hence u is W^{2,p} in a fixed neighborhood of v (its regular part is globally W^{2,p}). There is an exponent η>1/2 with η<1−2/p<1, for which the regular part's gradient is C^{0,η} there. In particular ∇u(v)=0, so along either adjoining side
```
|g(x)| ≤ C |x-v|^η.
```
The same power decay holds inside P near v. To see this without any further elliptic regularity theorem, use polar coordinates (r,θ) about v, with 0<θ<α, in a small radius R sector that coincides with P locally. The harmonic function b(r,θ)=r^η cos(η(θ−α/2)) is positive throughout the closed sector away from the vertex, and is bounded below by r^η cos(ηα/2)>0 because η<1<π/α. A sufficiently large multiple of b bounds |h| on the two radii by the boundary estimate and on the circular arc by continuity/boundedness of h; at the origin both zero. The classical maximum principle for h and −h therefore gives
```
|h(x)| ≤ C' |x-v|^η     (x∈closure P, |x-v|≤R).
```
This is all the decay needed. No exact corner asymptotic or nonzero leading coefficient is assumed. For the regular pentagon α=3π/5 gives β=5/3; for example p=5, η strictly between 1/2 and 3/5 work (no p critical at any pentagon corner). Thus squared dual boundary contribution of a small clipping segment scales with a rigorously larger exponent than2.

## 4. Corner clipping decreases the area-normalized eigenvalue

Let P^c_ε be the convex remaining polygon after clipping at v by the line connecting points distance ε along the two adjacent edges. For ε small it removes precisely the triangle of area a ε² with a=(sin α)/2. Its new segment has length 2ε sin(α/2)=O(ε), and all removed triangle points and new boundary segment are within ε of v. Thus |P^c_ε|=A−aε². The original harmonic minimizer h is harmonic on P^c_ε, continuous on its closure; apply the dual Rayleigh inequality of source Theorem 2.3 (or elementary Green/CS inequality for harmonic extension from the normal-trace norm) to this valid competitor. Set B=∫_P h²>0 and N=∫_{∂P}h²=dB. The corner estimate gives
```
0≤B−∫_{P^c_ε} h² ≤ C ε^{2η+2},
∫_{∂P^c_ε} h² ≤ N + C ε^{2η+1}.
```
The omitted old boundary pieces have nonnegative squared integral and can be simply discarded in this upper bound. The new segment addition satisfies exactly the stated exponent by its O(ε) length. Both exponents >2 because η>1/2. Therefore
```
d_1(P^c_ε) ≤ [N+O(ε^{2η+1})]/[B−O(ε^{2η+2})]
             ≤ d + O(ε^{2η+1}) = d+o(ε²).
```
The harmonic test does not require any biharmonic boundary condition along the new edge.

Now set s_ε=(A/(A−aε²))^{1/2}>1 and P_ε=s_ε P^c_ε (or translate the dilation center; d invariant under translation). Direct scaling of primal Rayleigh quotient gives d_1(sP)=s^{-1}d_1(P), as stated by the source. Consequently
```
d_1(P_ε) ≤ (1−aε²/A)^{1/2}[d+o(ε²)]
         = d − d a ε²/(2A)+o(ε²)
         = d − d sin(α) ε²/(4A)+o(ε²).
```
d>0 and sin α>0, so strict inequality for all sufficiently small positive ε. The polygon has one more nondegenerate vertex (the cut creates two corners, replaces one) and remains convex, and its closures converge in Hausdorff distance to P by elementary local clipping and s_ε→1. This proves the theorem. Disjoint simultaneous clips at all corners of a regular pentagon give the same argument with area loss 5a ε² and boundary error sum finite, so the symmetric decagon counterpart also strictly improves. This is not a numerical counterexample or a claim needing approximate eigenfunction values.

The angle sum for any planar n-gon is (n−2)π; for n≤5 its mean is ≤3π/5<2π/3. Therefore no such convex polygon is local minimizer in the unrestricted convex class. In fact minimization over polygons with at most N vertices for N≥6 cannot attain its optimum at a polygon with 3–5 vertices, since there is an admissible one-more-vertex improvement.

## 5. Priority and limitations

Primary published source directly checked, including exact p395 §5.2 and Fichera Theorem 2.3, and source numerical shape conjecture distinction area versus perimeter. Classical duality, existence and compactness, H² polygon Dirichlet estimate, boundary Sobolev embedding and sharp corner singular decomposition are credited; not claimed original. Direct Lüke dissertation p18/p134 documents later unresolved exact same shape claim and limitation of vertex-fixed methods to varying vertex count. The present perturbation changes vertex count, so no contradiction with criticality of regular polygons under fixed number of vertices. Conventional searches for Antunes–Gazzola regular pentagon false, clipping, biharmonic Steklov corner minimizer, 120-degree angle, and current followups identified original, Lüke dissertation, numerical studies and adjacent distinct biharmonic Steklov variants, but no equivalent corner-clipping disproof. Exact repo code queries "Antunes Gazzola pentagon", "10.1051/cocv/2012014", "biharmonic Steklov corner" gave zero before freeze; broad current repeat advised. Indexed specialty searches with names/title returned no exact candidate; direct registry completeness not established and priority remains provisional. This is an exact disproof of the proposed optimum in the original unrestricted convex area class, not a solution identifying its true minimizer, not fixed-perimeter Kuttler conjecture, and no theorem about different fourth-order Steklov variants. Two independent internal mathematical/source audits passed; no external peer review or confirmed priority.
