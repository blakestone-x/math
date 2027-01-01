# Moment-free real non-Hermitian eigenvalue-gap bounds and mixed real–complex correlation densities

Blake Stone — January 1, 2027.

## Abstract

We prove a uniform \(O(n^3Kr)\) bound on the probability that an \(n\times n\) real random matrix with independent entries of densities bounded by \(K\) has two complex eigenvalues within distance \(r\). No finite moments, means, norm bounds, identical distributions, or restriction on the location of the spectrum are required. The proof distinguishes real–real and exact conjugate eigenpairs (one-dimensional difference maps) from all other pairs (two-dimensional difference maps). It combines the spectral-projector derivative and real Jacobian lower bounds with algebraic valence bounds for an entry slice and for a two-entry slice. In addition, we prove globally bounded mixed factorial intensity densities of any number of real eigenvalues and upper-half-plane eigenvalues, with the appropriate real dimension and without a tail assumption. For two by two real matrices the uniformly optimal small-gap order is instead \((Kr)^2\), as proved by a separate exact discriminant estimate. The results are a real analogue of the corrected complex-density-scale solution of Jain's Conjecture D.6, but require distinct conjugation and axis arguments. Earlier real gap and pseudospectral-regularization results of Jain–Sah–Sawhney and Banks–Garza-Vargas–Kulkarni–Srivastava are explicitly credited.

## 1. Main statements

Let \(M\in\mathbb R^{n\times n}\), \(n\ge2\), be a random matrix with independent real entries whose densities with respect to one-dimensional Lebesgue measure are bounded by positive constants \(K_{ab}\). The law need not be identical from entry to entry. We use the complex eigenvalues of \(M\), listed with multiplicity, and put \(\operatorname{gap}(M)=\min_{i\ne j}|\lambda_i-\lambda_j|\). Define
\[
             e_j(K)=\sum_{|\mathcal J|=j}
                            \prod_{(a,b)\in\mathcal J}K_{ab},
\]
where the indices in \(\mathcal J\) range over the \(n^2\) distinct entry positions. In particular \(e_1(K)=\sum_{a,b}K_{ab}\).

For a real matrix with simple spectrum, there are three disjoint types of ordered distinct eigenpairs:
* both eigenvalues real;
* one nonreal eigenvalue and its exact complex conjugate;
* all remaining pairs (one real and one nonreal, or two nonreal eigenvalues that are not conjugates).

In the first class the difference is real; in the second it is purely imaginary. The third class may happen to have difference on one of these axes for some special matrices, but its natural difference map is two-dimensional. The estimates below treat this without an artificial exclusion of such differences.

**Theorem 1 (uniform gap bound).** The mean ordered real–real difference measure and the mean ordered conjugate-pair difference measure (using the imaginary coordinate for the latter) on \(\mathbb R\) each obey the \(L^\infty\) density bound
\[
                   \sqrt2(n-1)e_1(K).                              \tag{1}
\]
The mean ordered difference measure of all remaining pairs on \(\mathbb C\) has an \(L^\infty\) density bound
\[
                   48 n^2 e_2(K).                                  \tag{2}
\]
In particular for every \(r>0\) the expected number of *unordered* eigenpairs with distance less than \(r\) is at most
\[
      2\sqrt2(n-1)e_1(K)r+24\pi n^2 e_2(K) r^2 .                   \tag{3}
\]
If \(K_{ab}\le K\) for all entries, this gives
\[
 \boxed{\quad
  \mathbb P\{\operatorname{gap}(M)<r\}
  \le \min\big(1,\ 2\sqrt2\,n^3 K r+12\pi\, n^6 K^2r^2\big)
  \le \min(1,8 n^3Kr).
 \quad}                                                             \tag{4}
\]
For the last inequality, set \(u=n^3Kr\). If \(u\ge1/8\) the bound by one suffices, and for \(u<1/8\), \(2\sqrt2 u+12\pi u^2\le (2\sqrt2+3\pi/2)u<8u\). The natural one-dimensional density scale is \(t/K\), so (4) is a universal polynomial small-gap bound at that scale for arbitrary real independent entry densities.

