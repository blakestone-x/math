# Countably many self-intersection homothety classes already imply a polyhedron with at most d+1 facets

## Scope and theorem

Soltan's Problem 8.6 in his survey *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), printed p.156, https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf , asks for all pairs of line-free convex solids whose solid intersections with translates belong to countably many homothety classes. Here we settle the entire equal-solid branch \(K_1=K_2=K\), without polyhedrality, boundedness, or smoothness assumptions. The finite-class case was treated in our companion *The complete facet classification of F-simplices and the sharp three-class theorem*, building on Soltan's 2022 Theorem 4.1; the new step is to prove global polyhedrality already from countability. We do not assert the general two-distinct-solid case.

**Theorem.** Let \(K\subset\mathbb R^d\) be a full-dimensional closed convex set containing no affine lines. The following are equivalent:

1. The full-dimensional intersections \(K\cap(x+K)\), \(x\in\mathbb R^d\), belong to at most countably many direct homothety classes.
2. They belong to finitely many such classes.
3. \(K\) is a polyhedron with at most \(d+1\) facets.

In this case there are at most three classes (at most two in dimension two and one in dimension one), with exact counts as in the companion. Countability does not change if inverse homotheties are permitted, since an unsigned homothety class contains at most two direct classes.

We cite two precise ingredients from V. Soltan, *Boundedly Polyhedral Sets and F-Simplices*, J. Convex Analysis 29 (2022), 807–826, DOI 10.68381/jca29047, https://journalofconvexanalysis.com/articles/jca29047/jca29047.pdf : Theorem 3.4 (local conicity at an isolated extreme point of a line-free closed convex set) and Theorem 3.6 (polyhedrality at every extreme point implies bounded polyhedrality). We also adapt the explicit continuum-parameter arguments of his Lemmas 4.4 and 4.5. His finite-class Lemma 4.6 uses an infinite sequence, which is insufficient for the countable-class hypothesis; our new local-cone argument replaces it. The later finite-class global-polyhedrality proof is not used.

## 1. Discreteness of extreme points under the countability hypothesis

Assume (1). We first reproduce the core of Soltan's Lemmas 4.4–4.5, observing why it needs only countability rather than finiteness.

A chord \([u,v]\) is called special if it is the entire intersection of \(K\) with the line through \(u,v\), and \(u\) is an exposed point of \(K\).

**Lemma 1.** If a translate \(x+K\) contains a special chord \([u,v]\) in its interior, then \(K\subset x+K\).

Otherwise choose \(w\in K\setminus(x+K)\). For all sufficiently small \(\varepsilon>0\), the translate
\[
 x_\varepsilon+K=x+\varepsilon(w-u)+K
\]
still contains the compact chord \([u,v]\) in its interior and excludes \(w\), by openness of these two strict properties. Then \(M_\varepsilon=K\cap(x_\varepsilon+K)\) is a convex solid: every neighborhood of \(u\in K\) contains interior points of \(K\), and \(u\) lies in the interior of the other solid. Let \(H\) be a supporting hyperplane of \(K\) exposing \(u\). Since \(u\in M_\varepsilon\subset K\), the same normal exposes exactly \(u\) in each \(M_\varepsilon\). Any direct homothety between two of these intersections must send \(u\) to \(u\), since exposed faces with a fixed normal correspond under translation and positive scaling. But the chord along the line \(uv\) is fixed as \([u,v]\), so its positive length forces the scale to be one. The homothety would therefore be the identity.

The endpoint of \(M_\varepsilon\cap[u,w]\) other than \(u\) changes strictly with \(\varepsilon\): along this line the intersection with the unshifted \(x+K\) is an interval containing \(u\) in its relative interior and excluding \(w\), with finite forward endpoint; translation by \(\varepsilon(w-u)\) shifts that endpoint forward exactly by this vector, and for small \(\varepsilon\) it remains between \(u,w\). Thus the sets \(M_\varepsilon\) are pairwise distinct and, by the preceding paragraph, pairwise nonhomothetic for a whole real interval of parameters. This contradicts countability, proving the lemma.

**Lemma 2.** The exposed points of \(K\) have no accumulation point, and consequently every extreme point is isolated in the extreme-point set.

