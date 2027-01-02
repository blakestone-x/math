# The reflection-group threshold for local finite-harmonic line X-ray tomography

January 2, 2027. An exact all-dimensional local criterion and sharp rank-three direction counts in the finite-spectrum setting.

## 1. Problem and results

For a convex body \(K\subset\mathbb R^n\), \(n\ge2\), a unit vector \(u\), and an offset \(p\in u^\perp\), the ordinary parallel **line X-ray** is
\[
 X_uK(p)=\mathcal H^1(K\cap(p+\mathbb R u)).
\]
This is a chord length, not a hyperplane section volume or a projection brightness. We treat unoriented distinct directions, so \(u\) and \(-u\) give the same direction.

Let \(\mathcal U\) be a nonempty finite set of such directions. For each direction choose any unit representative \(u\), and let \(s_u x=x-2(u\cdot x)u\) be reflection in \(u^\perp\). Write
\[
                       \Gamma=\langle s_u:u\in\mathcal U\rangle\subset O(n).
\]
If \(\Gamma\) is finite let \(r(\Gamma)\) be the number of distinct reflecting hyperplanes of all reflections in \(\Gamma\), not merely the generators. Define \(r(\Gamma)=+\infty\) if the group is infinite.

A spherical polynomial of degree at most \(D\) is a real function on \(S^{n-1}\) with spherical harmonics of degrees \(0,\ldots,D\) only. Consider either of the following local finite-dimensional classes near the unit ball:
* bodies with radial function \(\rho=1+f\), \(f\) a spherical polynomial of degree at most \(D\);
* bodies with support function \(h=1+f\) in the same band.

The parameter norm may be any norm on this finite-dimensional space. In a sufficiently small neighborhood all such positive radial or support functions indeed give strongly convex bodies with the origin in the interior.

**Theorem 1 (exact finite-band local criterion).** For either parameterization and every \(D\ge0\):
1. If \(D<r(\Gamma)\), there is a neighborhood of the unit ball in the indicated band on which the \(\mathcal U\)-line X-rays determine the body uniquely. A finite subset of nontangent line offsets, \(|p|<1/2\), suffices; for some constants \(c,C>0\) and this neighborhood the finite measurement vector is bi-Lipschitz in the coefficient parameter norm.
2. If \(r(\Gamma)\le D\), there are distinct strongly convex bodies arbitrarily close to the unit ball in the indicated band with **identical full line X-rays in every direction of \(\mathcal U\)**. The examples can be taken as explicit opposite perturbations of the support function, or of the radial function. Thus no such neighborhood is injective, even using all offsets.

The criterion is valid in every ambient dimension, including cases when the directions fail to span the ambient space. It involves no assumption that an infinite reflection group is dense in an ambient rotation group.

For three dimensions call the directions in general position if no three are coplanar, with the condition interpreted vacuously for sets of one or two distinct directions. Define \(N(D)\) as the least positive integer \(N\) such that **every** set of \(N\) distinct directions in general position has local injectivity at the unit ball for the degree-\(D\) radial or support class. The neighborhood and measurements may depend on the direction set.

**Theorem 2 (sharp universal rank-three thresholds).**
\[
 N(D)=
 \begin{cases}
 1,&D=0,\\
 2,&D=1,\\
 3,&D=2,\\
 4,&3\le D\le5,\\
 5,&6\le D\le14,\\
 7,&D\ge15 .
 \end{cases}
 \tag{1}
\]
For every smaller count, examples of noninjective general-position direction sets exist, and for each displayed threshold all sets of that size satisfy the local criterion. In particular, for every \(D\ge15\), seven is the exact universal local number. Six genuinely general-position reflections of the icosahedral reflection group give the sharp obstruction.