There are higher-order intensity bounds that respect the conjugation constraint. For integers \(r_0,c_0\ge0\), \(m=r_0+2c_0\in\{1,\ldots,n\}\), select an ordered list of \(r_0\) distinct real eigenvalues and an ordered list of \(c_0\) distinct eigenvalues in the strict upper half-plane \(\mathbb C_+\). Including unselected conjugates implicitly, this refers to \(m\) distinct members of the complex spectrum. For Borel \(D\subset\mathbb R^{r_0}\times(\mathbb C_+)^{c_0}\), define \(\rho_{r_0,c_0}(D)\) as the expected number of such ordered lists whose indicated coordinates belong to \(D\). Products with no coordinates in one group have their natural meaning.

**Theorem 2 (mixed factorial intensities).** The preceding measure has density bounded uniformly with respect to \(m\)-dimensional real Lebesgue measure:
\[
 \boxed{\quad
       \rho_{r_0,c_0}(D)\le 2^{c_0} m!\, e_m(K)\,|D|
                      \le 2^{c_0}(n^2K)^m|D| .
       \quad}                                                       \tag{5}
\]
The final inequality uses a common entry bound \(K\). In particular this gives absolute continuity and separate quantitative local density bounds on the real line and on the strict upper half-plane, without treating the conjugate lower-half eigenvalues as independent points. For every Borel \(D\subset\mathbb R\) the weighted real-root estimate
\[
        \mathbb E\sum_{\lambda_i\in D\cap\mathbb R}\|P_i\|_F
                             \le e_1(K)|D|                         \tag{6}
\]
also holds, with \(P_i\) the individual spectral projector. The higher-order density results are not asymptotic level-repulsion statements, and their dimension constants are not claimed optimal.

The historical setting is [JSS, Theorem 1.2 and Proposition 4.3], a near-linear small-gap bound for sub-Gaussian real iid perturbations with specified dependence on the norm of a deterministic input; and [BGKS, Theorem 1.6], bounds for heterogeneous real independent densities involving the noise norm moments and norm cutoff. Their main condition-number and algorithmic regularization results are not claimed here. The printed Jain Conjecture D.6 in [B] concerns **complex** entries with planar densities, not real entries; the present theorem is a real counterpart of the corrected complex theorem [C], with genuinely different proof of the conjugation cases.

## 2. Analytic derivatives, simple spectrum, and the real area formula

All entry laws are absolutely continuous. The characteristic discriminant is a nonzero polynomial even on the real matrix space (test a diagonal real matrix with distinct diagonal entries); hence \(M\) has simple spectrum almost surely. By Fubini, for almost every conditioning on all but any specified subset of independently varying entries, the discriminant as a polynomial in those real variables is not identically zero. Its real-zero set has Lebesgue measure zero. These are the only slices used below.

Locally near every simple matrix, complex eigenvalues may be labeled as holomorphic functions of the complexified entries, by the implicit function theorem. On the real matrix slice those branches corresponding to real roots remain real locally; nonreal eigenvalues and their conjugates remain paired by conjugation. The derivative formula in a direction \(E\), even on the real slice, is
\[
                    d\lambda_i(E)=\operatorname{tr}(P_iE).
\]
For the complex difference \(w=\lambda_i-\lambda_j\),
\[
       \sum_{a,b}|\partial_{ab}w|^2
             =\|P_i-P_j\|_F^2\ge2.                                 \tag{7}
\]
The inequality follows by unitary Schur triangularization, because \(P_i-P_j\) has eigenvalues \(1,-1\) and zeros. This assertion is valid for nonorthogonal projectors. Along real entry coordinates the derivative of the complex-valued function is its complex directional derivative in that coordinate restricted to the real direction; derivatives of its real and imaginary coordinates are the real and imaginary parts.

We use the ordinary real area formula for a map between Euclidean spaces of the same dimension, restricted to locally smooth branches. Its Jacobian weight is the absolute value of the real determinant. Cover the regular set of each branch map by countably many local injective charts, apply change of variables on a measurable disjoint refinement, and sum. The irregular points have zero weight and are omitted. If the maps are only locally labeled, first partition the input into labeling charts, and sum over all ordered eigenvalue labels in each chart. Each input and each ordered tuple is thereby counted once. This gives an upper bound by the integral of the number of **regular preimages**, counted across all ordered labels. We use no global labeling, and no regularity of the input density beyond the bound.

