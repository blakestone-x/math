# Full-support spherical Gromov–Wasserstein rigidity without any equator-null assumption

Blake Stone — January 1, 2027

## Abstract

The preceding spherical cap saturation theorem characterizes quadratic Gromov–Wasserstein bound attainment for arbitrary targets and gives full affine rigidity under full support and null target great subspheres. We remove the latter hypothesis entirely by using countably many generic rational projective normals instead of a continuous cap family. For target dimension at least two, full support alone forces every saturating target to be a normalized affine spherical image, and hence automatically null on all great subspheres. In the circle cases, targets with atoms are allowed: the extra angular maps are now continuous weakly monotone antipodal circle surjections (for a circle target and higher-dimensional source) or circular monotone quantiles (when both spaces are circles). All saturation/equality classifications are complete under full support alone.

## 1. Exact strengthened theorem

Use the notation and cap-energy lower bound of the companion, *Exact spherical Gromov–Wasserstein saturation for arbitrary targets and affine rigidity*, which we recall:
\[
\inf_{\gamma\in\Pi(\sigma_n,\nu)}\mathcal G(\gamma)
\ge M_n+M(\nu)-\pi^2+4\pi\int_{S^m} e_n(\nu(H_v))\,d\sigma_m(v).
\tag{1}
\]
Here \(n,m\ge1\), the source is the uniform geodesic sphere \(S^n\), \(\nu\) is an arbitrary target probability on \(S^m\), \(\mathcal G\) is unhalved quadratic distance distortion, \(M_n,M(\nu)\) are the squared mean-distance terms, \(H_v=\{y:v\cdot y>0\}\), and \(e_n(q)\) is the self-distance energy of a source spherical cap of mass q. The companion proves (1) and shows that a coupling attains equality precisely when it is a deterministic graph of a measurable T pushing forward \(\sigma_n\) to ν, and \(T^{-1}(H_v)\) is a cap modulo null sets for almost every v under σ_m. We use that exact arbitrary-target statement and its weighted strict polarization proof as given.

**Theorem.** Assume only that ν has full support on \(S^m\).

(i) If \(m,n\ge2\), equality in (1) is possible exactly when ν is the image of
\[
T_{W,b}(x)=\frac{Wx+b}{|Wx+b|},\quad
\operatorname{rank}W=m+1,\quad
b^{\mathsf T}(WW^{\mathsf T})^{-1}b<1.
\tag{2}
\]
All optimal maps in the saturated case have this same form realizing ν, and any two differ by orthogonal precomposition in the source. In particular every fully supported saturating ν is automatically null on every target equator; a fully supported target with an atom, or indeed with positive mass on any great subsphere, cannot saturate. If m>n saturation is impossible.

(ii) For \(m=1,n\ge2\), saturation is equivalent to representation as the image of \(h\circ T_{W,b}\), where W has row rank two, the interior condition in (2) holds, and h is an antipodal continuous weakly monotone circle surjection, of either orientation. All saturated optimal maps have exactly this form realizing ν. Here weakly monotone means there is a continuous nondecreasing real lift with increment \(2\pi\) per full turn, or a continuous nonincreasing lift with increment \(-2\pi\) per full turn. Flat subarcs are allowed, yielding atoms in the target.

(iii) For \(m=n=1\), every full-support target saturates (1), and all optimal maps are the orientation-preserving or reversing circular monotone quantiles pushing uniform arclength to ν, which are continuous weakly monotone circle surjections.

(iv) If \(n=1,m\ge2\), saturation is impossible.

Thus the companion theorem with the additional null-equator assumption is a special case. In particular its homeomorphisms in the circle cases are recovered when ν is atomless, since a flat subarc of a weakly monotone map from a full-support atomless domain has positive source mass and creates a target atom. The arbitrary-target saturation criterion (1), including arbitrary targets without full support, remains as in the companion. We do not classify all optimal maps when the universal bound is not attained.

## 2. Simultaneously good rational directions

Fix a saturating map T. Let G⊂S^m be a full σ_m-measure set of normals v such that \(T^{-1}(H_v)\) is a cap modulo source null sets, and \(\nu(\{y:v\cdot y=0\})=0\). The additional property holds for almost every v by Fubini: for each fixed target point y its equator of normals is σ_m-null. Replace G by \(G\cap(-G)\), still of full measure, so that sign complements can be used simultaneously.

