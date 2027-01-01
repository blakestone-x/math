# Vertex-redundant local matrix completion implies global complex uniqueness: symmetric and alternating forms

Blake Stone — January 1, 2027

## Abstract

We prove the two global matrix-completion conjectures of Garamvölgyi, Jackson, Jordán and Villányi (arXiv:2511.00298v2, Conjecture 8.5 and §8.4), in the nonvacuous size range isolated by open problems RA-62 and RA-63. In both cases, if every one-vertex deletion is generically locally completable at a specified rank, then every generic matrix of that rank is uniquely determined among all matrices of at most that rank by the observed entries. The alternating result holds over the complex numbers and therefore implies the requested real theorem. We use an algebraic-function-field argument instead of a positivity or real-configuration-space argument. Deleting a vertex makes the other entries of any alternative completion algebraic over the remaining variables. Generic neighbor measurements then show that entries incident with that vertex are homogeneous linear functions of its coordinates (quadratic on the diagonal). Separately applying this to all vertices forces a fixed bilinear coefficient form for every pair. Infinitesimal form symmetries reduce these coefficients to entrywise scalar multipliers, except for a genuine two-dimensional complex symmetric case which we handle by a separate rank-two plane-intersection argument. The rank-stratified determinantal varieties then force diagonal-congruence multipliers, and the observed edges force the congruence to be trivial. The proof covers complex non-PSD completions and all lower-rank competitors.

## 1. Statements and precise source

Let \(r\ge2\) and \(P=(p_1,\ldots,p_n)\) be an \(r\times n\) matrix whose coordinates are algebraically independent over \(\mathbb Q\). For the symmetric problem put \(B=I_r\), \(X(P)=P^T P\). For the alternating problem \(r=2d\) is even, put
\[
 J=\begin{pmatrix}0&I_d\\-I_d&0\end{pmatrix},\quad B=J,\quad X(P)=P^T J P.
\]
We consider matrices over \(\mathbb C\). A graph specifies the entries observed: a simple graph in the alternating case, or a semisimple graph (loops allowed, no parallel edges) in the symmetric case. A loop specifies an observed diagonal entry. Other edges specify the corresponding off-diagonal entries; transpose symmetry determines the opposite half.

Write \(\mathcal V_r\) for the complex algebraic variety of symmetric, respectively alternating, \(n\times n\) matrices of rank at most \(r\). For a graph \(G\), write \(\pi_G\) for the linear observation map on this variety. The local-completion hypothesis for \(G\) means the differential of \(P\mapsto\pi_G(X(P))\) has the same generic rank as that of the complete map \(P\mapsto X(P)\). In the alternating case differentiation with respect to the \(p_i\) yields the source hyperconnectivity matrix after the same invertible \(J\)-coordinate change at each vertex. In the symmetric case this yields its symmetric-completion matrix, with a nonzero factor of two on loop rows. Thus these are exactly the generic rank conditions in [1].

**Theorem 1 (alternating completion).** Let \(r=2d\ge2\) and \(n\ge r+1\). Suppose \(G-v\) satisfies the local-completion hypothesis for every vertex \(v\). Then for every generic \(P\), the observed alternating products on the edges of \(G\) uniquely determine \(P^TJP\) among all complex alternating matrices of rank at most \(r\). In particular this proves the real conclusion of [1, Conjecture 8.5] and resolves the exact nonvacuous RA-62 statement.

**Theorem 2 (symmetric completion).** Let \(r\ge2\) and \(n\ge r+1\). Suppose the semisimple observation graph \(G-v\) satisfies the symmetric local-completion hypothesis for every vertex \(v\). Then for every generic complex \(P\), the observed entries uniquely determine \(P^TP\) among all complex symmetric matrices of rank at most \(r\). This establishes the complex analogue of [1, Lemma 1.5(a)] proposed in [1, §8.4] and resolves RA-63.

For completeness if \(3\le n\le r+1\), deletion has \(n-1\le r\), so the rank bound imposes no restriction on the smaller matrices (in the alternating case their largest possible rank is at most \(r\)). Its complete Jacobian has full coordinate rank; consequently every deletion must already observe all coordinates. Since \(n\ge3\), every pair of indices survives some deletion, so \(G\) is complete, making the claim immediate. This explains the size restrictions in the editorial problems. A literal unqualified claim in very tiny sizes is vacuous or false (e.g., alternating \(n=2\), unobserved off-diagonal entry, all one-vertex deletions vacuous). We do not claim uniqueness from vacuous deletion tests there. The proof covers all substantive sizes in the stated two questions.