Suppose distinct exposed points \(u_j\) converge to \(u\in K\). For any \(y\in\operatorname{int}K\), the translate \(u-y+K\) contains a neighborhood of \(u\), hence contains two sufficiently late distinct \(u_i,u_j\) in its interior. The segment between two distinct extreme points is the full chord of \(K\) along their line (otherwise one endpoint would not be extreme), and is special because the points are exposed. Lemma 1 gives \(K\subset u-y+K\). Now choose an exposed point \(w\in K\), \(w\ne u\), and interior points \(y_\ell\to w\). Since \(K\) is closed, passing to the limit in these inclusions gives \(K\subset u-w+K\). If a supporting hyperplane with its fixed outward normal exposes \(w\) in \(K\), its translate by \(u-w\) exposes \(u\) in \(u-w+K\) and supports \(K\) at \(u\) by the inclusion. A convex set has at most one supporting hyperplane for a given outward normal, so the two hyperplanes coincide. Their exposed faces in \(K\) would have to be both \(\{w\}\) and \(\{u\}\), contradiction.

The standard density of exposed points in extreme points for a line-free closed convex set, used explicitly in Soltan2022 Lemma 4.5, now yields the second statement; indeed accumulation of the extreme-point set would produce accumulation of the exposed-point set by approximating each extreme point with exposed points in arbitrarily small neighborhoods. This proves the lemma.

By the cited Soltan2022 Theorem 3.4, \(K\) is locally conic at every extreme point. Translating one such point to zero, there is a radius \(\rho>0\) and a convex cone \(C\) with
\[
 K\cap B_\rho(0)=C\cap B_\rho(0),\qquad K\subset C .
\tag{1}
\]
The global containment follows also from convexity: for each \(z\in K\), sufficiently small positive multiples of \(z\) lie in \(K\cap B_\rho\), hence in \(C\), and \(C\) is a cone. This local cone is closed (local equality with a closed set and homogeneity), full-dimensional (the original solid has interior) and pointed (otherwise zero is the midpoint of two distinct nearby points in \(K\), contradicting extremality).

## 2. Local nonpolyhedral cones force continuum classes

We show that any local cone \(C\) in (1) is polyhedral; this is the essential new replacement of the finite-only Soltan2022 Lemma 4.6.

Let \(D=C^*\), choose \(u_0\in\operatorname{int}C\), and let \(D_0=\{a\in D:a\cdot u_0=1\}\) be its compact dual base. Suppose \(C\) is nonpolyhedral. Then \(D_0\) has infinitely many exposed points, since exposed points are dense in extreme points, and it cannot have a finite set of extreme points without being a polytope. Exposed points span the affine hull (their closed convex hull is the whole base). Choose \(d+2\) distinct exposed points \(a_1,\ldots,a_{d+2}\) whose ambient linear span is \(\mathbb R^d\).

We use the rank-two Gale separator lemma proved in the companion: for \(d+2\) distinct extreme rays spanning a solid pointed cone, there is a vector \(x_*\) giving strict positive signs on two chosen rays \(I\), and strict negative signs on the complementary \(d\) rays \(J\), with the \(J\) generators linearly independent. Briefly, normalize rays to vertices of an affine base. The \(d\times(d+2)\) matrix with these columns has a two-dimensional kernel. Zero rows of a basis Gale matrix correspond to pyramid apices, which may be removed leaving a face. The reduced polytope has connected graph, all Gale rows nonzero and collectively span dimension two. Some edge therefore joins independent Gale rows, whose complementary columns are independent. Expose this edge and shift its threshold to strictly separate its two endpoints from the remaining vertices. The affine base normalization turns this separator into an ambient linear functional.

Let \(A\) denote the selected row matrix and \(P\) the orthogonal projection onto \(\ker A^{\mathsf T}\). Choose a closed ball \(B\) about \(x_*\) contained in its strict sign chamber. It has nonempty interior, and the signs \(s_i=\operatorname{sign}(a_i\cdot x)\) are fixed with \(|a_i\cdot x|\) uniformly bounded below on \(B\).

For each chosen exposed point \(a_i\) of \(D_0\), choose \(y_i\in C\) whose functional exposes that ray in the following sense:
\[
 y_i\cdot a_i=0,\qquad y_i\cdot a>0\quad(a\in D_0,\ a\ne a_i).
\tag{2}
\]
This follows directly by choosing a linear functional on \(D_0\) with a unique minimum at \(a_i\) and subtracting its minimum times \(u_0\). The resulting functional is nonnegative on the whole dual cone, so its representing vector belongs to \(C\) by the bipolar theorem.

There is a finite \(T_i>0\) independent of \(x\in B\) with
\[
 T_i y_i+s_i x\in C\qquad(x\in B).
\tag{3}
\]
In fact choose a small neighborhood of \(a_i\) within \(D_0\) where \(a\cdot s_i x>0\) uniformly for \(x\in B\), using the fixed positive lower bound, boundedness of \(B\), and continuity. There (2) makes the desired scalar product nonnegative for any \(T_i\ge0\). On its compact complement, \(y_i\cdot a\) has positive minimum by (2), whereas \(|a\cdot x|\) is uniformly bounded on \(D_0\times B\). A sufficiently large \(T_i\) therefore makes every such product nonnegative. The bipolar theorem gives (3).