We will use the multihomogeneous Bézout bound in its isolated-solution form, exactly as in [C], for polynomial systems complexified in their unknowns. For \(m\) equations and \(m\) unknowns, individual variable degree bounds \(d_{ij}\) give a bound on the number of regular isolated solutions equal to the permanent of \((d_{ij})\), by the multihomogeneous Bézout theorem with the partition into single variables [V, Theorem 2.4]. In particular this upper bounds the real regular preimages we need. Common components or isolated singular polynomial zeros do not affect that bound on regular isolated solutions. The special degree matrices below require only elementary counting of their permanent terms.

## 3. Pairs lying on the real or imaginary axis by conjugation type

Fix one entry position and condition on the others; its value is a real variable \(z\). The complex characteristic polynomial can be written \(p(\lambda)+zq(\lambda)\) where \(p\) is monic degree \(n\), \(q\) has degree at most \(n-1\) or is zero. For each fixed nonzero complex target difference \(w\), the number of regular ordered-pair preimages under variation of this entry, even allowing complex \(z\), is at most \(2n-2\). To recall the elementary argument of [C], eliminate \(z\) between the equations at \(\lambda\) and \(\lambda+w\); the polynomial
\[
     p(\lambda+w)q(\lambda)-p(\lambda)q(\lambda+w)
\]
has degree at most \(2n-2\). For nonzero \(q\) it is not identically zero, since the nonconstant rational function \(p/q\) has no nonzero period. Each of its roots gives at most one \(z\) if either \(q\)-value is nonzero. If both vanish and both eigenvalue equations hold, both are fixed common roots and each branch derivative is zero at a simple-spectrum point. They are not regular preimages. If \(q=0\) all derivatives vanish. This proof also covers one fixed common root and one moving branch, and no regular distinct-eigenvalue preimage is missed.

For an ordered pair of real eigenvalues the difference \(w\) is real at all nearby real simple inputs. The one-dimensional branch derivative is therefore real; (7) implies \(\sum_{a,b}|\partial_{ab}w|\ge\sqrt2\). For any Borel \(D\subset\mathbb R\), use the real one-variable area formula with the valence bound for the complex target \(w=t\) at every \(t\in D\). The integral in that entry over the simple-spectrum set, summing over all real–real ordered branches, of \(1_{\{w\in D\}}|\partial w/\partial z|\) is at most \((2n-2)|D|\). Multiplying by \(K_{ab}\), conditioning and summing over entry positions gives
\[
      \sqrt2\ \mathbb E\#\{(i,j)\text{ real–real}:w_{ij}\in D\}
                  \le(2n-2)e_1(K)|D|.
\]
For an ordered exact conjugate pair, the difference is purely imaginary locally along the real matrix variables. Use its imaginary coordinate \(t\) instead; the derivative's absolute value is the same as that of the complex difference, and the regular preimage count at target \(w=it\) is again at most \(2n-2\). This proves the identical bound for that class. At target \(t=0\) neither class has a distinct simple eigenpair. Thus (1) holds with the claimed constants. There is no requirement that any off-axis eigenvalues be absent.

## 4. Remaining pairs: two-dimensional difference maps

### 4.1 Real Jacobian lower bound

Take a pair in the third class, and write \(P=P_i-P_j\). The two real derivative rows of \((\Re w,\Im w)\) are the transposed real entry arrays of \(\Re P,\Im P\). Let \(J\) be its \(2\) by \(n^2\) real derivative matrix. We claim
\[
           JJ^T\succeq \tfrac12 I_2 .
\]
Indeed for real \(a,b\) the corresponding combination of row matrices is
\[
 a\,\Re P+b\,\Im P
         =\tfrac12(a-ib)P+\tfrac12(a+ib)\overline P.
\]
All projectors here are simultaneously diagonal in the eigenbasis of the real matrix considered over \(\mathbb C\). If both selected eigenvalues are nonreal and are not conjugates, the four spectral labels for them and their conjugates are distinct. The sum of squared moduli of the eigenvalues of the combination is \(a^2+b^2\). If exactly one selected eigenvalue is real, the three distinct labels contribute \(a^2+(a^2+b^2)/2\) (with irrelevant signs). In either case it is at least \((a^2+b^2)/2\). Schur triangularization bounds the Frobenius norm squared of the combination below by that sum, proving the claim. The two excluded classes real–real and exact conjugate pairs are precisely the cases in which a rank-one Jacobian can instead occur.