The cited primary source [1] explicitly distinguishes the real PSD/symmetric completion case already known in Lemma 1.5(a), the alternating problem Conjecture 8.5, and the complex symmetric question in §8.4. We do not claim the prior real PSD or rectangular matrix criterion as new.

Throughout the proof suppose \(n\ge r+2\); the preceding paragraph handles the boundary case. All linear algebra is over a characteristic-zero field unless otherwise stated.

## 2. Local rank, generic fibers and neighbor spans

We record the algebraic facts used below. For \(m\ge r\), the variety of symmetric \(m\times m\) matrices of rank at most \(r\) is irreducible and has dimension
\[
        mr-r(r-1)/2,
\]
and the corresponding alternating variety, \(r\) even, has dimension \(mr-r(r+1)/2\). Indeed, all matrices in the respective varieties factor as \(Q^TBQ\) over an algebraically closed field, by diagonalization by congruence for symmetric forms or the symplectic normal form for alternating forms, padding zero rows as necessary. The polynomial image of the affine factor space is thus the entire variety, giving irreducibility. On the open full-row-rank factor locus the fibers consist exactly of left multiplication by the form-preserving group: the column span of \(Q\) is the whole \(r\)-space, so equal Gram products imply the unique invertible linear change of basis preserving the form. These groups have dimensions \(r(r-1)/2\) and \(r(r+1)/2\), respectively. Alternatively the dimension formulas follow by the invertible principal-block chart in §5. Thus the differential rank of the full Gram map is these dimensions, and local-completion rank equality means the image of the observation map has the full dimension of the rank variety.

We use the following standard consequence, spelled out for the function-field setting. If an observation map from the rank variety to the Zariski closure of its image has the full dimension of the rank variety, the induced inclusion of function fields is algebraic and finite. The generic fiber over the image's rational-function field is a zero-dimensional affine variety: equivalently, localization of the coordinate ring of the source by all nonzero elements of the image ring gives a finite field extension. (The localization is a finitely generated algebra over the image field and a domain of transcendence degree zero; Zariski's lemma implies it is a field finite over that field.) Hence every point of that generic fiber over any algebraically closed extension has coordinates algebraic over the observation field. No lower-rank point lies in a generic fiber, since the smaller rank variety has lower dimension; the image closure of that subvariety cannot contain the generic observation point. In the alternating case the next lower stratum has rank at most \(r-2\), in the symmetric case at most \(r-1\).

Fix a vertex \(i\). We first show it has at least \(r\) distinct **other** neighbors. In the alternating case, choose any vertex \(v\ne i\). Holding all other factor columns fixed while varying the \(i\)-th column gives an \(r\)-dimensional injective tangent family for the complete map on \(G-v\), since the \(n-2\ge r\) other generic columns span \(\mathbb C^r\) and \(B\) is nonsingular. Local rank equality means its differential kernel equals the complete differential kernel at a generic point, so the edge measurements incident with \(i\) in \(G-v\) must control every such variation. There must be at least \(r\) distinct neighbors left. In the symmetric case there may in addition be one loop measurement; at least \(r-1\) distinct other neighbors remain in \(G-v\). Since \(r\ge2\), \(i\) has some other neighbor. Choose \(v\) to be one of them. It follows that the original number of other neighbors is at least \(r\) (indeed at least \(r+1\) in the alternating case). For all generic original factors, any \(r\) such neighbor columns are independent.

The full graph \(G\) also has local-completion rank equality. This follows directly by separating the observations in \(G-i\) from \(r\) chosen independent neighbors of \(i\). Their differentials in the \(p_i\) variables have rank \(r\), whereas all observations in \(G-i\) have no dependence on those variables. The rank of the complete observation Jacobian is therefore at least the dimension of the deleted rank variety plus \(r\), which by the displayed dimensions is exactly the full rank-variety dimension. It cannot exceed that dimension. We can consequently apply the generic finite-fiber statement both to the full graph and every deletion.

We will also use two simple consequences of full local-completion rank equality and the preceding minimum-neighbor bound. The undirected graph after ignoring loops is connected: otherwise every connected component contains at least \(r+1\) vertices, whose generic columns span the factor space. Applying a nonzero infinitesimal form-preserving linear transformation to the columns in only one component preserves all observed entries but changes some cross-component complete product. Such a transformation exists for \(r\ge2\) in both form types, contradicting equality of kernels. And the graph with its loops included cannot be bipartite (a loop counts as an odd cycle). Indeed in a bipartite graph with no loops, multiply all columns in one side by \(e^t\), and all in the other side by \(e^{-t}\). The observed products do not change, but the complete products in a side do change to first order. Each side contains at least \(r\) distinct vertices by the neighbor bound, so there are nonzero generic within-side products in the alternating case as well as the symmetric one. Again this contradicts local rank equality. We conclude
\[
                   G\text{ is connected and has an odd cycle (possibly a loop).} \tag{1}
\]