If \(s_i=+1\), the point \(z_i(x)=T_i y_i+x\) lies in \(C\) by (3) and \(z_i(x)-x=T_i y_i\in C\); its value under \(a_i\) is \(a_i\cdot x\). If \(s_i=-1\), take \(z_i(x)=T_i y_i\); then \(z_i(x)-x\in C\) by (3) and \(a_i\cdot z_i(x)=0\). Thus in both cases we have exact minimizers of the corresponding selected linear functional on \(C\cap(x+C)\) with finite, uniformly bounded norms of \(z_i(x),z_i(x)-x\) on \(B\).

Choose a common \(\delta>0\) small so that all \(\delta z_i(x),\delta(z_i(x)-x)\) lie in \(B_\rho(0)\) for \(x\in B\) and all indices \(i\), and so that \(K\cap(\delta x+K)\) has nonempty interior (an interior ball overlaps its translates of uniformly sufficiently small size). By (1), the constructed scaled points lie in the actual intersection. Since \(K\subset C\), the inequalities \(a_i\cdot z\ge0\), \(a_i\cdot(z-\delta x)\ge0\) hold there. It follows that the actual support infima are exactly
\[
 \inf_{z\in K\cap(\delta x+K)} a_i\cdot z
 =\delta \max(0,a_i\cdot x)\qquad(x\in B).
\tag{4}
\]
In particular these support values are not merely limiting values inferred from a tangent cone: the explicit bounded points realize them in the original intersection.

