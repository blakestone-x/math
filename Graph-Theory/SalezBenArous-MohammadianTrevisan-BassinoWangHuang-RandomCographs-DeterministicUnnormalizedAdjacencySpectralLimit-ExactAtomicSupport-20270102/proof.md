# Deterministic unnormalized spectral limits of random cographs and the exact support of their atoms

Blake Stone — January 2, 2027.

## Abstract

For uniformly chosen labelled or unlabelled n-vertex cographs, and for their connected subclasses, we prove that the empirical measure of the unnormalized adjacency eigenvalues converges in probability to a deterministic probability measure, with uniform convergence of the distribution functions. The two models may have different limits. The atoms of each limit are precisely the numbers that occur as adjacency eigenvalues of some finite cograph. No other real number is an atom, and each actual cograph eigenvalue has strictly positive asymptotic normalized multiplicity. In fact no weak subsequential empirical spectral limit of even an arbitrary sequence of cographs can have an atom outside this spectrum set. The proof combines a deterministic rank compression of cotrees giving a uniform tail bound, parity-refined fringe frequencies established by ordinary/exponential generating functions, an additive eigenvalue-count toll, and a discriminant exclusion for arbitrary limits. This provides an unnormalized spectral analogue for a dense dependent graph class of Salez's resolution of the Ben Arous atom question for sparse random graphs. It is not a graphon-scale spectral statement and no pure-atomicity or equality of the labelled and unlabelled laws is asserted.

## 1. Statements

For a finite simple graph G of order n, put
\[
 \mu_G=\frac1n\sum_{\lambda\in\operatorname{Spec}(A_G)}\delta_\lambda,
 \qquad F_G(x)=\mu_G((-\infty,x]).
\]
Eigenvalues are counted with algebraic multiplicity, equal here to geometric multiplicity. Let \(\mathcal S\) be the union of adjacency spectra of all nonempty finite cographs. Every member is a totally real algebraic integer. By the classical cograph gap theorem [MT], \(\mathcal S\cap(-1,0)=\varnothing\). The scaled arithmetic parent theorem [U] shows that every finite collection of totally real algebraic numbers has a common positive integer dilation whose numbers, with both signs, all lie in \(\mathcal S\); it also establishes the mod-two splitting obstruction. We do not assume that these two necessary conditions characterize \(\mathcal S\) in the undilated problem.

**Theorem A (deterministic tightness and exact local concentration).** There is an absolute constant \(C>0\) such that every nonempty finite cograph satisfies
\[
                 \mu_G(\{|x|>t\})\le\min(1,C/t), \qquad t>0.           \tag{1}
\]
In particular their positive logarithmic moments are uniformly bounded (and their log tails uniformly integrable). For every fixed real x,
\[
 \lim_{\epsilon\downarrow0}\sup_{G\ {\rm cograph}}
         \mu_G((x-\epsilon,x+\epsilon)\setminus\{x\})=0.                \tag{2}
\]
Consequently the atomic support of any weak limit of a sequence of such empirical measures is contained in \(\mathcal S\), and for every fixed real x this weak convergence implies convergence of the exact point masses \(\mu_G(\{x\})\).

**Theorem B (random unnormalized spectral laws).** Let \(G_n^{\rm lab}\) be uniformly chosen among all simple cographs with vertex set \([n]\), and \(G_n^{\rm unlab}\) be uniformly chosen among their unlabelled isomorphism classes. There exist deterministic distribution functions \(F_{\rm lab},F_{\rm unlab}\) of probability measures on \(\mathbb R\), such that in the respective models
\[
       \sup_{x\in\mathbb R}|F_{G_n}(x)-F_{\rm model}(x)|
                                \longrightarrow0
                      \quad\text{in probability and in mean}.       \tag{3}
\]
Exactly the same respective limits hold for uniform connected cographs and uniform disconnected cographs of order n (n≥2). Each limiting law is symmetric about \(-1/2\), although the two model-specific laws are not asserted equal. Section 6.1 computes the exact masses of 0 and −1 in both models, in closed form for the labelled model. In each model its set of atoms is exactly \(\mathcal S\). Every \(\lambda\in\mathcal S\) has strictly positive limiting normalized multiplicity; explicitly
\[
               \frac{\operatorname{mult}_{G_n}(\lambda)}n
                    \ \longrightarrow\ \mu_{\rm model}(\{\lambda\})>0
                        \quad\text{in probability}.                   \tag{4}
\]
An absolutely uniformly convergent finite-fringe CDF expansion specifying the laws is given in Section 5. No claim is made that the full measure is purely atomic: (4) identifies its atoms, not the absence of a continuous part.

The models in Theorem B are naturally represented by canonical cotrees, whose internal labels (union/join) alternate along edges. The root label alone determines all other internal labels. Unlabelled classes correspond to unordered hierarchies counted by leaves; labelled classes correspond to the same unordered trees with distinctly labelled leaves. This exact model and its Brownian graphon limit were established by Bassino et al. [B], and the basic hierarchy generating functions and avoidance theorem were used in the recent Wang–Huang cospectrality work [WH]. Our theorem concerns the raw, unnormalized eigenvalues, not graphon-scaled \(A_G/n\) or a centered random-matrix limit. There is no claim to the earlier graphon, degree, or connectivity limits.

## 2. Deterministic cotree rank compression

We give a uniform, nonprobabilistic approximation by bounded-size principal blocks. Let \(T\) be the canonical cotree of G; orient the tree according to its root and give each leaf weight one, all internal vertices weight zero. The vertex set of G is exactly the leaves. Two distinct leaves are adjacent if and only if their lowest common ancestor has join label.

Fix an integer \(t\ge2\). We recursively partition the tree's weighted leaves, splitting only a connected component of the remaining tree with leaf weight \(w>t\). In such a component choose a weighted centroid v, i.e. deletion of v leaves every branch of weight at most w/2. The weighted centroid exists by starting anywhere and moving along an incident branch of weight exceeding w/2 until none exists (the walk cannot reverse across the last edge, hence terminates in a finite tree). Since w>t≥2, a centroid cannot be an original leaf of weight one: the other side would have weight w−1>w/2. It is an original internal vertex of weight zero.