## 3. Algebraic-function-field descent from vertex deletion

Take the factor coordinates \(p_{i,a}\) to be independent indeterminates over \(\mathbb C\). Let
\[
       K=\mathbb C(p_{i,a}:i\in[n],a\in[r]),\qquad \Omega=\overline K .
\]
Choose an arbitrary alternative matrix \(Y\in\mathcal V_r(\Omega)\) with the same observed entries as \(X=P^T B P\). The full generic-fiber argument of §2 applies, so every entry of \(Y\) is algebraic over the field generated by the observed entries. We prove \(Y=X\). The arbitrary choice of an algebraic point in this generic fiber, rather than a preselected analytic branch, is important.

For each \(i\) let \(K_i\subset K\) be the rational-function field generated by the original columns other than \(i\), and let \(\Omega_i\) be its relative algebraic closure in \(\Omega\). It is algebraically closed: any root in \(\Omega\) of a polynomial with coefficients algebraic over \(K_i\) is again algebraic over \(K_i\). The \(r\) variables of \(p_i\) remain algebraically independent over \(\Omega_i\), since algebraic base extension preserves their transcendence degree.

The deletion hypothesis and §2 imply that the principal submatrix \(Y^{(i)}\) on all indices other than \(i\) has rank exactly \(r\), and each of its entries belongs to \(\Omega_i\). Indeed the observed entries of \(G-i\) are its generic image point over \(\mathbb C\), and their field is contained in \(K_i\). Factor \(Y^{(i)}\) over \(\Omega_i\) as
\[
          Y^{(i)}=Q_{-i}^{\,T} BQ_{-i},\qquad \operatorname{rank}Q_{-i}=r .
\]
There is a column \(q_i\in\Omega^r\) extending this specific factorization to all of \(Y\). To see it concretely, choose \(r\) independent columns of \(Q_{-i}\), indexed by \(S\). Their principal Gram block is invertible because \(B\) is nonsingular and these columns form a basis. Solve the \(r\) linear equations \(q_s^T Bq_i=Y_{si}\), \(s\in S\), for \(q_i\). The resulting block matrix agrees with \(Y\) on the principal block \(S\) and its rows and columns; since rank is at most \(r\), all remaining entries are uniquely determined by that invertible block and those cross entries (the Schur complement is zero). Thus it is indeed a factorization of \(Y\), with all columns other than \(i\) in \(\Omega_i\). It may be a different full factorization for each \(i\); we do not need a simultaneous choice.

Choose \(r\) neighbors \(j_1,\ldots,j_r\) of \(i\). Their original \(p_{j_s}\) form a basis over \(K_i\). For each such neighbor the observed equality, oriented in the same order using the known transpose symmetry if necessary, reads
\[
             q_{j_s}^TBq_i=p_{j_s}^TBp_i,\qquad 1\le s\le r.      \tag{2}
\]
The alternative columns \(q_{j_s}\) are independent over \(\Omega_i\): if a nonzero linear combination over that field made the left-side row forms vanish, the same combination of the right-side forms would be zero at \(p_i\), impossible by the algebraic independence of \(p_i\) over \(\Omega_i\) and independence of the original neighbors. Therefore (2) solves \(q_i\) as a homogeneous linear function of \(p_i\), with coefficients in \(\Omega_i\).

We have proved all of the following for the **entries of \(Y\)**, independently of the chosen auxiliary factorization:
- an entry \(Y_{jk}\) with \(j,k\ne i\) is algebraic over \(K_i\);
- every off-diagonal entry incident with \(i\) is a homogeneous linear function of \(p_i\) with coefficients in \(\Omega_i\);
- every symmetric diagonal entry \(Y_{ii}\) is a homogeneous quadratic in \(p_i\) with coefficients in \(\Omega_i\).

### 3.1. A precise derivation argument