For each set \(\mathcal J\) of two entry positions let \(J_{\mathcal J}\) be the two-column derivative matrix. Real Cauchy–Binet and the above lower bound show
\[
    \sum_{|\mathcal J|=2}|\det J_{\mathcal J}|
       \ge\Big(\sum_{|\mathcal J|=2}|\det J_{\mathcal J}|^2\Big)^{1/2}
       =\sqrt{\det(JJ^T)}\ge\tfrac12 .                              \tag{8}
\]
The single power of each minor is appropriate to the real area formula.

### 4.2 Uniform regular fiber count for two entries

Now condition on all except two selected real entries \(z=(z_1,z_2)\), and let \(p(\lambda,z)\) be the characteristic polynomial after complexifying the two entry variables. It has degree \(n\) in \(\lambda\), and degree at most one in each \(z_\ell\) by the determinant formula. Fix a target \(w_0\in\mathbb C\). Introduce four auxiliary complex root variables \(u_1,u_2,u_3,u_4\), intended to represent \(\lambda_i,\lambda_j,\overline{\lambda_i},\overline{\lambda_j}\). Every relevant regular preimage is a solution (with \(z\) real) of the six complex polynomial equations
\[
 \begin{cases}
 p(u_j,z)=0,&j=1,2,3,4,\\
 u_1-u_2=w_0,\\
 u_3-u_4=\overline{w_0}.
 \end{cases}                                                       \tag{9}
\]
The four auxiliary variables are used even if one eigenvalue is real, in which case two of their values coincide; they remain separate unknowns. We only count solutions that correspond to a simple matrix and a locally invertible real two-coordinate difference map in the selected entries.

We verify that each such solution is regular as a six-variable complex system. At the simple point each \(p_\lambda(u_j,z)\ne0\), including when two auxiliary root values coincide. The four characteristic equations have invertible diagonal Jacobian with respect to the four independent auxiliary variables. Their linearized kernel therefore determines each \(du_j\) uniquely from \(dz\), as the holomorphic derivative of the corresponding local root branch. On the real input slice the derivatives of the conjugate-root branches are the complex conjugates of the derivatives of the corresponding original branches. This follows from the local uniqueness of simple roots and the real coefficients for real input. Consequently the derivatives with respect to \(z_1,z_2\) of the last two constraints after solving the first four are the two complex rows
\[
          D(\Re w)+iD(\Im w),\qquad
          D(\Re w)-iD(\Im w) .
\]
They form a nonsingular complex \(2\) by \(2\) matrix whenever the original real Jacobian \(J_{\mathcal J}\) is invertible, since the row transformation from the real and imaginary rows has determinant \(-2i\ne0\). Thus \(dz=0\) in the kernel, whence every \(du_j=0\), and the full complex Jacobian is invertible. This reasoning explicitly handles repeated auxiliary values without pretending that their unknowns must be different. It also works for a target \(w_0\) on one of the two axes if there is such a regular pair of this third class.

For the multihomogeneous degree bound, assign individual-variable degree groups to the four \(u_j\)'s and two \(z_\ell\)'s. The \(j\)-th characteristic equation has degree at most \(n\) in its own \(u_j\), zero in the other \(u\)'s, and at most one in each \(z\). The two difference equations have degree at most one in each \(u\) and zero in \(z\) (we may use this looser bound on the \(u\)'s). The permanent of this upper degree matrix is \(24n^2\): choose two of the four characteristic rows for the two \(z\) columns and assign them in \(2!\) ways; each of the other two characteristic rows then takes its own \(u\) column with weight \(n\); the two difference rows are assigned the two remaining \(u\) columns in at most \(2!\) ways. The resulting bound is \(\binom42 2! 2! n^2=24n^2\). Thus (9) has at most \(24n^2\) regular isolated complex solutions, which bounds the number of regular real preimages of \(w_0\) across all ordered pairs of this class. A given solution with \(z\) real fixes the two selected ordered eigenvalues as well as their conjugates; at a simple input this is at most one ordered pair, including repeated auxiliary values. Noncorresponding complex solutions only enlarge the bound harmlessly.

