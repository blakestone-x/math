# Full quadratic lattice-packing scale for block-rotational convex bodies

## 1. Source and result

Boaz Klartag, *Lattice packing of spheres in high dimensions using a stochastically evolving ellipsoid*, arXiv:2504.05042v2 (25 January 2026), https://arxiv.org/pdf/2504.05042v2, and Invent. Math. 244 (2026), 1251–1279, DOI 10.1007/s00222-026-01412-w, proves that an origin-centered Euclidean ball of volume \(c n^2\) avoids the nonzero points of some covolume-one lattice. Immediately after Theorem 1.2 the author conjectures the same quadratic-volume statement for every origin-symmetric convex body.

We prove the full conjectured dimension order for every centrally symmetric convex body with a rotational block of dimension proportional to the ambient dimension. In fact, the gain depends only on the dimension of that block, regardless of the other coordinates.

**Theorem.** There is a universal constant \(c>0\) with the following property. Let \(1\le m\le n\), and let \(K\subset\mathbb R^n=\mathbb R^m_y\oplus\mathbb R^{n-m}_z\) be an origin-symmetric convex body such that
\[
 (y,z)\in K \ \Longrightarrow\ (Uy,z)\in K
 \quad\text{for all }U\in O(m).
 \tag{1}
\]
If \(|K|\le c m^2\), there is a full-rank lattice \(\Lambda\subset\mathbb R^n\) of covolume one satisfying
\[
 K\cap\Lambda=\{0\}.
 \tag{2}
\]
The same conclusion holds for any body linearly equivalent to a body with (1). Here K is closed; the proof below obtains strict avoidance by retaining a fixed slack in the volume constant.

In particular, every origin-symmetric body of revolution in \(\mathbb R^n\), and every affine-linear image of one centered at the origin, satisfies Klartag's conjectured volume threshold \(c'n^2\), since \(m=n-1\). More generally, a Euclidean rotational block of dimension \(m\ge\alpha n\), for fixed \(\alpha>0\), gives the threshold \(c\alpha^2 n^2\), equivalently a lattice packing of the half-sized body with density at least \(c\alpha^2n^2\,2^{-n}\). The m=n case is Klartag's original Euclidean-ball/ellipsoid result. We claim no quadratic bound for all centrally symmetric convex bodies without the block condition.

**Method and exact relationship to the source.** Klartag evolves the entire ellipsoid's quadratic form by projected Brownian motion, freezes lattice contact constraints, and combines a log-determinant drift with a sharp shell integral and Siegel averaging. Here we evolve only the positive-definite quadratic form in the m-dimensional rotational block, leaving every axial coordinate fixed. All convex fibers are concentric balls. Their individually normalized lattice points give a common set of quadratic constraints; the contact-shell integral is *exactly* the source's m-dimensional bound integrated over the remaining fibers. The adaptation also uses the rank of active constraints rather than a total boundary-contact bound, so no strict convexity is required. We give the full argument, including the shell bound, and credit Klartag's underlying mechanism throughout.

## 2. Fiber form and the normalized constraint set

By scaling, first choose a copy \(K_0\) of the given shape with \(|K_0|=1/4\). Keep \(K_0\) closed and denote its interior by \(K_0^\circ\). Let \(D\) be the projection of \(K_0^\circ\) onto \(\mathbb R^{n-m}\). It is bounded open convex, and the fibers have the form
\[
 K_0^\circ=\{(y,z):z\in D,\ |y|<R(z)\},
 \tag{3}
\]
where \(R(z)>0\) on D. Indeed every nonempty fiber of the open convex body is an open convex \(O(m)\)-invariant set, hence a ball centered at zero; its radius is finite because the body is bounded. Convexity implies R is concave, since the Minkowski combination of two fibers contains the ball of the corresponding linear-combination radius. Thus R is continuous on the interior D, bounded, and measurable. It may vanish as z approaches \(\partial D\), and no uniform positive lower bound is assumed. If \(n=m\), interpret D as the one-point zero-dimensional space with mass 1, and R as the radius of the ball. Let \(\kappa_m\) be the volume of the m-dimensional unit ball; we have
\[
 \int_D R(z)^m\,dz=|K_0|/\kappa_m .
 \tag{4}
\]