For each variable \(p_{i,a}\), let \(\partial_{i,a}\) denote its usual derivation of \(K\), extended uniquely to \(\Omega\). Such extension is canonical in characteristic zero: for an algebraic root \(z\) with minimal polynomial \(f\), differentiating \(f(z)=0\) gives \(Dz=-(D f)(z)/f'(z)\), with \(f'(z)\ne0\); this uniquely defines the derivation on a finite separable extension, and hence on their union. Since the original coordinate derivations commute, their commutators on \(\Omega\) are derivations restricting to zero on \(K\), so they too are zero. A derivation with respect to \(p_{i,a}\) annihilates \(\Omega_i\), by the same algebraic rule.

The common constants of all these coordinate derivations on \(\Omega\) are precisely \(\mathbb C\). Indeed if all derivatives of \(z\in\Omega\) vanish, differentiating its monic minimal polynomial over \(K\) produces a polynomial of strictly smaller degree vanishing at \(z\). It must be the zero polynomial. Each coefficient is thus a rational function annihilated by every partial derivative, hence a complex constant. The minimal polynomial is over \(\mathbb C\), which is algebraically closed, so \(z\in\mathbb C\). The claim about rational functions follows, for instance, by considering each variable individually over the rational-function field in the others: characteristic zero rational functions with zero formal derivative in that variable are constants in that field.

Fix distinct \(i,j\). The mixed derivatives
\[
       b_{ij,ab}=\partial_{i,a}\partial_{j,b}Y_{ij}
\]
are annihilated by every \(\partial_{k,c}\): for \(k\ne i,j\) the entry itself is annihilated; for \(k=i\) or \(j\) every second derivative in that column is zero by the homogeneous linearity just proved. Commutation allows these claims in either derivative order. Hence \(b_{ij,ab}\in\mathbb C\). The Euler identity for homogeneous linearity in each column, applied in succession, now gives
\[
       Y_{ij}=\sum_{a,b}p_{i,a}p_{j,b}\,
                      \partial_{i,a}\partial_{j,b}Y_{ij}
               =p_i^T B_{ij}p_j,\qquad B_{ij}\in\mathbb C^{r\times r}.   \tag{3}
\]
For a symmetric diagonal entry the same constant-field argument applies to its second derivatives in \(p_i\): all third derivatives there and all derivatives in other columns vanish. The Euler identity of degree two gives
\[
                 Y_{ii}=p_i^T B_{ii}p_i,\qquad B_{ii}=B_{ii}^T
                         \in\mathbb C^{r\times r}.                    \tag{4}
\]
For example \(B_{ii,ab}=\frac12\partial_{i,a}\partial_{i,b}Y_{ii}\).
This proves fixed bilinear and quadratic coefficient forms for an arbitrary generic completion. In particular no continuity, single-valued global branch, or unproved assertion about monodromy is being used.

## 4. Invariance of the coefficient forms

For any constant matrix \(T\) satisfying
\[
                    T^T B+BT=0,
\]
the derivation \(D_T=\sum_{i,a}(Tp_i)_a\partial_{i,a}\) annihilates every entry of \(P^TBP\), and in particular every observed coordinate. Since each \(Y_{ij}\) is algebraic over the full observed field, the separable derivative rule annihilates it as well. Applying this to (3) and using the independent original indeterminates gives
\[
                       T^TB_{ij}+B_{ij}T=0                       \tag{5}
\]
for \(i\ne j\). For a diagonal form (4), the same conclusion follows because the matrix on the left is symmetric and its quadratic polynomial vanishes identically. This derives simultaneous infinitesimal form-invariance without assuming a disconnected symmetry acts trivially on individual algebraic branches.

In the alternating case (5) says \(J^{-1}B_{ij}\) commutes with every symplectic Lie algebra matrix \(T\). Such a commutant is scalar, as seen directly in the standard symplectic coordinates: the diagonal matrices \(\operatorname{diag}(t_1,\dots,t_d,-t_1,\dots,-t_d)\) in that Lie algebra may be chosen with all distinct diagonal entries, so a commuting matrix is diagonal. The Lie matrices with a block \(A\) in their upper left and \(-A^T\) in their lower right, and those with arbitrary symmetric upper-right or lower-left blocks, then force all corresponding diagonal entries to agree (the within-half off-diagonal elementary blocks link all positions in a half, and the diagonal off-blocks link the two halves). This also works for \(d=1\). Consequently
\[
                  Y_{ij}=c_{ij}X_{ij}\quad(i\ne j),\qquad
                    c_{ij}=c_{ji}\in\mathbb C.                        \tag{6}
\]
The diagonals of both alternating matrices are zero.

