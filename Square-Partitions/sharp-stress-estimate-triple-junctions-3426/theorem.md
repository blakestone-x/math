# A sharp stress estimate for minimizing clusters with triple junctions

## Abstract

For every finite-perimeter competitor of the same volumes as a smooth Euclidean minimizing cluster with at most triple junctions, the error in tangential stress against a smooth test tensor is controlled by the square root of perimeter deficit **plus** the chamberwise volume of the mismatch. No graphical representation of the competitor is assumed. With quadratic stability in measure this gives a sharp square-root estimate for the stress itself, modulo rigid motion. In particular this applies to ordinary planar double bubbles. The key point is to remove an incompatible first variation at the junction by an exactly volume-preserving deformation before constructing two sets of comparison fluxes.

## 1. Statement

Use unit tensions in \(\mathbb R^n\), \(n\ge2\). There are finitely many finite labels \(1,\ldots,m\) with positive prescribed volumes and exterior label \(0\). Work modulo null sets with finite-perimeter partitions \(U\); put
\[
 \mu_U=\tfrac12\sum_{i=0}^m |D\chi_{U_i}|,\qquad
 P(U)=\mu_U(\mathbb R^n),\qquad
 K_H(U)=\tfrac12\int(I-\nu\otimes\nu):H\,d\mu_U .
\]
Here either unit normal on each interface gives the same value, and \(H\) is a symmetric matrix field with bounded continuous derivatives through order three, including the field itself. Use the \(C_b^3\) norm. The test pairing \(K_H\) is half the tangential stress applied to \(H\), i.e. the first metric derivative of area in the direction \(H\).

Let \(B\) be a global perimeter minimizer at these volumes, with compact occupied support. Assume its partition boundary consists locally of either one smooth embedded hypersurface separating two labels, or three smooth sheets extending smoothly across their common smooth boundary, with three distinct labels and \(120^\circ\) angles. The triple locus \(T\), if nonempty, is a compact smooth embedded submanifold of codimension two without boundary. In particular there are no higher junctions. For a competitor \(U\) at the same volumes put
\[
       \delta=P(U)-P(B),\qquad
       D(U,B)=\sum_{i=1}^m|U_i\triangle B_i|.
\]

**Theorem 1 (stress transfer).** For \(0\le\delta\le1\),
\[
 \big|K_H(U)-K_H(B)\big|
       \le C_B\|H\|_{C_b^3}\big(\sqrt\delta+D(U,B)\big).            \tag{1}
\]
The constant works for any rigid image of the reference geometry. No regularity, bounded support, stationarity or topological assumption on \(U\) beyond the stated BV and volume conditions is needed.

**Corollary 2.** Suppose the reference also satisfies the quantitative inequality
\[
          \inf_{g\in\mathrm{Isom}(\mathbb R^n)}D(U,gB)
                                          \le C\sqrt\delta .     \tag{2}
\]
Then the infimum over rigid alignments of the dual \(C_b^3\) norm of the stress difference is \(O(\sqrt\delta)\) as \(\delta\downarrow0\). This exponent is sharp, even allowing the alignment to depend on the test field. In particular the conclusion holds for planar standard double bubbles at each fixed positive volume pair by [CLM, Theorem 1.1]. In higher dimensions the implication applies to standard double bubbles using the stability statement in [Z, Theorem 1.1]; we explicitly regard that application as conditional on the recent preprint. Neither Theorem 1 nor its sharpness example needs [Z].

Indeed (1) applies after alignment since the fields can be transported with the rigid motion. For small \(\delta\) the infimum in (2) is attained: translations tending to infinity would give asymptotically twice the total finite volume by boundedness of \(B\) and integrability of the finite chambers, while rotations and reflections form a compact group. An approximating alignment would suffice as well. The geometric hypotheses hold for the usual three circular arcs or spherical caps with a common round junction, including a flat middle interface at equal volumes.

## 2. Removing the incompatible normal strain