For each positive-definite real symmetric \(m\times m\) matrix A define
\[
 K_A=\{(y,z):z\in D,\ y^TAy<R(z)^2\}
     =T_A K_0^\circ,\qquad
 T_A=\operatorname{diag}(A^{-1/2},I_{n-m}).
 \tag{5}
\]
This is an open convex origin-symmetric body of volume
\[
 |K_A|=|K_0|\det(A)^{-1/2}.
 \tag{6}
\]

Fix for now a covolume-one lattice \(\Lambda\) with \(K_0\cap\Lambda=\{0\}\). Define the normalized constraint multiset in the horizontal space
\[
 \mathcal P_\Lambda=\{p=y/R(z):(y,z)\in\Lambda\setminus\{0\},\ z\in D\}.
 \tag{7}
\]
Every p has \(|p|>1\), since otherwise the corresponding point belongs to closed \(K_0\); in particular no \(y=0\) arises in (7). The multiset is locally finite, even if different lattice points give the same p: whenever \(|p|\le H\), we have \(|y|\le H\sup_D R(z)\), and z lies in bounded D, so only finitely many lattice vectors qualify. This is why vanishing radii at the ends of the body are harmless. Points with \(z\notin D\) belong to none of the open bodies in (5) and impose no constraint.

Call a positive-definite A free if \(K_A\cap\Lambda=\{0\}\). Equivalently
\[
 p^TAp\ge1\quad\text{for every }p\in\mathcal P_\Lambda.
 \tag{8}
\]
For free A, Minkowski's first theorem applied to the open symmetric convex body \(K_A\) gives \(|K_A|\le2^n\), hence
\[
 \det A\ge(|K_0|/2^n)^2=:d_0>0 .
 \tag{9}
\]
This determinant lower bound holds uniformly at every free matrix, regardless of the nonsmoothness of K. It prevents a continuous free matrix path from approaching singularity while remaining bounded in matrix norm.

## 3. A short-time stochastic evolution with finite rank losses

Let \(\mathcal S_m\) be the real symmetric matrices with Frobenius product \(\langle A,B\rangle=\operatorname{tr}(AB)\), and \(D_m=m(m+1)/2\). Let \(W_t\) be standard Brownian motion in this Euclidean vector space: its coordinates in any orthonormal basis are independent standard scalar Brownian motions. Start at \(A_0=I_m\), which satisfies all constraints strictly. For a free SPD matrix A, let
\[
 \mathcal C(A)=\{p\in\mathcal P_\Lambda:p^TAp=1\},\quad
 F(A)=\{H\in\mathcal S_m:\langle H,pp^T\rangle=0
                     \text{ for every }p\in\mathcal C(A)\}.
\]
The contact set is finite by positive definiteness and local finiteness. Let \(\pi_A\) be orthogonal projection onto F(A). Construct the process in successive Brownian segments: from a contact time s, use
\(M_{s+h}=A_s+\pi_{A_s}(W_{s+h}-W_s)\)
until the next constraint not already active is reached, or until the fixed terminal time T. At such a hitting time update the projection to the new constraint space; if this space is zero, freeze the matrix.

We justify the construction because the point multiset (7) is not necessarily a lattice. At the beginning of each segment, all existing contacts stay exact equalities forever during this segment. In a sufficiently small neighborhood of the starting SPD matrix, the quadratic forms dominate \(aI_m\) for some \(a>0\). Thus all normalized points of large norm have a uniformly strict inequality; the remaining points comprise a finite set and every non-contact has a strictly positive margin. Consequently there is a genuinely positive interval of time before any new constraint can be hit, by continuity. Define the next stopping time as the first time a non-contact reaches inequality equality or the segment matrix ceases to be SPD. As long as the matrix is SPD and no new constraint has been hit, the path is free. A loss of SPD before a new contact is impossible: at a first singular matrix the determinant would tend to zero along the preceding free SPD path, contrary to (9). If the next event occurs before T, the matrix is therefore SPD and free, and some new contact actually attains equality there. To see attainment, near an SPD matrix only a fixed finite set of constraints can be close, by the same norm bound and local finiteness; thus no failure can occur via escaping normalized points. All the assertions also hold when several constraints hit simultaneously. Hitting times are stopping times for the continuous Brownian paths and the countable constraint family.

