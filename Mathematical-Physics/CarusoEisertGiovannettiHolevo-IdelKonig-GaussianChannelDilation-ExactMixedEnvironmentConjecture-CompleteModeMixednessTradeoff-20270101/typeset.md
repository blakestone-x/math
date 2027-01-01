# Exact mixed-environment dilation of bosonic Gaussian channels and the complete mode–mixedness tradeoff

## Abstract

A Gaussian channel with covariance action \(V\mapsto XVX^{\mathsf T}+Y\) has noise rank \(k=\operatorname{rank}Y\), symplectic defect rank \(r=\operatorname{rank}(\Omega_{\rm out}-X\Omega_{\rm in}X^{\mathsf T})\), and complex noise rank \(p=\operatorname{rank}_{\mathbb C}(Y+i(\Omega_{\rm out}-X\Omega_{\rm in}X^{\mathsf T}))\). Caruso, Eisert, Giovannetti and Holevo gave an upper bound \(k-r/2\) on the minimal number of Gaussian environment modes with a potentially mixed state and explicitly left its optimality open in 2010/2011; Idel and König reiterated the missing lower bound in 2017. We prove the exact bound by the dimension of the radical of the active noise subspace. More generally, for any finite rectangular Gaussian channel, a Gaussian unitary dilation with \(\ell\) input environment modes and exactly \(t\) mixed Williamson modes exists if and only if
\[
\boxed{\quad \ell\ge k-\frac r2,\qquad
\max(0,p-\ell)\le t\le\ell-k+p.\quad}
\]
The two limits on mixedness are exact rank and nullity obstructions for the same compressed positive Hermitian uncertainty matrix. All feasible pairs are attained constructively, starting from a minimal symplectic realization and adding spectators or Gaussian purifications. The result includes arbitrary singular noise and defect matrices and recovers the previously known pure-environment minimum \(p\). No restriction to passive symplectic transformations or claim about general non-Gaussian dilations is made.

## 1. Historical question and precise scope

The unitary Gaussian dilation problem asks for the smallest Gaussian system coupled to the input that realizes a prescribed completely positive Gaussian channel. For equal input and output mode counts, [1, Sec. V, Eq. (48)] proves the mixed-environment upper bound
\[
\ell_{\rm mix}\le\operatorname{rank}Y-\frac12\operatorname{rank}\Sigma ,
\]
and explicitly states that the optimality of this bound remains undetermined, conjecturing equality. Idel and König [2, Remark 2, printed p. 296, Eq. (22)] repeat the conjectured sharper rank-dependent bound and say the matching lower bound is unknown. These source statements concern general Gaussian unitary dilations. Their passive subclass has a different structure; [2, Theorem 2] already proves its mixed minimum \(\frac12\operatorname{rank}Y\). Also [1] already determines the exact pure-environment minimum \(\operatorname{rank}_{\mathbb C}(Y-i\Sigma)\). Neither of those two prior results is claimed here as new.

We prove the missing general mixed lower bound, including the case of different finite input/output mode counts. We then resolve the finer resource problem simultaneously counting all Gaussian environment modes and the number of non-pure modes in the Williamson form of their joint covariance. The latter is an invariant of the joint Gaussian state, not the number of its mixed one-mode physical-coordinate marginals. A pure entangled environment can have mixed coordinate marginals but no mixed Williamson modes.

The permitted dilations use a finite normal Gaussian environment state independent of the input, arbitrary Gaussian unitaries, and discard the environment output. The pure special case agrees with the Gaussian Stinespring construction. Correlations among environment modes are allowed. Classical random variables without a physical Gaussian mode embedding, generalized nonnormal infinitely squeezed states, and non-Gaussian unitaries or states are not part of the minimization.

## 2. Notation and dilation identities

