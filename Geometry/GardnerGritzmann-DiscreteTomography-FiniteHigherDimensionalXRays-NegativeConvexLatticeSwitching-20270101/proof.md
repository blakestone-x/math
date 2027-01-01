# Finite higher-dimensional X-rays never determine convex lattice sets: a negative answer to Gardner–Gritzmann (1999), §4.5.1, and sharp multiplicity

## Abstract and source

Given any finite family of proper rational linear subspaces \(E_i\subset\mathbb R^n\) of dimensions at least two, with NO intersection hypothesis, we prove that full-dimensional origin-symmetric convex lattice sets have identical discrete higher-dimensional X-rays in exponentially many mutually inequivalent examples. In a ball of radius \(R\), the maximum logarithmic multiplicity of the identical-data class is of sharp order \(R^{n(n-1)/(n+1)}\), even when all its members are pairwise affinely inequivalent and their scaled convex hulls converge to the Euclidean ball. Separately, for families with pairwise nonzero subspace intersections, we give a deterministic explicit quadratic switching construction. Both results apply to arbitrary finite collections of rational \(k\)-subspaces for \(n/2<k<n\); the counting theorem applies to ALL \(2\le k<n\). This gives the negative answer to the question of Gardner and Gritzmann about two-dimensional lattice X-rays in \(\mathbb Z^3\), printed p. 108, §4.5.1 of *Uniqueness and Complexity in Discrete Tomography*, Chapter 4 of G. T. Herman and A. Kuba (eds.), *Discrete Tomography: Foundations, Algorithms, and Applications* (Birkhäuser, 1999), actual source https://mediatum.ub.tum.de/doc/1369311/1369311.pdf#page=24.

Their section defines the \(k\)-dimensional X-ray of a finite set \(F\) parallel to \(E\) as
\[
 X_EF(T)=|F\cap T|,\qquad T\text{ an affine }k\text{-plane parallel to }E,
\]
and explicitly asks if some finite list of two-dimensional lattice subspaces in \(\mathbb R^3\) determines convex lattice sets. Our result answers this literally and more generally; it does not claim any failure of the classical finite **line**-X-ray uniqueness theorem for convex lattice sets.

The counting proof combines the classical Bárány–Larman integer-hull vertex lower bound and Bárány–Vershik entropy upper bound with an exact common-host vertex-retention lemma. The separate explicit construction uses a quadratic Boolean switching configuration in strictly exposed, rather than merely arbitrary, position. Classical linear subset-sum switching sets need not be in convex position; the quadratic term makes all switching sites strict exposed vertices. A common finite lattice polytope is then truncated separately at its exposed sites so that only the intended single lattice point is removed. Consequently each resulting finite set is lattice-convex exactly, and parity cancellation compares all fibers. The quadratic switching geometry is the same mechanism used in our companion continuous hyperplane X-ray construction, but in this discrete setting no cap geometry or affine volume matching is needed.

## 1. Statement

Call \(E\subset\mathbb R^n\) rational if it is spanned by vectors in \(\mathbb Q^n\), equivalently in \(\mathbb Z^n\). A finite lattice set \(F\subset\mathbb Z^n\) is convex if
\[
 F=\mathbb Z^n\cap\operatorname{conv}F.
\tag{1}
\]
Full dimension means \(\operatorname{conv}F\) has nonempty interior.

**Theorem B (explicit switching).** Let \(n\ge3\), and let \(E_1,\ldots,E_m\) be a finite collection of proper rational subspaces satisfying
\[
 \dim E_i\ge2,\qquad E_i\cap E_j\ne\{0\}\quad(i\ne j).
\tag{2}
\]
There are distinct full-dimensional convex lattice sets \(A,B\subset\mathbb Z^n\) such that for every \(i\) and every affine translate \(y+E_i\),
\[
 |A\cap(y+E_i)|=|B\cap(y+E_i)|.
\tag{3}
\]
They may be chosen with \(A=-A\) and \(B=-B\).

For all \(k>n/2\), two \(k\)-subspaces necessarily intersect nontrivially because their intersection dimension is at least \(2k-n\). Thus (2) covers every finite collection of \(k\)-dimensional lattice X-rays in this range, including all \(k=n-1\) for \(n\ge3\). In particular in dimension three with \(k=2\) the hypothesis imposes no restriction whatsoever on the prescribed subspaces. An empty list is trivial; assume \(m\ge1\) below, dropping repeated subspaces if desired.