### 4.3 Two-coordinate averaging

The real area formula for the selected map \((z_1,z_2)\mapsto(\Re w,\Im w)\) gives, for any Borel \(D\subset\mathbb C\), an integral over the two entries, summing only ordered third-class pairs,
\[
        \int_{\mathbb R^2}\sum_{i,j}^{\mathrm{third}}
          1_{\{w_{ij}\in D\}} |\det J_{{\bf i},\mathcal J}|\,dz
                   \le24n^2|D|.                                   \tag{10}
\]
Only regular preimages contribute. The absolute continuity of the two variables with joint density at most \(\prod_{(a,b)\in\mathcal J}K_{ab}\) follows from independence. Multiplying (10) by that bound and integrating the other entries, summing over all two-position sets, and using (8) gives (2). In particular no separate singular component on either axis arises from the third pair class, whatever its possible coincidences at exceptional inputs. Indeed equality (8) ensures a positive selected Jacobian for some choice of two entries at each such pair, so the same inequality gives zero expectation on any area-zero set.

For the disk \(|w|<r\), each axis count in §3 uses interval length \(2r\), and the remaining planar count uses area \(\pi r^2\). Divide the ordered counts by two (each unordered pair contributes two ordered ones to these symmetric targets). This proves (3), and Markov's inequality proves the first bound of (4), using \(e_1(K)\le n^2K\) and \(e_2(K)\le n^4K^2/2\). The numerical simplification in §1 gives the stated uniform linear bound. This completes Theorem 1.

## 5. Mixed real/upper-half-plane factorial correlation hierarchy

Let a tuple and its \(m=r_0+2c_0\) real-coordinate map be as defined before Theorem 2, using real eigenvalue coordinates and the two real coordinates of each upper-half-plane eigenvalue. The \(m\) complex spectral labels used by these real-coordinate functions and their conjugate partners are all distinct. The complex eigenprojectors for the real roots are themselves real; the derivative rows for a nonreal root's real and imaginary coordinates are \(\Re P_j,\Im P_j\) (with entry transposition as in §2). Let \(J\) be the resulting real \(m\) by \(n^2\) derivative matrix.

For a real linear combination of these rows, with real-root coefficients \(a_j\) and nonreal-root coordinate coefficients \(b_j,c_j\), the simultaneous diagonalization of the complex projectors shows that the resulting matrix has eigenvalues \(a_j\) at the real roots, and \((b_j-ic_j)/2,(b_j+ic_j)/2\) at each pair of nonreal roots. All remaining eigenvalues are zero. Schur triangularization therefore gives
\[
 JJ^T\succeq \operatorname{diag}(I_{r_0},\tfrac12 I_{2c_0}),
 \qquad
 \sum_{|\mathcal J|=m}|\det J_{\mathcal J}|
          \ge\sqrt{\det(JJ^T)}\ge2^{-c_0}.                          \tag{11}
\]

Fix \(m\) entry positions \(z\), condition on the others, and fix a target tuple of distinct real roots and distinct upper-half-plane roots. Append their lower-half-plane conjugates as fixed target values; this gives \(m\) distinct complex numbers \(a_1,\ldots,a_m\). Every preimage solves the \(m\) polynomial equations \(p(a_j,z)=0\), each multi-affine in the \(m\) selected entries. If the real derivative matrix \(J_{\mathcal J}\) is invertible at the input, these equations are a regular system over \(\mathbb C\). In fact simple-root implicit differentiation gives each fixed-target polynomial derivative row equal to the corresponding complex root derivative times a nonzero scalar \(-p_\lambda(a_j,z)\). For a real root the derivative row is real; for each nonreal root and its conjugate the pair of complex rows are the real and imaginary derivative rows transformed by \((x,y)\mapsto(x+iy,x-iy)\), an invertible complex transformation. Hence the full complex Jacobian is nonsingular. The multihomogeneous Bézout bound is at most \(m!\) regular isolated complex solutions, since all individual degrees are at most one. Each solution with real \(z\) and simple matrix gives at most one ordered tuple in the specified real and upper-half-plane coordinates. Targets with indistinct members never occur in the summed simple tuples.