For \(a\ge0\) write
\[
J=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
\Omega_a=\bigoplus_{j=1}^{a}J.
\]
The zero-mode space has its usual empty-matrix convention. Normalize real covariance matrices so that the vacuum covariance is \(I\). A physical covariance of \(a\) modes is a real symmetric matrix \(V\) such that \(V+i\Omega_a\succeq0\). In fact \(V\) is positive definite: if a nonzero real \(v\) were in \(\ker V\), positivity of the Hermitian matrix would give \((V+i\Omega_a)v=0\), contradicting the nondegeneracy of \(\Omega_a\). Conversely Williamson's theorem writes every such covariance as
\[
V=S\left(\bigoplus_{j=1}^a\nu_j I_2\right)S^{\mathsf T},\qquad
S\Omega_a S^{\mathsf T}=\Omega_a,\quad \nu_j\ge1.
\]
It is the covariance of a normal Gaussian state. Its number of mixed Williamson modes is the count of \(\nu_j>1\).

Consider a Gaussian channel from \(n\) modes to \(m\) modes, in the column convention,
\[
d\longmapsto Xd+d_0,\qquad V\longmapsto XVX^{\mathsf T}+Y,
\]
where \(X\) is real \(2m\times2n\), \(Y\) real symmetric \(2m\times2m\), and \(d_0\) a displacement. Define
\[
\Sigma=\Omega_m-X\Omega_nX^{\mathsf T},\qquad
Y+i\Sigma\succeq0. \qquad \text{(1)}
\]
The last inequality is precisely the complete-positivity criterion in these conventions. The opposite sign of \(i\) or the transposed convention gives the identical ranks. Displacements do not affect any of the counting questions and are implemented by an output displacement.

A finite Gaussian dilation with \(\ell\) input environment modes uses a Gaussian state of covariance \(V_E\) and a real symplectic transformation on \(n+\ell\) total modes, retaining \(m\) output modes and discarding the other \(n+\ell-m\). Its first \(2m\) rows are
\[
R=(X\ B),\qquad B\in\mathbb R^{2m\times2\ell}.
\]
Symplecticity and the covariance action give the necessary identities
\[
B\Omega_\ell B^{\mathsf T}=\Sigma,\qquad
B V_E B^{\mathsf T}=Y. \qquad \text{(2)}
\]
Conversely, any \(B,V_E\) satisfying (2) with physical \(V_E\) give a dilation. Indeed
\[
R(\Omega_n\oplus\Omega_\ell)R^{\mathsf T}=\Omega_m.
\]
The rows of \(R\) are independent and span a nondegenerate symplectic subspace. Their symplectic orthogonal complement is also nondegenerate; choose a symplectic basis of it and append those rows. This produces a square symplectic matrix with the prescribed first rows. The mode count \(m\le n+\ell\) follows already from the independence of those rows. Every real finite-dimensional symplectic transformation is implemented by a Gaussian unitary. Together with the prescribed displacement this yields the given channel: the Gaussian-unitary construction has the specified action on Weyl operators, hence agrees on arbitrary input density operators, not only Gaussian input states.

Set
\[
k=\operatorname{rank}_{\mathbb R}Y,\qquad
r=\operatorname{rank}_{\mathbb R}\Sigma,\qquad
p=\operatorname{rank}_{\mathbb C}(Y+i\Sigma).
\]
We will write \(L_0=k-r/2\).

From (1), \(Y\succeq0\). For real \(v\in\ker Y\), the equality
\(v^*(Y+i\Sigma)v=0\) and positivity give \((Y+i\Sigma)v=0\), so \(\Sigma v=0\). Thus
\[
\ker Y\subseteq\ker\Sigma,\qquad 0\le r\le k,\quad r\ \text{even}. \qquad \text{(3)}
\]
Also \(p\le k\), since \(\ker Y\) complexifies to a subspace of the complex kernel in (1). The lower bound \(p\ge L_0\) will follow explicitly from the canonical blocks below.