Deleting v in the current tree component leaves at most one branch in the direction towards the original root, called the upward branch; every other branch is downward, and distinct downward branches lie below distinct children of v in the original cotree. Discard branches of weight zero for purposes of partitioning the graph. Recurse on each positive branch with weight >t. Keep the upward branch as one final block if its positive weight is ≤t. Group the small downward branches of positive weight ≤t into final blocks by accumulating until the total reaches t, making that a block, and repeating; each such block has weight at most 2t and at least t, except for the last possibly smaller block. Already finalized blocks are never subdivided again. A recursion stopped immediately at a component of weight ≤t gives one final block. These blocks partition all leaves, and have size at most 2t. Grouping multiple downward branches is permitted even though their union is not necessarily a single fringe subtree.

At each split, consider the adjacency cross matrix between the leaf groups (large recursive branches, finalized downward blocks, and the optional upward branch). Distinct downward groups have every pair of leaves with lowest common ancestor v, so their cross adjacency is all one if v is a join and all zero otherwise. Thus the part of the cross matrix between downward groups has rank at most the number of such groups: its image lies in the span of their indicator vectors. For a leaf in the upward branch its lowest common ancestor with any leaf below any downward branch is its lowest common ancestor with v, independent of the downward leaf. Hence the upward-versus-all-downward cross rectangle has rank at most one; adding it and its transpose has rank at most two. This argument remains valid in a component obtained after previous vertex deletions: the leaves and lowest common ancestors are still those of the original cotree, and a path within the current component cannot change the ancestor relation in the original tree. The rank of the cross matrix removed at this split is therefore at most
\[
                  \#\{\text{downward groups at this split}\}+2.     \tag{5}
\]

We bound the number of splits. Form the recursion tree of only those components actually split, all of which have weight >t. If a recursion vertex has at most one recursive child, the mass of leaves it finalizes immediately is at least w/2>t/2, because the only recursive child has weight at most w/2 (and if none, all w leaves are finalized). These discarded masses are disjoint across different recursion vertices. Hence there are at most \(2n/t\) such vertices. In any finite rooted tree the number of vertices with at least two children is at most the number of leaves minus one, obtained by summing outdegrees. Hence the number of branching recursion vertices is at most \(2n/t\) as well, and the total number \(s\) of actual splits is at most \(4n/t\).

There are at most \(n/t+s\) finalized downward blocks, because all but at most one per split have weight ≥t and are globally disjoint. The number of large downward branches is at most the number s−1 of recursion edges (or zero when no split occurs). Thus the sum of the downward group counts over all splits is at most \(n/t+2s\). Summing (5), the total rank cost is at most \(n/t+4s\le17n/t\).

Specifically let \(B_t\) be the block-diagonal matrix consisting of the principal submatrices of \(A_G\) on final leaf blocks. At a split, delete the off-block cross adjacency and then apply the same removal recursively only within the large subblocks; this gives \(A_G-B_t\) as the sum of the cross matrices from the preceding argument, each embedded by zeros into the full vertex set. Therefore
\[
                 \operatorname{rank}(A_G-B_t)\le 17n/t.              \tag{6}
\]
The norm of each final block is at most 2t−1 by its maximum possible row sum (or the simple bound by its order), so all eigenvalues of \(B_t\) lie in \([-2t,2t]\). The usual rank perturbation interlacing bound for real symmetric matrices gives at most \(17n/t\) eigenvalues of \(A_G\) above 2t and at most \(17n/t\) below −2t. For completeness this bound follows by taking a subspace of dimension exceeding the rank on which a quadratic inequality holds for one matrix and intersecting with the kernel of their difference; the min–max variational principle then forbids a corresponding excess eigenvalue count. Thus \(\mu_G(|x|>2t)\le34/t\). Taking integer t comparable to one-half of a real threshold (and using the probability trivial bound at small thresholds) establishes (1), for instance with C=136. If n≤t no split is needed and the same conclusion holds directly.

In particular,
\[
 \int\log^+|x|\,d\mu_G(x)
           =\int_0^\infty \mu_G(|x|>e^v)\,dv
           \le \int_0^\infty \min(1,C e^{-v})\,dv = C_1<\infty .       \tag{7}
\]
Also \(\int_{|x|>R}\log^+|x|\,d\mu_G(x)\le C(1+\log R)/R\) for \(R\ge1\), by layer integration including the boundary term. These conclusions are uniform over all cographs. No deterministic approximation by induced modules of bounded size alone was assumed; the ability to group downward branches and isolate a single upward cross vector is what makes (6) hold even for long threshold cotrees.

## 3. Integer discriminants exclude spurious atoms