The same real area formula applies in \(m\) real dimensions. For each selection \(\mathcal J\) the integral over it of the sum over tuples, with target indicator \(1_D\) and Jacobian weight \(|\det J_{\mathcal J}|\), is at most \(m!|D|\). By independence multiply by \(\prod_{\mathcal J}K_{ab}\) for its expected conditional value. Sum over \(\mathcal J\) and apply (11) to prove (5). In the special case \(r_0=1,c_0=0\), the Jacobian row for a real root is the real array of its spectral projector, and its sum of absolute coordinate values is at least its Frobenius norm. The preceding area formula and unique regular preimage bound (the \(1!\) case) then give (6).

This proof uses the actual mixed real/complex dimension. A tuple including both an upper eigenvalue and its conjugate as two independently chosen complex coordinates would not have a full planar-product density. No claim of that form is made.

## 6. Sharp small-gap order for two by two real matrices

For \(n=2\) there is a stronger uniform estimate:
\[
             \mathbb P\{\operatorname{gap}(M)<r\}
                    \le \min(1,8\sqrt6\, K^2r^2) .                 \tag{12}
\]
Here all four independent real densities are bounded by \(K\). To prove it, use the elementary discriminant \(\operatorname{gap}(M)^2=|(a-d)^2+4bc|\) for entries \(a,b,c,d\). The difference \(X=a-d\) has density at most \(K\), independent of \(b,c\). For fixed real \(q=4bc\ne0\), the length of the set
\[
                     |x^2+q|<r^2
\]
is at most \(2\sqrt6\,r^2/\sqrt{|q|}\). If \(q\ge2r^2\) it is empty. If \(q\le-2r^2\), putting \(Q=|q|\) the length is
\[
  2\big(\sqrt{Q+r^2}-\sqrt{Q-r^2}\big)
       =\frac{4r^2}{\sqrt{Q+r^2}+\sqrt{Q-r^2}}
       \le \frac{4r^2}{\sqrt Q}
       \le \frac{2\sqrt6\,r^2}{\sqrt Q}.
\]
If \(0<|q|<2r^2\), the length is at most \(2\sqrt3\,r\le2\sqrt6\,r^2/\sqrt{|q|}\). In either case the claimed bound holds. For any real variable \(Z\) of density at most \(K\), its inverse half-moment is uniformly bounded:
\[
 \mathbb E |Z|^{-1/2}
       \le\int_0^\infty\min(1,2K/t^2)\,dt=2\sqrt{2K}
\]
by the layer-cake formula. The case \(bc=0\) is null. Average the conditional length bound against the independent \(b,c\), multiply by \(K\), and use \(\sqrt{|q|}=2\sqrt{|bc|}\). This gives (12).

The power two is sharp in dimension two for this distributional class. Take independent uniform real intervals of radius \(\delta=1/10\) centered at \(a=1,\ d=0,\ b=1,\ c=-1/4\). The common bound is \(K_0=(2\delta)^{-1}\). With fixed positive probability the first three entries lie in their concentric subintervals of radius \(\delta/100\). On that event \(b\) stays between .999 and 1.001, and \(c_*=-(a-d)^2/(4b)\) lies within \(\delta/2\) of the center of the conditional \(c\) interval by the same estimate as in the complex case [C, §4]: \((.004004+.001)/(4\cdot.999)<.002\). For every sufficiently small \(r\), the conditional gap event \(|c-c_*|<r^2/(4|b|)\) is entirely contained in that interval, and has probability
\[
                        r^2/(4|b|\delta)\ge C_0 r^2
\]
for a fixed positive \(C_0\). Averaging over the fixed positive-probability event gives a positive lower multiple of \(r^2\). Rescale all entries by \(K_0/K\) to obtain the matching lower bound \(c(Kr)^2\) on a fixed small range of \(Kr\) for arbitrary specified fiber bound \(K\). This proves uniform order optimality of (12) in dimension two. In general dimension we assert the polynomial bound (4), not sharpness of its linear exponent.

## 7. Prior scope and dependencies

