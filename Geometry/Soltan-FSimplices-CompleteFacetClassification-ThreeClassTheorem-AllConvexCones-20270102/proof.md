# The complete facet classification of F-simplices and the sharp three-class theorem

## Abstract

Soltan introduced F-simplices in 2022: full-dimensional closed line-free convex sets whose full-dimensional intersections with translates have only finitely many homothety classes. His Problem 1.2 asks whether in dimension \(d\) this finite number is always at most \(d\). We prove the stronger classification: a convex solid is an F-simplex if and only if it is a polyhedron with at most \(d+1\) facets. For \(d\ge3\) there are at most three classes, and three occurs in every such dimension. In dimension two there are at most two, as already proved by Soltan. We additionally prove the full finite/countable classification for all closed pointed solid convex cones, including nonpolyhedral ones: the number of homothety classes of translated self-intersections is one for \(d\) extreme rays of the dual cone, three for \(d+1\), and continuum otherwise. The geometric starting point for the F-simplex classification is Soltan's Theorem 4.1 that finite-class solids are polyhedra; the new arguments use support-offset quotients and a rank-two Gale transform.

## 1. Exact source and statements

V. Soltan, *Boundedly Polyhedral Sets and F-Simplices*, Journal of Convex Analysis 29(3) (2022), 807–826, DOI 10.68381/jca29047, https://journalofconvexanalysis.com/articles/jca29047/jca29047.pdf . The definition of a convex solid (closed, \(d\)-dimensional, contains no lines) is printed p.808. Definition 1.1 and Problem 1.2 on p.809 ask whether a solid is an F-simplex if and only if the solid intersections \(K\cap(x+K)\), \(x\in\mathbb R^d\), belong to at most \(d\) homothety classes. Theorem 4.1 and Corollary 4.12 establish that every F-simplex is a polyhedron expressible as the sum of a simplex and a polyhedral cone. Corollary 5.1 and Theorem 5.3 settle dimensions two and three respectively. The higher-dimensional question is the target here. We use only the polyhedrality implication of Theorem 4.1, exactly as stated.

Soltan's later survey *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), pp.135–171, https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf , Problem 8.6, p.156, asks for all pairs of line-free convex solids whose translated intersections give at most countably many homothety classes. Its square-cone example has exactly three classes. Our second theorem solves the entire self-cone branch, without initially assuming polyhedrality, of this older question; arbitrary nonconical pairs are not claimed classified.