## 3. Necessary conditions: a symplectic radical and a Hermitian compression

### Theorem 1

The achievable integer pairs \((\ell,t)\), where \(\ell\ge0\) counts input environment modes and \(t\ge0\) counts mixed Williamson modes of the environment covariance, are exactly
\[
\ell\ge L_0,\qquad
\max(0,p-\ell)\le t\le\ell-k+p. \qquad \text{(4)}
\]
In particular the minimal number of input environment modes in a Gaussian unitary dilation with unrestricted Gaussian environment mixedness is \(L_0=k-r/2\).

### Proof of necessity

Suppose (2) holds. Since \(V_E\) is positive definite, \(B\) has rank \(k\). In the real symplectic space of dimension \(2\ell\), let \(W=\operatorname{ran}B^{\mathsf T}\). The restriction of the ambient symplectic form to \(W\) has rank \(r\): its pullback along the surjection \(B^{\mathsf T}:\mathbb R^{2m}\to W\) is \(\Sigma\), and pulling a bilinear form back by a surjection preserves its rank. Therefore the radical has dimension \(k-r\):
\[
\dim(W\cap W^\Omega)=k-r.
\]
The ambient symplectic form is nondegenerate, so
\(\dim W^\Omega=2\ell-k\). The inclusion of the radical in this orthogonal complement proves
\[
k-r\le2\ell-k,\qquad
\ell\ge k-r/2. \qquad \text{(5)}
\]
This is the missing lower bound in [1,2]. It counts not just the active noise coordinates but also the extra ambient symplectic partners required by their commuting radical directions.

For the mixedness obstructions put
\[
H_E=V_E+i\Omega_\ell\succeq0.
\]
By Williamson congruence its rank and nullity are
\[
\operatorname{rank}_{\mathbb C}H_E=\ell+t,\qquad
\dim_{\mathbb C}\ker H_E=\ell-t. \qquad \text{(6)}
\]
Indeed each block \(\nu_j I_2+iJ\) has eigenvalues \(\nu_j\pm1\), with exactly one zero when \(\nu_j=1\) and no zero when \(\nu_j>1\).

The complex compression identity in (2) is
\[
Y+i\Sigma=B H_E B^{\mathsf T}. \qquad \text{(7)}
\]
It immediately gives \(p\le\ell+t\), or \(t\ge p-\ell\). For the other inequality use positivity: on the complexification \(W_{\mathbb C}\), the radical of the restricted Hermitian form is exactly \(W_{\mathbb C}\cap\ker H_E\). To see this, a vector in the radical of the restriction has zero quadratic form, and for any positive Hermitian matrix zero quadratic form is equivalent to membership in its kernel. Conversely a kernel vector is in the radical. The restriction has rank \(p\) by the same surjective pullback argument as before, now over the complex numbers. Consequently
\[
k-p=\dim_{\mathbb C}(W_{\mathbb C}\cap\ker H_E)\le\ell-t.
\]
Equivalently \(t\le\ell-k+p\). Together with \(t\ge0\) and (5) this proves necessity of (4). Its upper bound already implies \(t\le\ell\) because \(p\le k\).

## 4. Constructive sufficiency at the minimal mode count

We now build every pair in (4).

Let \(U:\mathbb R^k\to\mathbb R^{2m}\) be an isometric column inclusion onto the real range of \(Y\), and put
\[
Y_a=U^{\mathsf T}YU,\quad
\Sigma_a=U^{\mathsf T}\Sigma U,\quad D=U Y_a^{1/2}.
\]
By (3), \(Y_a\) is positive definite when \(k>0\), and
\[
Y=DD^{\mathsf T},\qquad
\Sigma=D A D^{\mathsf T},\quad
A=Y_a^{-1/2}\Sigma_aY_a^{-1/2}.
\qquad \text{(8)}
\]
The real skew-symmetric \(A\) admits an orthogonal change of basis \(Q\) giving
\[
Q^{\mathsf T}AQ=
A_0=\left(\bigoplus_{j=1}^{r/2}\kappa_j J\right)\oplus0_{k-r},
\qquad \kappa_j>0. \qquad \text{(9)}
\]
Positivity in (1) is precisely \(I_k+iA_0\succeq0\) on the active space. It implies \(0<\kappa_j\le1\), since the corresponding two eigenvalues are \(1\pm\kappa_j\).