Choose an orthogonal coordinate system O of \(\mathbb R^{m+1}\) such that all normalized nonzero vectors with rational coefficients in that system lie in G. Such a coordinate system exists: for Haar-random O, every fixed normalized nonzero rational vector is sent to a uniform spherical point, so lies in G with probability one. There are only countably many rational vectors; take the intersection of these probability-one events. Denote this dense antipodal set of unit normals by \(\mathcal D\). We identify rational vector directions with their normalizations, expressing all coordinates in the selected system. A positive linear combination of two rational *representatives* remains rational when its coefficients are rational; the sign and line arguments below will only be used when all involved normals belong to \(\mathcal D\).

For every v∈\(\mathcal D\), full support gives \(0<q(v)<1\) and the inverse cap has unique affine representative
\[
f_v(x)=a_v\cdot x-c_v,\qquad |a_v|=1,\quad |c_v|<1.
\tag{3}
\]
It obeys \(f_{-v}=-f_v\) because the two target hemispheres are complements modulo the ν-null equator. Uniqueness uses the boundary sphere spanning its affine hyperplane and the positive orientation, as in the companion. Countability gives one source conull set where for every v∈\(\mathcal D\),
\[
\operatorname{sgn} f_v(x)=\operatorname{sgn}(v\cdot T(x))\in\{-1,1\}.
\tag{4}
\]
Both equator and affine-level exceptions are null for each of these v; no statement is assumed for other normals.

For any independent finite family of rational target normals, every strict sign pattern has nonempty open target region, and therefore positive ν-mass by full support. Equation (4) then gives all strict sign patterns in the source affine forms. In particular these forms are linearly independent: a nontrivial linear relation excludes the pattern aligning the nonzero coefficients. The projective correspondence \( [v]\mapsto[f_v]\) on rational projective points is injective: if two forms are proportional then their corresponding target hemispheres coincide or are complements modulo ν, impossible for distinct non-antipodal normals by full support.

We recall the geometric step from the companion, which already used only sign patterns and finitely many normals, not continuity. When n≥2 and v,w are independent normals in \(\mathcal D\), the affine intersection \(f_v=f_w=0\) has codimension two and meets the interior of the source unit ball. Its spherical slice spans the affine intersection and can be approached at every point by all four strict sign regions. Indeed the coefficient vectors a_v,a_w are independent because proportional vectors cannot give four patterns. Their joint linear map B from \(\mathbb R^{n+1}\) onto \(\mathbb R^2\) sends the source unit ball and sphere onto the same elliptical disk (positive-dimensional kernel). The threshold point \((c_v,c_w)\) lies inside this disk, or a separating line would forbid one of the four strict quadrants. The minimum-norm preimage \(x_0\perp\ker B\) has norm <1, and the spherical affine slice is \(x_0+\sqrt{1-|x_0|^2}(S^n\cap\ker B)\). Its affine span is exactly the intersection. At every slice point the nonzero kernel component makes the differential of \(B|_{S^n}\) surjective, by adding a kernel vector to impose tangency on any preimage of a desired tangent-plane value. Thus the submersion theorem gives full four-quadrant approach.

If a rational normal z is in the span of independent rational v,w, their affine forms obey
\[
f_z\in\operatorname{span}(f_v,f_w).
\tag{5}
\]
For a strictly positive combination of the oriented target directions, target ++ signs imply z-positive, -- imply z-negative. Source sign agreement then gives \(f_z\ge0\) everywhere in the strict ++ region and \(f_z\le0\) in the strict -- region, because a strict violation is a nonempty open set of positive source measure. By approach to the spherical intersection, \(f_z=0\) on that intersection; its affine span gives (5). Negative coefficients are handled by sign reversal of v or w, zero coefficients directly. 

We will need the following stronger orientation conclusion:
\[
z\propto\alpha v+\beta w,\quad\alpha,\beta>0
 \quad\Longrightarrow\quad f_z=A f_v+B f_w,\qquad A,B>0 .
\tag{6}
\]
Here z is normalized with a positive factor and all three normals are in \(\mathcal D\). By (5) we have coefficients A,B. Neither can vanish since f_z is independent of f_v and f_w separately. At a point of the spherical intersection, the submersion just proved makes \((f_v,f_w)\) attain all sufficiently small pairs of positive numbers, independently. The sign implication \(f_z\ge0\) on that quadrant then forces both coefficients nonnegative (otherwise make the negative term much larger than the positive term, with both arguments small). Hence they are strictly positive. This orientation information replaces the continuity-based sign choice of the companion.