Here directly homothetic sets have the form \(P'=y+\lambda P\), \(\lambda>0\). Even if one also allows inverse homotheties with \(\lambda<0\), each enlarged class merges at most two direct classes. Finiteness or countability is therefore unaffected. Our upper bounds on the number of classes concern direct classes, hence apply in either convention.

**Theorem A.** A convex solid \(K\subset\mathbb R^d\) is an F-simplex iff it is a polyhedron with at most \(d+1\) facets. Such solids have at most three direct homothety classes of solid translated self-intersections, at most two for \(d=2\) and one for \(d=1\). The bound three is attained in every \(d\ge3\). In particular Soltan's Problem 1.2 has an affirmative answer in every dimension.

**Theorem B.** Let \(C\subset\mathbb R^d\) be a closed pointed full-dimensional cone, with apex zero. Write \(D=C^*=\{a:a\cdot z\ge0\ (z\in C)\}\) for the positive dual cone. The family of translated intersections \(C\cap(x+C)\) has exactly one direct homothety class if \(D\) has exactly \(d\) extreme rays, exactly three if it has \(d+1\), and continuum many if it has more than \(d+1\) (finite or infinite). In particular countability is equivalent to \(C\) being polyhedral with at most \(d+1\) facets.

## 2. Support-offset quotient for polyhedra

Write a full-dimensional line-free polyhedron in irredundant facet form
\[
 K=\{z:Az\ge b\},\quad A\in\mathbb R^{N\times d},
\tag{1}
\]
with nonzero inward unit row normals \(a_i\), no two positively proportional. The rows span \(\mathbb R^d\): otherwise a nonzero vector orthogonal to every row yields a line in \(K\). Conversely that rank condition ensures line-freeness. Therefore \(N\ge d\). Let \(P\) be the orthogonal projection in \(\mathbb R^N\) onto \(L=(\operatorname{im}A)^\perp=\ker A^{\mathsf T}\), of dimension \(N-d\). Direct homothety of the sets defined by two offset vectors \(b,b'\), when all listed inequalities in both are facets, is exactly
\[
 P b'=\lambda P b\quad\text{for some }\lambda>0.
\tag{2}
\]
Indeed an actual translation and scaling gives \(b'=Ay+\lambda b\) by the equality of supporting offsets with these facet normals; conversely that offset identity always implies direct homothety, whether or not the inequalities stay irredundant.

For every translation \(x\),
\[
 K\cap(x+K)=\{z:Az\ge b+(Ax)_+\},
\tag{3}
\]
where positive part is taken coordinatewise. For all \(x\) sufficiently close to zero this intersection is full-dimensional and all inequalities remain facets. For each row choose a point in the relative interior of its original facet avoiding the other supporting hyperplanes (strict slack for all other inequalities). A sufficiently small perturbation of the offset admits a nearby point obtained by moving this point in the row-normal direction, now on the perturbed hyperplane and with all other slacks still strict. Thus each perturbed constraint defines a facet. A fixed interior point similarly certifies nonempty interior for small perturbations.

A polyhedron (1) is a translate of a cone if and only if \(P b=0\). The forward implication follows by evaluating all facet offsets at the apex; conversely \(b=Ay\) explicitly gives \(K=y+\{z:Az\ge0\}\). In the line-free case the resulting cone is pointed and full-dimensional.

If \(N=d\), every offset difference is a translation, so all solid intersections are translates of \(K\). If \(N=d+1\), the quotient is one-dimensional and there are at most three possibilities for the positive ray of an offset quotient, counting zero separately. The converse implication of (2), which does not require irredundancy, ensures at most three direct classes for all solid intersections (3), even if some facets disappear. This already proves sufficiency in Theorem A, except the improved two-dimensional count made explicit in §5.

## 3. Nonconical polyhedra with countably many classes

**Lemma 1.** Suppose \(K\) in (1) is not a translate of a cone. If its solid translated self-intersections have at most countably many direct homothety classes, then \(N=d+1\).

Put \(q_0=P b\ne0\). On a sufficiently small connected ball about \(x=0\), every intersection (3) has all \(N\) facets and \(q(x)=P(b+(Ax)_+)\) is nonzero. By (2) the continuous map \(x\mapsto q(x)/|q(x)|\) has countable image. A connected countable subset of a Euclidean space is a singleton: two different points would have a linear projection containing a nontrivial interval by connectedness. Hence \(q(x)\) is a positive multiple of \(q_0\) throughout this ball. Positive homogeneity of \(x\mapsto P(Ax)_+\) then gives
\[
 \operatorname{span}\{P(Ax)_+:x\in\mathbb R^d\}\subset\mathbb R q_0.
\tag{4}
\]

First, there is at most one pair of antipodal rows in \(A\). Such a pair \(a,-a\) defines two opposite supporting hyperplanes whose common width is \(W=-b_a-b_{-a}>0\). In (3), for small \(x\) its width is exactly \(W-|a\cdot x|\), because both inequalities are still facets. As \(q(x)\) is a positive multiple of \(q_0\), (2) says the intersection is directly homothetic to \(K\), with scale \(\lambda(x)>0\). If there were another distinct pair \(a',-a'\), its positive width \(W'\) would force
\[
 1-|a\cdot x|/W=\lambda(x)=1-|a'\cdot x|/W'.
\tag{5}
\]
The directions \(a,a'\) would be nonparallel, so select a small \(x\) annihilated by \(a\) but not by \(a'\), contradiction. Thus at most one antipodal pair occurs.

We claim that under this restriction the left-hand span in (4) equals the entire quotient \(L\). If not, some nonzero \(c\in L\) annihilates it. Then for every \(x\)
\[
 \sum_i c_i(a_i\cdot x)_+=0,\qquad
 \sum_i c_i a_i=0,
 \quad\text{hence}\quad
 \sum_i c_i|a_i\cdot x|=0.
\tag{6}
\]
The functions \(|a_i\cdot x|\) for distinct unoriented unit-normal directions are linearly independent. To see this (when \(d\ge2\)), fix one direction \(a\), choose \(x_0\in a^\perp\) with every other distinct unoriented row nonorthogonal to \(x_0\), possible because a finite union of proper subspaces does not cover \(a^\perp\). Along \(x=x_0+s a\), each other absolute value is linear for small \(s\), while \(|a\cdot x|=|s|\); the jump of the first derivative forces its coefficient to vanish. Repeat for each direction. When \(d=1\) there is just one unoriented direction, so the claim is immediate. Therefore (6) gives \(c_i=0\) on all unpaired rows, and on an antipodal pair \(c_++c_-=0\). There is at most one pair, so the vector condition \(\sum_i c_i a_i=0\) also gives \(c_+=c_-=0\), contradiction.

Consequently \(L=\operatorname{span}\{P(Ax)_+\}\). By (4) its dimension is at most one, and \(q_0\ne0\) makes the dimension exactly one. Thus \(N=d+1\), as asserted. \(\square\)

## 4. The complete cone classification

We use two elementary lemmas.

**Lemma 2 (extreme dual support offsets).** If \(C\) is a closed pointed full-dimensional cone, \(D=C^*\), and the nonzero \(a\in D\) generates an extreme ray, then
\[
 \inf_{z\in C\cap(x+C)} a\cdot z=\max(0,a\cdot x)
 \qquad(x\in\mathbb R^d).
\tag{7}
\]

The primal program on the left is feasible and strictly feasible: choose \(u\in\operatorname{int}C\) and \(R\) large so both \(Ru\) and \(Ru-x\) lie in \(\operatorname{int}C\). It has finite infimum since \(a\in D\). The conic dual is the supremum of \(p\cdot x\) over \(p,q\in D\) with \(p+q=a\). By primal Slater strict feasibility, there is no duality gap. Extremality gives \(p=t a\), \(0\le t\le1\), so the supremum is precisely \(\max(0,a\cdot x)\). This also proves (7) even if the primal infimum need not be attained. Every intersection is a convex solid by strict feasibility, and has recession cone \(C\). \(\square\)

**Lemma 3 (a strictly separable rank-two split).** Choose \(d+2\) distinct extreme rays of a closed pointed full-dimensional cone \(D\), spanning \(\mathbb R^d\). Let their generating vectors be \(a_1,\ldots,a_{d+2}\). There is \(x\in\mathbb R^d\) with exactly two strictly positive values \(a_i\cdot x\), and the other \(d\) strictly negative, such that the \(d\) negative vectors are a basis.

Proof. Normalize the vectors to lie in an affine hyperplane \(a\cdot u=1\), where \(u\in\operatorname{int}D^*\); all scaling factors are positive. The \(d+2\) vectors are the vertices of their convex hull (each is on an extreme ray), with affine dimension \(d-1\). Form the rank-\(d\) matrix \(M=[a_1\ \cdots\ a_{d+2}]\), and choose a matrix \(G\) with two columns forming a basis of \(\ker M\). Its rows \(g_i\in\mathbb R^2\) are Gale vectors and span \(\mathbb R^2\). For any two indices \(i,j\), the complementary \(d\) columns of \(M\) are linearly independent iff the two Gale rows \(g_i,g_j\) are independent: a dependence of the complementary columns is exactly a nonzero kernel vector \(Gv\) with components \(i,j\) zero.

A zero Gale row means that the corresponding column of \(M\) occurs in no linear dependence and is outside the linear span of the other columns. By the affine normalization, its vertex is outside the affine hull of the remaining vertices, making the polytope a pyramid over their convex hull, which is a face. Remove all such pyramid apices, retaining the same two-dimensional dependence space on the reduced columns, with all Gale rows nonzero and still spanning \(\mathbb R^2\). At each removal the remaining convex hull is a face. The final polytope's graph (vertices joined by edges) is connected, a standard fact for convex polytopes. If every edge joined proportional Gale vectors, nonzeroness and connectivity would make all its Gale vectors proportional, contradicting rank two. Thus an edge has endpoints \(i,j\) with independent Gale vectors. That edge is also a face of the original polytope: it is a face of a face. Its complement of \(d\) columns is a basis by the kernel argument.

A supporting affine linear functional exposing this edge has a strict gap from all other finitely many vertices. Shift its threshold between those values to make it positive on the two endpoints and negative on all remaining vertices. Because \(a\cdot u=1\), subtracting a constant from an affine linear functional on this hyperplane is the restriction of an ambient linear functional \(a\mapsto a\cdot x\). This gives the desired strict signs, which persist on an open neighborhood of \(x\). \(\square\)

### Proof of Theorem B

The dual of a closed pointed full-dimensional cone is itself closed, pointed and full-dimensional; its slice \(D\cap\{a:a\cdot u=1\}\) for \(u\in\operatorname{int}C\) is a compact convex body in that hyperplane, of affine dimension \(d-1\). Its extreme points correspond to extreme rays, and they generate the base by their convex hull in finite dimensions. Thus \(D\) has at least \(d\) extreme rays, with finite ray sets giving polyhedral cones.

If there are \(d\) rays, \(C\) is represented by \(d\) independent homogeneous inequalities, so (3) with \(b=0\) gives a single translation class.

If there are \(d+1\) rays, \(D\) is generated by them and \(C\) has \(d+1\) facets. After normalizing to the affine hyperplane, let \(c\ne0\) span \(\ker A^{\mathsf T}\), where \(A\) has these ray generators as rows. Since \(c\cdot A u=\sum_i c_i=0\), the dependence has both positive and negative coefficients. Distinct generators are extreme, so each sign group has at least two indices: otherwise one generator is a positive combination of others, contradicting extremality. Lemma 2 says all the offsets in \(b(x)=(Ax)_+\) are exactly the infima of their corresponding linear functionals, even without assuming all facets active. Hence every direct homothety between translated intersections sends \(c\cdot b(x)\) to a positive scalar multiple. There are at most three classes by (2)'s converse. At \(x=0\) this quotient is zero. For a fixed ray with \(c_i>0\), its normalized vertex is exposed in the finite base polytope; an affine separator can make \(a_i\cdot x>0\) and every other \(a_j\cdot x<0\), so \(c\cdot(Ax)_+>0\). Exposing a ray with \(c_i<0\) gives the negative sign. Thus all three classes are present and distinct.

If there are at least \(d+2\) extreme rays, select \(d+2\) distinct rays spanning \(d\) (choose a basis from the extreme rays and then two more). Normalize, and let \(A\) be this finite row matrix. It has rank \(d\) and quotient \(P\) of dimension two. Lemma 3 supplies a strict sign chamber of \(x\)'s with positive group \(I\) of size two and negative group \(J\) of size \(d\) a basis. On this open chamber, \(b(x)=(Ax)_+=D_I Ax\), where \(D_I\) keeps the coordinates in \(I\) and puts zero elsewhere. The map \(x\mapsto P D_I Ax\) has rank two. Indeed the image of \(D_I A\) is the entire two-coordinate subspace, since its two rows are independent. The intersection of this subspace with \(\operatorname{im}A\) is zero: a vector \(Ay\) supported only in \(I\) has \(A_Jy=0\) and hence \(y=0\). Thus \(P\) is injective on the two-coordinate subspace. The quotient image of the open sign chamber consequently contains a nonempty open subset of a two-dimensional vector space, with continuum many positive rays.

By Lemma 2, the selected offset vector consists of genuine finite support infima of the full, possibly nonpolyhedral, intersections. Under a direct homothety these infima transform by \(b(x')=Ay+\lambda b(x)\), so different positive quotient rays force different homothety classes. This gives continuum many classes, and the parameter space itself has cardinality continuum, so the count is exact. If inverse homotheties are also allowed, every intersection has the same pointed full-dimensional recession cone \(C\), not equal to \(-C\), so inverse homotheties cannot identify any of these sets. This proves Theorem B. \(\square\)

## 5. Exact number of classes for the remaining polyhedra

This section also verifies the bound in every small dimension without importing the earlier classifications.

Let the irredundant system (1) have \(N=d+1\) facets and \(c\ne0\) span \(\ker A^{\mathsf T}\). For any offset \(b'\), the map \(z\mapsto s=Az-b'\) identifies the intersection with the affine slice
\[
 s_i\ge0,\qquad c\cdot s=-q,\qquad q=c\cdot b'.
\tag{8}
\]
Indeed \(s+b'\) lies in \(\operatorname{im}A=c^\perp\) exactly under this equation, and \(A\) has rank \(d\). The intersection is full-dimensional iff some \(s\) satisfies all inequalities strictly. For fixed \(i\), row \(i\) is a facet iff some \(s\) solves (8) with \(s_i=0\) and all other entries strictly positive; sufficient by a small relative open neighborhood in this hyperplane, and necessary by a relative interior facet point avoiding the other distinct supporting planes. This is valid in dimension one as well, for the distinct endpoint constraints.

If all nonzero entries of \(c\) have the same sign, take them positive by orientation. Then full dimension requires \(q<0\). All translated self-intersections which are solid have this one quotient sign, and hence one class. This includes \(d=1,N=2\).

If \(c\) has both signs, no nonzero vector in \(\ker A^{\mathsf T}\) is nonnegative. The standard theorem of alternatives (Gordan) gives \(u\) with \(Au>0\). Hence the recession cone is full-dimensional, and every offset system is strictly feasible by choosing \(z=R u\), \(R\) large. Both mixed-sign cases below have a pointed recession cone (by rank \(d\)), so inverse homothety cannot merge classes.

Suppose each sign group of \(c\) has at least two entries. Then deleting any row leaves at least one positive and one negative coefficient; for any real \(q\) equation (8) admits a vector strict on every remaining coordinate, with \(s_i=0\). Thus every offset system has all \(d+1\) facets active. Also each normalized row \(a_i/(a_i\cdot u)\) is an extreme vertex of their convex hull: a positive combination of other rows equal to \(a_i\) would give a dependence with a singleton sign group, impossible. The scalar \(\phi(x)=c\cdot(Ax)_+\) can therefore attain both signs, by exposing each of a positively and negatively weighted normalized vertex as in §4. Its homogeneity in positive multiples makes it attain every real value. For the translated intersections \(q(x)=q_0+\phi(x)\), \(q_0=c\cdot b\), all three quotient signs occur. Since all facets are active, necessity in (2) shows these are exactly three distinct classes.

Finally suppose one sign group has exactly one member; flip \(c\) if needed so that member \(p\) is positive. The other sign group has at least two indices, since a dependence with exactly one positive and one negative row would make two normals positively proportional, excluded by irredundancy. By (8), row \(p\) defines a facet iff \(q>0\). The original system is irredundant, so \(q_0>0\). The dependence relation \(c_p a_p=\sum_{c_j<0}|c_j|a_j\) gives, via the triangle inequality,
\[
 \phi(x)=c\cdot(Ax)_+=\tfrac12\left(c_p|a_p\cdot x|-\sum_{c_j<0}|c_j||a_j\cdot x|\right)\le0.
\tag{9}
\]
It is strictly negative for some \(x\): choose two distinct negatively weighted rows, which are not positively proportional, and choose \(x\) giving them strictly opposite signs, making the triangle inequality strict. Thus \(q(x)\) attains values of both positive sign and nonpositive sign. For \(q>0\), each remaining row is also a facet by (8), since removing any row other than \(p\) leaves both sign groups. These systems are all directly homothetic to the original polyhedron. For \(q\le0\), row \(p\) is redundant: if all other inequalities hold, the dependence gives
\[
 a_p\cdot z=\frac1{c_p}\sum_{c_j<0}|c_j|a_j\cdot z
 \ge \frac1{c_p}\sum_{c_j<0}|c_j|b'_j
 = b'_p-q/c_p\ge b'_p .
\]
The other \(d\) rows are independent, since the sole dependence includes nonzero \(c_p\). The resulting polyhedron is a translate of the fixed simplicial cone defined by those \(d\) homogeneous constraints. This gives exactly two classes, distinguishable by their number of facets \(d+1\) versus \(d\).

Thus the exact three-class criterion among \(d+1\)-facet polyhedra is that the unique dependence of the facet normals has at least two positive and two negative entries. Such a dependence is impossible for \(d=1\) or \(d=2\), since there are at most three rows. It occurs, for example, for a three-dimensional cone whose dual base is a quadrilateral; in higher dimensions take its product with a simplicial cone of dimension \(d-3\). The product has \(4+(d-3)=d+1\) facets and its sole dependence is the same mixed-sign relation with additional zero coefficients. Thus three is attained in every \(d\ge3\).

## 6. Completion of Problem 1.2

Soltan's published Theorem 4.1 gives a finite-class convex solid's polyhedrality. Write its irredundant facet representation (1). If it is not a translated cone, Lemma 1 gives \(N=d+1\). If it is a translated pointed solid cone, Theorem B gives \(N=d\) or \(d+1\). Conversely, all polyhedra with at most \(d+1\) facets have finitely many classes by §2, with the exact counts in §5. This proves Theorem A. Since the resulting count is at most \(d\) for \(d=1,2\), and at most three for every \(d\ge3\), the answer to the stated equivalence of Problem 1.2 is affirmative in all dimensions, strengthening the proposed bound in dimensions \(d\ge4\).

We also obtain the countable-to-finite implication for arbitrary polyhedral solids (Lemma 1 and Theorem B), and independently for every closed pointed solid cone, without assuming polyhedrality beforehand. We do not assert that countably many classes imply polyhedrality for general nonconical nonpolyhedral solids, nor solve the arbitrary two-solid version of Problem 8.6.


## Final independent audit and prior scope (2027-01-02 04:45 UTC)

The director and three independent cold reviewers reconstructed the complete 22,072-byte mathematics, including the nonconical offset-ridge argument, conic duality and rank-two Gale separator, and all exact class-count cases. Soltan's literal 2022 Problem 1.2, Theorem 4.1, Corollary 4.12, and earlier dimensions two and three were directly inspected, as was Problem 8.6 and its square-cone example in the 2024 survey. Focused current-source queries and the fresh registry gate (WRS 14,045 and AIRR 5,340 title/abstract records, no relevant exact matches) found no higher-dimensional facet classification, and the director's canonical repository tree gate at 04:44 UTC was clear. The new finite-class result relies on the credited polyhedrality theorem; the all-cone countability theorem stands independently. The arbitrary nonconical countability upgrade is treated separately in a companion proof.
