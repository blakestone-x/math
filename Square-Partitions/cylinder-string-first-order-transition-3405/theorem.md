# First-order loss of the Cylinder String on a rectangular three-torus family

## 1. Statement

Let \(X=\mathbb R^2/\mathbb Z^2\) and \(X_h=X\times(\mathbb R/h\mathbb Z)\). In the symmetric two-dimensional chain chart (see §2) choose
\[
                              x=9/20,\qquad y=51/100,
\]
and let \(m<n\) be the resulting two areas of the chain \(\Gamma\). In \(X_h\) prescribe the same three positive fractions of the volume for every \(h>0\), namely volumes \(hm,hn,h(1-m-n)\). Write \(I_h\) for the minimum interface area (count each interface once), \(J(h)=I_h/h\), and \(C=P_X(\Gamma)\). Here **product** and **nonproduct** mean relative to the distinguished last factor: invariance or noninvariance, up to null sets, under its complete circle of translations.

**Theorem.** There is a height \(h_0>0\), with \(h_0\le1\), such that:
1. For \(h<h_0\) every minimizer is a product of a minimizing base chain with the circle and \(J(h)=C\). For \(h>h_0\), no minimizer is a product and \(J(h)<C\).
2. At \(h=h_0\), the product minimizes and a nonproduct also minimizes. The nonproduct minimizers at and just above \(h_0\) stay a positive \(L^1\) distance from the set of product minimizers (pull each partition back to \(X\times(\mathbb R/\mathbb Z)\) for this comparison).
3. The profile \(J\) has a strictly downward corner at \(h_0\): its left derivative is zero and its right derivative exists and is strictly negative. In particular the change is not an infinitesimal bifurcation of the minimizing product. At the heights in question the product still has a strict second-variation gap in every nonconstant fibre mode.

For every \(h\le1\), the distinguished product is optimal among **all partitions invariant under a nontrivial continuous group of translations**, including oblique directions. At \(h<1\) an invariant minimizer in this restricted problem must use the distinguished axis. At \(h=1\) exactly the coordinate fibre directions can support an invariant minimizer in this restricted problem. In particular, if \(h_0=1\), orthogonal Cylinder Strings coexist as global minimizers on the cube. If \(h_0<1\), then all minimizers for \(h_0<h\le1\), including the cube, have no nontrivial continuous translation symmetry. These are mutually exclusive alternatives; we do **not** decide which occurs. We do not determine the topology of the nonproduct minimizers or resolve the cubic three-torus conjectures of [A]. A nonproduct relative to the distinguished axis can still be a product with respect to a different axis.

## 2. A strict base chain, and the product spectrum

We recall the chart of [3366, §§1–3]. Put \(z=1-y\), \(\beta=\pi/6\), \(\tan\delta=(y-z)/(\sqrt3+2yz/x)\), \(v_\pm=\beta\pm\delta\), and
\[
 j(v)=v/\sin v,\qquad M(v)=(v-\sin v\cos v)/(2\sin^2v)
\]
with the continuous values at zero. Then \(m=xz+z^2M(v_-)+x^2M(\delta)\), \(n=xy+y^2M(v_+)-x^2M(\delta)\), and \(C=2[xj(\delta)+yj(v_+)+zj(v_-)]\). The two full pressures are \(P=2\sin v_-/z\ge Q=2\sin v_+/y\), and \(P-Q=2\sin\delta/x\). At the stated point, \(\delta<.008,\ v_+<.532,\ v_->.515\). The elementary bounds
\[
 M(v)\ge v/3,\quad M(\beta)<.182,\quad M(.532)<.19,\quad M(\delta)<.0028,
 \quad j(.532)<1.0496,\quad j(.008)<1.000011
\]
give \(.26<m<n<.28,\ m+2n<1\), and \(2.994<C<3\). For the last lower bound use convexity of \(j\) to get \(C\ge2[x+j(\beta)]\). For the upper bounds on \(j\) use \(\sin v\ge v(1-v^2/6)\); for \(M(.532)\) use
\[
 M(v)\le \frac{v(1/3-v^2/15+2v^4/315)}{(1-v^2/6)^2}
\]
by alternating sine Taylor bounds; for \(M(\delta)\) use convexity \(M(v)\le v M(\beta)/\beta<.347v\) on \([0,\beta]\). The lower bound on \(M\) follows from increasing \(M'\) and \(M'(0)=1/3\). The planar score is at least \(F(m,m)>6.35\sqrt{.26}>3\); the lens score is at least \(2+2.21\sqrt{.26}>3\). By the flat-torus classification [3366], the chain is strictly winning. All base minimizers are this chain up to the translations and symmetries of the square torus; the axis and the two finite labels are fixed up to those symmetries by [3366, §§1–2].

