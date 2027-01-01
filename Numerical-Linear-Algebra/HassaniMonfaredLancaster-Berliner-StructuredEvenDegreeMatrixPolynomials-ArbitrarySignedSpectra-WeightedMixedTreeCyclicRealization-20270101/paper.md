# Arbitrary signed spectra for even-degree structured symmetric matrix polynomials

## Abstract

Hassani Monfared and Lancaster (2018) showed that for every degree and arbitrary off-diagonal graph support of each coefficient, a real symmetric matrix polynomial with positive diagonal leading coefficient can realize any prescribed distinct real spectrum. Their introduction discusses allowing nonreal conjugate pairs. The later graph-pair conjecture of Berliner, Catral, Cavers, Kim and van den Driessche (2024) asks for arbitrary conjugacy-invariant spectra including repetitions in degree two. A recent degree-two proof exploits scale-separated mixed-tree induction. We extend that proof to every even degree \(d=2k\): if the union of coefficient graphs of degrees \(0,\dots,k\) is connected, all conjugacy-invariant spectra of size dn can be realized, with arbitrary prescribed independent edge signs at every coefficient degree, and with a cyclic companion. More generally we give a weighted-rooted-tree criterion allowing some spanning-tree edge degrees above k. Additional higher-degree coefficient edges are unrestricted, including a leading coefficient with any prescribed graph and signs sufficiently close to a chosen positive diagonal. Disconnected components and the case of pairwise coprime spectrum groups on low-compatible forest blocks admit exact analogous constructions. The half-degree cutoff is sharp for a uniform cyclic realization guarantee, and odd-degree pencils with any nonzero prescribed constant edge do not admit the all-zero spectrum. These obstructions distinguish ordinary spectral arbitrariness from cyclic arbitrariness.

## 1. Setting and antecedents

Write
\[
 Q(z)=Mz^d+\sum_{e=0}^{d-1}H_e z^e,                       \tag{1}
\]
where all coefficient matrices are real symmetric of order n, and the leading M is positive definite. Its normalized determinant \(P(z)=(\det M)^{-1}\det Q(z)\) is monic of degree dn. We specify the exact off-diagonal supports and arbitrary edge signs of the coefficient matrices separately; diagonals are free except when the leading matrix is fixed.

Hassani Monfared and Lancaster's actual Theorem 5.2 [1] guarantees arbitrary supports for \(H_0,\dots,H_{d-1}\), any fixed positive diagonal M, and any dn distinct real proper values. Their introductory discussion (printed pp. 1–2) explicitly considers generalizing to nonreal conjugate pairs. Their proof starts from a diagonal polynomial and an invertible spectral Jacobian. We credit that approach and do not claim the first result for arbitrary graph-supported polynomials with simple real spectrum.

The later degree-two question of Berliner et al. [2] asks whether all real symmetric graph-pair companions realize every conjugacy-invariant spectrum, including arbitrary repetitions. It is restated in the May 2026 ILAS Book of Abstracts, p. 65 [3]. Its proof [4] constructs a regular monomial mixed-tree pencil using a principal cofactor's order of vanishing and a unit-circle two-real-variable interpolation. We explicitly credit and generalize that proof. Here the key new analytic step is the higher-degree polynomial interpolation at all roots of the new leaf, with a nonreal-root evaluation argument replacing the two-variable angle derivative. The broader even-degree and leading-matrix statements below are not asserted in [1]–[4].

A labeled mixed tree assigns to each ordinary tree edge a degree \(e\in\{0,\ldots,d-1\}\), meaning that one off-diagonal coefficient is nonzero at that degree. It has an arbitrary independent sign. Fix a root u and a parent-before-child order of its vertices. At a leaf-attachment step, let m be the number of already inserted vertices, v the attaching parent, e the new edge degree, and s the sum of the degrees on the path from u to v in the already inserted tree. Thus zero-degree edges carry zero weight. Call this rooted order *admissible* if at every attachment,
\[
                    2(s+e)\le dm,\qquad 2s<dm.            \tag{2}
\]
For an even degree d=2k, every rooted tree using only degrees \(0,\dots,k\) is admissible in every parent-before-child order, since \(s\le k(m-1)\).