This is a **local finite-spectrum** result about Gardner's old Problem 2.1, which asks whether every convex body in \(\mathbb R^3\) is determined by line X-rays in any set of seven directions with no three coplanar. The actual author talk *Unsolved Problems I* (AIM workshop 2013, slide 9) states this question verbatim, https://aimath.org/pastworkshops/talks/gardner_richard.pdf#page=9 ; Gardner's latest *Geometric Tomography, Second Edition, Corrections and Update*, v3.0, September 14, 2026, printed p.1, says Problem 2.1 remains untouched, despite appearing as Question 1 of his 1995 Notices article. We do not claim to solve the unrestricted Problem 2.1 or global reconstruction of arbitrary bodies. It is distinct from the book's hyperplane X-ray questions and from determination of a single known ellipsoid among competitors.

## 2. Linearization of the ordinary line X-ray

Fix \(u\in\mathcal U\) and \(p\in u^\perp\) with \(|p|<1/2\). Let
\[
        z=\sqrt{1-|p|^2},\qquad w_+=p+zu,\qquad w_-=p-zu=s_u w_+ .
\]
These are the two unit-sphere chord endpoints. For a radial perturbation \(\rho_\varepsilon(w)=1+\varepsilon f(w)\), the endpoint parameters \(t_\pm(\varepsilon)\) solve
\[
 |p+t u|-\rho_\varepsilon\big((p+t u)/|p+t u|\big)=0 .
 \tag{2}
\]
At \(\varepsilon=0,t=\pm z\) the derivative of the left side in \(t\) is \(\pm z\ne0\). In a small finite-dimensional neighborhood these equations give the two boundary endpoints smoothly as functions of the coefficients, by the ordinary implicit-function theorem. They are the actual endpoints since the body is convex, the base point \(p\) lies in its interior for sufficiently small perturbations, and the two roots remain opposite and on the boundary. Implicit differentiation at zero yields
\[
          t_+'(0)=f(w_+)/z,\qquad
          t_-'(0)=-f(w_-)/z .
\]
Hence the linearized chord-length measurement is
\[
                D X_u|_{B}[f](p)
                        =\frac{f(w_+)+f(s_u w_+)}{z}.
 \tag{3}
\]

For the support perturbation \(h_\varepsilon(w)=1+\varepsilon f(w)\), the support parametrization gives the boundary point with normal \(\nu\):
\[
                       x=h_\varepsilon(\nu)\nu+\nabla_S h_\varepsilon(\nu).
\]
For a small coefficient neighborhood the curvature matrix \(\nabla_S^2 h+hI\) is positive definite and the boundary is smooth. Taking \(w=x/|x|\) gives a smooth sphere map equal to the identity at the ball. The inverse normal map is locally smooth jointly in \(w\) and the finite-dimensional coefficients, by the implicit-function theorem; compactness of the sphere and strict convexity give a unique inverse in a whole neighborhood. In particular the radial boundary function is smooth in these parameters, and its expansion at the ball is
\[
                      \rho_\varepsilon(w)=1+\varepsilon f(w)+O(\varepsilon^2).
\]
Indeed \(w=\nu+\varepsilon\nabla f(\nu)+O(\varepsilon^2)\), while \(|x|=1+\varepsilon f(\nu)+O(\varepsilon^2)\). Thus the differential of the support-to-radial map at the ball is the identity. The chain rule gives exactly (3) in the support parameterization, as well.

We record why the parameters being used really yield convex bodies for a sufficiently small coefficient neighborhood, also for the radial parameterization. For \(h\) sufficiently \(C^2\)-close to one, its degree-one homogeneous extension is convex: its Hessian restricted to tangent vectors is a positive multiple of \(\nabla_S^2h+hI\), and the radial row/column are zero by homogeneity. Along lines through the origin the two linear slopes are ordered since \(h(w)+h(-w)>0\). Thus it is a finite sublinear function and is the support of a compact convex body, which contains a small centered ball by \(h>0\); positive curvature gives the asserted strong convexity. For \(\rho\) sufficiently \(C^2\)-close to one and positive, the same argument applies to the homogeneous gauge \(x\mapsto |x|/\rho(x/|x|)\), because its spherical reciprocal is \(C^2\)-close to one. Its unit sublevel body is compact, convex and strongly curved, with radial boundary \(\rho\). On any fixed polynomial band small coefficient norm implies the required \(C^2\) smallness. Thus the parameter neighborhoods may be taken to be genuine full neighborhoods in the vector space of polynomial perturbations.