Let
\[
q=r/2,\qquad z=k-r,\qquad a=\#\{j:\kappa_j=1\},\qquad b=q-a.
\]
The real active dimension is \(k=2q+z\), while the complex rank is
\[
p=a+2b+z=k-a,\qquad L_0=q+z,\qquad p-L_0=b. \qquad \text{(10)}
\]
In particular \(p\ge L_0\), and the interval of permissible mixedness at \(\ell=L_0\) in (4) becomes
\[
b\le t\le b+z. \qquad \text{(11)}
\]

Use \(q\) environmental modes for the \(q\) nondegenerate active symplectic blocks, and \(z\) additional modes for the \(z\) radical coordinates. This uses exactly \(L_0=q+z\) modes. Define a real map \(B_0:\mathbb R^{2L_0}\to\mathbb R^k\) blockwise:
- On the environment mode associated to the \(j\)-th skew block, use the map \(\sqrt{\kappa_j}I_2\) into the corresponding two active coordinates.
- On each mode associated to a radical coordinate, use the row \((1,0)\) into that coordinate.

Every off-block entry of \(B_0\) is zero. Choose the environment covariance blockwise:
- On the \(j\)-th skew-block mode use \(\kappa_j^{-1}I_2\). This is physical, and its Williamson eigenvalue is \(\kappa_j^{-1}\).
- On a radical mode use \(\operatorname{diag}(1,v_j^2)\) for any \(v_j\ge1\). This is physical and its Williamson eigenvalue is \(v_j\).

Direct multiplication yields
\[
B_0\Omega_{L_0}B_0^{\mathsf T}=A_0,\qquad
B_0V_EB_0^{\mathsf T}=I_k. \qquad \text{(12)}
\]
The first group has exactly \(b\) mixed modes; each radical mode can independently be made pure or mixed by choosing \(v_j=1\) or \(v_j>1\). Thus every integer in (11) is realized. By setting \(B=DQ B_0\), equations (8), (9) and (12) give (2).

When \(k=0\), both \(\Sigma=0\) and \(p=0\). The same construction is the empty construction \(L_0=t=0\). In particular the row identity then implies \(n\ge m\); a noiseless Gaussian channel can discard input modes with no additional input environment required. No separate singular-noise hypothesis is used.

## 5. All larger mode counts by a discrete interval induction

Suppose all mixedness values in
\[
I_\ell=[\,\max(0,p-\ell),\ \ell-k+p\,]\cap\mathbb Z
\]
are attainable for some \(\ell\ge L_0\). Given a dilation at this count, three operations leave its channel unchanged:

1. **Append a pure spectator.** Add an unused input environment vacuum mode, with zero new columns in \(B\). The new pair is \((\ell+1,t)\).
2. **Append a mixed spectator.** Add an unused thermal mode with Williamson eigenvalue greater than \(1\). The new pair is \((\ell+1,t+1)\).
3. **Purify one mixed Williamson mode.** If \(t>0\), express the old environment covariance in Williamson form, so exactly \(t\) independent thermal blocks are mixed. Replace one such thermal covariance \(\nu I_2\), \(\nu>1\), by the two-mode pure covariance
\[
\begin{pmatrix}
\nu I_2 & \sqrt{\nu^2-1}\, Z\\
\sqrt{\nu^2-1}\, Z&\nu I_2
\end{pmatrix},
\qquad Z=\operatorname{diag}(1,-1). \qquad \text{(13)}
\]
This is the covariance of a two-mode squeezed vacuum: writing \(\nu=\cosh(2s)\) gives the usual symplectic two-mode squeezing matrix with blocks \(\cosh s\,I_2,\sinh s\,Z\), whose product with its transpose is (13). Apply the original Williamson symplectic matrix to the old \(\ell\) modes (and identity to the new partner). The marginal covariance on the old modes remains \(V_E\); the new partner does not enter \(B\). The enlarged environment has exactly \(t-1\) mixed Williamson modes. The new pair is \((\ell+1,t-1)\).