At least one new contact contributes a rank-one matrix outside the previous span of contact matrices: otherwise its quadratic functional would have been fixed along the segment, with its original strictly greater than 1 value, and could not hit equality. Thus the contact span strictly increases in rank at each stage. There are at most \(D_m\) such stages, independent of the total number of contacts, including for nonsmooth K. A newly attained contact is thereafter frozen permanently because the later projection spaces are nested. If there is no next event by T we simply continue the last segment to T. This defines a continuous adapted free-SPD process on \([0,T]\) with
\[
 dA_t=\pi_t(dW_t),\quad \pi_t=\pi_{A_t}\text{ up to values at the finitely many contact times},\qquad
 \operatorname{rank}\pi_t=N_t=D_m-r_t ,
 \tag{10}
\]
where \(r_t=\dim \operatorname{span}\{pp^T:p\in\mathcal C(A_t)\}\). The piecewise projection used in the integral is taken predictably (constant from the previous stopping time on each stochastic interval, with no relevance of endpoint values). All stochastic integrals exist since the projections have norm at most one, and (9) holds throughout. This is the same projected Brownian construction as the source, with strict rank progress instead of a lattice boundary-cardinality bound.

## 4. Quantitative drift and contact estimates

### 4.1 Operator norm control

For any fixed unit vector x in \(\mathbb R^m\), the scalar martingale \(x^T(A_t-I)x\) has quadratic variation bounded by t, since the Hilbert-space norm of \(xx^T\) is one and \(\pi_t\) is an orthogonal projection. The standard exponential martingale estimate gives
\(\mathbb P(|x^T(A_t-I)x|\ge r)\le2e^{-r^2/(2t)}\).
A Euclidean \(1/4\)-net of \(S^{m-1}\) of cardinality at most \(9^m\) controls the symmetric-operator norm by twice the maximum of this quadratic form on the net. This follows by approximating a unit maximizing vector and bounding the two resulting error terms by \(2(1/4)\|A_t-I\|_{\rm op}\). Consequently there is a fixed universal \(C_0\) (choose it sufficiently large) so that
\[
 \mathbb P(\|A_t-I\|_{\rm op}>C_0\sqrt{mt})\le C e^{-m}
 \quad(t>0).
 \tag{11}
\]
The same net argument gives Gaussian tails beyond any fixed multiple of \(\sqrt{mt}\). In particular all finite moments of \(\|A_t\|_{\rm op}\) are bounded uniformly over a compact time interval in each fixed m. This is a short direct version of the source's operator-norm control.

### 4.2 Log-determinant drift

For any SPD matrix A and H symmetric, the second derivative of \(\log\det A\) in direction H is \(-\operatorname{tr}(A^{-1}HA^{-1}H)\). If \(E_1,\ldots,E_{N_t}\) is an orthonormal basis of the allowed subspace, the corresponding Itô drift is
\(-\frac12\sum_i\operatorname{tr}(A_t^{-1}E_i A_t^{-1}E_i)\).
By diagonalizing \(A_t\), each trace is at least \(\|A_t\|_{\rm op}^{-2}\|E_i\|_{\rm HS}^2\). Hence
\[
 \mathbb E\log\det A_T
 \le -\frac12\int_0^T\mathbb E[\|A_t\|_{\rm op}^{-2}N_t]\,dt .
 \tag{12}
\]
This is the source's log-determinant lemma in our setting. For exact integrability, (9) implies
\(\|A_t^{-1}\|_{\rm op}\le d_0^{-1}\|A_t\|_{\rm op}^{m-1}\).
The finite operator moments from (11) and the net estimate therefore bound the expected quadratic variation of the first derivative stochastic term on \([0,T]\); it is a true square-integrable martingale of expectation zero. They also bound the drift integral, justifying (12) without an unverified stopping limit.