For the symmetric case with \(r\ge3\), the commutant of all \(E_{ab}-E_{ba}\) is also scalar. For distinct indices \(c,a\), choose \(b\) different from both. Commutativity with \(E_{ab}-E_{ba}\), on entries in row \(c\), implies the entries in columns \(a,b\) of row \(c\) vanish. Thus the matrix is diagonal. Commutativity on the \(a,b\) plane forces its two corresponding diagonal entries equal. Applying this to (5) with \(B=I_r\) yields
\[
                  Y_{ij}=c_{ij}X_{ij}\quad\text{for all }i,j,\qquad
                    c_{ij}=c_{ji}\in\mathbb C.                        \tag{7}
\]
The exceptional symmetric dimension \(r=2\) will be handled separately in §6; its connected orthogonal Lie algebra has a nonscalar commutant, so (7) cannot be assumed there.

By (6),(7), in these first two cases we have the entrywise linear map \(L_C:Z\mapsto C\circ Z\) with the symmetric constant coefficient array \(C\) (ignore its diagonal in the alternating case). The identity that \(Y\) has rank at most \(r\) is a polynomial identity for the original indeterminate \(P\). Since every matrix in \(\mathcal V_r\) has a factorization, this proves \(L_C(\mathcal V_r)\subseteq\mathcal V_r\) for **all** complex matrices in the rank variety. Observed coefficients are exactly one, since every observed original coordinate is a nonzero polynomial (including a symmetric loop). Thus \(\pi_G L_C=\pi_G\) on \(\mathcal V_r\).

## 5. Rank strata force diagonal congruence

By full local rank equality, the observation image of \(\mathcal V_r\) has dimension \(\dim\mathcal V_r\). The same is true of the observation image of \(L_C(\mathcal V_r)\), since the observations agree. Therefore the Zariski closure of \(L_C(\mathcal V_r)\) has full dimension in the irreducible variety \(\mathcal V_r\) and equals it. No active coefficient \(c_{ij}\) can vanish: otherwise this image would lie in a coordinate hyperplane not containing \(\mathcal V_r\). In particular \(L_C\) is an invertible linear transformation of the ambient symmetric or alternating space. Its image of the closed rank variety is closed, so
\[
                             L_C(\mathcal V_r)=\mathcal V_r.          \tag{8}
\]
The key point is the dimension argument, not an assumption that every coefficient array is algebraically invertible at the outset.

We recall explicitly why (8) forces preservation of the least nonzero rank stratum. On the rank-\(s\) stratum of either type there is an invertible \(s\times s\) principal block: in a rank-\(s\) factorization choose \(s\) basis columns. Around such a point, a block matrix with this principal block \(A\) invertible has rank
\[
          s+\operatorname{rank}(D-B_2 A^{-1}B_1),
\]
where \(B_1,B_2\) are the two cross blocks and \(D\) the remaining principal block; the residual has the same symmetry type. The block coordinates \((A,B_1,D-B_2A^{-1}B_1)\) give an algebraic smooth chart for the ambient open set, with the rank-\(r\) condition exactly the residual rank-\((r-s)\) condition. At \(s=r\) this is a smooth chart because the residual is identically zero. At \(s<r\), the residual zero is a singular point of the smaller proper rank cone: that cone spans its entire ambient space (rank-one symmetric matrices span symmetric matrices; rank-two alternating matrices include the elementary alternating basis), so no nonzero linear polynomial vanishes on it. Its tangent space at zero is therefore its full ambient space, strictly larger than its dimension. The cone is proper because \(n\ge r+2\), also in the alternating case, and \(r-s\) is positive (at least two in the alternating case). This establishes that the singular locus of a proper symmetric rank-\(r\) variety is the rank-\((r-1)\) variety, and that of a proper alternating rank-\(r\) variety is the rank-\((r-2)\) variety. The same argument applies iteratively down each chain. An ambient algebraic linear isomorphism preserving a variety preserves its smooth and singular loci. Equation (8) consequently implies preservation of the rank-one symmetric variety, respectively the rank-two alternating variety.

In the symmetric case \(r\ge3\), apply \(L_C\) to the all-ones symmetric rank-one matrix. This shows that \(C\) has rank one. It is a symmetric matrix with every entry nonzero, so over \(\mathbb C\) there is a vector \(a\) with every coordinate nonzero such that
\[
                                c_{ij}=a_i a_j .                     \tag{9}
\]
This also proves the diagonal relation.