On this sign chamber, the selected support vector is \(b(x)=\delta D_I Ax\), where \(D_I\) keeps the two \(I\)-coordinates and zeros the rest. The quotient map \(x\mapsto P b(x)\) has rank two: \(D_I A\) surjects onto the two-coordinate subspace (the two extreme rays are independent), and no nonzero vector of this subspace lies in \(\operatorname{im}A\) because its vanishing \(J\)-coordinates imply \(A_Jy=0\), whence \(y=0\). Thus the quotient image of \(\operatorname{int}B\) contains an open subset of a two-dimensional vector space. A direct homothety of two actual intersections transforms the selected finite support infima by \(b(x')=A v+\lambda b(x)\), \(\lambda>0\), irrespective of all other supporting directions. Different positive rays of the quotient therefore represent different classes. There are continuum many such rays, contradicting countability.

We conclude that every local cone at an extreme point is polyhedral, so \(K\) is locally polyhedral at every extreme point. Soltan2022 Theorem 3.6 then implies that \(K\) is boundedly polyhedral, meaning its intersection with every polytope is a polytope.

## 3. From boundedly polyhedral to globally few facets

We give a direct global step to avoid needing the original finite-class arguments.

A full-dimensional boundedly polyhedral closed convex set \(K\) is the intersection of its global facet-supporting halfspaces. Indeed, take a point \(z\notin K\) and \(y\in\operatorname{int}K\). The segment from \(y\) to \(z\) first exits \(K\) at a boundary point \(w\). Choose a bounded polytope \(Q\) containing \(w\) in its interior. By bounded polyhedrality, \(K\cap Q\) is a full-dimensional polytope (any neighborhood of \(w\) contains interior points of \(K\)). At least one of its active facet inequalities at \(w\) is violated immediately along the exiting segment, for otherwise all the active constraints and, by continuity, the other slack constraints would hold just past \(w\). Its supporting hyperplane is not a facet plane forced by \(Q\), since \(w\in\operatorname{int}Q\). It supports \(K\) globally: a point of \(K\) on the violating side would, by joining it to \(w\), produce a nearby violating point of \(K\cap Q\). It defines a global facet since the local supporting facet contains a relatively open \((d-1)\)-dimensional patch. The global inequality thus separates \(z\) from \(K\). This proves the claimed intersection representation.

Use inward unit normals \(a_i\) and finite supporting infima \(b_i\) for all distinct global facets. There cannot be two distinct facets with the same oriented unit normal (the supporting hyperplane is unique). Their full, possibly infinite, set of normals spans \(\mathbb R^d\), since a nonzero orthogonal vector would give a line in the intersection of their halfspaces, which is \(K\).

For any *finite* selected list of these facets the offsets in all small translated self-intersections \(K\cap(x+K)\) are exactly
\[
 b_i(x)=b_i+\max(0,a_i\cdot x).
\tag{5}
\]
Indeed choose a point \(z_i\) of the relative interior of the global facet. Locally \(K\) is exactly its defining halfspace near \(z_i\). For completeness, inside the facet take a small \((d-1)\)-disk centered at \(z_i\), and take any interior point of \(K\) above its hyperplane. Their convex hull includes a sufficiently small ball about \(z_i\) intersected with the inward halfspace: cross-sections parallel to the facet plane are convexly contracting disks with centers displaced by \(O(t)\) at inward depth \(t\), and contain a fixed smaller disk for small \(t\). The reverse inclusion is the supporting inequality. Thus the asserted local halfspace property holds even without bounded polyhedrality at this point. The point \(z_i+\max(0,a_i\cdot x)a_i\) and its backward translate by \(x\) are both in the local halfspace and its fixed neighborhood for \(x\) sufficiently small. This realizes equality in the \(i\)-th support inequality of the intersection, while the inequality itself follows from the two global supports. Since we chose only finitely many facets, one small neighborhood of \(x=0\) suffices for all. A fixed interior ball gives full-dimensionality there.

Suppose first that the equations \(a_i\cdot y=b_i\) for all the global facet planes have a simultaneous solution. The intersection representation then gives \(K=y+C\) for the homogeneous closed convex cone defined by these inequalities. It is pointed and full-dimensional because \(K\) is line-free and a solid. The companion cone theorem applies to countably many classes, proving \(C\) polyhedral with at most \(d+1\) facets.

Otherwise choose \(d\) independent facet normals, solve their \(d\) plane equations uniquely for \(y\), and include another facet whose equation \(a_i\cdot y=b_i\) fails. This finite list spans the space but its offset vector has nonzero quotient \(P b\) in the notation of the companion. If \(K\) had at least \(d+2\) facets, add one more distinct facet, obtaining a finite row list \(A\) with \(N=d+2\), rank \(d\), and \(P b\ne0\). We will see this is impossible.

On the selected list, (5) gives its exact support infima in all small intersections, and any direct homothety changes these infima by \(b(x')=A v+\lambda b(x)\), with \(\lambda>0\). Countability and continuity therefore imply \(P b(x)\) is a positive multiple of \(P b\) throughout a connected neighborhood of zero, exactly as in Lemma 1 of the companion. Consequently
\[
 \operatorname{span}\{P(Ax)_+:x\in\mathbb R^d\}\subset\mathbb R P b .
\tag{6}
\]
The argument excluding two antipodal pairs in that lemma also transfers to this finite selection, independently of the remaining infinitely many facets: the identity \(P b(x)=\lambda(x)P b\) gives \(b(x)=A v+\lambda(x)b\), forcing each selected antipodal width \(W>0\) to shrink by the common factor \(\lambda(x)=1-|a\cdot x|/W\). Two nonparallel pairs violate this equality by choosing \(x\) orthogonal to one but not the other. Hence at most one antipodal pair occurs among the selected rows.

Finally the same elementary ridge independence argument shows the span in (6) equals \(\ker A^{\mathsf T}\): any annihilator \(c\) in that kernel obeys \(\sum_i c_i|a_i\cdot x|=0\). At a generic point of each row's orthogonal hyperplane the jump in directional derivative kills the coefficient of the corresponding unoriented absolute linear function, so all unpaired coefficients vanish and the sole possible antipodal pair has opposite coefficients. The further condition \(\sum_i c_i a_i=0\) kills those as well. Thus \(\dim\ker A^{\mathsf T}\le1\) by (6), contradicting \(N=d+2\), rank \(d\). It follows that \(K\) has at most \(d+1\) facets. The proven intersection representation now makes it a polyhedron.

We have established (1) \(\Rightarrow\) (3) of the theorem. The offset-quotient classification in the companion gives (3) \(\Rightarrow\) (2) with the precise finite counts, and (2) \(\Rightarrow\) (1) is immediate. This completes the self-solid branch of Problem 8.6.


## Immutable companion and final review (2027-01-02 04:48 UTC)

The finite F-simplex classification and full all-cone trichotomy companion cited above is published at the immutable repository pin https://github.com/blakestone-x/math/blob/1311bacd48bcfaf0cfea150080acbb83a3c8e197/Geometry/Soltan-FSimplices-CompleteFacetClassification-ThreeClassTheorem-AllConvexCones-20270102/proof.md . The director and three independent auditors fully reconstructed the 17,758-byte mathematical core, including the countability adaptation of Lemmas 4.4 and 4.5, exact realized local-cone support offsets, the cited Soltan Theorems 3.4 and 3.6, and the finite-subset global facet argument. The direct 2022 paper and 2024 survey were checked; focused current searches and the fresh WRS (14,045 records) and AIRR (5,340 records) registry gate found no matching countable self-solid theorem. The director's canonical broad repository check was clear. Scope is exactly the equal-solid branch of Problem 8.6, not the unrestricted distinct-solid classification.