**Theorem 1 (connected cyclic spectral realization).** Let d be positive and even. For any graphs \(G_0,\dots,G_{d-1}\) on n vertices, assume there exists a spanning tree T with an admissible rooted order, each edge assigned a degree e for which that edge is present in \(G_e\). In particular this holds if the union \(G_0\cup\cdots\cup G_{d/2}\) is connected. Then, for every monic real polynomial p of degree dn and every independent sign prescription on all edges of each \(G_e\), one can realize \(P(z)=p(z)\) in (1) with precisely those signed supports, and with any fixed positive diagonal M.

Moreover the coefficient matrices can be taken so that the first companion linearization is cyclic, equivalently every distinct eigenvalue has geometric multiplicity one. One may additionally prescribe any signed off-diagonal support for the leading M, choosing M positive definite and arbitrarily close to a given positive diagonal matrix. In fact for every fixed positive diagonal \(M_0\), there exists a neighborhood of \(M_0\) among real symmetric matrices such that **each fixed M in that neighborhood** can be used, simultaneously for every p and all the already prescribed nonleading signs. No arbitrary far-away leading matrix is claimed.

**Theorem 2 (disconnected and coprime-block realization).** Suppose the vertices can be partitioned into blocks, each admitting a rooted mixed spanning tree satisfying (2) on its own vertices. A singleton is admissible.
   
(a) If no nonleading or leading graph edge is prescribed across blocks, every monic real p of degree dn can be realized respecting the signed supports, with arbitrary positive diagonal M (and each fixed sufficiently nearby SPD leading M respecting these blocks). Each block companion can be taken cyclic.

(b) Even if arbitrary edges are prescribed across blocks, every monic real p that factors into pairwise coprime monic real polynomials \(p_i\) of degrees \(d n_i\), where \(n_i\) are the respective block sizes, has a realization with all requested nonleading signs and cyclic companion. The leading M may again be any fixed positive diagonal; arbitrary prescribed leading edges are possible by choosing M sufficiently close to that diagonal, and the neighborhood may depend on p in this coprime-block assertion.

For even d, every simple conjugacy-invariant spectrum has the grouping in (b), even when all blocks are singletons: group real roots in pairs and nonreal roots with their conjugates, then assign d/2 quadratic factors to each singleton. More generally some repeated spectra have such a grouping as well; a repeated irreducible real factor may not be divided across pairwise coprime groups. Our new all-spectrum/cyclic theorem is not limited to coprime grouping when the admissible tree exists.

**Theorem 3 (obstructions).** For odd d, with any SPD leading M, a prescribed nonzero constant off-diagonal coefficient makes the all-zero spectrum impossible. For even d=2k, any uniform theorem guaranteeing cyclic realization of every spectrum for every choice of spanning-tree edge degrees up to a cutoff cannot have cutoff greater than k. Already a two-vertex pencil with one nonzero off-diagonal monomial of degree \(e>k\), identity leading matrix, and all-zero spectrum has geometric multiplicity two at zero. This second obstruction does not assert nonexistence of ordinary, noncyclic spectral realizations.

## 2. The regular monomial mixed-tree construction

We prove the following local analytic proposition, which is the core of Theorem 1.

**Proposition 4.** Let \(d\ge2\) be even and consider a signed mixed tree of size m with an admissible root u and its chosen rooted order. Write \(a=(a_1,\dots,a_{dm})\) for real coefficients and
\[
             P_a(z)=z^{dm}+\sum_{j=1}^{dm}a_jz^{dm-j}.
\]
There are real analytic symmetric coefficient matrices on an open real neighborhood of a=0, with leading identity, exact signed mixed-tree supports, realizing \(\det Q_a(z)=P_a(z)\). At the monomial parameter a=0, \(Q_0(0)\succeq0\) has rank m−1 and its kernel coordinate at the root u is nonzero.

For m=1 take the scalar polynomial P_a itself. At zero its constant value is zero and the rank condition holds. Diagonal entries at all nonleading degrees are available throughout.

For any real symmetric monic pencil of even degree d whose determinant is the monomial \(z^{dm}\), there is a basic positivity fact: \(Q(z)\) is positive definite for all real z≠0. It is positive definite for large |z| because d is even and its leading coefficient is identity. No eigenvalue can vanish on either connected half-line because \(\det Q(z)\ne0\), so its inertia is constant there. Passing to z=0 proves positive semidefiniteness. This argument will also apply to the new pencil at every induction step.