For the alternating case, preservation of rank-two alternating matrices means for every four distinct indices \(i,j,k,l\), their \(4\times4\) principal Pfaffian vanishes both before and after multiplication of the entries. For the rank-two matrices arising as \(uv^T-vu^T\) on these four indices, the three two-entry products in the Pfaffian satisfy only their one displayed linear relation: using \(u,v\) supported on the appropriate two disjoint pairs in turn gives the product triples \((1,0,-1)\) and \((0,1,1)\), up to consistent signs, spanning that plane. Thus preservation gives
\[
                     c_{ij}c_{kl}=c_{ik}c_{jl}=c_{il}c_{jk}.          \tag{10}
\]
Equivalently one can choose the four two-dimensional columns to be two copies each of the two independent basis vectors in each of the three possible partitions; one term then vanishes and the other two are nonzero, yielding the same equalities. Since all off-diagonal \(c_{ij}\ne0\) and \(n\ge4\), (10) gives (9) for all distinct indices. Explicitly fix indices 1,2. The ratio \(\theta=c_{2i}/c_{1i}\) is constant over \(i\ge3\) by (10). Choose \(a_1\) with \(a_1^2=c_{12}/\theta\), put \(a_2=\theta a_1\), \(a_i=c_{1i}/a_1\) for \(i\ge3\). The product for \(i,j\ge3\) follows from \(c_{12}c_{ij}=c_{1i}c_{2j}\); those involving 1 or 2 follow by construction. Thus again the effect is diagonal congruence.

For every observed edge \(ij\) with \(i\ne j\), (9) gives \(a_i a_j=1\). By connectedness \(a_i\) alternates between a fixed value and its reciprocal along paths. An odd cycle forces the value to equal its reciprocal; in the symmetric case an observed loop has exactly the same effect through \(a_i^2=1\). By (1), all \(a_i\) are the same \(+1\) or all the same \(-1\). Therefore all coefficients in (9) are one. This proves \(Y=X\) for the alternating case and the symmetric case \(r\ge3\).

## 6. The two-dimensional complex symmetric case

For \(r=2\) the derivation-centralizer shortcut for (7) is not valid. We use the extra rank-two structure instead. Introduce isotropic coordinates \((u_i,v_i)\) by a fixed complex invertible change of basis so
\[
                              X_{ij}=u_i v_j+v_i u_j .
\]
For example \(u_i=(p_{i,1}+i p_{i,2})/\sqrt2\), \(v_i=(p_{i,1}-i p_{i,2})/\sqrt2\). These variables are still algebraically independent over \(\mathbb C\). The simultaneous form-preserving infinitesimal direction \(u_i\mapsto e^t u_i,\ v_i\mapsto e^{-t}v_i\) is annihilated by all the alternative entries by §4. Bilinearity (3) and quadraticity (4) therefore force
\[
 \begin{split}
      Y_{ij}&=\alpha_{ij}u_i v_j+\alpha_{ji}u_j v_i\quad(i\ne j),\\
      Y_{ii}&=2\alpha_{ii}u_i v_i,\qquad \alpha_{ij}\in\mathbb C .
 \end{split}                                                       \tag{11}
\]
Here the two coefficients on a pair need not yet be equal. Observed off-diagonal edges give \(\alpha_{ij}=\alpha_{ji}=1\); observed loops give \(\alpha_{ii}=1\). Since the rank-two identity for \(Y\) is polynomial in all the original coordinates, it holds for every specialization. Specialize every \(v_i=1\), and let \(u_i=z_i\) vary freely. Writing \(A=(\alpha_{ij})\) and \(a_i\) for the column transpose of its \(i\)-th row, we obtain the \(\mathbb C\)-linear matrix family
\[
            Y(z)=\operatorname{diag}(z)A+
                 A^T\operatorname{diag}(z)
                 =\sum_i z_i(e_i a_i^T+a_i e_i^T),
               \qquad\operatorname{rank}Y(z)\le2
                         \text{ for every }z\in\mathbb C^n .          \tag{12}
\]
Each \(a_i\) has at least two nonzero off-diagonal entries, by the minimum-neighbor bound in §2 and the observed equalities. Thus \(e_i,a_i\) are independent. Each summand \(Y_i=e_i a_i^T+a_i e_i^T\) of (12) has rank exactly two, with column plane \(L_i=\operatorname{span}(e_i,a_i)\).