Suppose now that (3) vanishes for every \(u\in\mathcal U\) and all offsets \(|p|<1/2\). The points \(w_+\) cover a nonempty open cap of the sphere. Therefore
\[
                        f(s_u w)=-f(w)
                  \qquad (w\in S^{n-1},\ u\in\mathcal U),
 \tag{4}
\]
because the left-plus-right sum is a spherical polynomial, hence real analytic on the connected sphere, and vanishes on that open cap. Conversely (4) plainly forces every linearized measurement (3) to vanish. We have identified the kernel in either parameterization exactly as the sign-character subspace for the reflection group:
\[
                        f(\gamma w)=\det(\gamma) f(w)
                            \qquad(\gamma\in\Gamma).
 \tag{5}
\]
The equivalence follows by multiplying the generator signs; determinants ensure that the sign is independent of a word representing \(\gamma\).

## 3. The minimum harmonic degree of a sign character

Every orthogonal transformation preserves each harmonic degree. Consequently each homogeneous harmonic component of a polynomial satisfying (5) is itself sign-equivariant as a polynomial on the ambient space (first on the sphere by harmonic decomposition, then everywhere by homogeneity). We will compute its minimum possible nonzero degree.

### 3.1. Infinite group

Let \(W=\operatorname{span}\{u:u\in\mathcal U\}\). Every generator acts as the identity on \(W^\perp\), and the group acts orthogonally on \(W\). Consider the set of hyperplanes of conjugates \(\gamma s_u\gamma^{-1}\) for all generators and all \(\gamma\in\Gamma\). If this set were finite, \(\Gamma\) would act by a permutation of this finite set. Any element in the kernel of that permutation action preserves the normal line of every one of these hyperplanes. In particular it preserves all the original normal lines, among which one may choose a basis of \(W\). Orthogonality implies it acts on each selected basis vector by a sign; at most \(2^{\dim W}\) such actions on \(W\) are possible, and it is the identity on \(W^\perp\). The kernel of the finite permutation homomorphism would thus be finite, making \(\Gamma\) finite. Contradiction.

So if \(\Gamma\) is infinite, it contains infinitely many distinct reflecting hyperplanes, even among conjugates of the original generators. Any sign-equivariant homogeneous harmonic polynomial \(P\) vanishes on each such mirror, since reflection fixes its points and has determinant \(-1\). An ambient polynomial vanishing on a real linear hyperplane is divisible by its defining linear form (choose coordinates sending that hyperplane to the last-coordinate zero and look at the constant term in that coordinate). Distinct hyperplanes give nonassociate irreducible linear factors. A nonzero polynomial cannot have arbitrarily many such distinct factors. Hence the sign-equivariant polynomial space is zero in every finite degree if \(\Gamma\) is infinite. This does not require a classification of compact infinite subgroups.

### 3.2. Finite group: the mirror discriminant

If \(\Gamma\) is finite, let its \(r=r(\Gamma)\) reflecting hyperplanes be \(H_1,\ldots,H_r\). Choose a unit normal vector \(a_j\) to each, and define the nonzero homogeneous polynomial
\[
                       \Delta(x)=\prod_{j=1}^r(a_j\cdot x).
 \tag{6}
\]
Conjugation by an element of \(\Gamma\) permutes all its reflection hyperplanes, so orthogonality gives \(\Delta(\gamma x)=\pm\Delta(x)\) with a sign depending only on \(\gamma\). This sign is \(-1\) at every reflection in \(\Gamma\). To verify that assertion, take a point on its mirror which lies on no other mirror; such a point exists since a finite union of proper linear subspaces of that mirror cannot cover it (in dimension \(n\ge2\), distinct mirror intersections are proper). Near this point, reflection reverses the sign of just the one simple vanishing linear factor in (6), while all other factors remain nonzero with unchanged signs by continuity. Thus the ratio of the two polynomials is \(-1\). The generators are reflections, so (6) satisfies
\[
                      \Delta(\gamma x)=\det(\gamma)\Delta(x).
 \tag{7}
\]
Every sign-equivariant polynomial vanishes on all \(r\) mirrors by (5) and is divisible by their \(r\) distinct linear equations. It is therefore divisible by \(\Delta\); in particular its degree, if nonzero, is at least \(r\).