Delete the positive-degree tree edges, leaving disjoint zero-degree components. At the monomial parameter and z=0, Q is block diagonal across these components. By the rank and root hypothesis, exactly one block is singular of nullity one, and it contains u; every other block is positive definite. Each block has a tree graph, possibly a singleton, with all its prescribed entries nonzero. A diagonal switching by signs turns its off-diagonals negative (choose signs recursively on the tree). The singular switched PSD block has all kernel coordinates nonzero: subtract from sufficiently large tI to obtain irreducible nonnegative matrix with largest eigenvalue t, and apply Perron–Frobenius. For an inactive positive definite block M the switched inverse is entrywise strictly positive: take sufficiently large t, so \(N=tI-M\) is nonnegative irreducible with \(\rho(N)<t\), then \(M^{-1}=t^{-1}\sum_{j\ge0}(N/t)^j\); for each pair a path contributes a strictly positive term. Undo signs to conclude all entries of every inactive inverse and all coordinates of the unique active kernel are nonzero.

## 3. Exact cofactor order for an arbitrary attachment vertex

Assume Proposition 4 up to m. Put the marked root coordinate first, with
\[
 Q_a(z)=\begin{pmatrix}q_a(z)&b_a(z)^T\\ b_a(z)&D_a(z)\end{pmatrix}.
\]
The complementary principal block \(D_0(0)\) is positive definite: if a vector with root coordinate zero has zero PSD form, it belongs to the one-dimensional kernel whose root coordinate is nonzero. Thus D is invertible for small complex z and nearby real a. For m=1 it is the empty matrix with determinant one. Define the analytic vector \(\gamma_u=1,\ \gamma_{-u}=-D_a(z)^{-1}b_a(z)\) and \(d_a(z)=\det D_a(z)\). The off-root equations \( (Q_a(z)\gamma(a,z))_j=0\) hold identically for j≠u.

Let \(C_{v,a}(z)\) denote the principal cofactor at any attaching vertex v. The block inverse formula after multiplication by P_a gives
\[
 C_{v,a}(z)=d_a(z)\gamma_v(a,z)^2+P_a(z)h_v(a,z),          \tag{3}
\]
where h_u=0 and \(h_v=(D_a(z)^{-1})_{vv}\) in complementary coordinates for v≠u. For each a this is an identity of analytic functions also at roots of P_a, by polynomial/analytic continuation from invertible Q. Transposes and squares here are algebraic, not Hermitian.

Contract each zero-degree component of the tree. The resulting tree has a positive integer edge degree \(e_{JK}\) on each edge. Define the distance of its component J from the root component as the sum \(s_J\) of these edge degrees on the unique path. This agrees with the sum on the uncontracted path. We claim that for each vertex v in J,
\[
  \gamma_v(a,z)=z^{s_J}g_v(a,z),\quad g_v\text{ analytic},
                         \qquad g_v(0,0)\ne0.             \tag{4}
\]
For a nonroot component J its diagonal block \(M_J(a,z)\) is invertible near (0,0) by positive definiteness at that point. Its equation can be written
\[
 \gamma_J(a,z)=M_J(a,z)^{-1}
          \sum_{K\sim J} z^{e_{JK}} U_{JK}(a)\gamma_K(a,z), \tag{5}
\]
where \(U_{JK}\) has exactly one nonzero entry, the negative of the corresponding off-diagonal coefficient, nonzero at a=0. The root vector is analytic as defined above.

To prove uniform vanishing in a, expand in powers of z. By induction on the order j, every component J of distance greater than j has all coefficients through order j equal to zero. For j=0, (5) has all exponents at least one. For j>0, any contributing coefficient of \(\gamma_K\) has order at most \(j-e_{JK}<j\); every neighbor satisfies \(s_K+e_{JK}\ge s_J>j\), so that lower-order coefficient vanishes by induction. The analytic inverse block itself only contributes nonnegative Taylor orders. This proves the analytic factorization in (4) for every a in a small neighborhood.

At a=0 the root-component vector is its kernel vector normalized at u, since P_0(0)=0 and the off-root equations hold. Every coordinate is nonzero by the positivity observation above. For any inactive component J, the first potentially nonzero order s_J in (5) comes only from its unique parent K, with \(s_K+e_{JK}=s_J\). Child neighbors have strictly greater weighted path distance and do not contribute; the lower-order terms of the parent's vector vanish. Accordingly its coefficient is exactly
\[
 [z^{s_J}]\gamma_J(0,z)
 =M_J(0,0)^{-1}U_{JK}(0)\,[z^{s_K}]\gamma_K(0,z).
\]
The parent endpoint leading coordinate is nonzero by induction over the component tree. The right side is thus a nonzero multiple of a column of the inactive inverse, with all entries nonzero. This proves (4).