We claim that these planes have a common line. First, any two of them intersect nontrivially: otherwise the four vectors spanning them are independent, and the sum \(Y_i+Y_j\) has rank four by writing it as a congruence of the nonsingular direct sum of two \(2\times2\) exchange matrices, contradicting (12). A family of pairwise-intersecting two-dimensional linear subspaces either has a common line or is contained in a single three-dimensional space. To verify this elementary fact, if two planes \(L_1,L_2\) are distinct, let \(L=L_1\cap L_2\) and \(S=L_1+L_2\), of dimensions one and three. Any family plane not contained in \(S\) must meet both \(L_1,L_2\) on the same line \(L\), since distinct lines of those intersections would span it in \(S\). If there is such an outside plane, its intersection with \(S\) is exactly \(L\); every other family plane contained in \(S\) must meet it, hence contain \(L\) as well. If there is no outside plane, they all lie in \(S\). If every plane initially coincides, the common-line conclusion is immediate. This proves the fact. In our setting \(e_i\in L_i\) span all \(\mathbb C^n\), and \(n\ge4\), so the three-space alternative is impossible.

Let \(a\ne0\) generate the common line. Its support cannot have size one: if \(a\) is proportional to \(e_k\), every \(L_i\) for \(i\ne k\) is \(\operatorname{span}(e_i,e_k)\), so \(a_i\) has at most one nonzero off-diagonal entry, a contradiction. If its support has size two, for an index \(i\) in the support we have \(a,e_i\) independent and again \(L_i=\operatorname{span}(e_i,a)\), with only one possible nonzero off-diagonal entry in the \(i\)-th row. Thus the support has size at least three. In particular for every \(i\) there are constants \(t_i\ne0,b_i\) such that
\[
                         a_i=t_i a+b_i e_i .                          \tag{13}
\]
The coefficient \(t_i\) is nonzero since \(a_i\) has nonzero off-diagonal entries.

For any distinct \(i,j\), the three vectors \(a,e_i,e_j\) are independent. In that basis the rank of \(z_iY_i+z_jY_j\) equals the rank of its symmetric coefficient matrix
\[
                 \begin{pmatrix}
                      0&t_i z_i&t_j z_j\\
                      t_i z_i&2b_i z_i&0\\
                      t_j z_j&0&2b_j z_j
                   \end{pmatrix} .
\]
This uses the full column rank of the matrix of these three vectors, so congruence into the ambient space preserves the coefficient rank. Its determinant is
\[
                  -2b_jt_i^2 z_i^2z_j-2b_it_j^2 z_i z_j^2 .
\]
It vanishes identically by (12), and \(t_i,t_j\ne0\), hence \(b_i=b_j=0\). Varying the pair shows \(b_i=0\) for all \(i\). Accordingly \(A=t a^T\) is rank one.

The observed edges impose \(t_i a_j=t_j a_i=1\) for every \(ij\) (and \(t_i a_i=1\) at an observed loop). In particular each \(a_i\ne0\) since every vertex has a neighbor. Along an edge one obtains \(t_i a_i=t_j a_j\); by connectedness all these products equal one common \(s\ne0\). Then the edge relation gives \(t_i/t_j=1/s\) and also \(t_j/t_i=1/s\), so \(s^2=1\). If \(s=-1\), the nonzero \(t_i\)'s alternate sign along edges, impossible on an odd cycle; an observed loop also forces \(s=1\). By (1), \(s=1\); connectedness now implies all \(t_i\) equal and every \(a_i\) its reciprocal. Thus every \(\alpha_{ij}=1\), and (11) gives \(Y=X\). This completes the symmetric rank-two case and the generic-function-field proof.

## 7. From the generic fiber to every generic configuration

The argument proved that over \(\overline{\mathbb C(p_{i,a})}\) every alternative matrix with the given polynomial observations is exactly \(X\), including possible lower rank competitors. We explain why it yields the asserted conclusion for any complex or real \(P\) whose coordinates are algebraically independent over \(\mathbb Q\), not merely almost all factorizations. For each possible unobserved coordinate indexed by \(ij\), the existence of a different completion is encoded by finitely many polynomial equations with rational coefficients in \(P,Y,z\): symmetric or alternating linear equations, the rank minors, the observed equalities, and
\[
                            z\,(Y_{ij}-X_{ij})=1
\]
for an auxiliary scalar \(z\). (Use the fixed rational standard \(J\) or \(I\).) This polynomial system over \(\mathbb Q(p_{i,a})\) has no solution in its algebraic closure, since such a solution would also embed in an algebraically closed extension of \(\mathbb C(p_{i,a})\), contradicting the result above. More explicitly the generic fiber over \(\mathbb C(p_{i,a})\) is empty for this system, so its ideal contains 1; by faithful field extension the same is true over \(\mathbb Q(p_{i,a})\). A polynomial Bézout certificate for 1 over that rational-function field, after clearing denominators, yields a nonzero polynomial in the coordinates of \(P\) with rational coefficients which must vanish whenever this different completion exists. No algebraically independent \(P\) over \(\mathbb Q\) can satisfy it. Repeat for the finitely many coordinates. This proves uniqueness for every generic factor as defined in [1], even though our coefficient calculations used the convenient complex constant field and an auxiliary \(\sqrt2,i\) basis change. The real alternating conclusion is immediate because any competing real matrix is also an allowed complex one.