## Theorem A. Sharp identical-data multiplicity for every finite collection of higher-dimensional lattice X-rays

Let \(n\ge3\), and let \(\mathcal E=(E_1,\ldots,E_m)\) be any finite collection of proper rational subspaces of \(\mathbb R^n\), each of dimension \(k_i\ge2\). Pairwise intersection conditions are NOT required. Let \(M_\mathcal E(R)\) be the maximum cardinality of a family of full-dimensional, origin-symmetric, pairwise affinely inequivalent convex lattice sets \(F\subset RB^n\) all of which have the same discrete X-rays parallel to every \(E_i\). Here the requirement is that no invertible affine map of \(\mathbb R^n\) carries the convex hull of one member to the convex hull of another; in particular no such map can carry the finite sets themselves to one another. This is stronger than requiring inequivalence only under lattice-preserving affine maps. Then, with
\[
 \alpha_n=\frac{n(n-1)}{n+1}=n-2+\frac{2}{n+1},
\]
there are positive constants \(c_n,C_n\) depending only on \(n\) such that for all sufficiently large \(R\) (the threshold may depend on \(\mathcal E\)),
\[
             c_n R^{\alpha_n}\le \log M_\mathcal E(R)\le C_n R^{\alpha_n}.
\tag{A1}
\]
Every member in the lower-bound family can be chosen with
\[
 (R-\sqrt n-1)B^n\subset\operatorname{conv}F\subset RB^n.
\tag{A2}
\]
In particular no finite prescribed higher-dimensional X-rays of any dimensions \(k\ge2\) determine every convex lattice set. This is the full higher-dimensional negative answer, with the sharp exponential order of its multiplicity. It makes no assertion about ordinary line X-rays or directions chosen as a function of the growing radius \(R\).

### A.1. Common integer hull and independently retainable vertices