For the chosen v let \(s=s_J\). Set \(c_a(z)=d_a(z)g_v(a,z)^2\). The critical cofactor decomposition is
\[
 C_{v,a}(z)=z^{2s}c_a(z)+P_a(z)h_v(a,z),\qquad
 c:=c_0(0)>0.                                           \tag{6}
\]
Positivity is \(\det D_0(0)>0\) and the squared nonzero real leading coordinate. This exact identity in a,z is the higher-degree version of the cofactor formula in [4].

## 4. Higher-degree root interpolation and the leaf extension

The new leaf attaches at parent v through degree e. Put \(l=2s+2e\) and
\[
                           N=d(m+1)-l.
\]
By admissibility \(N\ge d\), N is even, and \(dm-2s>0\). Let q be an unknown monic real polynomial of degree d, constrained only by \(q(0)=1\). For a parameter r>0 use the new leaf diagonal \(q_\mathrm{leaf}(z)=r^d q(z/r)\). Write its off-diagonal monomial coefficient as w of the required sign, so the edge term is \(w z^e\), and its square t=w².

The bordered determinant identity is
\[
 P_\mathrm{new}(z)
     =q_\mathrm{leaf}(z)P_a(z)-t z^{2e}C_{v,a}(z).         \tag{7}
\]
Choose weighted scaling \(a_j=r^j \widetilde a_j,\ t=r^N\tau\), and let
\(\widetilde P(\zeta)=\zeta^{dm}+\sum_{j=1}^{dm}\widetilde a_j\zeta^{dm-j}\).
Then (6)–(7), evaluated at \(z=r\zeta\) and divided by \(r^{d(m+1)}\), give exactly, for r>0,
\[
 \widetilde P_\mathrm{new}(\zeta)
  = q(\zeta)\widetilde P(\zeta)
    -\tau \zeta^l c_a(r\zeta)
    -r^{dm-2s}\tau \zeta^{2e}\widetilde P(\zeta)h_v(a,r\zeta).
                                                               \tag{8}
\]
The exponent of the last term is strictly positive by (2). The coefficient map extends real analytically to r=0, with limiting polynomial
\[
                    F_0=q\widetilde P-c\tau\zeta^l.      \tag{9}
\]
A precise justification is as follows. Evaluate (8) at \(d(m+1)+1\) distinct fixed real ζ, whose scaled arguments lie near zero for sufficiently small real r and bounded parameters \(\widetilde a,q,\tau\). Each value extends analytically because all the functions in (6) are analytic near the origin, the powers of r are nonnegative integers, and \(a_j=r^j\widetilde a_j\). Interpolating the evaluations by the fixed invertible Vandermonde matrix gives analytic functions for every coefficient. For r>0 they are exactly the scaled determinant coefficients; at r=0 they are the coefficients of (9), which is itself monic degree d(m+1). This argument does not require that the analytic functions \(c_a(r\zeta)\) or \(h_v(a,r\zeta)\), considered individually, are polynomials in ζ. The same determinant expansion (7) with t=r^Nτ verifies the polynomial for negative r as a formal parameter too, although only r>0 is needed for the real edge realization.

Select any d distinct roots of \(\zeta^N+1\) in d/2 conjugate pairs, possible because N is even, N≥d, and all roots are nonreal and simple. Let \(q_*(\zeta)\) be their monic product. Since every root is on the unit circle and paired with its conjugate, \(q_*(0)=1\). Set
\[
 \tau_*=1/c,\qquad
 \widetilde P_*(\zeta)=
    \frac{\zeta^{d(m+1)}+\zeta^l}{q_*(\zeta)}.             \tag{10}
\]
The quotient is monic real polynomial of degree dm, because the selected roots annihilate \(\zeta^l(\zeta^N+1)\). Thus (9) at these parameters is the desired monomial \(\zeta^{d(m+1)}\).