Moreover \(\Delta\) is harmonic. For \(r<2\) its Laplacian is automatically zero. For \(r\ge2\), the ambient Laplacian commutes with every orthogonal transformation, so \(\Delta_{\mathbb R^n}\Delta\) (the Laplacian of the polynomial denoted \(\Delta\)) is sign-equivariant by (7), and if nonzero would be homogeneous of degree \(r-2<r\). The preceding divisibility excludes this. Thus (6) itself is a nonzero homogeneous harmonic polynomial of degree exactly \(r\). Its restriction to the sphere is nonzero by homogeneity. This proves that the minimum possible nonzero sign harmonic degree is exactly \(r\), and no additional assumptions on crystallographic root systems or spanning of the ambient space are needed.

Equations (3)–(7) establish:
\[
  \ker(DX_{\mathcal U}|_B\text{ on degree }\le D)
                   =\{0\}\quad\Longleftrightarrow\quad D<r(\Gamma).
 \tag{8}
\]

## 4. From the infinitesimal result to actual local recovery and sharp counterexamples

Suppose first that \(D<r(\Gamma)\). The coefficient space \(E_D\) of real spherical polynomials of degree at most \(D\) is finite-dimensional. The linear functionals (3), as \(u\) ranges over \(\mathcal U\) and \(|p|<1/2\), have common kernel zero by (8). A finite subcollection also has common kernel zero: while the common kernel of the subcollection selected so far is nonzero, choose a nonzero vector in it and one of the family functionals not vanishing at that vector. The new functional strictly lowers the remaining kernel dimension. This procedure ends after at most \(\dim E_D\) choices. Thus a finite list of actual nontangent line measurements has injective derivative \(L\) at the ball.

Let \(T\) be the vector of these chosen line X-ray values in the radial or support parameter \(f\). The implicit-function reasoning of Section 2 shows that \(T\) is \(C^1\) near zero in \(E_D\). Pick any norm on \(E_D\) and Euclidean norm on the measurement space. Since \(L\) is injective in finite dimensions, there exists \(a>0\) such that \(\|Lx\|\ge a\|x\|\) for all vectors \(x\). By continuity of \(DT\), choose a small convex coefficient ball about zero on which \(\|DT(f)-L\|\le a/2\) in operator norm. For two parameters \(f,g\) from that ball, integration of the differential along their segment gives
\[
 \begin{split}
 \|T(f)-T(g)-L(f-g)\|
          &\le (a/2)\|f-g\|,\\
 (a/2)\|f-g\| \le \|T(f)-T(g)\|
          &\le (\|L\|+a/2)\|f-g\|.
 \end{split}
 \tag{9}
\]
Every intermediate point is in the same small genuine convex-body parameter neighborhood. This proves the claimed finite-measurement local uniqueness and bi-Lipschitz stability, not just linearized injectivity.