## 3. Rational projective rigidity when m≥2

Assume \(n,m\ge2\). We give an elementary rational-coordinate proof to avoid extending an almost-everywhere map continuously through possibly charged target equators.

Let \(e_0,\ldots,e_m\) be the chosen rational coordinate basis. The affine forms \(F_i=f_{e_i}\) are linearly independent by all sign patterns. For any rational projective point \([v]\), its image \([f_v]\) belongs to \(\mathbb P(\operatorname{span}\{F_0,\ldots,F_m\})\), by induction on the number of nonzero basis coefficients using (5) (at each step directions of partial rational sums also belong to \(\mathcal D\)). If an indicated coefficient of v is nonzero, the corresponding F_i coefficient of the image cannot vanish: replace e_i by v in the basis, giving an independent target family and hence an independent affine-form family. In particular the point \([\sum_{i=0}^m e_i]\) has image with all F_i coefficients nonzero. Rescale the F_i individually by these nonzero coefficients, which does not change their projective points, so that this special point maps to \([\sum_iF_i]\).

In the affine chart of rational projective points \([e_0+\sum_{i=1}^m x_i e_i]\), \(x_i\in\mathbb Q\), the image has nonzero F_0 coefficient by the preceding independence argument. Normalize that coefficient to one; denote the other coordinates by \(X_i(x)\in\mathbb R\).

A rational line parallel to coordinate axis i has projective infinity point [e_i]; by (5) all its images are on the real projective line containing [F_i] and the image of any one finite point. In the normalized image affine chart, this is a real line parallel to coordinate axis i. Therefore along each such rational line all other coordinates \(X_j\), j≠i, are constant. Changing coordinates one at a time shows \(X_i(x)=\psi_i(x_i)\) for functions \(\psi_i:\mathbb Q\to\mathbb R\). The images of e_0 and \(\sum_i e_i\) in our normalization give \(\psi_i(0)=0\), \(\psi_i(1)=1\) for every i.

Now take distinct i,j in \(\{1,\ldots,m\}\), possible because m≥2. The rational diagonal line \(x=t(e_i+e_j)\), t∈Q, maps into the real line through the known images 0 and \(e_i+e_j\) in affine coordinates. Consequently \(\psi_i(t)=\psi_j(t)\) for every t; all functions equal a common \(\psi\). Its line at infinity direction \([e_i+e_j]\) maps to \([F_i+F_j]\): by (5) applied also at this rational point and the image zero/diagonal-one points, it belongs to their image projective line, and its F_0 coefficient is zero because it lies in the span of the F_i other than F_0. Hence the rational translated diagonal \(x=t e_i+(t+a)e_j\) maps into a real affine line of slope one in these two coordinates, passing through \((0,\psi(a))\). Therefore
\(\psi(t+a)=\psi(t)+\psi(a)\) for all rational t,a. Additivity and \(\psi(1)=1\) force \(\psi(t)=t\) on Q. Every rational point in the affine chart thus maps by the linear map sending e_i to F_i, and every rational point at infinity maps the same way by intersecting its projective line through the origin and a known finite point with the F_0-zero hyperplane. This proves rational projective linearity directly; no projective line-surjectivity or regularity of the cap family at exceptional normals is needed.

The map from v to affine form given by this fixed real-linear map necessarily has form \(g_v(x)=v\cdot(Wx+b)\). For each normal v∈\(\mathcal D\), our projective identification gives \(f_v=s_v g_v\) with \(s_v\in\mathbb R\setminus\{0\}\). We next choose the global orientation. For independent rational v,w choose z the normalized sum of arbitrary positively oriented rational representatives of v,w; then z∈\(\mathcal D\) and \(z=\alpha v+\beta w\) with α,β>0. By linearity \(g_z=\alpha g_v+\beta g_w\). By (6) the coefficients of \(f_z\) relative to \(f_v,f_w\) are strictly positive. They are \(s_z\alpha/s_v\) and \(s_z\beta/s_w\), so \(s_v,s_w,s_z\) all have the same sign. This holds for any two independent rational normals, and opposite normals share the sign by \(f_{-v}=-f_v,\ g_{-v}=-g_v\). Thus all s_v have a common sign; reverse the entire linear map if needed to make them positive.