Take m sufficiently large and henceforth set
\[
 T=\frac{16\log m}{m^2}.
\]
Then \(C_0\sqrt{mT}<1/2\) for all sufficiently large m. On the good event in (11), \(\|A_t\|_{\rm op}^{-2}\ge (1+C_0\sqrt{mt})^{-2}\ge1-2C_0\sqrt{mt}\). Since \(0\le N_t\le D_m\), (11) gives
\[
 \mathbb E[\|A_t\|_{\rm op}^{-2}N_t]\ge
   D_m-\mathbb E r_t-CD_m e^{-m}-CD_m\sqrt{mt}.
\]
The integral of the last two errors over \([0,T]\) is bounded by a universal constant:
\(D_m T e^{-m}\) is negligible and
\(D_m\sqrt m\,T^{3/2}=O((\log m)^{3/2}/\sqrt m)=O(1)\).
Thus (12) becomes
\[
 \mathbb E\log\det A_T\le -\frac{D_m T}{2}
                           +\frac12\int_0^T\mathbb E r_t\,dt+C .
 \tag{13}
\]
The rank formulation, rather than an a priori count of all boundary points, is crucial for allowing a large fixed block codimension and general nonsmooth radial profiles.

### 4.3 The exact scalar contact bound

For any normalized point \(p\in\mathcal P_\Lambda\), \(M_t=p^TA_t p-1\) is a continuous scalar martingale with initial value \(|p|^2-1>0\) and quadratic variation at time t at most \(t|p|^4\). The time-change theorem for continuous martingales and the Brownian reflection principle therefore give
\[
 \mathbb P(p\in\mathcal C(A_t))
  \le 2\mathbb P\!\left(Z\ge \frac{1-|p|^{-2}}{\sqrt t}\right)
  \le 2\Phi\!\left(\frac{1-|p|^{-2}}{\sqrt t}\right),
 \tag{14}
\]
where \(Z\sim N(0,1)\), \(\Phi(v)=\min\{1/2,e^{-v^2/2}/(\sqrt{2\pi}\,v)\}\) for \(v>0\), \(\Phi(0)=1/2\). For clarity the event of contact implies that the scalar martingale has hit zero by t; its Brownian running time is at most \(t|p|^4\), so the reflection bound is exactly as displayed. This is Klartag's Proposition 4.1 with the normalized fiber point in place of the original lattice point.

On the good event of (11), a contact satisfies
\((1-C_0\sqrt{mt})|p|^2\le1\); its initial norm is at least 1. Hence it is in the fixed shell
\[
 \mathscr S_t=\{v\in\mathbb R^m:1\le|v|\le(1-C_0\sqrt{mt})^{-1/2}\}.
\]
Define the weighted contact proxy on the original lattice
\[
 Z_t(\Lambda)=
 \sum_{\substack{(y,z)\in\Lambda\setminus\{0\}\\ z\in D,\ y/R(z)\in\mathscr S_t}}
 \Phi\!\left(\frac{1-R(z)^2/|y|^2}{\sqrt t}\right).
 \tag{15}
\]
On the shell there is no zero denominator. The rank \(r_t\) is at most the number of contacts, counted even with the original lattice-vector multiplicities. On the good event these contacts lie in the fixed shell, whereas on the bad event \(r_t\le D_m\) independently of how many actual contacts there are. Thus (11) and (14) give
\[
 \mathbb E r_t\le 2 Z_t(\Lambda)+C D_m e^{-m}.
 \tag{16}
\]
No strict convexity, general-position or global boundary-cardinality assertion is used.

## 5. A fixed lattice with a universally bounded integrated contact proxy

We now choose the lattice \(\Lambda\) used above, *before* the Brownian evolution. The crucial point is that the entire fiber weighting in (15) collapses exactly to the original m-dimensional radial shell integral.

### 5.1 Sharp enough radial shell estimate