Conversely, let \(\Gamma\) be finite with \(r\le D\), and use the harmonic polynomial (6) restricted to the sphere. Take either support functions
\[
                           h_\pm(w)=1\pm\varepsilon\Delta(w)
 \tag{10}
\]
or radial functions \(\rho_\pm(w)=1\pm\varepsilon\Delta(w)\), where \(\varepsilon>0\) is arbitrarily small. Section 2 ensures these are genuine smooth strongly convex bodies of the prescribed band for all sufficiently small \(\varepsilon\); they are distinct since \(\Delta\ne0\). In either parameterization, (7) implies
\[
                              s_u K_+=K_-\quad(u\in\mathcal U).
\]
Reflection in \(u^\perp\) preserves each line \(p+\mathbb R u\) setwise and reverses only its line parameter. Chord lengths on that very line are preserved. Hence \(X_u K_+(p)=X_u K_-(p)\) for every offset \(p\in u^\perp\), including those where a section is empty or tangent. This is exact nonuniqueness of full line X-rays, not a differential counterexample or just an approximate equality. Sending \(\varepsilon\to0\) gives failure in every coefficient neighborhood of the ball. This completes Theorem 1.

## 5. Exact finite reflection-group geometry in three dimensions

We use the classical classification of finite real reflection groups of ranks at most three: in rank one \(A_1\); in rank two a dihedral group \(I_2(q)\) (including \(A_1^2=I_2(2)\)); in irreducible rank three \(A_3,B_3,H_3\); all reducible cases are orthogonal products of these smaller groups. Their reflection counts in rank three are respectively \(6,9,15\) in the irreducible cases, as the explicit root lines described below show. The finite classification is classical Coxeter theory; we do not prove it as new. For completeness, its implication here uses only the normal-line arrangements, up to common orthogonal change of coordinates. Standard root-system references are recorded in Section 7.

A set of nonzero unoriented lines in \(\mathbb R^3\) in which no three are coplanar will be called a cap for the next elementary counting arguments. Any reducible rank-three reflection arrangement has all but possibly one of its lines in a fixed two-plane, together with at most the perpendicular axis. Therefore a cap in it has size at most three. A rank-two group acting with the third direction fixed has cap size at most two; the rank-one case has only one line. These bounds are immediate from the orthogonal product form.

### 5.1. Type \(A_3\)