It follows from (4) that almost every source x has simultaneous agreement of the hemisphere signs of T(x) and \(Wx+b\) for the dense set \(\mathcal D\). The numerator is nonzero almost everywhere (some nontrivial scalar affine form has null zero set). Normalize it; distinct unit directions have opposite signs on a nonempty open set of normals, so dense simultaneous sign agreement identifies \(T=T_{W,b}\) almost everywhere.

The full-support parameter test in the companion now applies without any assumption about target equators. If W is not full row rank, a nonzero v in the kernel of \(W^{\mathsf T}\) makes \(v\cdot(Wx+b)\) constant, precluding positive mass in both target hemispheres. Full support thus forces full row rank (so \(m\le n\)), and the required signs for all v force \(|v\cdot b|<|W^{\mathsf T}v|\) for every unit v, equivalently the strict ellipsoid condition (2). Conversely these conditions yield full support because each angular ray meets the boundary of the shifted ellipsoid \(b+W(B^{n+1})\), containing zero in its interior, and each boundary point has a source sphere preimage. Great-subsphere nullity follows automatically from full row rank and null affine levels on the source. The map is optimal by its cap preimages. Uniqueness up to orthogonal source maps follows exactly from the companion: hemisphere masses determine \(v\cdot b/\sqrt{v^{\mathsf T}WW^{\mathsf T}v}\); for b≠0 they determine the oriented ray of b and then \(WW^{\mathsf T}\) up to its shared scale, while b=0 uses the angular central Gaussian density for the same Gram uniqueness. This proves (i).

## 4. The rational circle order and monotone-surjection exception

Now m=1 and n≥2. Choose two independent rational normals v_0,v_1 and set \(L(x)=(f_{v_0}(x),f_{v_1}(x))=Wx+b\). By (5) all the rational forms have unique nonzero coefficient vectors w(v)∈R² with
\[
f_v(x)=w(v)\cdot L(x),\quad
g(v)=w(v)/|w(v)|,\qquad v\in\mathcal D.
\]
The map g is an antipodal injection on the dense normal set \(\mathcal D\) into the unit circle by projective injectivity. By (6), whenever z∈\(\mathcal D\) lies in the open minor arc between independent v,w∈\(\mathcal D\), its coefficient direction g(z) lies in the open minor arc between g(v),g(w). This means g is strictly circular-order preserving or reversing on \(\mathcal D\). For clarity the four arcs determined by directions \(v_0,v_1,-v_0,-v_1\) each have length <π and map into the corresponding four arcs determined by their images, by the positive-cone property and antipodality. Within each such arc, if a point v lies between the arc's initial endpoint and w, (6) places g(v) between their images in that corresponding arc. The orientation is the same on all four arcs, determined by whether the oriented shorter arc from v_0 to v_1 maps with the same orientation or the reverse. This proves strict order globally. By reflecting the two coefficient coordinates and L simultaneously, which preserves their dot products, we may assume g preserves orientation.

Represent \(\mathcal D\) by a dense angle set \(D\subset\mathbb R\) invariant under addition of π. Choose a strictly increasing angle lift \(\psi:D\to\mathbb R\) of g with \(\psi(t+\pi)=\psi(t)+\pi\), possible by the established cyclic order and antipodality: lift the first half-turn in its oriented image half-turn and extend by the increments. Define
\[
\eta(s)=\sup\{t\in D:\psi(t)\le s\},\qquad s\in\mathbb R.
\tag{7}
\]
The set is nonempty bounded above by periodic growth. The function η is nondecreasing and satisfies \(\eta(s+\pi)=\eta(s)+\pi\). It is continuous: if t=η(s), choose \(t_-<t<t_+\) in D arbitrarily close to t. Strict increase and the supremum property imply \(\psi(t_-)<s<\psi(t_+)\) (for the first inequality choose a larger eligible rational direction than t_-). The same strict bounds hold for s' near s, trapping \(\eta(s')\) between t_-,t_+. Moreover \(\eta(\psi(t))=t\) for every t∈D, so its continuous range is all R. Thus unlike a potentially discontinuous g, its extended inverse is a continuous weakly monotone surjection, possibly with flats where ψ jumps.