We use (7) to obtain (2), which is stronger than an assertion about typical graphs alone. Factor the characteristic polynomial of a cograph into distinct monic irreducible polynomials over \(\mathbb Q\):
\[
                     \chi_G(x)=\prod_i P_i(x)^{m_i}.
\]
Each \(P_i\in\mathbb Z[x]\) because it is a factor of a monic integral polynomial (Gauss's lemma), its roots \(\lambda_{i1},\ldots,\lambda_{id_i}\) are real and distinct by symmetry and characteristic-zero irreducibility. Set
\[
        w_i=\frac{m_i d_i}{n}, \qquad
        h_i=\frac1{d_i}\sum_{j=1}^{d_i}\log^+|\lambda_{ij}|.
\]
Then \(\sum_i w_i=1\) and \(\sum_i w_i h_i\le C_1\).

Fix real x and \(0<\epsilon<1/2\). Let \(\ell_i\) count the roots in \((x-\epsilon,x+\epsilon)\). The discriminant of a monic separable integral polynomial is a nonzero integer. Hence
\[
 0\le \log|\operatorname{disc}(P_i)|
    =2\sum_{j<k}\log|\lambda_{ij}-\lambda_{ik}|.
\]
For pairs inside the interval use \(\log|\lambda_{ij}-\lambda_{ik}|\le\log(2\epsilon)<0\); for all other pairs bound their contribution above by
\(\log2+\log^+|\lambda_{ij}|+\log^+|\lambda_{ik}|\).
Including this latter nonnegative expression even for the close pairs only increases the upper bound. We obtain
\[
 \ell_i(\ell_i-1)|\log(2\epsilon)|
        \le d_i(d_i-1)\log2+
                     2(d_i-1)\sum_j\log^+|\lambda_{ij}| .
\]
For any integer cutoff \(D\ge2\), average the divided inequality over factors of degree \(d_i>D\), using weights \(w_i\). Since \(\ell_i/d_i^2\le1/D\), we have
\[
 \sum_{d_i>D}w_i(\ell_i/d_i)^2
       \le\frac1D+\frac{\log2+2C_1}{|\log(2\epsilon)|}.
\]
By Cauchy–Schwarz, their total spectral mass in the interval is at most the square root of the right-hand side.

For the remaining factors (degree ≤D), those with \(h_i>H\) have total weight at most \(C_1/H\) for any \(H>0\). All other factors have every root of magnitude at most \(\exp(DH)\). Their coefficients, elementary symmetric functions of these roots, are integers bounded by \((1+\exp(DH))^D\). There are only finitely many such monic integer polynomials of degree at most D, and their combined root set is finite, depending only on D,H. For sufficiently small ε depending on x,D,H, there is no member of that finite set in \((x-\epsilon,x+\epsilon)\setminus\{x\}\). It follows uniformly in the cograph G that
\[
 \mu_G((x-\epsilon,x+\epsilon)\setminus\{x\})
       \le \left(\frac1D+
          \frac{\log2+2C_1}{|\log(2\epsilon)|}\right)^{1/2}+\frac{C_1}{H}.
\]
First take \(\epsilon\downarrow0\), then D,H→∞. This proves (2). It does not assume that x is algebraic, nor impose a uniform bound on the unscaled eigenvalues.

If \(\mu_{G_n}\) converges weakly to \(\mu\), then (2) implies \(\mu_{G_n}(\{x\})\to\mu(\{x\})\) at every fixed real x. Indeed choose a continuous function taking value one at x, values between zero and one everywhere, and supported in \((x-\epsilon,x+\epsilon)\); weak convergence applies to its integral and the difference between that integral and the exact point mass is bounded by (2). Let \(\epsilon\downarrow0\) and use continuity of measure from above for the limit. If x does not belong to \(\mathcal S\), every empirical point mass is zero, so the limiting point mass is zero as well. This completes Theorem A. The discriminant method is classical arithmetic spectral separation and is related to the log-Hölder atom bounds used in sparse spectral limits [ATV,S]; we claim its application with the uniform cograph rank-tail estimate, not a new general discriminant inequality.

## 4. Parity-refined fringe frequencies for both hierarchy models

This section proves the exact random input needed for the CDF theorem. We give the marked generating-function argument, rather than assume an applicable random-tree fringe theorem with unspecified root or conditioning.

A hierarchy T is an unordered rooted tree with no vertices of outdegree one; its size \(|T|\) is its number of leaves. Let \(\mathcal T\) denote its unlabelled shape classes. For the unlabelled model the weight \(w_F=1\) for every shape \(F\in\mathcal T\), and ordinary coefficients count these shapes. For the labelled model use \(w_F=1/|\operatorname{Aut}(F)|\), where the automorphisms act on the rooted tree. This acts faithfully on its leaves (each vertex corresponds to its descendant leaf set), so the number of distinct leaf-labelings on \([|F|]\) up to shape is \(|F|!/|\operatorname{Aut}(F)|\). Thus the normalized exponential coefficients count the uniform labelled model. In both models put
\[
        H(z)=\sum_{F\in\mathcal T} w_F z^{|F|}.
\]
Use an indicator \(e=1\) for the unlabelled model and \(e=0\) for the labelled model, and write
\[
        R(z)=e\sum_{k\ge2}H(z^k)/k,\qquad M(z)=\exp(H(z)+R(z)).
\]
The ordinary multiset formula in the unlabelled case, or labelled SET formula in exponential coefficients, gives
\[
             H(z)=z+M(z)-1-H(z),\qquad
             M(z)=2H(z)+1-z.                                        \tag{8}
\]
For the unlabelled model, the exact standard facts (directly [WH, Prop. 7 and eq. (13)], also [B]) are a convergence radius \(0<\rho<1\), finite \(Y=H(\rho)\), and \(M(\rho)=2\). In the labelled model (8) with R=0 gives \(\rho=2\log2-1\), \(Y=\log2\): the increasing inverse branch of \(z=2y+1-e^y\) from y=0 reaches its first turning point \(y=\log2\). To justify that this is the convergence radius, the nonnegative series defines the inverse near zero, and Pringsheim prevents any earlier radius singularity while the real inverse has strictly positive derivative and remains finite. At the turning point its derivative in y vanishes with nonzero second derivative, so analytic continuation as a single analytic inverse through the point is impossible. This is the familiar labelled hierarchy EGF.

For completeness all the analytic properties used below follow from this critical identity, in both models. For the ordinary model R is analytic in \(|z|<\sqrt\rho\): for compact disks of radius \(r<\sqrt\rho\), \(|H(z^k)|\le H(r^k)\le C_r r^k\) by nonnegative coefficients and \(H(y)/y\) increasing. In the labelled model R=0. Define the analytic function \(\Phi(z,y)=e^{y+R(z)}-2y-1+z\). At \((\rho,Y)\) it satisfies
\[
 \Phi=0,\qquad\Phi_y=0,\qquad\Phi_{yy}=2>0,\qquad
                       \Phi_z=1+2R'(\rho)>0.
\]
The analytic inverse/implicit expansion at this quadratic turning point gives a convergent Puiseux expansion in \(\sqrt{1-z/\rho}\), with the branch fixed by \(H(z)<Y\) below \(\rho\). Explicitly solve first for z as an analytic function of y using \(\Phi_z>0\); its first derivative at Y is zero, second derivative negative, so \(\rho-z\) is \((y-Y)^2\) times an analytic nonzero function, whose local square root can be inverted. Consequently
\[
 H(z)=Y-\beta\sqrt{1-z/\rho}+O(1-z/\rho),\qquad \beta>0,\qquad
 M(z)=2-2\beta\sqrt{1-z/\rho}+O(1-z/\rho).                               \tag{9}
\]
The expansion is valid in a slit neighborhood of the critical point.

There are no other singularities of H on \(|z|=\rho\). Indeed H converges absolutely on the closed disk because \(H(\rho)<\infty\), and M has nonnegative coefficients with strictly positive constant and linear coefficients (from its exponential formula). Thus \(|M(z)|<M(\rho)=2\) on \(|z|=\rho,\ z\ne\rho\), by strict triangle inequality. The same derivative \(M-2\) of \(\Phi\) is nonzero there and the implicit function theorem continues the convergent series locally. Also \(|M(z)|<2\) for \(|z|<\rho\) by coefficient positivity. Compactness of the circle away from the critical point, and (9) at that point, supply analytic continuation to a standard \(\Delta\)-domain at \(\rho\). More explicitly, the local continuations agreeing by uniqueness with the interior branch patch along overlapping neighborhoods of the circle; away from a fixed small neighborhood of \(\rho\), a finite subcover provides a common positive outward thickness, and near \(\rho\) use the local slit expansion. Applying the ordinary square-root coefficient transfer theorem (the binomial coefficients of \((1-z/\rho)^{1/2}\), or standard analytic-combinatorial transfer) yields
\[
              [z^n]H(z)\sim \frac{\beta}{2\sqrt\pi}\,
                                         \rho^{-n} n^{-3/2}.          \tag{10}
\]
This is consistent with the classical enumeration. All subsequent expansions will occur in this same domain, slightly shrunk if needed.

### 4.1. Marking one fixed shape at even or odd depth

Fix an arbitrary hierarchy shape F on m leaves; write \(b_F(z)=w_F z^m\), including m=1. Let \(N_0(T,F),N_1(T,F)\) be its numbers of complete descendant fringe occurrences at even and odd depth from the root, respectively. These count vertices of the tree, not occurrences modulo symmetry. Define the marked generating functions
\[
        H_i(z,u)=\sum_{T\in\mathcal T} w_T z^{|T|}u^{N_i(T,F)},
                        \qquad i=0,1 .
\]
At \(u=1\) both equal H. The number of vertices of a hierarchy with n leaves is at most 2n−1 (sum outdegrees gives number of internal vertices at most n−1). The derivatives at \(u=1\) therefore have coefficients dominated by \(2n[z^n]H\) and \(4n^2[z^n]H\) for the first and second derivatives. All manipulations below are valid as formal generating series in z with coefficients polynomial in u, or analytically for \(|z|<\rho\) at \(u=1\). In particular for each derivative function \(J(z)\) occurring below, sums \(\sum_{k\ge2} k^a J(z^k)\) with a fixed nonnegative integer a are analytic in \(|z|<\sqrt\rho\), by the same compact disk domination by a constant times \(k^a r^k\). This remains true for signed differences by absolute domination.

Let \(M_i(z,u)=\exp(H_i(z,u)+e\sum_{k\ge2}H_i(z^k,u^k)/k)\). The even/odd marked equations are
\[
 \begin{split}
 H_0(z,u)&=z+M_1(z,u)-1-H_1(z,u)+(u-1)b_F(z),\\
 H_1(z,u)&=z+M_0(z,u)-1-H_0(z,u).                                    \tag{11}
 \end{split}
\]
Every child reverses relative depth parity, explaining the switches 0↔1. The root adds a mark only in the first equation and only when the assembled entire tree equals F. Every child of F has fewer leaves than F, so no occurrence of this same F is already marked there. Thus the required correction really is \((u-1)b_F(z)\), including for a leaf shape, in which case the correction applies to the isolated-leaf term. The marked ordinary multiset uses \(u^k\) when a branch occurs k times; the labelled SET version has no such terms. This proves (11).

Write \(D_i(z)=\partial_u H_i(z,1)\), \(E_i(z)=\partial_u^2 H_i(z,1)\) for the first and second factorial-moment series, and put \(D_\pm=D_0\pm D_1\). Differentiating (11) gives
\[
 \begin{split}
 (2-M)D_+&=b_F+e M\sum_{k\ge2}D_+(z^k),\\
 M D_-&=b_F-e M\sum_{k\ge2}D_-(z^k).                                  \tag{12}
 \end{split}
\]
For example the derivative of the exponent of \(M_1\) is \(D_1+e\sum_{k\ge2}D_1(z^k)\); there is no k factor after canceling the denominator k. The sums on the right are analytic on a disk strictly larger than \(\rho\); M is nonzero on the continuation domain because \(M=\exp(H+R)\), and \(2-M\) has no zero on \(|z|\le\rho\) except \(\rho\), by the positivity argument above. Shrink the outer thickness of the domain if necessary to avoid other zeros. Thus all these derivatives continue to the \(\Delta\)-domain through their explicit equations.

The first numerator in (12) tends to a positive real number at \(\rho\). Define the positive constant
\[
        a_F=\frac{ b_F(\rho)+2e\sum_{k\ge2}D_+(\rho^k)}{2\beta}>0,
              \qquad c_F=\frac{a_F}{\beta}.                            \tag{13}
\]
Here \(D_+\) has nonnegative coefficients and \(b_F(\rho)>0\). With \(t=1-z/\rho\), equations (9),(12) yield Puiseux expansions
\[
       D_+(z)=a_F t^{-1/2}+O(1),\qquad D_-(z)=O(1),\qquad
       D_i(z)=\tfrac12 a_F t^{-1/2}+O(1)\quad(i=0,1).                 \tag{14}
\]
All bounded terms are analytic in the local square-root variable. Thus coefficient transfer using (10) gives
\[
        \frac{\mathbb E N_i(T_n,F)}n \longrightarrow c_F .
\]
Indeed the leading coefficient of \(D_i\) is \(a_F/(2\sqrt\pi)\rho^{-n}n^{-1/2}\), divided by the coefficient of H in (10).

For the second moment put
\[
 Z_i=D_i+e\sum_{k\ge2}D_i(z^k),\qquad
 V_i=e\sum_{k\ge2}\big(kE_i(z^k)+(k-1)D_i(z^k)\big).
\]
The coefficient \(kE_i+(k-1)D_i\) follows by two differentiations of \(H_i(z^k,u^k)/k\). A second differentiation of (11) now gives
\[
 E_0=(M-1)E_1+M(Z_1^2+V_1),\qquad
 E_1=(M-1)E_0+M(Z_0^2+V_0).
\]
The functions \(V_i\) and \(Z_i-D_i\) are analytic near \(\rho\). Consequently, adding and subtracting these equations,
\[
 \begin{split}
 (2-M)(E_0+E_1)&=M(Z_0^2+Z_1^2+V_0+V_1),\\
 M(E_0-E_1)&=M(Z_1^2-Z_0^2+V_1-V_0).
 \end{split}
\]
By (14), \(Z_i\sim (a_F/2)t^{-1/2}\), and their difference is O(1). Thus the first equation gives
\(E_0+E_1=(a_F^2/(2\beta))t^{-3/2}+O(t^{-1})\), while the second is only \(O(t^{-1/2})\). Therefore each
\[
              E_i(z)=\frac{a_F^2}{4\beta}t^{-3/2}+O(t^{-1}).
\]
Again these are convergent Puiseux expansions in a \(\Delta\)-domain (the equations express them by analytic higher-argument terms and previously established continuations). Transfer gives leading coefficient \(a_F^2/(2\beta\sqrt\pi)\rho^{-n}n^{1/2}\). After division by (10), both factorial second moments divided by \(n^2\) tend to \(a_F^2/\beta^2=c_F^2\). It follows that
\[
                     N_i(T_n,F)/n\longrightarrow c_F
                       \quad\text{in }L^2,\qquad i=0,1.               \tag{15}
\]
The labelled and unlabelled constants in (13) need not coincide. Equation (15) in particular gives the same frequency for the two depth parities, an important additional point in deriving the cograph spectral limit.

### 4.2. Negligible degree toll from large fringe subtrees

For a hierarchy F let \(d(F)\) be its root's number of children (zero for a leaf). Fix \(m\ge1\) and define the nonnegative additive statistic
\[
   Y_m(T)=\sum_{v\in V(T):\,|T_v|>m}d_T^+(v),
\]
where \(T_v\) denotes the complete descendant subtree, and \(d_T^+(v)\) its outdegree. This statistic is at most \(|V(T)|-1\le2|T|\), and is zero if the entire tree has at most m leaves. Put
\[
       J_m(z)=\sum_T w_TY_m(T)z^{|T|},\qquad
       T_m(z)=\sum_{F:|F|>m} w_F d(F)z^{|F|}.
\]
The ordinary/exponential multiset formula, differentiating once to mark the number of children at the root, gives
\[
         T_{\rm all}(z)=M(z)\left(H(z)+e\sum_{k\ge2}H(z^k)\right)-H(z),
       \qquad
         T_m(z)=T_{\rm all}(z)-\sum_{|F|\le m}w_Fd(F)z^{|F|}.          \tag{16}
\]
The derivative of the empty multiset is zero, the excluded singleton contributes H; the isolated leaf contributes zero. This proves (16) also for the labelled case. In particular \(T_{\rm all}(\rho)<\infty\), \(T_m(\rho)\to0\) by nonnegative series summation, and it has the same \(\Delta\)-domain Puiseux expansion, bounded at \(\rho\).

Additivity over subtrees gives the exact first-moment equation
\[
                 (2-M)J_m=T_m+e M\sum_{k\ge2}J_m(z^k).               \tag{17}
\]
This can be proved by taking the derivative of the marked series: the root contribution has derivative \(T_m(z)\) evaluated at unmarked weights, while the descendants contribute \((M-1)J_m+eM\sum J_m(z^k)\). Equivalently differentiate the multiset formula directly, since an additive mark is the sum of the child marks and root toll. For fixed m the higher-argument sums are analytic by the \(2n\) bound just proved. Their values at \(\rho\) tend to zero as \(m\to\infty\): coefficients vanish through degree m, are dominated by \(2n[z^n]H\), and
\(\sum_{k\ge2}\sum_{n\ge1}2n([z^n]H)\rho^{kn}<\infty\)
since the arguments start at \(\rho^2<\rho\) and decay geometrically. Dominated convergence therefore applies.

Thus the numerator of (17) at \(\rho\) is
\[
              B_m=T_m(\rho)+2e\sum_{k\ge2}J_m(\rho^k)
                           \longrightarrow0 .
\]
For fixed m the \(\Delta\)-domain expansion of \(J_m\) is
\[
               J_m(z)=\frac{B_m}{2\beta}t^{-1/2}+O(1).
\]
Transfer and (10) give the required upper-tail estimate:
\[
              \lim_{m\to\infty}\lim_{n\to\infty}
                              \frac{\mathbb E Y_m(T_n)}n
                    =\lim_{m\to\infty}\frac{B_m}{\beta^2}=0.          \tag{18}
\]
This proves exactly the large-fringe degree toll estimate; no uniform bounded maximum outdegree, finite height, or probabilistic independence of fringe patterns is assumed.

## 5. Limit of the raw adjacency CDF

For a shape \(F\) and an internal root label \(r\in\{0,1\}\) (union or join), let \(C(F,r)\) be the associated canonical cograph. At a leaf its graph is a singleton irrespective of the label. For a real x, write \(f_{F,r}(x)\) for the integer eigenvalue count \(\#\{\lambda(A_{C(F,r)})\le x\}\). Define the root toll
\[
        \tau_{F,r}(x)=f_{F,r}(x)-
                \sum_{F'\ \mathrm{child\ of}\ F} f_{F',1-r}(x) .     \tag{19}
\]
Multiplicity of equal child shapes is included in the sum. For a leaf the toll is \(\mathbf1_{x\ge0}\). For a union node the toll is zero, because the adjacency matrix is block diagonal with exactly the child spectra. For a join node the difference between the joined adjacency and the direct sum of the child adjacency matrices has image contained in the span of its child indicator vectors, so rank at most \(d(F)\). By rank interlacing we obtain the uniform bound
\[
        \sup_x|\tau_{F,r}(x)|\le d(F)\quad\text{for all internal shapes}. \tag{20}
\]
In particular each toll is a finite integer step function of x, with the usual right-continuous convention.

For any canonical cotree T (root label \(r_0\)), telescoping (19) gives exactly
\[
      F_{G(T,r_0)}(x)=\frac1n
                 \sum_{v\in V(T)}\tau_{T_v,r_0+\operatorname{depth}(v)\pmod2}(x).
                                                                         \tag{21}
\]
The original vertex count n is the leaf count, not the total number of tree vertices. Let \(F^{[m]}_{G(T,r_0)}\) be (21) with the sum restricted to \(|T_v|\le m\). The exact difference in sup norm is at most \(Y_m(T)/n\) by (20). For fixed m only finitely many shapes have at most m leaves, since there are no unary nodes. Their counts of each parity divided by n converge in L² to \(c_F\) by (15). Thus, in either model, uniformly in x and independently of the root label choice,
\[
       F^{[m]}_{G_n}(x)\ \longrightarrow
                  F^{[m]}(x):=\sum_{F:|F|\le m}
                                    c_F\big(\tau_{F,0}(x)+\tau_{F,1}(x)\big)
                                  \quad\text{in probability and mean}   \tag{22}
\]
in the sup norm; the convergence is immediate by a finite sum of bounds (20) and the analogous bound one for the leaf. This proves the fixed-height/finite-shape approximation required for the CDF law. It applies to either prescribed root label, and hence also to a fair coin choosing the label for the full cograph class.

The series
\[
             F_{\rm model}(x)=\sum_{F\in\mathcal T}
                            c_F\big(\tau_{F,0}(x)+\tau_{F,1}(x)\big)     \tag{23}
\]
converges absolutely in the sup norm: for fixed \(m'>m\ge1\), the tail degree expectation from (18) bounds the limiting contribution
\(\sum_{m<|F|\le m'}2c_F d(F)\le B_m/\beta^2\)
by (15), nonnegativity and \(Y_m\)'s definition. Send \(m'\to\infty\) then \(m\to\infty\) to obtain the absolute convergence by (20). In fact each \(c_F\) is specified effectively by (13) and the analytic first-moment recurrence (12). The law is not presented as an elementary closed density, but the finite-fringe approximation in (22),(23) specifies it with a rigorous truncation bound.

Given any \(\varepsilon>0\), choose m large so that both the deterministic tail in (23) and the limsup expectation of the random tail \(Y_m(T_n)/n\) are as small as required (by (18)). Then use the fixed-m uniform convergence in (22) and Markov's inequality. This proves uniform convergence in probability of \(F_{G_n}\) to (23), and also convergence of the expected sup norm (the finite-shape fluctuations converge in mean and the expected tail tends to zero). The bound (1) ensures no escaping mass at infinity. Since each \(F_{G_n}\) is a nondecreasing right-continuous CDF taking values in [0,1], uniform convergence in probability to deterministic (23), or selection of one uniformly convergent sample along a subsequence, gives that \(F_{\rm model}\) is nondecreasing, has values in [0,1], and has the correct limits 0 and 1 at the two infinities by (1). Its right-continuity follows also directly as a uniform limit of the right-continuous finite sums (22). Thus it is a probability CDF. This proves (3).

Complement maps preserve the hierarchy but reverse its root label. Since the two root labels have the same respective limiting law, and \(A_{\bar G}=J-I-A_G\), rank-one interlacing gives that the limiting measure is invariant under reflection \(x\mapsto-1-x\). More precisely the empirical spectrum of \(-I-A_G\) is the reflected measure exactly, and its CDF differs from that of \(A_{\bar G}\) by at most \(1/n\) uniformly. Weak limits thus imply the reflection symmetry. This does not rely on the eigenvalues being paired in individual graphs.

## 6. Every actual cograph eigenvalue is a positive atom

Uniform convergence of CDFs in (3) implies convergence in probability of every fixed point mass, since left limits of two CDFs differ by at most their sup difference and hence their jumps differ by at most twice that difference. In particular if \(\lambda\notin\mathcal S\) every finite cograph has zero point mass there, so \(\mu_{\rm model}(\{\lambda\})=0\). This conclusion is also consistent with the stronger arbitrary-sequence Theorem A.

For the converse let \(\lambda\in\mathcal S\), choosing some nonempty cograph H and a nonzero vector y satisfying \(A_H y=\lambda y\). Form the connected cograph \(K=K_1\vee(H\sqcup H)\), with H copied twice on disjoint vertices. The vector consisting of 0 on the outer vertex, y on the first H, and −y on the second is a nonzero eigenvector at \(\lambda\), with sum of coordinates zero: the outer vertex sees the two contributions cancel, and within each copy its eigenequation is unchanged. This vertex-sum-zero property is what makes the eigenvector local under arbitrary cotree substitutions. In any larger cograph in which a full descendant subtree is exactly K, every vertex outside that subtree is adjacent either to all its leaves or to none. Extending the indicated vector by zeros thus gives an eigenvector of the entire adjacency matrix at \(\lambda\). All vectors from disjoint such occurrences are linearly independent by disjoint supports.

The canonical cotree of K has root join. Let F be its underlying hierarchy. We need a fixed larger fringe pattern that forces an occurrence of K regardless of its root label. Construct the hierarchy \(F^*\) whose root has two children: one is a copy of F, and the other is an internal vertex with two children, one a copy of F and one a singleton leaf. This is a valid no-unary hierarchy. It contains F at depths 1 and 2. For either assignment of the root label to \(F^*\), exactly one of those depths has join label. At that copy the whole alternating canonical labels reproduce K. Therefore every occurrence of \(F^*\) as a complete descendant subtree yields one \(\lambda\)-eigenvector of the entire graph supported within it. Different \(F^*\)-occurrences are disjoint because their leaf counts are equal.

By (15) for this one shape,
\[
           \frac{N_0(T_n,F^*)+N_1(T_n,F^*)}{n}\longrightarrow
                                         2c_{F^*}>0\quad(L^2).
\]
Hence the normalized multiplicity of \(\lambda\) in \(G_n\) is at least \(c_{F^*}>0\) with probability tending to one, for either root label. Convergence of this point mass from (3) implies \(\mu_{\rm model}(\{\lambda\})\ge c_{F^*}>0\). This proves (4) and the exact atom-set statement in Theorem B for both models and each connectivity restriction.

In particular the arithmetic realization theorem [U] implies that every totally real algebraic number is, after a suitable positive integer dilation, an atom of each of these limiting unnormalized laws, and any finite collection admits a common dilation. Conversely every atom is a totally real algebraic integer and satisfies the cograph-specific real gap and mod-two splitting restrictions. This is a scaled atom realization, not a claim that all undilated totally real algebraic integers occur. The theorem is also explicitly not a claim of pure atomicity.


### 6.1. Exact masses of the two classical endpoint eigenvalues

The two model-specific constants can be made explicit in terms of their hierarchy generating functions. In the labelled case this gives a closed form:
\[
\boxed{\quad \mu_{\rm lab}(\{0\})=\mu_{\rm lab}(\{-1\})
   =\frac{\rho-1+e^{-\rho}}{\rho},\qquad \rho=2\log2-1. \quad}        \tag{24}
\]
This is about \(0.1705042\) for each endpoint. For the unlabelled model the corresponding exact convergent generating-function expression is
\[
\boxed{\quad \mu_{\rm unlab}(\{0\})=\mu_{\rm unlab}(\{-1\})
 =\frac{2\rho^2/(1-\rho)+2\sum_{k\ge2}J(\rho^k)}
            {2\rho(1+2R'(\rho))},\quad}                             \tag{25}
\]
where J is uniquely specified by the additive statistic below or, equivalently, its recurrence (26). Here the exponential \(e^{-\rho}\) is the ordinary exponential function, not the model indicator e.

We give the derivation, crediting the underlying finite-graph nullity theorem. Royle [Ro, Corollary 4.1] proves that the adjacency rank of a cograph equals the number of its distinct nonzero adjacency rows. In the canonical cotree any pair of leaves with the same parent of union type has identical adjacency rows. Conversely a pair of leaves x,y with identical rows must have union-labelled lowest common ancestor v (they are nonadjacent). If x is not a direct child of v, the child of v above x has join label, so some leaf z in another branch of that child is adjacent to x and nonadjacent to y. This contradicts equality of the rows. The same holds for y. Thus the nontrivial identical-row classes are exactly the sets of direct leaf children at union nodes. An isolated vertex is precisely a direct leaf child of a union-labelled root, for n≥2: a leaf below any join ancestor has a neighbor, while an isolated root leaf has none.

For a hierarchy F, let \(l(F)\) be its number of root children that are leaves (zero when F is a leaf), and put \(g(F)=(l(F)-1)_+\). The rank theorem therefore yields
\[
 \operatorname{mult}_G(0)
       =\sum_{v:\ {\rm type}(v)={\rm union}} g(T_v)
        +{\bf1}_{\{\text{root is a union node with a leaf child}\}},
       \qquad n\ge2.
\]
The correction is at most one, including when many isolated vertices are present: the identical zero rows contribute their entire class size rather than its size minus one. Since \(0\le g(F)\le d(F)\), equations (15) and (18) imply that either parity-restricted normalized toll converges in probability and mean to the same constant, one-half of the mean limit of the unrestricted normalized toll. The reflection symmetry already proved then gives equality of the limiting masses at 0 and −1; no new finite-graph characterization at −1 is needed.

Define the root-toll and additive-total series
\[
 B(z)=\sum_F w_F g(F)z^{|F|},\qquad
 J(z)=\sum_T w_Tz^{|T|}\sum_{v\in V(T)}g(T_v).
\]
The exact root decomposition gives
\[
 B(z)=
 \begin{cases}
 M(z)z^2/(1-z),& e=1,\\
 M(z)(z-1+\exp(-z)),& e=0.
 \end{cases}
 \qquad
 (2-M(z))J(z)=B(z)+eM(z)\sum_{k\ge2}J(z^k).                         \tag{26}
\]
Indeed in the ordinary multiset formula the singleton-leaf branch factor is \((1-z)^{-1}\), the complementary multiset contributes \(M(z)(1-z)\), and the toll-weighted leaf factor is \(\sum_{\ell\ge2}(\ell-1)z^\ell=z^2/(1-z)^2\). In the labelled SET formula the complementary factor is \(M(z)\exp(-z)\), and the toll-weighted factor is \(\sum_{\ell\ge2}(\ell-1)z^\ell/\ell!=(z-1)\exp(z)+1\). Both exclude empty and unary roots automatically. The recurrence for the total additive statistic is the same differentiation as (17). In particular \(J(0)=0\) and the recurrence determines its coefficients in increasing order, since \(2-M(0)=1\) and higher arguments have no constant term. The original nonnegative additive statistic also bounds its coefficients by \(2n[z^n]H\), ensuring convergence of all the higher-argument terms at \(\rho\).

Comparing the order \(1-z/\rho\) terms of the implicit equation in Section 4 yields the exact identity \(\beta^2=\rho(1+2R'(\rho))\). From (9),(26),
\[
 J(z)=\frac{B(\rho)+2e\sum_{k\ge2}J(\rho^k)}
              {2\beta}(1-z/\rho)^{-1/2}+O(1)
\]
in the same slit domain; higher arguments are analytic there as in (17). Coefficient transfer divided by (10) makes the mean unrestricted normalized toll tend to the numerator divided by \(\beta^2\). The parity half and \(M(\rho)=2\) give (24) and (25). The finite-graph rank theorem, not the asymptotic endpoint mass, is the classical antecedent. All connectivity restrictions give the same respective masses by the root-label argument above.


### 6.2. Exact topological support

Both limiting measures have topological support exactly
\[
                     (-\infty,-1]\ \cup\ [0,\infty).                \tag{27}
\]
In particular each open interval outside the excluded gap that contains a nonempty open subinterval of one of these two rays has strictly positive measure.

This is an immediate application of an existing density construction to the exact atom theorem, not a new claim about density of cograph eigenvalues. The Omega/trureturing proof of the Manna–Mandal–Tura eccentricity-density question [O, route, lines 43–45] explicitly constructs cographs \(X=K_1\vee(sK_1\sqcup rK_2)\) with adjacency eigenvalues dense in (0,1). For completeness its quotient characteristic factor is
\[
             f(z)=z^2(z-1)+s(1-z)-2rz
\]
and at a root \(0<z<1\) the cell values \((z(z-1),z-1,z)\) on the apex, isolated-copy vertices and matched-copy vertices respectively satisfy the adjacency eigenvector equation. For any \(0<a<b<1\), take positive integers r sufficiently large and s strictly between \(2ra/(1-a)+a^2\) and \(2rb/(1-b)\); the values \(f(a)>0>f(b)\) give a root in (a,b). This reproduces the explicitly credited adjacency step of [O], which used an antisymmetric copy embedding in eccentricity matrices.

If every vertex of a cograph is replaced by a clique of size m, with all cross edges present precisely when their original vertices were adjacent, the resulting graph is a cograph (equivalently replace leaves of its cotree by join nodes, then canonicalize). On vectors constant on every clique, the adjacency action is \(mA+(m-1)I\). Thus the adjacency spectrum set \(\mathcal S\) is dense in \((m-1,2m-1)\) for each integer \(m\ge1\). The closures of these intervals cover \([0,\infty)\). The complement of the two-copy zero-sum eigenvector extension in Section 6 has eigenvalue \(-1-\lambda\) whenever \(\lambda\in\mathcal S\), so \(\mathcal S\) is also dense on the other ray. The cograph gap theorem [MT] gives the reverse inclusion \(\overline{\mathcal S}\subseteq(-\infty,-1]\cup[0,\infty)\). Finally all points of \(\mathcal S\) are atoms by Theorem B, so the support contains its closure. Every finite cograph measure is supported on the closed union of rays, and weak limits share this property. This proves (27); it does not imply that the full limiting measure is purely atomic.

## 7. Prior scope and verification

[S] Justin Salez, *Every totally real algebraic integer is a tree eigenvalue*, JCT B 111 (2015), 249–256, actual https://arxiv.org/pdf/1302.4423v2 . The paper proves undilated tree realization and uses it to resolve the Ben Arous sparse Bernoulli spectral atom question. It explicitly credits arithmetic log-Hölder exclusion as prior. Our dense dependent cograph model is a different random graph class and the characteristic-matrix normalization here is unscaled. We do not count Salez's theorem as ours.

[ATV] M. Abért, A. Thom and B. Virág, *Benjamini–Schramm convergence and pointwise convergence of the spectral measure*, actual https://www.renyi.hu/~abert/luckapprox.pdf . Prior pointwise arithmetic spectral separation and integer-spectrum methods. We prove directly our local discriminant bound and apply it using the uniform cograph tail (1); no general result requiring bounded graph degrees is applied to dense cographs.

[Ro] G. Royle, *The rank of a cograph*, Electronic Journal of Combinatorics 10 (2003), Note 11, actual https://emis.de/ft/7225 , Corollary 4.1. The finite nullity theorem is used in Section 6.1.

[MT] A. Mohammadian and V. Trevisan, *Some spectral properties of cographs*, Discrete Math. 339 (2016), 1261–1264; and *Spectral properties of cographs and P5-free graphs*, arXiv:1602.02069v2, https://arxiv.org/abs/1602.02069 . Classical eigenvalue-free interval, cotree/twin characterization.

[B] F. Bassino, M. Bouvel, V. Féray, L. Gerin, M. Maazoun and A. Pierrot, *Graphon convergence of random cographs*, Random Structures & Algorithms, DOI 10.1002/rsa.21002, actual full text https://www-lipn.univ-paris13.fr/~bassino/publications/Cographes.pdf ; and *Random cographs: Brownian graphon limit and asymptotic degree distribution*, DOI 10.1002/rsa.21033, actual publisher https://onlinelibrary.wiley.com/doi/abs/10.1002/rsa.21033 . These establish the precise random labeled/unlabeled cotree models and graphon/degree results. Neither graphon convergence nor normalized degrees gives the unnormalized empirical spectrum (3). We explicitly rely on the known hierarchy enumeration, not on an assumed graphon inference.

[WH] Wei Wang and Ximei Huang, *Almost all cographs have a cospectral mate*, arXiv:2507.16730v1, actual full source https://arxiv.org/html/2507.16730v1 , Section 3, Proposition 7, Theorem 10 and equation (13), and Discrete Mathematics 350 (Jan 2027) 115347, DOI 10.1016/j.disc.2026.115347. Their ordinary hierarchy equation, asymptotic and strict fixed-pattern avoidance are antecedents; we derive the parity first/second moments and tail toll control needed for a spectral law.

[O] Omega/trureturing, *Eccentricity eigenvalue density of connected cographs*, source https://www.trureturing.org/research/manna-mandal-tura-2026-cograph-eccentricity-density/ , actual published route lines 43–45, formal resolution module D5/S3/Combinatorics/SpectralGraph/Cographs/MannaMandalTuraEccentricityDensity. The adjacency density construction in (0,1) is explicitly proved there en route to its eccentricity result. Section 6.2 uses it as an antecedent and makes no first density claim.

[U] Blake Stone, *Every totally real algebraic number occurs, after an integer dilation, as an eigenvalue of a bounded-depth cograph*, preceding January 2, 2027 companion, immutable https://github.com/blakestone-x/math/blob/ce6ad93abb7ecfb15be0ebbd9371d69a70bc8132/Graph-Theory/SalezHoffmanEstes-MohammadianTrevisan-CographSpectralUniversality-ExactCommonDilation-AllTotallyRealNumbers-20270102/proof.md . It gives the scaled spectral realization in a join-of-biclique cograph and the arithmetic mod-two obstruction, explicitly crediting Hoffman–Estes–Salez and Mohammadian–Trevisan. It is used only for the arithmetic dilation corollary in Section 6, not for proving either the spectral limit or its exact atom characterization as the set \(\mathcal S\).

Classical analytic combinatorics (implicit function and square-root transfer), rank perturbation interlacing, integer discriminants and the cotree spectral decomposition principles are general antecedents, not claimed as new. The contribution here is their combination to obtain the deterministic raw empirical spectral laws, exact atomic support and the deterministic uniform local-concentration theorem for this graph class. 

**Verification receipt, January 2, 2027.** Independent director and two peer cold reconstructions of the 39,681-byte core found no mathematical gap: deterministic weighted-centroid rank compression, discriminant/low-degree root concentration, parity moment equations and large-fringe toll, uniform CDF and exact extending eigenvectors were each checked. The same two peers separately reconstructed the 47,464-byte integrated mathematics, including the exact nullity toll and both endpoint mass expressions and the credited Omega density transfer. The scaled universality parent is pinned above. Fresh full WRS (14,045 records) and AIRR (5,337 records) title/abstract searches and direct current literature searches found no matching unnormalized random cograph spectral or exact endpoint-mass law. The distinct Brownian graphon/degree work and finite nullity and density theorems are credited directly. A broad canonical own-repository tree scan at b09dbb41bfc16c0185555de2868de17c1fddf4db found no corresponding spectral-law packet. This is scoped screening and independent mathematical validation, not external peer review or exhaustive priority certification.