Set \(Q_R=\mathbb Z^n\cap RB^n\), \(P_R=\operatorname{conv}Q_R\), and let \(V_R\) be the vertex set of \(P_R\). Then \(Q_R\) is finite, \(P_R\subset RB^n\), each vertex of \(P_R\) belongs to \(Q_R\), and \(Q_R=P_R\cap\mathbb Z^n\) by the two inclusions. The classical primary theorem of I. Bárány and D. G. Larman, *The convex hull of the integer points in a large ball*, Math. Ann. 312 (1998), 167–181, Theorem 1 and Eq. (1.2), actual PDF https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Barany/Baranyrpdcg.pdf , gives
\[
 |V_R|\ge c'_n R^{\alpha_n}
\tag{A3}
\]
for all sufficiently large \(R\), with \(c'_n>0\). Their theorem gives the same two-sided order for every face dimension, not just vertices; only the vertex lower bound is used here.

For each subset \(U\subset V_R\), let
\[
 F_U=(Q_R\setminus V_R)\cup U .
\tag{A4}
\]
Every such \(F_U\) is lattice-convex. To see this directly, \(\operatorname{conv}F_U\subset P_R\), so any lattice point of its convex hull belongs to \(Q_R\). A removed vertex \(v\in V_R\setminus U\) cannot lie in that hull because \(v\) is an extreme point of \(P_R\) and \(F_U\subset P_R\setminus\{v\}\). Thus every lattice point in \(\operatorname{conv}F_U\) belongs to \(F_U\), proving (1). Equivalently each removed vertex could be cut from the common lattice polytope by a shallow halfspace removing exactly that one lattice point, as in the explicit proof below. No assumption that \(U\) itself is a lattice-convex set is made.

For \(R\ge2\), the points \(\pm e_j\) of the standard coordinate basis are not vertices of \(P_R\): e.g. \(e_j\) is the midpoint between \(0\) and \(2e_j\), both in \(Q_R\); likewise the negatives. Thus every \(F_U\) is full-dimensional and contains their crosspolytope. Furthermore for \(R>\sqrt n+1\), any \(x\in(R-\sqrt n-1)B^n\) lies in the convex hull of the integer corners of its coordinate unit cube; each corner \(z\) has \(|z-x|\le\sqrt n\), so \(|z|\le R-1\). Then \(z\pm e_1\) are distinct lattice points in \(RB^n\), hence \(z\), their midpoint, is not an extreme point of \(P_R\). Every such corner belongs to \(Q_R\setminus V_R\), proving (A2) for all \(U\). This also proves the lower-bound families approximate the ball after scaling.

The origin-symmetric \(P_R\) has vertex set partitioned into antipodal pairs, since zero is an interior point for \(R\ge1\). Restrict \(U\) to be a union of whole antipodal pairs. Then \(F_U=-F_U\). Distinct selections give distinct sets by (A4), and there are exactly \(2^{|V_R|/2}\) such choices. By (A3),
\[
       \log\#\{F_U:U=-U\}\ge \frac{\log2}{2}c'_n R^{\alpha_n}.
\tag{A5}
\]

### A.2. Too few possible X-ray arrays

For each rational \(E_i\) of dimension \(k_i\), choose an integer matrix \(A_i\) with \(n-k_i\) linearly independent rows and \(\ker A_i=E_i\). Existence: the orthogonal complement of a rational subspace has a rational basis, and multiplying individual basis rows by common denominators makes them integer without changing the kernel. Two points \(z,z'\) are on the same translated \(E_i\)-fiber precisely when \(A_i z=A_i z'\).

For \(|z|\le R\), each coordinate of \(A_i z\) has absolute value at most \(R\) times the Euclidean norm of its row. The vector \(A_i z\) is integral at lattice points. Therefore the number of distinct translated \(E_i\)-fibers meeting \(Q_R\) is at most
\[
 \prod_{j=1}^{n-k_i}(2R\|\operatorname{row}_j(A_i)\|+1)
 \le C_i R^{n-k_i}\quad(R\ge1),
\tag{A6}
\]
where rounding each interval length down only improves the bound. Fibers missing \(Q_R\) have identically zero counts for every candidate. Each fiber count of any subset of \(Q_R\) is an integer between 0 and \(|Q_R|\le(2R+1)^n\). Hence the total number of possible joint X-ray arrays of all subsets of \(Q_R\) is at most
\[
 \exp\left(\sum_i C_i R^{n-k_i}\log((2R+1)^n+1)\right)
 \le \exp(C_{\mathcal E} R^{n-2}\log R)
\tag{A7}
\]
for \(R\ge2\), because \(k_i\ge2\). The estimate is intentionally for all subsets, not just convex or symmetric ones, so no extra assumptions on the possible arrays are needed. The rational directions are fixed; the constants in (A6) and (A7) may change with them.

By pigeonhole, a single joint X-ray array is realized by at least
\[
 \exp\left(\tfrac{\log2}{2}c'_n R^{\alpha_n}
                       -C_{\mathcal E}R^{n-2}\log R\right)
 \ge \exp(c''_n R^{\alpha_n})
\tag{A8}
\]
distinct origin-symmetric full-dimensional convex lattice sets of form (A4), for all sufficiently large \(R\) depending on \(\mathcal E\). The last inequality uses \(\alpha_n-(n-2)=2/(n+1)>0\), and one can take \(c''_n=(\log2)c'_n/4\). All are near the ball in the sense (A2).

To insist on pairwise *affinely inequivalent* convex hulls, observe that any given affine equivalence class of full-dimensional lattice polytopes has at most \(|Q_R|^{n+1}\) distinct representatives lying in \(RB^n\). Fix any representative and any \(n+1\) affinely independent vertices of that representative. An invertible affine map to a representative in the ball maps each of those to a vertex (hence a member of \(Q_R\)); the ordered images uniquely determine the affine map. This upper bound does not even require the maps to preserve the ambient lattice. Since a convex lattice set is uniquely determined by its own hull, the same bound holds for the convex lattice sets inside each such hull-equivalence class. Dividing the family size (A8) by the polynomial \(|Q_R|^{n+1}\) and taking one set from each class gives the lower bound in (A1), reducing \(c_n\) if necessary. 

### A.3. Sharp upper bound

We bound the number of *all* full-dimensional convex lattice sets in \(RB^n\), without imposing symmetry or equal X-rays. Each such set is determined by its hull, a full-dimensional lattice polytope. Its volume is a positive integer multiple of \(1/n!\), by triangulating into simplices with lattice vertices and using the determinant volume formula. Thus the set of possible volumes, at most \(\kappa_n R^n\), contains \(O_n(R^n)\) numbers. The classical primary I. Bárány and A. M. Vershik, *On the number of convex lattice polytopes*, Geom. Funct. Anal. 2 (1992), 381–393, Theorem 1, actual PDF https://users.renyi.hu/~barany/cikkek/52.pdf , states that the number of lattice-affine equivalence classes of \(n\)-dimensional lattice polytopes of volume \(v\) is at most \(\exp(C'_n v^{(n-1)/(n+1)})\). Their Theorem 4 also bounds the number in a fixed aligned box directly.

At each volume the theorem bounds the number of classes; each lattice-affine class has polynomially many representatives in the ball by the independent-vertex image argument just given (which also applies to this smaller kind of affine maps). Therefore the total number is at most
\[
 O_n(R^n)(2R+1)^{n(n+1)}
                  \exp(C'_n(\kappa_n R^n)^{(n-1)/(n+1)})
 \le \exp(C_n R^{\alpha_n})
\tag{A9}
\]
for \(R\ge2\), increasing \(C_n\) as needed. This proves the upper bound in (A1) and shows the exponent is sharp. The classical counting theorem is not new; the present application is that a **single exact higher-dimensional X-ray data array** already has the largest possible exponential order of multiplicity.

In contrast, for ordinary line X-rays one would have \(R^{n-1}\) rather than \(R^{n-2}\) in (A7); that dominates \(R^{\alpha_n}\). The proof says nothing about line-X-ray nonuniqueness and is consistent with finite fixed line directions determining every convex lattice set in known cases. Nor does it assert the same lower bound when the directions may grow in size with \(R\): (A6) uses the fixed integer matrices and their fixed constants. The theorem is exactly the fixed finite directions regime posed in the 1999 question.

## 2. A rational exposed switching lemma

Choose a rational linear covector \(B_0\) nonzero on each \(E_i\) and on every pair intersection \(E_i\cap E_j\). Each requirement of vanishing identically on a specified nonzero subspace excludes a proper linear subspace of possible covectors, and the finite union of these cannot cover \(\mathbb R^n\); rational covectors are dense, so a rational choice exists. Then choose a rational covector \(A_0\) such that its restriction to each \(E_i\) is not proportional to \(B_0|_{E_i}\). For a fixed \(E_i\) this excludes a proper linear subspace of covectors, since \(\dim E_i\ge2\) and restriction of ambient covectors onto \(E_i^*\) is surjective. A rational choice again exists.

Let \(\lambda_i=2^i\), \(1\le i\le m\). Choose rational vectors \(w_i\in E_i\) with
\[
 B_0(w_i)=0,\qquad A_0(w_i)=\lambda_i .
\tag{4}
\]
The restrictions are independent, so the corresponding rational linear equations have a rational solution. For each \(i<j\), choose a rational vector \(q_{ij}\in E_i\cap E_j\) such that
\[
 B_0(q_{ij})=-\lambda_i\lambda_j .
\tag{5}
\]
This is possible by nonvanishing of \(B_0\) on the intersection and rationality of the subspaces (their intersection has a rational basis by Gaussian elimination). Finally choose rational \(q_0\) satisfying
\(B_0(q_0)=-\frac12\sum_i\lambda_i^2\).

For each sign vector \(\sigma\in\{-1,1\}^m\), set
\[
 x_\sigma=\sum_i\sigma_i\lambda_i,\quad
 W_\sigma=\sum_i\sigma_i w_i,\quad
 Q_\sigma=q_0+\sum_{i<j}\sigma_i\sigma_j q_{ij}.
\]
For small positive rational \(t\), let
\[
 p_\sigma=t W_\sigma+t^2Q_\sigma,\qquad
 N_\sigma=B_0+t x_\sigma A_0 .
\tag{6}
\]
Write \(\sigma^{(i)}\) for the sign vector with its \(i\)-th entry reversed. The flip changes the linear term only by a multiple of \(w_i\in E_i\), and the changed quadratic terms each belong to \(E_i\). Hence
\[
 p_{\sigma^{(i)}}-p_\sigma\in E_i.
\tag{7}
\]
In particular they lie on the same affine \(E_i\)-fiber. All \(x_\sigma\) are distinct: after dividing the difference of two sign sums by two, its largest nonzero power of two exceeds the sum of all smaller powers. 

The exact quadratic correction gives
\[
 B_0(p_\sigma)=-\frac{t^2}{2}x_\sigma^2,\qquad
 A_0(p_\sigma)=t x_\sigma+t^2 A_0(Q_\sigma).
\]
Consequently, for \(\tau\ne\sigma\),
\[
 \begin{aligned}
 N_\sigma(p_\tau-p_\sigma)
 &=-\tfrac{t^2}{2}(x_\tau^2-x_\sigma^2)
       +t^2x_\sigma(x_\tau-x_\sigma)
       +t^3x_\sigma A_0(Q_\tau-Q_\sigma)\\
 &=-\frac{t^2}{2}(x_\tau-x_\sigma)^2
       +t^3x_\sigma A_0(Q_\tau-Q_\sigma).
 \end{aligned}
\tag{8}
\]
The leading coefficient is strictly negative, and the remainder coefficient is fixed for each pair. Finiteness of the ordered pairs implies that for a sufficiently small positive rational \(t\) all inequalities
\[
 N_\sigma(p_\tau)<N_\sigma(p_\sigma)\quad(\tau\ne\sigma)
\tag{9}
\]
hold simultaneously. This gives a strictly exposing covector \(N_\sigma\) for every site and proves the sites are distinct. In particular every site is an exposed vertex of their convex hull, even though there may be exponentially many sites in a fixed ambient dimension. No assumption of general position of the prescribed subspaces was used.

## 3. From exposed rational sites to full-dimensional lattice-convex sets

Here we first give the non-symmetric construction; the symmetric refinement follows from the same argument.

All sites are rational. Their average \(p_* = 2^{-m}\sum_\sigma p_\sigma\) is strictly below each of their exposing hyperplanes:
\[
 N_\sigma(p_*)<N_\sigma(p_\sigma)
\]
because there are at least two sites and (9) holds for all other sites. Thus an open ball about \(p_*\) lies in the simultaneous strict halfspaces \(\{N_\sigma(x)<N_\sigma(p_\sigma)\}\). Choose a rational full-dimensional simplex \(S_0\) contained in that open ball (rational points are dense). Put
\[
 P_0=\operatorname{conv}\big(\{p_\sigma\}_\sigma\cup S_0\big).
\]
Then every \(p_\sigma\) is the unique maximizer of \(N_\sigma\) on \(P_0\), since all other listed points are strictly below. The simplex gives \(P_0\) nonempty interior even if the switching sites themselves lie in a lower-dimensional affine space.

Choose a positive integer \(L\) clearing all denominators of the sites and the vertices of \(S_0\). The lattice polytope \(P=LP_0\) contains integer sites \(a_\sigma=Lp_\sigma\) as strict exposed vertices, and a full-dimensional lattice simplex \(LS_0\) disjoint from the sites. The switch property persists:
\[
 a_{\sigma^{(i)}}-a_\sigma\in E_i.
\tag{10}
\]
Let \(Q=P\cap\mathbb Z^n\), a finite set. For each site, let
\[
 M_\sigma=\max\{N_\sigma(z):z\in Q\setminus\{a_\sigma\}\}.
\]
This set is nonempty because it contains all other sites and the simplex vertices. Maximality in (9) on the full enlarged polytope proves
\(M_\sigma<N_\sigma(a_\sigma)\). Choose a rational threshold \(\theta_\sigma\) strictly between them and define the closed halfspace
\(H_\sigma=\{x:N_\sigma(x)\le\theta_\sigma\}\).
Then cutting \(P\) by \(H_\sigma\) removes exactly the single intended lattice point \(a_\sigma\), while every other lattice point of \(P\) remains. No bound on the *continuous* volume of the deleted tip is needed.

Put \(\chi(\sigma)=\prod_i\sigma_i\), and define
\[
 A=Q\setminus\{a_\sigma:\chi(\sigma)=-1\},\qquad
 B=Q\setminus\{a_\sigma:\chi(\sigma)=+1\}.
\tag{11}
\]
These are convex lattice sets in the exact sense (1). Indeed
\[
 A=\mathbb Z^n\cap\Big(P\cap\bigcap_{\chi(\sigma)=-1}H_\sigma\Big),
\]
and the set in parentheses is convex. Therefore it contains \(\operatorname{conv}A\), so \(\mathbb Z^n\cap\operatorname{conv}A\subset A\); the reverse inclusion is tautological. The same proof works for \(B\). Both sets still contain every vertex of the full-dimensional lattice simplex \(LS_0\), hence are full-dimensional. They are distinct because the switching sites are all distinct and both parity classes are nonempty. 

For each \(i\) and any translate \(y+E_i\), the difference in counts is
\[
 |A\cap(y+E_i)|-|B\cap(y+E_i)|
   =\sum_\sigma\chi(\sigma){\bf1}_{\{a_\sigma\in y+E_i\}} .
\]
Pair \(\sigma\) with \(\sigma^{(i)}\). The parities are opposite, and their membership indicators are identical because (10) says the site difference belongs to \(E_i\). Every sum therefore vanishes, proving (3) for every fiber, including fibers containing sites or boundary lattice points.

Notice the truncations are only used to prove lattice convexity. The resulting lattice sets contain all common ambient lattice points outside the prescribed switching sites, not merely the site sets themselves. It would not be sufficient simply to take the convex hull of the two parity site classes, because extra lattice points of those two hulls could have different X-rays. The common-host cut argument avoids exactly this issue.

## 4. Origin-symmetry, same data for arbitrarily many pairs

To obtain symmetric sets, make the preceding \(t>0\) small enough that \(N_\sigma(e)>0\) for all \(\sigma\), for a rational vector \(e\) with \(B_0(e)>0\). Such an \(e\) exists; by (6) \(N_\sigma(e)\to B_0(e)>0\) uniformly over the finite sign list. Choose a large positive rational \(R\), and take the two clusters
\[
 p_{\sigma,+}=Re+p_\sigma,\qquad
 p_{\sigma,-}=-p_{\sigma,+},\qquad
 N_{\sigma,+}=N_\sigma,\quad N_{\sigma,-}=-N_\sigma.
\]
Each site remains strictly exposed relative to the other sites in its own cluster by translation or reflection. Every positive-cluster normal also strictly exposes its own site relative to every negative-cluster site for all sufficiently large \(R\), since the difference in normal evaluation contains the dominating term \(2R N_\sigma(e)>0\). The reflected inequalities follow by symmetry. Thus all sites in both clusters are distinct and strictly exposed by the displayed normals, and zero is strictly below each supporting hyperplane (also follows from averaging all the sites, which is zero). 

Choose a small full-dimensional rational origin-symmetric crosspolytope \(S_0\) around zero strictly below all these hyperplanes. Enlarge the convex hull by \(S_0\), scale to clear denominators as in Section 3, and truncate each site with an exposing threshold cutting only that one lattice point. Giving both reflected copies the same parity makes the removed sets origin-symmetric. The common lattice-host set is symmetric as well, so the two resulting sets are origin-symmetric, full-dimensional and distinct. The switching identity (10) holds inside each cluster by translation and reflection, so parity cancellation applies independently in both clusters and yields exactly (3).

An optional amplification is that the number of distinct convex lattice sets with exactly the same data is unbounded for a fixed prescribed family of beams. Indeed one may take any finite number \(M\) of disjoint switching gadgets as in Section 2 with distinct rational choices of exposing center normals \(B_0^{(j)}\), and translate their centers onto distinct points of a common strictly convex sphere (rational approximations suffice). More explicitly, choose distinct rational unit vectors \(c_j\) with each \(c_j\) nonzero on every pair intersection and every \(E_i\), possible by the same finite avoidance as above; take \(B_0^{(j)}=c_j\cdot x\). Choose \(A_0^{(j)}\) and all rational switching data independently, and translate the \(j\)-th gadget by \(c_j\). As each \(t_j\downarrow0\), its site normals tend to \(c_j\), and sites tend to \(c_j\). For \(j\ne l\), \(c_j\cdot(c_l-c_j)<0\), so all cross-cluster exposing inequalities hold for sufficiently small positive rational parameters \(t_j\), while internal strict exposure is ensured by (8) independently. Finiteness gives simultaneous choices. Enlarge with a rational simplex near the average site (strictly below every site hyperplane), scale, and apply the same single-point truncations. Independently retain one of the two parity classes in each gadget. Each gadget's changing site collection has identically zero X-ray differences by the same-pair argument. Thus all \(2^M\) resulting full-dimensional convex lattice sets have the same X-rays, are distinct because their sites are disjoint, and remain convex by the exact common-host truncations. The basic two-set theorem does not need this amplification.

## 5. Prior and scope

* R. J. Gardner and P. Gritzmann, *Uniqueness and Complexity in Discrete Tomography*, in G. T. Herman and A. Kuba (eds.), *Discrete Tomography: Foundations, Algorithms, and Applications*, Chapter 4, Birkhäuser 1999, §4.5.1, printed p. 108. Actual chapter PDF indexed at https://mediatum.ub.tum.de/doc/1369311/1369311.pdf#page=24. Their precise question is for finite subsets of the rational two-subspaces in dimension three and convex lattice sets. Theorem A gives a negative answer, with arbitrary \(n\) and all \(2\le k<n\). Theorem B additionally gives an explicit exposed switching construction for pairwise nontrivial intersections. 
* I. Bárány and D. G. Larman (1998), integer convex hull of an Euclidean ball, Theorem 1, and I. Bárány and A. M. Vershik (1992), lattice-polytope counting, Theorem 1, are the classical independent inputs for the sharp exponent in Theorem A. Counting lattice polytopes via subsets of extreme vertices is also classical. The new use is comparison against the cardinality of higher-dimensional X-ray data arrays (A7) and exponential multiplicity of a single exact array. We do not claim first lattice-polytope entropy bounds.
* Classical discrete switching components, including subset-sum parity cancellations, are not new. See the same book's Chapter 2 (Fishburn–Shepp), and the classical discrete tomography literature. Our step (8) makes all switching points exposed, which allows exact single-lattice-point truncations of a common convex host, a property not supplied by the standard linear construction.
* R. J. Gardner and P. Gritzmann, *Discrete tomography: determination of finite sets by X-rays*, Trans. Amer. Math. Soc. 349 (1997), 2271–2295, establishes for ordinary line X-rays prescribed directions determining convex lattice sets in the appropriate scopes. It is distinct from the \(k\ge2\) question. The hypotheses (2) explicitly exclude arbitrary finite families of distinct one-dimensional beams.
* Companion continuous result: the quadratic strict exposure and differently oriented measure-preserving sheared-cap construction for finite continuous hyperplane X-rays appears in our accompanying Gardner manuscript, immutable main commit [6949dbc2ea50e14fedbc5d67a9d891501f1ff7a9](https://github.com/blakestone-x/math/tree/6949dbc2ea50e14fedbc5d67a9d891501f1ff7a9/Geometry/Gardner-FiniteHyperplaneXRays-NegativeAllDimensions-ConvexQuadraticSwitchingShearedCaps-20270101), `paper.pdf`. The current discrete proof is self-contained and does not use its continuous gluing, smoothing, or affine map.
* Current targeted independent searches found no exact fixed finite higher-dimensional X-ray nonuniqueness/vertex counting transfer. Adjacent antecedents include bounded-grid discrete tomography with directions chosen depending on the grid, classical line-X-ray switching/components, and ARR-2026-40F2JGWPWE9PR905 on planar convex versus measurable/nonconvex ridge-function switching; these do not establish the fixed finite higher-dimensional conclusion. Live WRS 14,045 and AIRR 5,298 title/abstract broad X-ray aliases yielded no exact result beyond these adjacent scopes. The actual printed Gardner–Gritzmann 1999 §4.5.1 p. 108 source and the actual Bárány–Larman 1998 Thm1 Eq(1.2) and Bárány–Vershik 1992 Thm1 primary sources were directly checked independently. Fresh own canonical tree at 6949dbc2ea50e14fedbc5d67a9d891501f1ff7a9 had the continuous companion but no Gardner–Gritzmann or discrete higher X-ray alias. No external peer-review status is claimed. No first claim of switching among arbitrary *nonconvex* finite sets, nor of ordinary line-X-ray nonuniqueness, is made. The explicit switching construction requires (2); the general higher-dimensional nonuniqueness theorem has no pairwise intersection hypothesis.

## Verification receipt

The explicit rational switching and lattice-host truncation theorem (15,708 mathematical-body bytes before its counting addition) was independently cold reconstructed by the prior, comb and discovery lanes, all HARD; parent cold checked the integrated version. The integrated 26,507-byte version including Theorem A was independently cold reconstructed by the parent and all three peers; HARD. Checks include the rational subspace linear equations and exact quadratic exposure, denominator scaling and preserving lattice convexity by single-vertex cuts, all-fiber parity, symmetric and multiple-site clusters, Bárány–Larman exponent and origin-symmetric vertex subset retention, inner-ball cube-corner proof, integer quotient X-ray array count, affine-equivalence polynomial representative bound and sharp upper via the Bárány–Vershik lattice-polytope theorem. The final changes after this audit are source pins and editorial receipts only.