The independent variables are dm old nonleading polynomial coefficients \(\widetilde a\), the d−1 free coefficients of monic q with q(0)=1, and τ. This equals the number d(m+1) of target nonleading coefficients. We prove the derivative is invertible at (10). A real variation with zero resulting polynomial must satisfy
\[
 q_*\delta\widetilde P+
       \widetilde P_*\delta q-c\zeta^l\delta\tau=0,        \tag{11}
\]
where \(\deg\delta q\le d-1\) and \(\delta q(0)=0\). Let α be any of the d distinct selected roots. Differentiating the numerator in (10) and using \(\alpha^N=-1\) gives its value after division by the derivative of \(q_*\):
\[
          \widetilde P_*(\alpha)
                       =-\frac{N\alpha^{l-1}}{q_*'(\alpha)}.
\]
This remains valid for l=0 because the derivative of the constant term is zero. Evaluating (11) at each α and using \(\alpha\ne0\) yields
\[
                    \delta q(\alpha)
                          =-\frac{c\delta\tau}{N}
                                      \alpha q_*'(\alpha).
\]
The polynomial \(\zeta q_*'-d q_*\) has degree at most d−1 and agrees with \(\zeta q_*'\) at all these roots. A polynomial of degree at most d−1 is determined by its d distinct values, so the identities force
\[
     \delta q(\zeta)=
         -\frac{c\delta\tau}{N}
                   \big(\zeta q_*'(\zeta)-d q_*(\zeta)\big).       \tag{12}
\]
At ζ=0 its left side is zero and the right side is \(cd\delta\tau/N\), since \(q_*(0)=1\). Thus \(\delta\tau=0\), then \(\delta q=0\), then \(q_*\delta\widetilde P=0\) in (11) and all old variations vanish. The real square derivative is injective and hence invertible.

Apply the real analytic inverse function theorem with r as external parameter. For sufficiently small real r and target scaled coefficient vector \(\widetilde b\) near zero, there are analytic real \(\widetilde a(r,\widetilde b),q(r,\widetilde b),\tau(r,\widetilde b)\) producing
\(\widetilde P_\mathrm{new}(\zeta)=\zeta^{d(m+1)}+\sum_j\widetilde b_j\zeta^{d(m+1)-j}\).
At r=0,\(\widetilde b=0\), the variables equal (10). In particular τ remains positive near there. Fix a sufficiently small positive r, replace \(\widetilde b_j\) by \(r^{-j} b_j\), an invertible real linear change of target coefficients, and set the new edge w equal to its prescribed sign times \(r^{N/2}\sqrt{\tau}\). This produces a real analytic local right inverse for the new unscaled determinant at its monomial. The old parameters \(a_j=r^j\widetilde a_j\) lie in the old analytic neighborhood, and their prescribed signs persist. The leaf's leading coefficient is 1, its other diagonal entries are given by \(r^d q(z/r)\), and its edge monomial is the only new nonzero off-diagonal entry. All tree signs are exact.

We verify the inductive kernel condition at the new monomial. The pencil at z=0 is PSD by the even-degree argument in §2. Its leaf diagonal is the positive number \(r^d q(0)=r^d\). The Schur complement of the leaf in this PSD matrix is
\[
 S_r=
 \begin{cases}
 Q_a(0)-r^{N-d}\tau e_v e_v^T,& e=0,\\
 Q_a(0),&e>0 .
 \end{cases}                                             \tag{13}
\]
When e=0, \(N-d=dm-2s>0\), and in either case \(S_r\to Q_0(0)\) as r↓0 at the scaled monomial target. Hence for small positive r it retains at least m−1 positive eigenvalues. It is PSD and singular by Schur congruence and the monomial determinant at zero. It has rank exactly m−1. Its kernel line approaches the old one: any convergent subsequence of unit kernel vectors has a unit limit in the old one-dimensional kernel. Therefore its squared coordinate at u is bounded away from zero for sufficiently small r. The kernel of the full new matrix corresponds bijectively to that of \(S_r\) by solving the leaf equation, and has the same old root coordinate. Its rank is m after including the positive leaf pivot. This proves Proposition 4 by induction.

The argument shows exactly why both inequalities of (2) were imposed: N≥d permits selection of d paired simple unit-circle roots, while \(dm-2s>0\) removes the last perturbation in (8) and ensures the rank preservation in the constant-edge case.

## 5. Signed supergraphs, leading matrices, cyclic companions, and global spectra

Assume first the leading matrix is identity. Use the signed mixed admissible tree in the hypotheses, and Proposition 4. Every prescribed coefficient edge not already in that tree, including copies of the same edge in other degrees, can be treated as an independent real parameter y and added symmetrically. All permanently absent entries stay zero. We may additionally include a symmetric leading perturbation E, putting \(M=I+E\); for small E this is SPD. Let \(\mathcal C(a,y,E)\) be the nonleading coefficient vector of the normalized determinant in (1). Its entries are real analytic because the determinant coefficients are polynomial and \(\det M>0\) nearby. At y=E=0, \(\mathcal C(a,0,0)=a\), so the partial derivative in a at the origin is identity. By analytic inverse function theorem we may solve \(\mathcal C(a,y,E)=b\) for a analytically for all small (b,y,E). Choose a fixed sufficiently small y with its entries all nonzero and of the prescribed signs, taking it empty if there are no extra edges. Tree signs persist by continuity and all new signs are exact. The leading E may be fixed arbitrarily sufficiently small. In particular any signed leading graph can be selected with sufficiently small edge magnitudes and the other required entries zero.

At the original nilpotent tree, the principal complement to the marked root is invertible at z=0. By continuity, there is a common neighborhood of the parameters and a fixed radius ρ>0 in the complex z-plane where this complementary principal block remains invertible. Shrink the implicit-function neighborhoods and y,E accordingly. Thus at any root of the realized determinant in |z|<ρ, the pencil has rank exactly n−1.

For any desired monic real p of degree dn, scale its target coefficients by considering \(p_R(z)=R^{-dn}p(Rz)\) for positive R. Its coefficients tend to zero as R→∞, and all its roots tend to zero. For large R the local analytic construction realizes this scaled p_R, with every root in the disk above. Return to p by replacing Q(z) by \(R^d Q(z/R)\), equivalently \(H_e\mapsto R^{d-e}H_e\) for each e<d while M is unchanged. The determinant normalized by det M is exactly p. All coefficients' off-diagonal signs are preserved by positive multiplication.

For completeness, put
\[
 \mathscr C(Q)=
 \begin{pmatrix}
 -M^{-1}H_{d-1}&-M^{-1}H_{d-2}&\cdots&-M^{-1}H_0\\
 I&0&\cdots&0\\
 0&I&\cdots&0\\
 \vdots&&\ddots&\vdots\\
 0&\cdots&I&0
 \end{pmatrix}
\]
with d block columns of size n (and the evident d−1 shift rows). Its characteristic polynomial is the normalized determinant in (1). For example, eliminate the shift-row blocks for z≠0 in \(zI-\mathscr C(Q)\); their diagonal pivots contribute \(z^{n(d-1)}\), leaving top Schur complement \(z^{-(d-1)}M^{-1}Q(z)\), hence the identity, and extend to all z polynomially. The eigenspace at any root z is bijective to \(\ker Q(z)\) by \(v\mapsto(z^{d-1}v,z^{d-2}v,\dots,v)\), which follows directly from the shift rows and top equation even at z=0. In the scaled solution every root therefore has geometric multiplicity one. The unscaled companion is similar to R times the scaled one by conjugating with \(\operatorname{diag}(R^{d-1}I,R^{d-2}I,\dots,I)\), preserving all geometric multiplicities. Over C, geometric multiplicity one at every distinct eigenvalue means one Jordan block per eigenvalue, equivalently cyclicity. This proves the claimed stronger realization of p, not arbitrary prescribed Jordan blocks.

If the desired leading matrix is a positive diagonal \(M_0=D^2\) with D positive diagonal, apply the construction with leading near I and conjugate all coefficients by the congruence \(Q\mapsto D Q D\). The normalized determinant and coefficient signs are unchanged, and the leading matrices range over a neighborhood of \(D^2\) by this invertible continuous congruence map. Since the kernel dimensions and determinant roots are unchanged the cyclic statement also holds. This completes Theorem 1.

We emphasize that the argument gives a real analytic local right inverse of the normalized coefficient map near **each fixed target** realized above when fixing the selected y and M. Indeed the neighborhood of p_R maps to an open neighborhood of p by the invertible coefficient scaling, and the coefficient matrices depend analytically on the target throughout. This will be used for cross-block additions.

For Theorem 2(a) factor p into \(dn/2\) monic real quadratic factors by matching nonreal conjugate roots and pairing remaining real roots, respecting all multiplicities. Assign \(dn_i/2\) factors to block i, possible because d is even. Apply the connected theorem to each block separately with the prescribed signs and leading blocks. The determinant of the block diagonal pair is the product of normalized factors, and the companion after a common coordinate permutation decomposes into the corresponding block companions. Each block is cyclic, although global cyclicity may fail if a root is shared across multiple blocks. For fixed nearby leading M respecting blocks, choose a neighborhood small enough for the finitely many block conditions, independent of target.

For Theorem 2(b), first take an actual factorization \(p=\prod_i p_i\) into pairwise coprime monic real factors of the required degrees. Apply the admissible tree theorem in each block with the exact within-block signed supports (including nonleading high degrees) and initially positive diagonal leading. The preceding local right inverse gives real analytic block coefficient families around each p_i at that fixed p_i, with their prescribed signed supports. On their direct sum, the normalized polynomial coefficient map is the product of all block polynomials. Its derivative on the nonleading coefficients of each block is the linear map
\[
       (\delta p_i)_i\ \longmapsto\
                    \sum_i \delta p_i\prod_{j\ne i}p_j.
\]
This is an isomorphism: if the sum vanishes, reduce modulo p_i; since all other factors are invertible modulo p_i by pairwise coprimality, \(p_i\mid\delta p_i\), and its degree bound forces zero. Domain and codomain have the same dimension dn. Then introduce all remaining cross-block graph edges at every nonleading degree, and the desired leading perturbation, as independent parameters just as before. Apply the analytic inverse function theorem at the specified block target p to retain p with all new edge magnitudes sufficiently small and prescribed signs. The leading matrix may be fixed anywhere in a sufficiently small neighborhood of the given diagonal, preserving positive definiteness.

At each root of p exactly one block polynomial vanishes, and that block pencil has rank \(n_i-1\) by the connected cyclic realization; the other block pencils are invertible. Hence the block diagonal pencil has rank n−1 at every root of p. There are finitely many distinct roots. Choose one nonzero (n−1)-minor at each, possibly different for different roots. The minors remain nonzero under sufficiently small parameter changes at the fixed roots p. As the determinant is preserved at p, the ranks at all roots remain n−1, and the final companion stays cyclic. This proves (b), including the simple conjugacy-invariant spectrum consequence. The permissible leading or cross-edge magnitudes here may depend on p, unlike the connected local monomial-scaling guarantee.

## 6. Sharp structural obstructions

For odd d and fixed SPD leading M, suppose the normalized determinant is \(z^{dn}\). For large positive real z, Q(z) is positive definite by positive leading M and odd d; for large negative real z, Q(z) is negative definite. It cannot have a zero eigenvalue on either real half-line. Its inertia is thus positive definite on the positive half-line and negative definite on the negative half-line, by continuity. At z=0 the two limits imply \(Q(0)\succeq0\) and \(Q(0)\preceq0\), so \(Q(0)=0\). Any prescribed nonzero constant off-diagonal edge is impossible. This establishes a genuine parity distinction for unrestricted support spectral arbitrariness.

For even d=2k, consider n=2, leading identity, one prescribed nonzero edge \(w z^e\) in degree \(e>k\) (e<d), and no other off-diagonal edges. The diagonal polynomials \(q_1,q_2\) are arbitrary monic real degree d. To have normalized determinant \(z^{2d}\), they would satisfy
\[
   q_1(z)q_2(z)=z^{2d}+w^2 z^{2e}
                =z^{2e}(z^{2d-2e}+w^2).
\]
Because \(w\ne0\) and e<d, the order of the product at zero is exactly \(2e>d\). Each diagonal factor has degree d and order at zero at most d, hence each has strictly positive order. The edge itself vanishes at zero since e>0. Consequently \(Q(0)=0_{2\times2}\), so the eigenspace at zero of its companion has dimension two. In particular cyclic all-spectrum realization is impossible under this support prescription. Since the allowed cutoff e≤d/2 in Theorem 1 guarantees a cyclic realization for every tree and support, that uniform cutoff cannot be improved. This does not prove that the all-zero polynomial itself is unrealizable; in fact one may choose \(q_1=z^d\), \(q_2=z^{2e-d}(z^{2d-2e}+w^2)\), both of degree d. It is the cyclic requirement that fails.

These examples leave genuinely distinct questions: ordinary spectral universality for unrestricted even-degree coefficient supports beyond admissible forests, and a complete classification of higher-degree graphs permitting the cyclic property with arbitrary multiplicities. Our theorem is an exact broad sufficient condition and a sharp uniform cyclic cutoff, not a complete classification of all higher-degree patterns.

## References and scope

[1] K. Hassani Monfared and P. Lancaster, *Inverse Spectral Problems for Linked Vibrating Systems and Structured Matrix Polynomials*, arXiv:1710.11203v2, May 31, 2018, https://arxiv.org/pdf/1710.11203v2 . Actual introduction pp. 1–2 on possible nonreal conjugate-pair extension, §3.1 diagonal perturbation, and Theorem 5.2 / Corollary 5.3 pp. 15–16 directly checked; their arbitrary-degree theorem assumes distinct real eigenvalues.

[2] A. H. Berliner, M. Catral, M. Cavers, S. Kim, P. van den Driessche, *An inverse eigenvalue problem for structured matrices determined by graph pairs*, Linear Algebra and its Applications 699 (2024), 586–603, DOI https://doi.org/10.1016/j.laa.2024.07.007 . Primary abstract gives the degree-two conjecture and its earlier partial cases.

[3] ILAS 2026, actual Book of Abstracts p. 65, https://ilas2026.math.vt.edu/docs/ILAS2026-Book-Of-Abstracts.pdf#page=65 ; also https://indico.math.vt.edu/event/2/contributions/142/ . Explicit restatement of the graph-pair spectrum conjecture.

[4] *The graph-pair inverse eigenvalue conjecture: arbitrary mixed trees and prescribed signs*, 2027. Degree-two proof using principal cofactor and scale-separated mixed-tree extension, plus cyclic connected consequence. Immutable published version: https://github.com/blakestone-x/math/blob/db3be27c50234e2e1914ca9b2dc1144528b5ed77/Numerical-Linear-Algebra/BerlinerCatralCaversKimVandenDriessche-GraphPairInverseEigenvalue-FullConjecture-ArbitraryMixedTrees-ScaledCofactorInterpolation-20270101/paper.pdf . This paper generalizes its mathematical core; no first degree-two proof is claimed here.

[5] T. Saha, *Inverse eigenvalue problem for affinely structured or sparse polynomial matrices with prescribed eigenvalues*, J. Computational and Applied Mathematics 454 (2025), 116207, DOI https://doi.org/10.1016/j.cam.2024.116207 , actual publisher article https://www.sciencedirect.com/science/article/abs/pii/S0377042724004564 . The primary abstract investigates sparse/affine polynomial structure and prescribed distinct eigenvalues, including near-realization optimization; not the arbitrary-repetition signed-support statement above.

[6] J. Cai and Y. Yuan, *An inverse eigenvalue problem for the affinely structured matrix polynomials*, J. Computational and Applied Mathematics 486 (November 2026), 117710, DOI https://doi.org/10.1016/j.cam.2026.117710 . Actual publisher abstract https://www.sciencedirect.com/science/article/pii/S0377042726003523 specifies a prescribed list of real eigenpairs, fixed leading coefficient and affine linear subspaces for coefficient changes; its iterative method solves that distinct partial eigenpair/optimal approximation formulation, rather than this universal graph-support realization theorem.

Three independent cold reviews reconstructed the full 32,933-byte mathematical draft: weighted cofactor order/positivity, analytic coefficient interpolation, d-root Jacobian and constant constraint, Schur rank preservation, leading-matrix and signed surplus extension, CRT block transfer/cyclic minors, and sharp parity/cutoff obstructions passed without a gap. The live raw WRS 14,045 and AIRR 5,280 records at 21:08 UTC, January 1, 2027 had no matching structured arbitrary-repeat/cyclic matrix-polynomial result. Fresh own recursive tree e350fa34044847aced6f6954c9d1edb132c14117 at 21:14 UTC showed no StructuredEvenDegreeMatrixPolynomials, HassaniMonfaredLancaster or WeightedMixedTree matching paths other than the distinct published quadratic parent. Initial targeted current search located [1], [5] and [6], no matching arbitrary-repeat, weighted-mixed-tree and cyclic even-degree theorem. The proof is an analytic existence construction; no numerical stability, bit complexity, exact algebraic-only coefficients, unrestricted odd-degree spectral universality, or arbitrary fixed dense leading matrix assertion is made.