Define h on circle angles by
\[
h(y_\alpha)= y_{\eta(\alpha+\pi/2)-\pi/2},\qquad
y_\alpha=(\cos\alpha,\sin\alpha).
\tag{8}
\]
It is a continuous nondecreasing degree-one surjection, antipodal by the increment relation in (7).

We show that \(T=h\circ T_{W,b}\) almost everywhere. Fix x outside the simultaneous exceptional null set in (4), with \(L(x)\ne0\). Write α for the angle of \(L(x)/|L(x)|\) and β for that of T(x). For every t∈D, the signs of \(\cos(\psi(t)-\alpha)\) and \(\cos(t-\beta)\) agree and are nonzero. Thus the set of t∈D for which ψ(t) belongs to the open interval \((\alpha-\pi/2,\alpha+\pi/2)\) is exactly one lifted component \(D\cap(\beta+2k\pi-\pi/2,\beta+2k\pi+\pi/2)\) for an integer k, choosing the appropriate lift of β. To justify this, strict increase and the identity \(\psi(t+2\pi)=\psi(t)+2\pi\) give repeated disjoint intervals of rational arguments with positive sign, and each has endpoints separated by π: the upper endpoint is \(\eta(\alpha+\pi/2)+2k\pi\) and the lower endpoint is \(\eta(\alpha-\pi/2)+2k\pi\), differing by π by (7). Endpoints that belong to D may be included or excluded depending on jumps, but this does not affect their real suprema/infima. More explicitly, for any s the set \(\{t\in D:\psi(t)<s\}\) has supremum \(\eta(s)\): if an eligible equality at the supremum occurs, strict increase and density give smaller eligible directions arbitrarily close. Strict positive-sign intervals thus have the described endpoints. By (4) those endpoints must agree with the positive-sign interval endpoints of β modulo periods, since D is dense and both intervals have length π. Hence \(\beta+\pi/2\equiv\eta(\alpha+\pi/2)\pmod{2\pi}\). This proves the identity with (8) without requiring g itself to extend continuously, or identifying signs at arbitrary excluded equator normals.

The two independent forms in L have independent linear coefficient vectors by the four-quadrant argument, so W has row rank two. Their threshold point lies inside the image ellipse by the intersection lemma. Equivalently the origin lies inside \(b+W(B^{n+1})\), exactly (2). This ensures \(T_{W,b}\) has full-support atomless circle image, by the argument of Section 5 in the companion. Undoing a possible coefficient reflection preserves row rank and the ellipsoid condition; it may turn h into an orientation-reversing weakly monotone antipodal surjection, as allowed.

Conversely take any such affine-normalized map with the rank/interior conditions and any continuous weakly monotone antipodal circle surjection h of either orientation. Its image ν has full support: the affine circle image has full support and the inverse image of a nonempty open set under the continuous surjection h is nonempty open. For each v for which ν gives zero mass to the two equator points, the h-preimage of each endpoint must be exactly one point. Indeed a continuous monotone circle degree ±1 map has point fibers that are either singletons or closed subarcs; any nontrivial subarc has positive mass under the full-support affine circle law, giving a target atom. For ν-null endpoints the fibers are therefore singletons, and are antipodal by h's antipodal property. The preimage of the open semicircle between those endpoints is one of the two semicircles between their antipodal inverse points, by monotonicity and continuity. Thus \((h\circ T_{W,b})^{-1}(H_v)\) is a cap by (11) of the companion. Such v comprise a full σ_1-measure set, since any target probability has only countably many atoms. The arbitrary-target cap criterion gives saturation. This completes (ii).

## 5. Both spaces circles, and the impossible lower source dimension

For \(n=m=1\), choose a target cut point y_0 that is not an atom and whose antipode is not an atom, possible because there are only countably many. Its cumulative target mass \(q(t)=\nu(A_t)\), where \(A_t\) is the open positively oriented arc from y_0 to angular parameter t, is strictly increasing in t by full support, but can jump at atoms. The monotone generalized inverse produces a continuous nondecreasing circle degree-one surjection sending uniform arclength to ν; its flat intervals have lengths equal to the corresponding atomic masses. Continuity follows since a jump of the inverse would correspond to an interval of constancy of the cumulative mass, impossible by full support. This map and its orientation-reversed counterpart pull every open semicircle to an open arc (possibly excluding endpoint plateaus), which is a source cap. Thus they attain (1).