Klartag's actual arXiv v2 Lemma 4.3 states this estimate in dimension m with initial quadratic coefficient 1. We give a brief proof of the needed version to make the dependence explicit. For \(0<t\le 20\log m/m^2\) and large m,
\[
 \int_{\mathscr S_t}
   \Phi\!\left(\frac{1-|v|^{-2}}{\sqrt t}\right)dv
 \le C\kappa_m e^{m^2t/8} .
 \tag{17}
\]
Indeed polar integration and the substitution \(z=(1-|v|^{-2})/\sqrt t\) give, with \(a=m\sqrt t/2\),
\[
 \frac{I}{\kappa_m}
 = a\int_0^{C_0\sqrt m}
       \Phi(z)(1-\sqrt t\,z)^{-(m+2)/2}dz .
\]
Here \(\sqrt t\,z\le C_0\sqrt{20\log m/m}<1/2\). On \(0\le z\le\log m\), the bound
\(-\log(1-u)\le u+C u^2\) yields
\[
 (1-\sqrt t z)^{-(m+2)/2}\le C e^{az},
\]
since the extra linear term \(\sqrt t z\) and quadratic term \(O(mtz^2)\) are uniformly bounded (indeed tend to zero) on that range. On \(0\le z\le1\), the resulting contribution is at most \(C a e^a\le C'e^{a^2/2}\). On \(z\ge1\), use \(\Phi(z)\le C e^{-z^2/2}/z\) and complete the square. It remains to bound
\[
 a\int_1^\infty z^{-1}e^{-(z-a)^2/2}dz
\]
by a constant. For \(a\le2\) this is immediate since \(1/z\le1\); for \(a>2\), on \(1\le z\le a/2\) it is at most \(a^2e^{-a^2/8}\), and on \(z\ge a/2\) the factor \(a/z\le2\) and the Gaussian integral is bounded. This gives \(C e^{a^2/2}\) on the first range. On the remaining range \(\log m<z\le C_0\sqrt m\), use \(-\log(1-u)\le2u\) and \((m+2)\sqrt t\le C\sqrt{\log m}\), so for sufficiently large m the product of the integrand with \(\Phi(z)\) is bounded by \(C e^{-z^2/4}\). Its contribution multiplied by \(a=O(\sqrt{\log m})\) is bounded by a universal constant, again at most \(Ce^{a^2/2}\). Combining both ranges proves (17), since \(a^2/2=m^2t/8\). The possible shell boundary has zero Lebesgue measure and does not affect this estimate.

### 5.2 Siegel integration and the gain at time T

In dimension \(n\ge2\), choose a covolume-one lattice at random according to the invariant probability on \(SL_n(\mathbb R)/SL_n(\mathbb Z)\). The classical Siegel mean-value formula, used also in Klartag's §5, says that the expected sum of a nonnegative integrable function over the nonzero lattice vectors equals its Lebesgue integral. The expected number of such vectors in the closed \(K_0\) is \(|K_0|=1/4\). Thus the probability of \(K_0\cap\Lambda=\{0\}\) is at least \(3/4\). 

Applying Siegel to the nonnegative weight in (15), and integrating in z first, produces
\[
 \begin{split}
 \mathbb E_\Lambda Z_t(\Lambda)
 &=\int_D R(z)^m\,dz
       \int_{\mathscr S_t}
          \Phi\!\left(\frac{1-|v|^{-2}}{\sqrt t}\right)dv\\
 &\le C|K_0|e^{m^2t/8}.
 \end{split}
 \tag{18}
\]
The equality follows by the change of variables \(y=R(z)v\) separately on every nonempty fiber and (4). Thus the shell bound is an *exact* m-dimensional factor; no axial-radius lower bound is needed and no loss is incurred from a degenerating fiber. All integrands are Borel and nonnegative, so Tonelli applies. The lattice count functions are measurable as standard sums over nonzero lattice vectors, and changes on shell boundaries of Lebesgue measure zero do not change their Siegel averages.

For \(T=16\log m/m^2\), (18) gives
\[
 \mathbb E_\Lambda\int_0^T Z_t(\Lambda)dt
 \le C |K_0|\frac8{m^2}(e^{m^2T/8}-1)
 \le C'
\]
uniformly in both ambient n and the fiber geometry. Since the initial freedom event has probability at least \(3/4\), there exists a **fixed** lattice \(\Lambda\) that is free for closed \(K_0\) and satisfies
\[
 \int_0^T Z_t(\Lambda)dt\le C'' .
 \tag{19}
\]
For example Markov's inequality at four times the unconditional integral bound ensures positive probability of this intersection. This choice needs no stochastic-process measurability with respect to a random lattice; the subsequent Brownian argument is entirely on this deterministic lattice.

Run the process of §3 on that lattice. Combining (16) with (19) bounds \(\int_0^T\mathbb E r_tdt\) by a universal constant (the error \(D_m T e^{-m}\) is negligible). Thus (13) gives
\[
 \mathbb E\log\det A_T
 \le -\frac{D_mT}{2}+C
 =-\frac{m(m+1)}4\frac{16\log m}{m^2}+C
 \le -4\log m+C.
\]
Consequently there exists an outcome with \(\det(A_T)^{-1/2}\ge c_1 m^2\) for a universal \(c_1>0\) (decrease the constant if necessary to avoid any issue with strict Markov thresholds). By (5)–(6), on this outcome the open body \(T_AK_0^\circ\) is lattice-free and has volume at least \(c_2m^2\). 

Now let \(D_A=\det(T_A)=\det(A)^{-1/2}>0\), and apply the determinant-one map \(S=D_A^{1/n}T_A^{-1}\) to both the free body and the lattice. The body becomes \(D_A^{1/n}K_0^\circ\), a scalar copy of the original shape, with the same volume; \(S\Lambda\) has covolume one. We started with a scale-normalized copy \(K_0\) of the original body, so this scalar copy has volume at least \(c_2m^2\). If the original K has volume at most \(c m^2\) with any fixed \(c<c_2\), then closed K is contained in the interior of the larger copy. Hence \(K\cap S\Lambda=\{0\}\), even including boundary contact. This proves the theorem for sufficiently large m. For m below the universal threshold used in the estimates, choose c still smaller so \(cm^2<1/2\); the Siegel mean formula alone provides a covolume-one lattice avoiding every closed body of that volume. For n=1 the statement is elementary for intervals and the lattice \(\mathbb Z\). For linearly equivalent K, first normalize the linear transformation to determinant absolute value one by a scalar factor, preserving the symmetry class and volume, and transfer the lattice back. 

## 6. Exact scope and comparison with the source

The underlying stochastic mechanism (projected Brownian motion, scalar contact reflection estimate, log-determinant drift, sharp shell estimate, Siegel averaging) is Klartag's, and the proof above explicitly credits those ingredients. His Theorem 1.2 supplies the original ball/ellipsoid case and the subsequent sentence states the full symmetric-body conjecture. Our new ingredient is the normalized horizontal fiber constraint set (7), whose weighted contact-shell integral (18) is exactly the same radial integral multiplied by the full volume of the original body. The rank-based error treatment permits arbitrary radial profiles and no smoothness or strict convexity. This proves the conjectured quadratic dimension order for every centrally symmetric body of revolution and more generally arbitrary convex bodies with a linear Euclidean rotational block of proportional dimension, without solving the general nonsymmetric-block case. The process uses true covolume-one lattices in the ambient dimension throughout, not a lower-dimensional lattice embedded with an uncontrolled determinant.

Source directly checked arXiv:2504.05042v2, 25 January 2026, Theorem 1.2 and conjecture following it, Proposition 2.3, Lemma 3.3, Proposition 4.1, Lemma 4.3, and Siegel formula in §5. Actual publisher Invent. Math. DOI10.1007/s00222-026-01412-w abstract explicitly ball/ellipsoid scope. Own canonical repository full recursive tree at 5075c98efcf3d349531163cf6b5c54b3aeefb0d7 was independently checked by director and geometry lane with broad Klartag/lattice packing/stochastic ellipsoid/rotational-block aliases; only unrelated Bizeul–Klartag Gaussian polynomial rigidity found. Current external priority gate and mathematical audits pending. No Lean verification claim.

## Final verification and priority receipts (January 2, 2027)

The complete 22,098-byte mathematical manuscript was independently cold reconstructed by the research director, prior, comb and discovery lanes, each finding no gap. The audits explicitly reconstructed the locally finite fiber-normalized contact constraints, strict rank increase, positive-definiteness via Minkowski's determinant bound, the projected Brownian scalar net and contact reflection estimates, true log-determinant martingale and drift, the radial shell substitution and Gaussian estimate, exact Siegel fiber factor, the fixed deterministic lattice selection before the Brownian process, and the determinant-one return to a scalar copy with strict closed-body slack. The actual Klartag source and publisher were directly read (specified above). An additional live topic-wide title and abstract registry search at 10:32 UTC, including WRS (14,045 records) and AIRR (5,372 records), together with current direct searches, found no exact block-rotational extension. Gu's recent invariant quadratic-form lattice improvement is a different sphere-packing/lattice-symmetry result, not a rotational-body fiber theorem. The present result explicitly credits Klartag and proves only the block-rotational class, including the full conjectured quadratic *order* for centered bodies of revolution, not the general origin-symmetric convex-body conjecture. These are internal independent mathematical and scoped priority checks, not external peer review or a machine-checked formalization.