Realize the six root lines \(e_i-e_j\), \(1\le i<j\le4\), in the three-dimensional subspace of \(\mathbb R^4\) with coordinate sum zero. Associate each line with an edge of \(K_4\). A triple of distinct root lines is linearly dependent if and only if the three edges form a triangle. Indeed a cycle gives a telescoping linear relation; a forest gives independence by successively examining a leaf coordinate. Distinct three-edge subsets are either forests or triangles. Therefore a cap corresponds exactly to a triangle-free edge set of \(K_4\), whose maximum size is four (the elementary four-vertex case of Mantel's theorem). A four-cycle realizes it and generates all of \(A_3\) (the edge transpositions of a connected graph generate all four-point permutations). The reflection arrangement of \(A_3\) indeed consists of the six lines above.

### 5.2. Type \(B_3\)

Its nine root directions have representatives the three coordinate axes \(e_1,e_2,e_3\) and the two diagonals \(e_i+e_j,e_i-e_j\) in each of the three coordinate planes. Every cap has size at most four:

* If it includes all three axes, none of the six diagonals can occur since each lies on the plane of two of those axes.
* If it includes exactly two axes, neither diagonal of their coordinate plane can occur, and at most one diagonal in each of the other two coordinate planes can occur (which contain one included axis). The total is at most four.
* If it includes one axis, say \(e_1\), at most one diagonal of each of the planes \(e_1,e_2\) and \(e_1,e_3\) may occur, and at most two of the other coordinate plane. To achieve five would require all these counts saturated. The two chosen diagonals meeting \(e_1\) can be represented as \(e_1+\epsilon e_2,e_1+\eta e_3\), \(\epsilon,\eta\in\{1,-1\}\). Their difference belongs to one of the two remaining diagonal lines, both of which would be included, giving a dependent triple. Thus five is impossible.
* If it includes no axes, five of the six diagonals would require two complete pairs and one additional diagonal, in the three different coordinate planes. After permuting coordinates, take a chosen diagonal \(e_2+\eta e_3\) in the last plane. Both signs in each of the other planes are available; \( (e_1+s e_2)-(e_1-s\eta e_3)=s(e_2+\eta e_3)\) yields a dependent triple. Six is also excluded because it contains such a five-set.

Thus the universal upper cap bound four holds. (It is attained, e.g. the lines \(e_2,e_3,e_1+e_2,e_1+e_3\), but attainment is not needed separately for the claimed threshold.)

### 5.3. Type \(H_3\): a small exact algebraic certificate

Put \(\varphi=(1+\sqrt5)/2\), so that \(\varphi^2=\varphi+1\) and \(\varphi^{-1}=\varphi-1\). The standard 15 root lines of the full icosahedral reflection arrangement are represented by the three axes \(2e_1,2e_2,2e_3\), and all sign choices with first coordinate positive of the three cyclic permutations of \((1,\varphi,\varphi-1)\). Label these representatives as follows (orientation of a line is irrelevant):
\[
\begin{array}{c|rrr}
0&2&0&0\\
1&0&2&0\\
2&0&0&2\\
3&1&-\varphi&1-\varphi\\
4&1&-\varphi&\varphi-1\\
5&1&\varphi&1-\varphi\\
6&1&\varphi&\varphi-1\\
7&\varphi&1-\varphi&-1\\
8&\varphi&1-\varphi&1\\
9&\varphi&\varphi-1&-1\\
10&\varphi&\varphi-1&1\\
11&\varphi-1&-1&-\varphi\\
12&\varphi-1&-1&\varphi\\
13&\varphi-1&1&-\varphi\\
14&\varphi-1&1&\varphi
\end{array}
 \tag{11}
\]
These are the usual \(H_3\) roots scaled by two, with exactly one sign representative per line (the full root system has 30 vectors).

In this arrangement the following six 5-sets are each contained in a rank-two plane:
\[
\begin{array}{c|ccccc}
A&0&7&10&11&14\\
B&0&8&9&12&13\\
C&1&3&5&7&9\\
D&1&4&6&8&10\\
E&2&3&4&11&12\\
F&2&5&6&13&14
\end{array}
 \tag{12}
\]
Every one of the 15 line indices occurs exactly twice in (12). These six coplanarity assertions can be verified by taking the first two rows of each 5-set as an independent pair and computing the three determinants with its other rows; all are \(0+0\varphi\) using \(\varphi^2=\varphi+1\). The two vectors are distinct nonparallel in each pair. For an explicit exact arithmetic rule, represent \(a+b\varphi\) by the integer pair \((a,b)\), with addition componentwise and multiplication
\[
                  (a,b)(c,d)=(ac+bd,\ ad+bc+bd).
 \tag{13}
\]
The determinant test is simply the six signed triple products with this multiplication. Thus the lower-dimensional relations here are exact algebraic, with no floating-point tolerance.

Any cap includes at most two lines of each 5-set in (12). Summing these six inequalities counts each chosen line twice, so \(2|S|\le12\), yielding \(|S|\le6\). This proof needs no claim that (12) lists every coplanar subset.

For sharpness choose the six indices
\[
                              0,\ 2,\ 4,\ 6,\ 7,\ 9 .
 \tag{14}
\]
To check that no three are coplanar, denote their ordered representatives by \(v_1,\ldots,v_6\) in the order (14). Here is a complete determinant certificate, using \((a,b)\) for \(a+b\varphi\) as in (13):
\[
\begin{array}{c|r@{\,,\,}l@{\qquad}c|r@{\,,\,}l}
123&0&4&124&0&-4\\
125&-4&4&126&4&-4\\
134&-4&0&135&4&0\\
136&-4&4&145&4&-4\\
146&-4&0&156&-4&4\\
234&0&4&235&4&0\\
236&0&4&245&0&-4\\
246&-4&0&256&4&0\\
345&0&-4&346&0&-4\\
356&-4&4&456&-4&4
\end{array}
 \tag{15}
\]
All 20 pairs are nonzero; since \(\varphi\) is irrational none of these determinants can vanish. The pair-operation rule (13) reproduces every entry from (11); the six plane certificates of (12) are obtained by that same rule giving zero for each of the 18 indicated determinants. This finite exact check is also readily independently executable.

The reflections in the six lines (14) generate the full \(H_3\) group: their generated group is a finite subgroup of \(H_3\), generated by reflections. It spans rank three and is irreducible since a reducible rank-three group cannot contain a cap of size six. It cannot be \(A_3\) or \(B_3\), which have cap bound four as just proved. Hence it is itself of type \(H_3\), with 15 reflection mirrors. In particular the discriminant perturbation of Theorem 1 for these directions has degree exactly 15.


For independent reproducibility of the finite algebraic part, the following certificate uses (11) encoded as integer pairs by (13). The notation \(\det_3\) is the ordinary three-row determinant with those pair operations (six triple products), and equality is exact coefficientwise. It checks in addition that every root has squared norm four and that the reflection of every line in any of the 15 mirrors belongs again to the 15-line list. The latter is optional for the upper bound using the standard \(H_3\) classification, but directly certifies that the explicit counterexample's generated group is finite even without invoking the root-system closure property. If \(a,b\) have squared norm four, then \(s_a b=b-(a\cdot b)a/2\), so the check uses doubled vectors and no division.
\[
\begin{array}{ll}
\texttt{for a in R:}&\texttt{assert dot(a,a)==(4,0)}\\
\texttt{for a,b in R x R:}&
 \texttt{assert 2*b-dot(a,b)*a in \{2*c,-2*c : c in R\}}\\
\texttt{for P in six5sets:}&
 \texttt{for k in P[2:]: assert det3(R[P[0]],R[P[1]],R[k])==(0,0)}\\
\texttt{for i<j<k in 0..5:}&
 \texttt{assert det3(R[cap[i]],R[cap[j]],R[cap[k]])!=(0,0)} .
\end{array}
\]
Here \(\texttt{R}\) is the ordered table (11), \(\texttt{six5sets}\) is (12), and \(\texttt{cap}\) is (14). Exact execution of this certificate returns 15 squared norms \((4,0)\), 225 successful reflection membership tests with zero failures, 18 zero coplanarity determinants, and the 20 nonzero pairs (15). The finite-reflection implication of the membership check is also elementary: the generated group permutes the finite line set in (11), and the kernel acts by signs on the three coordinate-axis lines, hence is finite.

This proves the complete bounds needed for rank three:
\[
\begin{array}{c|c|c}
\text{finite reflection arrangement}&\text{mirror count (irreducible rank three)}
                  &\text{largest possible cap}\\
A_3&6&4\\
B_3&9&4\\
H_3&15&6\\
\text{reducible, or rank at most two}&\text{variable}&\le3
\end{array}
 \tag{16}
\]
Only reducible rank-three contains arbitrary dihedral counts, and its cap bound remains three.

## 6. Derivation of the universal local threshold (1)

For any group generated by \(N\) distinct direction reflections, if it is finite it has at least \(N\) reflecting hyperplanes (the original ones). Thus by Theorem 1, for every \(D=0,1,2\), \(D+1\) arbitrary distinct directions suffice locally in the degree-\(D\) band. To see sharpness for \(D=1,2\), take \(D\) orthogonal coordinate directions; the generated group has exactly \(D\) mirrors and the discriminant product of the coordinate factors has degree \(D\). Theorem 1 gives exact nearby counterexamples. With no directions the data is empty, and even distinct radii in the degree-zero band cannot be distinguished; hence \(N(0)=1\).

For \(3\le D\le5\), four directions in general position cannot belong to a reducible or lower-rank finite group, by (16). If they generate a finite irreducible rank-three group, its mirror count is at least six, so \(D<r(\Gamma)\); if infinite the criterion also gives local uniqueness. Sharpness at three directions follows from the three coordinate axes, which generate \(A_1^3\) with three mirrors, and are in general position.

For \(6\le D\le14\), any five directions in general position rule out all finite groups except \(H_3\), since \(A_3,B_3\) have cap bound four and reducible ones at most three. The remaining \(H_3\) possibility has 15 mirrors, so again the criterion gives local uniqueness. Four directions do not suffice universally: use the four-cycle lines of \(A_3\), which generate its six mirrors, and the degree-six discriminant sign harmonic. All four directions are in general position, and the counterexample works in every band \(D\ge6\).

For \(D\ge15\), seven directions in general position cannot generate any finite reflection group by (16). Hence they all satisfy the local uniqueness criterion regardless of the finite degree bound. Six directions do not suffice universally by the explicit \(H_3\) cap (14) and its 15-mirror discriminant perturbation. This verifies all the values of (1). Smaller general-position direction sets inherit a counterexample by taking a subset of a noninjective example at one below the displayed threshold, so the asserted smallest counts are indeed sharp. Conversely any larger set contains a sufficient subset if needed.

The result is exact for the finite-band local problem, and in particular singles out seven as in the unrestricted historical question for all sufficiently large finite bands. It deliberately makes no inference that injectivity is uniform across growing bands or that the full infinite-dimensional problem follows from these finite-band results.

## 7. Sources and exact scope

[G] R. J. Gardner, *Geometric Tomography*, Second Edition, 2006, Problem 2.1; author slide 9 in *Unsolved Problems I*, AIM workshop 2013, https://aimath.org/pastworkshops/talks/gardner_richard.pdf#page=9 (the explicit arbitrary seven general-position line-X-rays question); and actual *Corrections and Update*, v3.0, September 14, 2026, printed p.1, https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf . The latter says the question remains untouched. We claim an exact local finite-spectrum classification only, not a solution to unrestricted geometric tomography.

[C] Classical finite real reflection group classification (Coxeter): irreducible rank-three types \(A_3,B_3,H_3\); reducible products as above. The root-line realizations of these three standard groups and their mirror counts were used in Section 5. For classical background see H. S. M. Coxeter, *Regular Polytopes*, third ed., and J. E. Humphreys, *Reflection Groups and Coxeter Groups*, §§2.9–2.13. The \(H_3\) root system may also be seen in P.-P. Dechant, *The birth of E8 out of the spinors of the icosahedron*, https://pmc.ncbi.nlm.nih.gov/articles/PMC4786034/ . The needed cap-size facts are not taken from a classification of point matroids; they are proved explicitly here through (11)–(16).

The use of the classical finite reflection classification is restricted to the rank-three threshold table. The all-dimensional finite-band criterion itself uses only elementary orthogonal group actions, real-polynomial divisibility by hyperplanes, and the implicit-function and finite-dimensional differential argument. No spectral gap for an infinite rotation group is assumed, and no statement about injective nonlinear X-rays on an arbitrary neighborhood of the sphere in an infinite-dimensional function space is derived.

## Adjacent prior and verification

Lluis Eriksson's planar four-direction Daurat–Gardner ridge/switching result, AIRR ARR-2026-40F2JGWPWE9PR905, v1 December 15, 2026, is a distinct result about ridge-sum level-set obstructions and measurable nonuniqueness for certain planar convex-uniqueness direction sets (including an algebraic-body example). It does not supply the local finite-harmonic ordinary line X-ray reflection-group criterion or the exact general-position rank-three band thresholds. This adjacent arbitrary-measurable switching antecedent is credited; the unrestricted measurable problem is not claimed solved here.

Three independent cold mathematical reconstructions (comb, discovery, and prior) found no gap in the all-dimensional local criterion and rank-three counts; comb and discovery independently replayed the exact H3 18 zero and 20 nonzero determinant certificates. The optional reflection-closure diagnostic is an exact author execution in integer-pair arithmetic, not floating-point inference. Focused current, direct source and refreshed native dual WRS (14,045 entries) and AIRR (5,394 entries) screening at 14:27 UTC on January 2, 2027 found no exact matching local finite-band reflection criterion. This is internal checking and scoped prior screening, not external peer review or exhaustive priority certification.