For necessity let a saturating T be given. Use a dense set E of target angular endpoints consisting of points whose own and antipodal points are not atoms; include y_0. At any corresponding hemisphere normal, the inverse-cap property extends by approximating through good normals, as in the continuity argument of the companion, since membership converges in L¹ away from these particular ν-null equator points. Its inverse set is therefore an open source arc modulo null sets. For two endpoints in E every proper target arc with those endpoints has source preimage an arc up to null sets: if its length≤π express it as the intersection of two hemispheres with those endpoints on their equators (one at equality); the union of these hemispheres misses a positive-mass target open arc, so their two source inverse arcs have union missing positive measure. Cut a source point outside their union and boundaries to see that their positive-measure intersection is an arc. If the target arc is longer, take the complement modulo its ν-null endpoints of a shorter arc.

For t ranging over the dense set of target parameters in E, the preimages \(I_t=T^{-1}(A_t)\) are source arcs modulo null sets, with masses q(t), strictly increasing in t. Their unique open representatives are nested up to boundaries, and for s<t in this dense index set \(I_t\setminus I_s\) agrees modulo null sets with a single arc, since it is the preimage of the target arc from s to t with both endpoints ν-null. On any compact parameter subrange with both endpoints in this index set and maximum index below \(2\pi\), cut outside the corresponding greatest source arc. The lifted nested intervals have left endpoint nonincreasing and right endpoint nondecreasing. Neither pair s<t can have both endpoints move strictly: their difference would have two positive-length components separated by I_s and by the nonempty positive-length exterior of I_t, so could not agree with one circle arc modulo null sets. Thus one endpoint must be fixed throughout the subrange (if both varied on two pairs, the earliest and latest parameters among them would have both changes). Since lengths strictly increase on the dense index set, one endpoint genuinely varies on each nondegenerate subrange. Fixed-endpoint choices agree on overlapping subranges and hence one global endpoint and one growth orientation determine all preimages indexed by E. Take a countable dense subset of E for simultaneous sign agreements; these nested arc preimages of lengths \(2\pi q(t)\) determine T almost everywhere as exactly the circular generalized-inverse cumulative map from that endpoint and orientation. This proves (iii).

Finally n=1,m≥2: choose three independent normals in the generic rational family \(\mathcal D\). Full support demands eight strict sign patterns of their inverse-cap affine forms. Each nontrivial affine form on the source circle has exactly two boundary points. The three forms have at most six boundary points in total, leaving at most six open arcs of constant sign pattern, contradiction. This proves (iv).

## 6. Relation to prior theorems

Nguyen arXiv:2612.14301v1, https://arxiv.org/pdf/2612.14301, proves normalized linear optimality for angular central Gaussian targets including uniform spheres, answering Arya et al.'s question. Prior December 28 repository work treated the exact arbitrary antipodal target saturation problem and centered rigidity; the preceding arbitrary-target companion established the cap bound (1), all normalized affine maps as optimizers for their images, and full-support parametric classification under the additionally stated null-target-equator assumption. Both are essential antecedents. This note's new step is removing that additional hypothesis via countably many simultaneously good rational projective directions, rational affine-chart rigidity and the positive orientation relation; the circle generalized-inverse exceptional cases then account exactly for possible atoms. No priority is claimed for the classical projective theorem, Crofton, spherical rearrangement, circular quantiles, or the earlier centered or affine-with-null-equator conclusions. This is a full-support saturation classification, not classification of optimal couplings for all non-saturating targets.

## 7. Consequence: every saturated full-support target in dimension at least two has a positive real-analytic density

In Case (i), the affine representation proves more than mere nullity on great subspheres. It gives a positive *real-analytic* density on \(S^m\); in particular every singular full-support target in m≥2 strictly fails the universal bound (1). Here are explicit formulas, including the square-matrix case.