For subsequent use we give the transverse gap directly. On a product sheet over an arc of length \(L\) its principal curvatures are \((\kappa,0)\). Its endpoint second-variation coefficients at the triple fibres are the \(q_e\) of [H, Proposition 3.3 and (3.12)], with no ambient Ricci term ([H, Remark 3.4]). They are bounded in absolute value by, respectively, \((P+Q)/\sqrt3,\ |P-2Q|/\sqrt3,\ (2P-Q)/\sqrt3\) for a separator, higher-pressure exterior arc, and lower-pressure exterior arc. These follow by substituting \(\kappa_1=P,\kappa_2=Q,\kappa_0=P-Q\) in the three \(q_e\) formulas of [H]. The squared-curvature term uses the full curvature, not the averaged surface mean curvature. At this point we have \(L\ge .45\) for every edge, \(P<2.05,\ Q\le2,\ P-Q<.036\), and hence \(|q_e|<2.4\) and \(|\kappa|<2.05\).

Normalize the fibre parameter to \(t\in\mathbb R/\mathbb Z\) and divide perimeter and volumes by \(h\). The quadratic form on the \(k\)-th fibre mode has sheet integral \(\int_0^L(|u'|^2+[(2\pi k/h)^2-\kappa^2]|u|^2)\) and its two endpoint terms \(-q_e|u|^2\). This is the cylindrical Fourier decomposition of [H, J]. All triple-line compatibility and conormal terms are part of that formula. For \(0<h\le11/10\) set \(\lambda_e^2=(20\pi/11)^2-\kappa_e^2\); then \(\lambda_e>5\) and
\[
            \lambda_e\tanh(\lambda_e L/2)>5\tanh(1)>2.5>|q_e|.
\]
Indeed \(\lambda_e L/2>1\) and \(e^2>3\). The positive even function \(w(s)=\cosh(\lambda_e(s-L/2))\) gives the exact integration identity
\[
 \int_0^L(|u'|^2+\lambda_e^2|u|^2)
 =\int_0^L w^2|(u/w)'|^2+
   \lambda_e\tanh(\lambda_e L/2)(|u(0)|^2+|u(L)|^2).
\]
For \(k\ne0\) the lower frequency \(\lambda_e\) is valid; the endpoint margin and this identity control \(\|u\|_{H^1(0,L)}^2\) by writing \(u=w(u/w)\) and estimating \(u/w\) from its derivative and one endpoint. The remaining frequency contribution is at least \((20\pi/11)^2(k^2-1)\|u\|_{L^2(0,L)}^2\). Summing gives a coercive bound, with a positive common constant, in the full \(H^1\) norm of fields of fibre mean zero, for every \(h\le11/10\). No endpoint compatibility needs to be relaxed to obtain this bound; in fact the estimates hold on each edge separately. The zero mode may have base symmetry, and will not be required to be coercive.

## 3. A compatible graph chart that controls tangential endpoint motion

We describe a chart and its proof because ordinary normal graphs on the separate sheets do not by themselves handle junction motion or the nonlinear coexistence argument. All smallness below is in a joint \(C^1\) norm in arc position and normalized fibre parameter. The edges of \(\Gamma\) are fixed unit-speed arcs \(\gamma_e(s)\), \(0\le s\le L_e\), with tangent \(T_e\) and unit normal \(N_e\). All additions of small vectors to these arcs are in flat coordinates, or in their fixed Euclidean lifts. Let \(f_e(s,t)\) be a real normal-coordinate function. At each junction \(v\), impose the linear compatibility condition that the three endpoint values are \(N_{ev}\cdot w_v(t)\) for some common horizontal vector \(w_v(t)\). This vector is unique. In fact, for any three values \(u_e\), set
\[
          R_v(u)=\tfrac23\sum_{e\ni v}u_eN_{ev}.
\]
On compatible values this recovers \(w_v\), since the three unit normal lines are separated by \(60^\circ\) as unoriented lines and \(\sum N_{ev}\otimes N_{ev}=(3/2)\operatorname{Id}\).

Choose a small positive collar length less than one quarter of every edge length, and a fixed smooth cutoff \(\eta\) equal to one near the junction and zero outside that collar. At arc distance \(r\) from vertex \(v\), define the tangential amplitude on incident edge \(e\) to be
\[
          \tau_e(s,t)=\eta(r)\,T_{ev}\cdot
             R_v\big((f_{e'}(s_{e'}(r),t))_{e'\ni v}\big) ,
\]
where \(s_{e'}(r)\) is the coordinate at the **same arc distance** \(r\) from the vertex on edge \(e'\), and \(T_{ev}\) is the tangent in the increasing \(s\) convention even at the terminal endpoint. Outside the collars take \(\tau_e=0\). The collars at opposite endpoints are disjoint. Thus \(\tau\) is a fixed linear map bounded in both \(C^1\) and \(H^1\); no derivative of a trace at an endpoint is required. It also commutes with averaging in \(t\). The deformed base curves at each fibre are
\[
          Z_e(s,t)=\gamma_e(s)+f_e(s,t)N_e(s)+\tau_e(s,t)T_e(s).     \tag{2}
\]
At a junction, compatibility makes their endpoints exactly \(\gamma(v)+w_v(t)\). For sufficiently small \(C^1\) fields, the arcs are embedded and meet only at their correct endpoints: away from junctions this is the tubular neighborhood and compact separation property, and near a junction use the three distinct outgoing tangent rays and smallness of tangent changes. Labels are assigned by continuation. The last coordinate \(t\) is not modified. Each prescribed chamber slice remains a disk and all incidences are the same.

Conversely this chart represents any sufficiently \(C^1\)-close cluster with the regular and triple incidence of the product. More precisely, the needed notion of closeness is single-sheet \(C^1\) convergence on regular patches and \(C^1\) convergence of all the sheets and common triple curve in the triple-junction patches. The fibre coordinate then has nonzero derivative along each triple curve and is a submersion on each sheet. Compactness and single local sheets show there is precisely one intersection with each reference triple-fibre neighborhood at a given \(t\), and that every nearby arc in a slice is a single graph in the tubular coordinates of its extended reference edge. One way to check multiplicity is to suppose two intersections with the same projected coordinates persist. A subsequence would converge to the same point of the reference product, contradicting its single local graph; the projection is open on the interior sheets and every reference point is approached by the corresponding sheet. The endpoints are the moving triple graph. In such tubular coordinates write the slice as a normal graph \(r_e(u,t)\) on \([\alpha_e(t),\omega_e(t)]\), its actual projected endpoints. The heights and gradients are uniformly small. Extend it a little past each moving endpoint by odd reflection of its height about the endpoint height. This preserves \(C^1\) regularity and its small norm; for instance at the lower endpoint the extension is \(2r_e(\alpha_e(t),t)-r_e(2\alpha_e(t)-u,t)\), and both derivatives match at \(u=\alpha_e(t)\).

For each fixed \(r,t\) in a vertex collar, consider the three points prescribed by (2) as functions of the three unknowns \((f_e(s_e(r),t))_{e\ni v}\). In their separate edge tubular coordinates, require that each point's normal coordinate equal \(r_e\) evaluated at its projected longitudinal coordinate. The resulting three-by-three equation has derivative equal to the identity at the undeformed cluster and differs uniformly from it by an arbitrarily small amount nearby: the differential of the normal coordinate at the reference point is \(N_e\), annihilating the added tangential amplitude, and the new graph has small longitudinal slope. The quantitative implicit function theorem, or contraction of the identity minus this equation on a small box, gives a unique small solution, \(C^1\)-small in \(r,t\). At \(r=0\) the normal projections of the actual moving vertex solve these same equations, so the solution there is compatible by uniqueness. Where the cutoff vanishes the solution is \(f_e=r_e\), with its base coordinate \(s\); this merges with the central edge chart. The longitudinal coordinates so obtained increase strictly along \(s\) from the actual lower endpoint to the actual upper endpoint, by their \(C^1\) closeness to the identity. Thus they parametrize all of the actual arc without using the reflected extension at its ends. This proves the converse chart assertion.

## 4. Nonlinear isolation despite any zero-mode degeneracy

On this linear-compatible chart let \(\mathcal A_h(f)\) denote interface area divided by \(h\) and \(\mathcal V_i(f)\) chamber volume divided by \(h\), for the two prescribed labels. The interface integral on each edge is
\[
 \int_0^1\int_0^{L_e}
   \sqrt{|\partial_s Z_e|^2+h^{-2}\det(\partial_s Z_e,\partial_t Z_e)^2}\,ds\,dt .  \tag{3}
\]
The prescribed chamber volumes are the integrals of the slice areas over \(t\). Each of the two slice chambers is a disk, so its area is a sum of the signed Green integrals \(\tfrac12\int\det(Z_e,\partial_s Z_e)\) using the fixed Euclidean lifts of its oriented edges. At a vertex these lifts are consistently matched as at the base chart. Thus the volume functions are quadratic integrals in \(f,\partial_s f,\tau,\partial_s\tau\), with fixed coefficients. Use the normalized stationary Lagrangian
\[
                         \mathcal L_h=\mathcal A_h-P\mathcal V_1-Q\mathcal V_2 .
\]
Its first derivative at zero vanishes on all compatible variations. Formula (3), boundedness of the linear tangential extension in \(H^1\), and the Green formulas imply that on any compact interval \(0<h_{\rm lo}\le h\le11/10\), for \(\|f\|_{C^1}\le\eta\),
\[
  |D^2\mathcal L_h(f)[g,g]-D^2\mathcal L_h(0)[g,g]|
                              \le C_0\eta\|g\|_{H^1}^2 .          \tag{4}
\]
To check this estimate, the integrands are smooth functions of bounded values and first derivatives of the chart fields in a fixed neighborhood where \(|\partial_s Z_e|\) is bounded away from zero. Their second derivatives differ from the base values by \(O(\eta)\), uniformly for the stated heights. Square-integrating the corresponding first-order linearized chart fields gives the right side. The volume integrals even have constant second derivatives.

Write \(f=\bar f+g\), where \(\bar f\) is the average over the unit fibre and \(g\) has mean zero on every edge. Both satisfy the linear endpoint compatibility. Both \(\mathcal L_h\) and \(\mathcal V_i\) have zero first derivative in direction \(g\) at \(\bar f\), by invariance under fibre translations (or directly integrate the zero-mean first-order terms). For the product at the origin the Hessian of \(\mathcal L_h\) on such \(g\) is the fixed-volume Jacobi form of §2: the first volume variations vanish, and the usual exact volume correction changes second derivatives of the area only by the Lagrange multiplier terms. Thus (4) and the coercive nonzero-mode bound give, after reducing \(\eta\),
\[
 \mathcal L_h(f)\ge\mathcal L_h(\bar f)+c_0\|g\|_{H^1}^2,\qquad
              |\mathcal V(f)-\mathcal V(\bar f)|\le C_1\|g\|_{H^1}^2 .
                                                                    \tag{5}
\]
The latter estimate is Taylor for the quadratic volume integrals with the mean-zero first variation.

If \(f\) has the prescribed volumes, correct the averaged base graph \(\bar f\) to those volumes using two fixed tangent directions supported on separate exterior arcs, one for each finite label, constant along the fibre. Their volume derivatives are independent at zero, and stay so near zero. This gives an exactly corrected product field \(\bar f+\xi_1\psi_1+\xi_2\psi_2\) with \(|\xi|\le C_2\|g\|_{H^1}^2\). Because \(D\mathcal L_h(0)=0\) and these directions are fixed and smooth, the Lagrangian cost of the correction is bounded in absolute value by \(C_3\eta|\xi|\), uniformly in \(h\). Reduce \(\eta\) so that this is at most \(c_0\|g\|_{H^1}^2/2\). The corrected product, by global base minimality, has normalized area at least \(C\). The total volumes of this product and of \(f\) are the same, so (5) gives
\[
                        \mathcal A_h(f)\ \ge\
                          C+\tfrac12 c_0\|g\|_{H^1}^2 .           \tag{6}
\]
In particular a sufficiently close nonproduct has strictly larger area than the reference product. The argument does not assume strict positivity of the zero-mode Jacobi form, nor does it assume there are no other base placements. It uses their common global base lower bound instead.

## 5. Global onset, coexistence, and the metric corner

Pull partitions back to \(X\times(\mathbb R/\mathbb Z)\) so the three volumes are fixed. If \((\nu_X,\nu_t)\) is the polar unit direction of a chamber indicator's distributional derivative in this reference product, its contribution to normalized perimeter is its variation measure integrated against
\[
                  \sqrt{|\nu_X|^2+h^{-2}|\nu_t|^2}.
\]
This is the covector change under vertical rescaling; count the three terms with factor one half. It decreases as \(h\) increases, strictly for any nonproduct partition because such a partition has nonzero fibre variation. Vanishing of every fibre derivative means the indicators are independent of the circle variable by slicing and connectedness of the circle. Hence \(J(h)\) is nonincreasing. For \(h'>h>0\) the pointwise norms also give \((h/h')J(h)\le J(h')\le J(h)\), so \(J\) is continuous. Exact product optimality at sufficiently small \(h\) is [3375, §2], applied to a smooth neighborhood of the strict base chain score at these volumes. On the other hand three slab interfaces perpendicular to the fibre cost area 3, so \(J(h)<C\) for \(h>3/C\). The orthogonal competitor in §6 improves this bound to \(h_0\le1\). Together with continuity this gives a positive threshold \(h_0\) with \(J=C\) on \((0,h_0]\) and \(J<C\) above. A product minimizer below \(h_0\) is a product of a base minimizer, and no nonproduct can minimize there: its normalized cost would strictly decrease at an intermediate higher height still below \(h_0\). This proves assertion 1 and product optimality at the threshold.

Take heights \(h_j\downarrow h_0\) from above and minimizing clusters there. BV compactness in the reference torus gives a subsequential limit, minimizing at \(h_0\) by metric comparability, continuity of \(J\), and lower semicontinuity. We check that if such a limit were a product, regular convergence would put the original clusters in the chart of §3, so (6) would contradict that they are nonproducts with \(J(h_j)<C\).

If the limit were product, by strict base classification it is the reference product up to an isometry, which we fix. Choose two separate narrow fibre windows. In each window choose two smooth bump fields supported on the open exterior sheets of the limit, respectively for the two prescribed labels, so the two volume derivatives are independent. In the approximating clusters these volume derivative matrices converge by \(L^1\) convergence, and their area effects are uniformly bounded by smooth tangential Jacobians and bounded total area. Therefore each window gives a uniformly invertible volume correction with uniformly linear area cost. For any change supported in a sufficiently small ball in the native flat torus, use the correction in the other window, which is untouched by the change. Comparing with the corrected competitor gives uniform \((\Lambda,r_0)\) perimeter almost-minimality of the native Euclidean lifts on \(\mathbb R^3\). The constants are chosen on a compact height interval about \(h_0>0\); choose balls smaller than the injectivity radii and sufficiently small for both inverse maps. The limit product admits the same conclusion, or inherits it by local pasting.

The native Euclidean lifts converge in \(L^1_{\rm loc}\) to the product lift: the reference lift convergence follows by finite periodic covering, and the linear fibre rescalings tend to the identity, using strong continuity of \(L^1_{\rm loc}\) under these rescalings. Apply the *local* improved convergence of [LM, Theorems 3.1–3.2]. Its regular single-sheet graphs, triple-curve convergence by type, and uniform local \(C^{1,\alpha}\) straightening charts together with convergence of tangent cones give the \(C^1\) regular/triple closeness required in §3. For the triple charts one recentres at converging triple points, takes the \(C^1\) limit of charts with uniformly controlled inverses on a smaller patch, and uses local Hausdorff convergence to identify the three limiting sheets. This excludes extra branches in that patch. A finite compact covering suffices and the return to the normalized fibre coordinate is a \(C^1\)-small linear change. No bounded-cluster global version of improved convergence is necessary. We therefore obtain (6), which is the contradiction. The same argument for any sequence of nonproduct minimizers tending in \(L^1\) to the compact product-minimizer family at \(h_0\) proves the asserted positive separation at and just above the threshold. This proves coexistence, with a nonproduct subsequential limit from the higher heights.

Finally, fix a nonproduct minimizer at \(h_0\) and use it at nearby heights after identifying normalized volumes. The derivative of its normalized perimeter is strictly negative at \(h_0\): differentiating the last norm formula gives the negative integrand
\[
   -\frac{h_0^{-3}|\nu_t|^2}
           {\sqrt{|\nu_X|^2+h_0^{-2}|\nu_t|^2}},
\]
on a set of positive variation measure. Thus the right upper Dini derivative of \(J\) is strictly negative. On a compact interval about \(h_0>0\), the second derivatives in \(h\) of that same norm are bounded uniformly for all polar unit directions. The minimizing competitors have uniformly bounded perimeter in the reference metric. Using the minimizer at the midpoint as a competitor at its two neighbors proves \(J(h+s)+J(h-s)-2J(h)\le C_4s^2\) with a uniform constant. Together with continuity this is local semiconcavity, and gives a finite right derivative. The left derivative is zero by exact product optimality. This proves the claimed corner and assertion 3.

## 6. Changing the product axis: an exact upper bound and all invariant competitors

First take \(h>1\) just above 1. Use one of the two unit coordinate circles as fibre, so the base rectangle has periods 1 and \(h\), with prescribed areas \(hm,hn\). The same analytic period-one chain branch is available by the strict interior chart at \((m,n)\); it embeds on this rectangle by its short width (or use the chain classification and continuity there). It provides physical area \(C(hm,hn)\). At \(h=1\) this competing area equals \(C\), but its right derivative is
\[
       mC_m+nC_n=C/2-Q_{\mathrm{stress}}<C
\]
by [3390, (4)], with \(Q_{\mathrm{stress}}>0\) on the short chart; this stress is not the exterior pressure denoted \(Q\) in §2. The distinguished physical area \(hC\) has derivative \(C\). Thus \(J(h)<C\) for all \(h>1\) sufficiently close to 1, proving \(h_0\le1\).

For the converse directional comparison, let \(0<h\le1\). Write \(L_h=\operatorname{diag}(1,1,h)\). Invariance along a line of translations extends to its connected closure by continuity of translations in \(L^1\), and Haar averaging shows that the chamber indicators factor through that closure's quotient. A three-dimensional closure is impossible for a partition with three positive volumes. For a two-dimensional closure, the quotient map is \(L_h u\mapsto k\cdot u\bmod1\) for a primitive integer covector \(k\). Its gradient has length \(|L_h^{-T}k|\); coarea on the physical-volume-\(h\) torus and translation congruence of its fibres give area \(h |L_h^{-T}k|\) for each level torus. A pulled-back one-dimensional weighted-label partition has a whole level torus as interface at each jump, with no other interfaces (use a local product chart for the quotient). At least three jumps are necessary on the circle because all three labels have positive volumes. Dividing the summed physical interface areas by \(h\) gives at least \(3|L_h^{-T}k|\ge3\) when \(h\le1\).

A one-dimensional closure is generated by \(L_h v\) for a primitive \(v\in\mathbb Z^3\). Put \(R=|L_hv|\) and
\[
 K_h=\min_{w\in\mathbb Z^3,\ v\times w\ne0}|L_hv\times L_hw|,
 \qquad M=K_h/h,\qquad W=R/h .
\]
The quotient's lattice is the orthogonal projection of \(L_h\mathbb Z^3\) perpendicular to \(L_hv\). It is a lattice because \(v\) extends to an integer basis, whose other two projections are independent. Its systole is \(K_h/R\) by the cross-product formula for projection, and its area is \(h/R\) since the fibres have circumference \(R\). By local flat product coordinates and integration along these fibres, a pulled-back finite-perimeter partition has volumes and perimeter equal to \(R\) times its quotient values. Consequently every invariant partition in this class has normalized cost at least
\[
          M I_{\widehat X}(m',n'),\qquad
               m'=\frac{mW}{M^2},\quad n'=\frac{nW}{M^2},
\]
where \(\widehat X\) is the quotient with systole rescaled to one. The third area is still the largest. Since
\[
     L_hv\times L_hw=\operatorname{diag}(h,h,1)(v\times w),
\]
we have \(M\ge1,\ W\ge|v|\ge1\).

We bound every possible type of quotient minimizer, including ties. The planar term is at least \(k\sqrt{mW}>3\), since \(m>.26\) and \(k>6.35\); the lens term is at least \(2M+c\sqrt{mW}>3\); and any band or hexagonal term has cost \(3M\ge3\). The only remaining possibility is a minimizing standard chain. Its chart parameter has \(x'<1/2\), so \(m'\le x'/2+.05\) by the chart and \(M(v_-)+M(\delta)\le M(\beta)<.2\), using here the circular segment function \(M(\cdot)\) of §2, not the lattice multiplier. Its normalized chain cost is larger than \(2(1+x')\). A chain cannot minimize if \(m'>.28\) by the unit-circumference phase comparison [3369] and transfer [3366].

* If \(M\ge\sqrt3\), the chain alone costs more than \(2\sqrt3>3\) after multiplication by \(M\). If \(\sqrt2\le M<\sqrt3\), \(m'>.26/3\), hence \(x'>2(.26/3-.05)\); this gives \(M C(m',n')>2\sqrt2[1+2(.26/3-.05)]>3\).
* If \(1<M<\sqrt2\), any integer cross product attaining the minimum must be a vertical unit vector. Otherwise a horizontal nonzero coordinate contributes at least 1 to \(M^2\), and an additional nonzero coordinate contributes another 1; a single horizontal unit coordinate would give \(M=1\). Therefore \(M=1/h\), \(v\) is horizontal, and it cannot be a unit horizontal coordinate vector, for such a vector has a horizontal unit cross product with the vertical coordinate generator. It follows that \(|v|\ge\sqrt2,\ W=M|v|\), and \(m'=m|v|/M>m>.26\). If \(M\le1.3\) then \(m'>.26\sqrt2/1.3>.28\), so no chain wins. If \(M>1.3\), \(x'>2(.26-.05)=.42\) and its cost exceeds \(1.3\cdot2(1+.42)>3\).
* If \(M=1\) and \(v\) is noncoordinate, then \(|v|\ge\sqrt2\); hence \(m'=mW>.26\sqrt2>.28\), and no chain wins. Thus all noncoordinate fibres cost at least 3.

For the distinguished vertical coordinate \(M=W=1\) and the optimum is exactly \(C\). For either other coordinate fibre \(M=1\), \(W=1/h\). When \(h=1\) all these axes give the same square base and realize \(C\). When \(h<1\), the two ordered quotient masses \(m/h,n/h\) strictly increase. The planar/lens/band bounds above already exceed \(C<3\). A chain at these larger masses cannot tie or improve the target value \(C\): apply [3390, §2.2, (3)] with unit periods and the benchmark at \((m,n)\) on the area-one Klein bottle, where the same short chain is a strict winner. That inequality compares the formal chain scores at the larger masses regardless of the quotient surface. This proves the claimed comparison of all invariant competitors, and the unresolved dichotomy in §1 follows.

## Sources and scope

- [3366] [Short axes and the double-bubble phase portrait of every flat two-torus](https://github.com/blakestone-x/math/blob/6447aa2c183b11ddc36acf35290994320d2338bf/Square-Partitions/flat-torus-phase-portrait-3366/theorem.md).
- [3369] [The two triple points and all phase transitions of the cylindrical double bubble](https://github.com/blakestone-x/math/blob/25903c62b4cc88d494516d97325c06ca316b9d92/Square-Partitions/cylinder-double-bubble-phase-topology-3369/theorem.md).
- [3390] [The double-bubble problem on every flat Klein bottle](https://github.com/blakestone-x/math/blob/8db01241b02540ecb101ed4e474271d47cb45830/Square-Partitions/flat-klein-bottle-all-double-bubbles-3390/theorem.md).
- [3375] [Saddle points of double-bubble profiles and exact minimizers on thin three-tori](https://github.com/blakestone-x/math/blob/7c2ccb5c3fe8b0d029be82e08ca9b32be83c7c86/Square-Partitions/double-bubble-thin-three-tori-saddle-3375/theorem.md), §2.
- [H] M. Hutchings, F. Morgan, M. Ritoré and A. Ros, [Proof of the Double Bubble Conjecture](https://math.berkeley.edu/~hutching/pub/bubble/bubble.pdf), Proposition 3.3, Remark 3.4 and (3.12).
- [J] K. A. Brakke and F. Morgan, [Instabilities of cylindrical bubble clusters](https://kenbrakke.com/papers/downloads/clusters.pdf), cylindrical Jacobi formula.
- [LM] G. P. Leonardi and F. Maggi, [Improved convergence theorems for bubble clusters. II. The three-dimensional case](https://arxiv.org/pdf/1505.06709), assumption (3.1), Theorems 3.1–3.2.
- [A] M. Carrión-Álvarez, J. Corneli, G. Walsh and S. Beheshti, [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf), the Cylinder String description, pp. 81–82.

No historical priority, formal verification or external review is asserted. This proof is a nonlinear variational isolation and coexistence argument; stability alone would not prove the coexistence conclusion.