All three operations preserve (2), and hence give actual Gaussian dilations, including in the rectangular case. The first two operations extend the attainable interval's upper endpoint by one without creating gaps. The third extends the lower endpoint downward by one if it is positive. If it is already zero, no reduction is needed. These are exactly the endpoint changes from \(I_\ell\) to \(I_{\ell+1}\). The minimal construction in Section 4 supplies the induction base. This proves sufficiency of (4) and Theorem 1.

In particular the complete mixed-mode interval is realized even when all original active noise directions are commuting or when some uncertainty blocks lie exactly on the quantum limit. The construction needs no limit of infinite squeezing.

## 6. Consequences and examples

### 6.1 Simultaneous budget constraints

For a fixed allowed exact count \(t\) of mixed Williamson modes, the minimal total number of input environment modes is
\[
\ell_{\min}(t)=
\max\{k-r/2,\ p-t,\ k-p+t\},\qquad t\in\mathbb Z_{\ge0}. \qquad \text{(14)}
\]
Indeed (14) is precisely the three inequalities (4) rearranged. It is always at least \(t\) since \(k\ge p\).

If instead the environment may have *at most* \(T\) mixed Williamson modes, the minimum is
\[
\ell_{\min}^{(\le T)}=\max\{k-r/2,\ p-T\}. \qquad \text{(15)}
\]
Necessity is immediate. For sufficiency choose the minimum feasible mixedness \(t=\max(0,p-\ell)\) at the right-hand side of (15): it is at most \(T\), and the upper endpoint in (4) is at least it because \(\ell\ge L_0\) and \(2L_0\ge k\).

The pure-environment choice \(T=0\) recovers the known minimum \(\ell_{\rm pure}=p\) of [1]. The maximum mode savings from allowing mixedness is \(p-L_0\), exactly the number of nondegenerate active noise blocks whose normalized symplectic singular value is strictly below the quantum-limited value \(1\).

### 6.2 Examples

1. **Additive classical Gaussian noise.** If \(X\) is symplectic (equal input/output mode counts), then \(\Sigma=0\). For any \(Y\succeq0\) of rank \(k\), \(r=0\), \(p=k\), and \(L_0=k\). At the minimal count, every mixedness \(0\le t\le k\) is possible. In particular a nonzero rank-one additive covariance requires one environment mode, and full rank additive noise on \(n\) modes requires \(2n\). Mixedness cannot save modes here: all active noise coordinates commute and therefore each requires a symplectic partner outside their active span.
2. **Thermal attenuators.** For \(0<\eta<1\), \(X=\sqrt\eta I_{2n}\), \(Y=(1-\eta)\nu I_{2n}\), \(\nu\ge1\), one has \(k=r=2n\) and \(L_0=n\). At \(\nu=1\), \(p=n\), hence every minimal environment has \(t=0\); the familiar vacuum beamsplitter dilation is one realization. At \(\nu>1\), \(p=2n\), and every minimal environment has \(t=n\). A pure environment needs \(2n\) modes, but precisely one extra mode permits one thermal mode to be replaced by a purification.
3. **Mixed active and radical directions.** Suppose the normalized active skew form contains \(\kappa=1\), \(\kappa=1/2\), and one radical coordinate. Then \(k=5,r=4,p=4,L_0=3\). At three environment modes the mixedness is exactly one or two. At four modes all mixedness counts from zero to three are possible. This example can be realized as a physical channel, for instance a direct sum of one-mode quantum-limited attenuation, one-mode thermal attenuation, and rank-one additive noise, giving six output coordinates and five active noise coordinates.
4. **Pure input-output extension.** A channel appending \(m-n>0\) vacuum modes while retaining the input has defect and noise ranks \(r=k=2(m-n)\) and \(p=m-n\), so \(L_0=m-n\), as expected. A channel simply discarding input modes is the noiseless \(k=r=p=0\) case.