The complex-area proof in [C] establishes the corrected Jain conjecture for planar densities and the complex factorial hierarchy. Real-entry perturbations do not meet its planar-density hypothesis. The real proof above uses one-dimensional change of variables on the special conjugation classes, and a separate two-entry Jacobian and polynomial system for the other pairs. Classical spectral perturbation identities, the area formula, Schur decomposition, and multihomogeneous Bézout bounds are explicitly antecedent. Earlier real perturbation work obtains both minimum-gap and eigenvector-condition-number results under its own stochastic regularity, with sharper features in some normalized regimes. We make no claim to a new universal solution of Davies' entire condition-number problem, to an optimal dependence on \(n\), to microscopic random-matrix universality, or to a real-eigenvalue count asymptotic.

[JSS] V. Jain, A. Sah, M. Sawhney, *On the real Davies' conjecture*, https://arxiv.org/pdf/2005.08908 . Actual Theorem 1.2 (informal), Proposition 4.3, and §2.1: sub-Gaussian real iid perturbations with continuous bounded density, arbitrary mean profile, with norm-dependent near-linear minimum-gap estimate. Their complex Appendix B is also a Gaussian/sub-Gaussian antecedent to [C].

[BGKS] J. Banks, J. Garza-Vargas, A. Kulkarni, N. Srivastava, *Overlaps, eigenvalue gaps, and pseudospectrum under real Ginibre and absolutely continuous perturbations*, https://arxiv.org/pdf/2005.08930v1 . Actual Assumption 1 and Theorem 1.6: heterogeneous independent real bounded-density entries, no explicit moment assumption in the basic definition; the gap bound has the quantity \(B_{M_n,8}\) (noise operator norm eighth-moment scale), a deterministic input norm and norm-tail cutoff, so literal finite-moment-free uniform gap control does not follow for arbitrary heavy laws. Their detailed real/conjugate distinctions and pseudospectral results are important antecedents.

[B] J. Banks, J. Garza-Vargas, A. Kulkarni, N. Srivastava, *Pseudospectral Shattering, the Sign Function, and Diagonalization in Nearly Matrix Multiplication Time*, FoCM 23 (2023), 1959–2047, https://arxiv.org/abs/1912.08805 ; https://doi.org/10.1007/s10208-022-09577-5 . Actual Appendix D, Conjecture D.6, attributed to Vishesh Jain, explicitly asks about independent **complex** entries with planar densities; [C] addresses its natural corrected scale. No priority assertion is made about the conjecture originally being stated for real entries.

[V] J. Verschelde, *Homotopy Methods for Solving Polynomial Systems*, ISSAC 2005 tutorial, March 15, 2007 draft, https://homepages.math.uic.edu/~jan/tutorial.pdf , actual Theorem 2.4 printed p.5, classical multihomogeneous isolated-root bound. It is used for (9) and the mixed hierarchy.

[C] B. Stone, *Jain's complex eigenvalue-gap conjecture: exact density scaling, a polynomial gap theorem, and all-order correlation bounds*, January 1, 2027. https://github.com/blakestone-x/math/blob/9ee070385b021609dc1c2948e2f1dd1569c4cf64/Random-Matrix-Theory/BanksGarzaVargasKulkarniSrivastava-Jain-ConjectureD6-CorrectedComplexGap-AllCorrelationDensities-20270101/paper.md . Prior companion establishes the corrected complex-density-scale theorem and the one-complex-entry difference valence with common-root cases. The real theorem has re-stated that short valence mechanism explicitly; its real mixed-coordinate area and conjugation proof are separate.

[EJ] L. Erdős and H. C. Ji, *Wegner estimate and upper bound on the eigenvalue condition number of non-Hermitian random matrices*, https://arxiv.org/pdf/2301.04981v2 ; https://doi.org/10.1002/cpa.22201 . Actual Definition 2.1, Theorems 2.3, 2.7 and 2.9 give substantially sharper dimension-normalized Wegner and overlap bounds under their regular iid assumptions (normalization, moment conditions, norm-controlled deterministic deformations and specified spectral regimes). Remark 2.8 discusses additional regular-matrix variants, and §2.2 gives robust small-singular-value estimates; these are adjacent results, not a first overlap or Wegner claim here.

No independence of eigenvalues or eigenvectors is assumed, and the proof does not condition on already having a bounded matrix norm. All probability bounds refer to the mathematical real matrix law stated at the outset. 