Therefore both the complete RA-62 and RA-63 problems in their stated size ranges are answered affirmatively. No positivity, real-only rigidity argument, or restriction to competitors with generic entries is used.

## 8. Consequences using the primary source's degree bounds

These two results in particular give sharp minimum-degree sufficient criteria in the sufficiently-large-order regime of [1]. For rank \(r=2d\) alternating matrices, [1, Theorem 1.2(a)] gives local hyperconnectivity for order \(m\ge h_r\) and minimum degree at least \((m+r-1)/2\). Thus if \(n-1\ge h_r\) and \(G\) has minimum degree at least \((n+r)/2\), every deletion has minimum degree at least \((n+r-2)/2=((n-1)+r-1)/2\). Apply Theorem 1 above to obtain unique global alternating completion over \(\mathbb C\), hence over \(\mathbb R\).

For symmetric rank \(r\), [1, Theorem 1.2(b)] gives the local criterion minimum degree \((m+r-1)/2\), with all loopless vertices having degree at least \((m+r)/2\) (loops counted once). Thus if \(n-1\ge s_r\) and the semisimple observation graph has minimum degree at least \((n+r)/2\), with all loopless vertices degree at least \((n+r+1)/2\), the corresponding local hypotheses hold in every deletion, and Theorem 2 above gives complex symmetric uniqueness. In particular the sufficient uniform row-count condition of at least \((n+r+1)/2\) specified entries in each row, including its diagonal if specified, has exactly the complex extension anticipated by [1, §8.4]. Integer conditions are interpreted by rounding upward. These are consequences of the source's local degree theorems; no new claim about their optimality or improved thresholds is made here.

## 9. References, source and audit scope

[1] D. Garamvölgyi, B. Jackson, T. Jordán, S. Villányi, *Sufficient conditions for bipartite rigidity, symmetric completability and hyperconnectivity of graphs*, arXiv:2511.00298v2, https://arxiv.org/html/2511.00298v2 . Actual §§8.3–8.4, Conjecture 8.5, Proposition 8.4 and the complex analogue of Lemma 1.5(a) are the original problems. Theorems 1.2(a),(b), notation and local matroid criteria are credited. The actual text states the global alternating conjecture and explicitly proposes the complex symmetric extension. The real PSD and rectangular cases are prior and not claimed here.

[2] B. Jackson, T. Jordán, S. Tanigawa, *Unique low rank completability of partially filled matrices*, Journal of Combinatorial Theory Series B 121 (2016), 432–462. Prior real symmetric/rectangular rank-completion theory, cited in [1] for its Lemma 1.5 and §8.4. We make no claim to have first established the real PSD sufficient condition.

[3] A. Townsend, *Open Problems in Numerical Linear Algebra*, exact RA-62 (unique skew-symmetric completion) and RA-63 (complex symmetric uniqueness), status checked January 1, 2027. https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/randomized-and-low-rank-approximation/RA-62/README.md and https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/randomized-and-low-rank-approximation/RA-63/README.md . Both canonical statements explicitly include the nonvacuous size restriction and permit lower-rank competitors.

The algebraic geometry facts used are elementary rank-variety dimension, generic finite fibers and their field formulation, and the singular-locus stratification, whose local chart proof is given above. The separable derivation arguments and the symmetric rank-two plane argument are supplied explicitly. We distinguish these ingredients from the new application to the two stated global-completion questions.

The actual latest source arXiv:2511.00298v2 (March 13, 2026), §§8.3–8.4, was directly read: both precise conjectural extensions are stated, and the prior real PSD criterion is credited. Targeted current searches and whole title/abstract/author registry queries of WRS (14,045 entries) and AIRR (5,212 entries) found no matching later theorem. A fresh full own repository tree at 416b53ee (87,218 paths), including broad author and vertex-redundant/skew/complex-symmetric completion aliases, found no matching packet. Three independent internal cold mathematical audits reconstructed the full derivation and field argument, exceptional symmetric dimension-two rank-plane proof, and generic-specialization descent. These are scoped novelty and internal mathematical checks, not a claim of external peer review or absolute priority.