Write \(\Sigma=WW^{\mathsf T}>0\), and for \(y\in S^m\) put
\[
A_y=y^{\mathsf T}\Sigma^{-1}y,\quad B_y=y^{\mathsf T}\Sigma^{-1}b,\quad
C=1-b^{\mathsf T}\Sigma^{-1}b>0,\quad
h_y=\sqrt{B_y^2+A_yC},\quad r_\pm(y)=\frac{B_y\pm h_y}{A_y}.
\tag{9}
\]
Thus \(r_+>0>r_-\) are the intersections of the radial line with the shifted ellipsoid boundary, and
\(1-(r y-b)^{\mathsf T}\Sigma^{-1}(r y-b)=A_y(r_+-r)(r-r_-)\).

If n>m, the projection \(U\) of the uniform source sphere \(S^n\) to its first k=m+1 coordinates has Lebesgue density
\[
c_{n,m}(1-|u|^2)^\alpha\,1_{\{|u|<1\}},
\quad
\alpha=\frac{n-m-2}{2}\ge-\frac12,\qquad
c_{n,m}=\frac{\Gamma((n+1)/2)}
                   {\pi^{(m+1)/2}\Gamma((n-m)/2)} .
\tag{10}
\]
For example this follows by representing the uniform direction as a standard Gaussian divided by its radius: the squared norm of its first k coordinates has the Beta(k/2,(n+1-k)/2) law by independence of the two χ-square sums, and its direction is independently uniform in those k coordinates. Polar integration gives (10) directly. Since \(W=\Sigma^{1/2}P O\) for the coordinate projection P and an orthogonal source map O, the unnormalized affine image \(WX+b\) has the translated ellipsoidal version of this density. Its angular law relative to uniform σ_m is
\[
\frac{d\nu}{d\sigma_m}(y)
=\frac{|S^m|\,c_{n,m}}{\sqrt{\det\Sigma}}
   \int_0^{r_+(y)}
       r^m [A_y(r_+(y)-r)(r-r_-(y))]^\alpha\,dr .
\tag{11}
\]
The density is finite and positive in every direction since the positive radial interval is nonempty and the only possible singularity at r=r_+ has exponent \(\alpha>-1\). To see real analyticity in y, rescale \(r=r_+(y)u\) in (11). The integral is a positive analytic prefactor
\(A_y^\alpha r_+(y)^{m+1+2\alpha}\) times
\[
\int_0^1 u^m(1-u)^\alpha
             (u-r_-(y)/r_+(y))^\alpha\,du .
\]
The parameter \(-r_-/r_+\) is positive and real analytic locally in y. Around every point it extends to a complex neighborhood with real part bounded below by a positive constant, after choosing the local analytic square root in (9). All variable powers there have a consistent analytic branch, uniformly bounded on a smaller neighborhood for u∈[0,1]. The fixed weight \(u^m(1-u)^\alpha\) is integrable since \(\alpha>-1\). Termwise integration of the locally uniformly dominated analytic expansions (or integration of holomorphic functions by Morera's theorem and Fubini) proves real analyticity.

If n=m, W is square invertible, the unnormalized image is the surface of the ellipsoid, and the radial projection from that surface is a diffeomorphism because zero lies strictly inside. Its inverse sends y to \(x(y)=W^{-1}(r_+(y)y-b)\in S^m\). The surface element on the ellipsoid is \(dS_z=|\det W|\,|W^{-\mathsf T}x|\,dS_x\), by the linear tangential area formula. Its outward unit normal is \(N_z=W^{-\mathsf T}x/|W^{-\mathsf T}x|\). Radial parametrization \(z=r_+(y)y\) gives \(dS_z=r_+(y)^m/(N_z\cdot y)\,dS_y\); this follows directly by differentiating the radial graph or by projecting the tangent area to the plane orthogonal to y. Moreover
\(x(y)\cdot W^{-1}y=r_+(y)A_y-B_y=h_y>0\).
Since the source and target uniform spheres have the same area, combining the two surface element identities gives
\[
\frac{d\nu}{d\sigma_m}(y)=
       \frac{r_+(y)^m}{|\det W|\,h_y}.
\tag{12}
\]
This too is positive and real analytic.

For b=0 formulas (11)–(12) reduce to the classical angular central Gaussian density already cited in Nguyen's normalized linear theorem. Their present purpose is the regularity implication for arbitrary full-support targets satisfying the stronger saturation characterization; the centered angular Gaussian density is not claimed as new.