These examples illustrate that noise rank alone does not determine the number of modes needed, and that the two additional ranks encode independent information about commutation and the complex uncertainty defect.

### 6.3 Independent of the chosen realization convention

Symplectic changes of the system input/output coordinates preserve \(k,r,p\), as they induce nonsingular congruences on the two output noise matrices and leave the symplectic defect relation covariant. The formulas are consequently independent of coordinates. The rectangular extension uses the number of **input** environment modes; the corresponding output environment has \(n+\ell-m\) modes. The necessary nonnegativity of that number is automatic both from (2) and directly from
\[
r=\operatorname{rank}(\Omega_m-X\Omega_nX^{\mathsf T})
\ge 2m-2n,\qquad L_0\ge r/2.
\]
The rank inequality is relevant only for \(m>n\); otherwise the conclusion is immediate.

### 6.4 What is and is not determined

The result gives the exact number of environment modes and exact number of mixed Williamson modes, with no approximation, asymptotic limit, or nonsingularity of \(Y\). It does not minimize the entropy of the environment, its squeezing, its energy, or the gates necessary to implement the dilation. Those objectives depend on continuous covariance data beyond the three ranks. No equivalence of passive and unrestricted resources is claimed.

## References

[1] F. Caruso, J. Eisert, V. Giovannetti, and A. S. Holevo, *Optimal unitary dilation for bosonic Gaussian channels*, Physical Review A **84**, 022306 (2011), https://doi.org/10.1103/PhysRevA.84.022306; preprint https://arxiv.org/abs/1009.1108, particularly Sec. V, Eq. (48) and the explicit mixed-optimality question. Prior exact pure-environment result and constructive mixed upper bound.

[2] M. Idel and R. König, *On quantum additive Gaussian noise channels*, Quantum Information & Computation **17**, 283–302 (2017), https://arxiv.org/abs/1608.04305 and published PDF https://www.rintonpress.com/xxqic17/qic-17-34/0283-0302.pdf. Particularly Theorem 2 (passive minimal dilation) and Remark 2, printed p. 296, Eq. (22), for the general mixed bound and reiterated missing lower bound.

[3] F. Caruso, J. Eisert, V. Giovannetti, and A. S. Holevo, *Multi-mode bosonic Gaussian channels*, New Journal of Physics **10**, 083030 (2008), https://doi.org/10.1088/1367-2630/10/8/083030; https://arxiv.org/abs/0804.0511. Background on symplectic Gaussian dilations and rank-deficient channels.

## Verification and scope of novelty

The direct historical questions in [1,2] were inspected. Their mixed upper bound and exact pure minimum are expressly credited. The missing mixed lower bound follows from (5); the complete joint mode/mixedness theorem uses the additional Hermitian rank and kernel bounds plus a constructive realization. The mathematical input is finite-dimensional real symplectic linear algebra, Hermitian positivity, and standard Williamson/Gaussian purification theory. Independent cold mathematical reviews reconstructed the radical and Hermitian nullity arguments, the rectangular symplectic completion, and every construction in Sections 4–5. The historical and current source gate included direct primary papers, fresh recursive repository paths, and the public WRS/AIRR catalogues; no exact mixed lower-bound or joint mixedness theorem was found within the checked scope. The prior upper bound, pure case, and passive minimum remain explicitly credited.