Normalize \(\|H\|_{C_b^3}\le1\). We first construct a compactly supported divergence-free \(C^2\) vector field \(X\) with uniformly bounded \(C^2\) norm such that
\[
       H'=H+DX+DX^\mathsf T
\]
restricts to a scalar form on the normal two-plane of \(T\) at every point of \(T\). When \(T\) is empty take \(X=0\). Otherwise let \(Q(p)\) be the orthogonal projector onto this plane at \(p\in T\), and put
\[
       A(p)=-\tfrac12\Big(QH(p)Q-\tfrac12
                                   \operatorname{tr}(QH(p)Q)\,Q\Big).
\]
Thus \(A\) is symmetric, trace free, and supported on the normal plane as a linear map. In a fixed small tubular neighborhood let \(p\) be the nearest point of \(T\) and \(z=x-p\). Let \(\eta\) be a smooth cutoff supported inside the tube and one near \(T\). Define, extending by zero,
\[
 F_{ij}(x)=\tfrac12\eta(x)
       \left[(A(p)z)_i z_j-z_i(A(p)z)_j\right],
                   \qquad X_i=\sum_j\partial_j F_{ij}.
\]
Skew symmetry gives \(\operatorname{div} X=0\). At \(p\in T\), \(X(p)=0\), \(DX(p)=A(p)\): only the quadratic jet of \(F\) matters and the linear part of \(z\) is \(Q(p)(x-p)\). In that jet the two row divergences before taking the difference are \(3Az\) and \(Az\), since \(\operatorname{tr} Q=2,\ AQ=A,\ \operatorname{tr} A=0\). This proves the claim, with all bounds uniform by compactness. In particular \(H'\) has uniformly bounded \(C^1\) norm.

Write \(\Phi_t\) for the flow of \(X\). It preserves each chamber volume exactly. For any partition \(W\) the area formula gives, uniformly for small \(|t|\),
\[
 P(\Phi_tW)
  = P(W)+t\int(I-\nu\otimes\nu):DX\,d\mu_W
                +O(t^2)P(W).                                    \tag{3}
\]
Indeed \(D\Phi_t=I+tDX+O(t^2)\) uniformly, and the cofactor acts on the unit normal. For \(W=B\) the linear term vanishes by minimality. For \(W=U\), apply \(P(\Phi_{\pm t}U)\ge P(B)\) with \(t=c\sqrt\delta\) for a fixed small \(c>0\); at \(\delta=0\) use stationarity by minimality. Since \(P(U)\le P(B)+1\), we obtain
\[
 |K_{H'}(U)-K_H(U)|\le C\sqrt\delta,\qquad K_{H'}(B)=K_H(B).     \tag{4}
\]

## 3. Compatible fluxes at a triple point

For \(v\ne0\) set
\[
 g(x,v)=\tfrac12\left(\operatorname{tr}H'(x)\,|v|
                       -\frac{v\cdot H'(x)v}{|v|}\right),
 \qquad G(x,N)=D_v g(x,N),\quad |N|=1.
\]
On the unit sphere
\[
 G(x,N)=\tfrac12\big[(\operatorname{tr}H'+N\cdot H'N)N-2H'N\big].
\]
Thus \(G(x,N)\cdot N=g(x,N)\). Taylor expansion near \(N\), and boundedness away from \(N\), give
\[
       |g(x,\nu)-G(x,N)\cdot\nu|\le C|\nu-N|^2,\qquad |\nu|=1.  \tag{5}
\]
We construct bounded compactly supported Lipschitz fields \(Y_i,Z_i\) with uniformly bounded Lipschitz norms. At every point, for \(q_{ij}=Y_i-Y_j,\ z_{ij}=Z_i-Z_j\), require
\[
   |q_{ij}|\le1,\qquad
   |g(x,\nu)-z_{ij}\cdot\nu|\le C(1-q_{ij}\cdot\nu)
                           \quad (|\nu|=1,\ i\ne j),            \tag{6}
\]
and on the smooth interior of each reference interface require \(q_{ij}=\nu_i\), the outward normal of label \(i\) there. A convex partition of unity preserves all these properties, including (6) by the triangle inequality. Away from the reference boundary take both families zero. Near a single sheet take the difference of the two relevant fields to be its smoothly extended unit normal \(N\) and \(G(x,N)\), respectively. The other labels can take the midpoint values, since the remaining differences in the first family have length at most \(1/2\). Inequality (5) gives (6) using \(|\nu-N|^2=2(1-N\cdot\nu)\).

At a triple point orient the pairs cyclically, say \(ij,jk,ki\), and index them by \(l=1,2,3\). Extend the three sheets to smooth hypersurfaces locally; let \(N_l\) be smooth unit normal extensions with the given orientations. Write \(d_l\) for the absolute values of smooth signed distances to the extended hypersurfaces. In a small neighborhood of the triple locus, with \(\rho=\operatorname{dist}(x,T)\), all \(d_l\le C\rho\) and at least two are \(\ge c\rho\). In fact each pair of extended sheets intersects transversely along \(T\); the two signed distances are transverse coordinates by the inverse function theorem. At \(T\) the normals span the normal two-plane and \(\sum_l N_l=0\). Consequently \(\sum_l G(x,N_l)=0\) there too, by the scalar restriction of \(H'\) on that plane. This is the compatibility for which §2 is used.

Off \(T\) set
\[
 \begin{aligned}
 P_l&=I-N_l\otimes N_l,\qquad M=\sum_l d_l P_l,\\
 R&=-M^{-1}\sum_l (1-d_l)N_l,\qquad
 q_l=(1-d_l)N_l+d_l P_l R,\\
 z_l&=G(x,N_l)-\frac{d_l}{\sum_s d_s}\sum_s G(x,N_s).
 \end{aligned}                                                   \tag{7}
\]
For any two of the \(P_l\), their sum is uniformly positive definite, by nonparallelism of their normals. Hence \(M\ge c\rho I\). The vector summed in the formula for \(R\) is \(O(\rho)\), since its restriction to \(T\) vanishes. Thus \(R\) is bounded, locally Lipschitz off \(T\), with derivative \(O(1/\rho)\) a.e. Likewise \(\sum_s G(x,N_s)=O(\rho)\), with bounded derivative. It follows that the corrections to \(N_l,G(x,N_l)\) in (7) are \(O(d_l)\) and Lipschitz through \(T\), assigning the uncorrected values there. More explicitly their derivatives are uniformly bounded off \(T\) and they vanish on \(T\) in the continuous extension. In a small convex chart integrate along straight segments missing \(T\); for segments hitting \(T\) bound each endpoint correction by its distance to \(T\) times a uniform constant.

Both triples in (7) sum to zero. By orthogonality
\[
          |q_l|^2=(1-d_l)^2+d_l^2|P_lR|^2\le1-d_l
\]
after shrinking the chart. Hence \(1-q_l\cdot\nu\) controls \(d_l\), and also \(|\nu-N_l|^2\) since \(q_l-N_l=O(d_l)\). By (5) and \(z_l-G(x,N_l)=O(d_l)\), this proves (6) for each cyclic pair. Reversing both pair and normal gives the reverse inequalities in the same form. The zero-sum identities realize these as actual field differences: set one field to zero and solve the next two by subtraction. Assign all other labels the respective averages of the three; every extra first-family difference has length at most \(2/3\), so boundedness gives (6) there. Along the reference sheets \(d_l=0\), giving the required exact normals. Compactness now gives a finite local construction near the partition boundary and the indicated smooth blending with zero away from it.

## 4. The estimate and its sharp power

For a family of such fields use the flux
\[
         L_Y(W)=\sum_i\int_{W_i}\operatorname{div}Y_i\,dx .
\]
By Gauss–Green each interface contributes \((Y_i-Y_j)\cdot\nu_i\) once. Compact support permits the exterior label; Lipschitz tests follow by smoothing or the BV product rule. Since the exterior mismatch is at most the sum of the finite mismatches, \(|L_Y(U)-L_Y(B)|\le C D(U,B)\), and likewise for \(Z\). From (6) and the reference normals,
\[
 \begin{aligned}
  &0\le P(U)-L_Y(U)\le \delta+C D(U,B),\qquad P(B)=L_Y(B),\\
  &|K_{H'}(U)-L_Z(U)|\le C(P(U)-L_Y(U)),\qquad K_{H'}(B)=L_Z(B).
 \end{aligned}
\]
Combining these with (4) proves (1).

For sharpness take any invertible symmetric trace-free matrix \(L\), for example the diagonal matrix with entries \(1,\ldots,1,-(n-1)\). For \(U_t=\exp(tL)B\) all prescribed volumes are unchanged. Write \(p(t)=P(U_t)\). The cofactor formula gives
\[
        p(t)=\int|\exp(-tL)\nu|\,d\mu_B,\qquad
        p''(0)=\int\big[2|L\nu|^2-(\nu\cdot L\nu)^2\big]\,d\mu_B>0.
\]
Indeed the integrand is at least \(|L\nu|^2\). Minimality gives \(p'(0)=0\), and the same linear flow at time \(t\) gives \(2K_L(U_t)=p'(t)\). For every rigid image \(gB\), \(K_L(gB)=0\) by the volume-preserving first variation. Consequently
\[
   \frac{|K_L(U_t)-K_L(gB)|}{\sqrt{P(U_t)-P(B)}}
                          \longrightarrow \sqrt{p''(0)/2}>0 .
\]
The constant test \(L\) can be normalized to have norm one. This verifies the claimed lower example with a single test independent of alignment, not just by dimensional scaling.

## 5. A direct metric perturbation consequence

Suppose (2) holds. Let symmetric metric fields on a common domain containing the relevant supports have expansion \(I+\epsilon H+O(\epsilon^2)\) uniformly, with Euclidean volume density exactly one and a uniform \(C_b^3\) bound for the test \(H\) (or an extension). If \(U_\epsilon\) minimizes the perturbed perimeter at the same volumes and a best aligned \(B_\epsilon\) is admissible in that domain, with both Euclidean perimeters bounded and \(\delta_\epsilon\to0\), then
\[
        \delta_\epsilon=O(\epsilon^2),\qquad
        D(U_\epsilon,B_\epsilon)=O(|\epsilon|).
\]
Indeed the area multiplier integrates to \(P+\epsilon K_H+O(\epsilon^2)P\). Comparing with the aligned reference and using Corollary 2 yields \(\delta_\epsilon\le C|\epsilon|\sqrt{\delta_\epsilon}+C\epsilon^2\), proving both bounds. Here perimeter is the full perimeter with occupied supports compactly contained in the domain, not free-boundary perimeter on its edge.

## References and limits

* [CLM] M. Cicalese, G. P. Leonardi, F. Maggi, [Sharp stability inequalities for planar double bubbles](https://arxiv.org/pdf/1211.3698), Theorem 1.1.
* [Z] Y. Zhang, [Sharp quantitative stability of Euclidean double bubbles in all dimensions](https://arxiv.org/pdf/2612.00655v1), Theorem 1.1. The recent preprint is used only for the indicated conditional application.
* [FHLS] J. Fischer, S. Hensel, T. Laux, T. M. Simon, [Local minimizers of the interface length functional based on a concept of local paired calibrations](https://arxiv.org/pdf/2212.11840).
* [HL] S. Hensel, T. Laux, [Weak-strong uniqueness for the mean curvature flow of double bubbles](https://arxiv.org/pdf/2108.01733).

The use of differences of comparison fields and a relative area error is related to local paired calibrations [FHLS] and constructions for triple-line flows [HL]. The present argument treats a static tensor comparison, with an auxiliary divergence-free strain correction and a second family of fluxes. There is no dynamical assertion and no claim here of proving (2). A limited literature screen on 17 December 2026 checked Euclidean quantitative stability, triple-junction calibrations, and stress and normal estimates. No historical priority, external peer review or formal verification is asserted.
