# Exact threshold of all pure-background leading singular Fisher witnesses for noisy Werner–Holevo channels

## Abstract

For the noisy Werner–Holevo channel in dimension \(d\ge4\), a preceding paper obtains positive quantum capacity above noise \(1/2\) by a circular-input singular entropy-Hessian witness and the support-block activation theorem. We determine the exact limit of this witness mechanism: among **all** faithful linear approaches to **all** pure input backgrounds, and **all fixed Hermitian trace-zero tangents**, the leading singular difference of receiver and complementary Bogoliubov–Kubo–Mori (BKM) metrics admits a strictly positive value precisely below the cubic threshold obtained there. We reduce arbitrary isotropic pure inputs to one orbit under real orthogonal covariance; joint convexity of the BKM metric on the output-kernel compression makes a two-coordinate invariant family exhaustive. A concave weighted least-squares formula proves optimality of the boundary approach within that family. A flagged mixture with the antidegradable endpoint extends the obstruction to every larger noise value. This is an exact characterization of a leading-order local witness, not an upper bound on private or quantum capacity and not a statement about higher-order, moving-tangent, or mixed-background witnesses.

## 1. Convention and statement

Let \(m=d-2\ge2\), and let \(0<x<1\). Set \(u=1-x,\ q=x/(d-1)\), and \(z=u/q\). We use the channel

\[
\Lambda_x(\rho)=u\rho+q(\operatorname{Tr}\rho\, I-\rho^{\mathsf T}).
\]

A complementary channel is given by the Stinespring isometry with Kraus operators \(\sqrt u I\) and \(\sqrt q(E_{ij}-E_{ji})\) for \(i<j\). Signs of these individual flags are immaterial if used consistently.

For a positive definite density \(A\) and Hermitian tangent \(Y\) define the BKM quadratic metric

\[
g_A(Y)=\int_0^\infty \operatorname{Tr}\bigl(Y(A+tI)^{-1}Y(A+tI)^{-1}\bigr)\,dt .
\tag{1}
\]

If \(A\) is positive only on a fixed support and \(Y\) is supported there, use (1) on that support. The metric is nonnegative. For a unit vector \(\psi\), let \(\rho_\psi=|\psi\rangle\langle\psi|\). Let \(\tau\) be an arbitrary density operator such that \(\rho_\psi+\tau>0\) (equivalently, its compression to \(\psi^\perp\) is positive definite). Put \(\sigma_\epsilon=(1-\epsilon)\rho_\psi+\epsilon\tau\). For any fixed traceless Hermitian operator \(X\), define the leading difference

\[
L_x(\psi,\tau,X)=\lim_{\epsilon\downarrow0}\epsilon\left[
g_{\Lambda_x(\sigma_\epsilon)}(\Lambda_x(X))-
g_{\Lambda_x^c(\sigma_\epsilon)}(\Lambda_x^c(X))\right].
\tag{2}
\]

The limit exists by the compression formula recalled below. The definition permits every pure background, every faithful linear approach, and every fixed tangent, without any commutativity assumption.

Let

\[
P_m(z)=(m+1)z^3+(m-6)z^2-(m-1)(m^2+9)z-m(m-1)^2.
\]

There is a unique positive root \(z_m\in(m-1,m+1)\) (Descartes' rule of signs and direct substitution, as in [1]). Set \(x_m=(m+1)/(m+1+z_m)\).

**Theorem 1.** For every \(d\ge4\) and \(0<x<1\), there exist \(\psi,\tau,X\) as above with \(L_x(\psi,\tau,X)>0\) if and only if \(x<x_m\). At and above \(x_m\), every such leading limit is nonpositive.

At \(x=0\) the channel is the identity and the witness is positive for suitable \(X\) by direct evaluation (the complementary tangent is zero). At \(x=1\) the channel is antidegradable, and every faithful tangent difference is nonpositive, using metrics on fixed supports. Thus these endpoints also have the expected interpretations.

The sufficient direction is already proved in [1, §4]. The new part is necessity within the entire class (2).

## 2. Arbitrary pure backgrounds and compression

We recall the singular-compression formula used in [1]. Suppose \(A_\epsilon=(1-\epsilon)A_0+\epsilon A_1\), where \(A_0,A_1\) are positive semidefinite and \(A_0+A_1>0\). Let \(P\) project onto \(\ker A_0\). For any fixed Hermitian \(Y\),

\[
\lim_{\epsilon\downarrow0}\epsilon g_{A_\epsilon}(Y)
=g_{PA_1P}(PYP)
\tag{3}
\]

on \(P\)'s range, with value zero if \(P=0\). Indeed, substitute \(t=\epsilon s\) in (1). For every \(s\ge0\), Schur complementation relative to \(\ker A_0\) and its orthogonal complement gives the limit
\(\epsilon(A_\epsilon+\epsilon sI)^{-1}\to P(PA_1P+sP)^{-1}P\). For \(0<\epsilon\le1/2\) the matrix \(A_\epsilon\ge\epsilon(A_0+A_1)\), so the squared inverse integrand is dominated by a constant times \((c+s)^{-2}\) with \(c>0\). This proves (3).

For \(\Lambda_x\), strict positivity of \(\rho_\psi+\tau\) implies positivity of its image: the Kraus list includes a positive multiple of the identity. It also implies strict positivity of the complementary image because the Kraus list is linearly independent: a nonzero flag vector determines a nonzero linear combination of Kraus operators, whose positive quadratic form against a faithful input has strictly positive trace. Thus (3) applies to both terms of (2).

The receiver of the pure background is

\[
\Lambda_x(\rho_\psi)
=u|\psi\rangle\langle\psi|+q(I-|\bar\psi\rangle\langle\bar\psi|).
\tag{4}
\]

It has a nontrivial kernel precisely when \(\psi^{\mathsf T}\psi=0\). In that case its kernel is the single line \(\mathbb C\bar\psi\); otherwise (3) gives zero receiver contribution and a nonnegative complementary contribution, so (2) cannot be positive.

Write an isotropic unit vector as \(\psi=a+ib\) with \(a,b\in\mathbb R^d\). Isotropy implies \(|a|=|b|=1/\sqrt2\) and \(a\cdot b=0\). Consequently every isotropic unit vector belongs to the same orbit of the real orthogonal group, represented by

\[
f_\pm=(e_1\pm i e_2)/\sqrt2,\qquad \rho_\pm=|f_\pm\rangle\langle f_\pm|.
\]

The channel is covariant under real orthogonal transformations. Its complementary channel is covariant under the flag action \(1\oplus\bigwedge^2 O\), because conjugation by \(O\) fixes \(I\) and acts on the skew matrix subspace as the exterior-square representation. These covariance identities follow directly from the Kraus list, or from the corresponding intertwining identity for the isometry. The metric (1) is unitarily invariant; hence it suffices to take \(\psi=f_+\).

## 3. Twirling makes two coordinates exhaustive

For positive definite \(A\) and Hermitian \(Y\), the metric (1) is jointly convex in \((A,Y)\). A direct proof uses left and right multiplication \(L_A,R_A\) on the Hilbert–Schmidt space:

\[
g_A(Y)=\int_0^1\left\langle Y,\bigl((1-t)L_A+tR_A\bigr)^{-1}Y\right\rangle_{\rm HS}\,dt .
\tag{5}
\]

Diagonalizing \(A\), both sides have coefficient \((\log a-\log b)/(a-b)\) on a matrix entry joining eigenvalues \(a,b\), with continuous diagonal value \(1/a\). For a positive definite linear operator \(M\), the quadratic expression \(\langle Y,M^{-1}Y\rangle\) is jointly convex in \((M,Y)\): it is the supremum over \(Z\) of \(2\operatorname{Re}\langle Z,Y\rangle-\langle Z,MZ\rangle\). This proves the asserted joint convexity, including for compressed matrices on a fixed subspace.

Twirling \(\tau,X\) jointly under rotations of the first real plane and the full \(O(m)\) group on its orthogonal complement leaves the background \(\rho_+\) fixed. The two output kernels in (3) and their projections are invariant under the corresponding unitary representations. In particular the scalar receiver compression, which is the matrix entry on \(f_-\), is *unchanged* by each twirl, for both the density and tangent. The complementary compressed quadratic metric of the averaged pair is at most its former value by (5), unitary invariance, and averaging. The averaged density remains faithful in the required sense. Thus averaging cannot decrease the leading difference (2). This direction is important: it maximizes the receiver-minus-complement difference, not either term individually.

The two circular plane characters are distinct under \(SO(2)\). On the real remaining coordinates the complex commutant of \(O(m)\) is scalar (diagonal sign flips exclude off-diagonal entries, and coordinate permutations equalize diagonal entries). Hence the twirled matrices have the form

\[
\begin{split}
\tau&=t_+\rho_++t_-\rho_-+t_R\rho_R,\\
X&=c_1\rho_-+c_2\rho_R-(c_1+c_2)\rho_+,\qquad
\rho_R=m^{-1}\sum_{j=3}^d |e_j\rangle\langle e_j|.
\end{split}
\tag{6}
\]
Here \(t_+,t_-,t_R\ge0\), their sum is one, \(t_-,t_R>0\), and \(c_1,c_2\) are real. The background component of either matrix vanishes under each output-kernel compression. Let \(w=t_-+t_R>0\) and \(s=t_-/w\in(0,1)\). Since \(g_{wA}(Y)=w^{-1}g_A(Y)\), the sign is the same as for \(\tau=s\rho_-+(1-s)\rho_R\).

The diagonal kernel compressions from [1, §3, Eqs. (9) and (12)] are recalled explicitly. Write \(a=z/(z+1)>0\). On the receiver line the two compressed weights on \(\rho_-,\rho_R\), divided by \(q\), are \((z+1,1)\). On the complementary kernel, they are \((4a,a)\) for one dimension, \((1,1/m)\) for each of \(m\) dimensions, and \((0,2/m)\) for each of \(m(m-1)/2\) dimensions. These are all the kernel dimensions. In particular both averaged density and tangent compressions are simultaneously diagonal. The scalar BKM expression on such a diagonal is \(\sum Y_j^2/A_j\).

For the column \(c=(c_1,c_2)^{\mathsf T}\), the leading difference, divided by its positive factor \(q/w\), is therefore

\[
D_s(c)=\frac{(b^{\mathsf T}c)^2}{b^{\mathsf T}p_s}
-c^{\mathsf T}E(s)c,\quad
b=\binom{z+1}{1},\ p_s=\binom{s}{1-s},
\tag{7}
\]

where
\[
r_1=\binom{4a}{a},\quad r_2=\binom m1,\quad
r_3=\binom0{m-1},\qquad
E(s)=\sum_{j=1}^3\frac{r_jr_j^{\mathsf T}}{r_j^{\mathsf T}p_s}.
\tag{8}
\]
For example the \(m\) equal complementary weights in the second sector give
\(m(1,1/m)(1,1/m)^{\mathsf T}/((1,1/m)\cdot p_s)=r_2r_2^{\mathsf T}/(r_2\cdot p_s)\), and the final sector similarly gives \(r_3\). All denominators are positive for \(0\le s<1\); the resulting matrix is positive definite since the row vectors span \(\mathbb R^2\).

This reduction did not assume the original density and tangent commute, or that the perturbing pure state has any particular phase. The positivity problem for (2) is exactly the existence of \(0<s<1\) and \(c\in\mathbb R^2\) with \(D_s(c)>0\).

## 4. Concavity and the sharp boundary maximum at \(z=z_m\)

Since \(E(s)>0\), Cauchy–Schwarz in the \(E(s)\) metric shows that (7) is positive somewhere precisely when

\[
F(s)=b^{\mathsf T}E(s)^{-1}b-b^{\mathsf T}p_s>0.
\tag{9}
\]

Let \(R\) be the \(3\times2\) matrix whose rows are \(r_j^{\mathsf T}\), and \(W(s)=\operatorname{diag}(Rp_s)\). A constrained least-squares identity gives

\[
b^{\mathsf T}E(s)^{-1}b
=\min_{R^{\mathsf T}y=b}\sum_{j=1}^3 (r_j^{\mathsf T}p_s)y_j^2 .
\tag{10}
\]

Indeed the unique minimum is at \(y=W(s)^{-1}R E(s)^{-1}b\); every feasible variation orthogonal to \(R^{\mathsf T}\) has zero cross-term in the weighted norm against this minimizer. Each feasible objective is affine in \(s\), so the infimum is concave. The function \(F\) is consequently concave on \([0,1)\), and is differentiable there by the positive definite matrix formula (8), including a right derivative at zero.

At \(s=0\), equation (7) reduces, with \(c=(c_1,c_2)\), to

\[
((z+1)c_1+c_2)^2
-a(4c_1+c_2)^2-(mc_1+c_2)^2-(m-1)c_2^2.
\tag{11}
\]
The \(c_2^2\) coefficient is strictly negative. Its optimized value at \(c_1=1\) is proportional to \(P_m(z)\), as computed in [1]. In detail, let \(A=(z+1)^2-m^2-16a,\ B=z+1-m-4a,\ C=m-1+a>0\). Then (11) is \(A c_1^2+2B c_1c_2-Cc_2^2\) and \((z+1)(AC+B^2)=P_m(z)\). At the root \(z=z_m\), this form is negative semidefinite and singular. Consequently \(F(0)=0\): a strict negative value would make the rank-one subtraction (7) negative definite, and a positive value would give a positive direction by (9).

Fix \(z=z_m\). At \(s=0\), write the minimizing vector from (10) as \(y=(h,k,e)\). Its constraints and normalization are

\[
4ah+mk=z+1,\qquad ah+k+(m-1)e=1,\qquad
ah^2+k^2+(m-1)e^2=1.
\tag{12}
\]

The last equality uses \(F(0)=0,\ b^{\mathsf T}p_0=1\). The minimum in (10) is smooth, and differentiation with respect to \(s\) can hold \(y\) fixed because the optimizing derivative lies in the null space of \(R^{\mathsf T}\), orthogonal to \(W(0)y\). Hence

\[
\begin{split}
F'(0)&=3ah^2+(m-1)k^2-(m-1)e^2-z\\
&=m-1-z+(4-m)ah^2-m(m-1)e^2 .
\end{split}
\tag{13}
\]

We show this derivative is strictly negative in every dimension.

* For \(m\ge4\), both last terms in (13) are nonpositive, and \(z_m>m-1\).
* For \(m=3\), \(ah^2\le1\) so (13) is at most \(3-z<0\). Indeed \(P_3(3)=-39\), and the positive root is unique, so \(z_3>3\).
* For \(m=2\), direct rational substitution gives \(P_2(29/10)=-173/1000\), and \(z_2<3\). Thus \(z>29/10\) and \(a<3/4\). Suppose \(|k|\le1/4\). From (12), \(4ah=z+1-2k>39/10-2k>0\), so
\[
(39/10-2k)^2<(4ah)^2=16a(ah^2)\le12(1-k^2).
\]
This is impossible, since
\[
(39/10-2k)^2-12(1-k^2)=321/100-(78/5)k+16k^2
\]
is decreasing on \([-1/4,1/4]\) and at the right endpoint equals \(31/100>0\). Hence \(k^2>1/16\). Replacing \(ah^2=1-k^2-e^2\) in (13) now gives
\[
F'(0)=3-z-2k^2-4e^2<1/10-1/8<0 .
\]

The supporting line inequality for the differentiable concave function (9) proves \(F(s)\le s F'(0)<0\) for every \(0<s<1\). At the cubic threshold, therefore, no faithful approach in the invariant class can yield a positive leading difference. By the twirl reduction, none in the entire class (2) can yield a positive value.

Note that the auxiliary boundary \(s=0\) is used only to evaluate a limit of the finite kernel metric. The actual definition (2) takes \(s>0\); the proof neither assumes that the nonfaithful boundary input is admissible nor discards transverse tangents before justified twirling.

## 5. Larger noise and the flagged comparison

It remains to transfer the obstruction from the exact threshold to all higher noise values. We use a general inequality for two channels \(\Phi_0,\Phi_1\) with the same input and output spaces, at a faithful input \(\sigma\) and fixed Hermitian tangent \(X\). Write \(\Phi=t\Phi_0+(1-t)\Phi_1\), \(0\le t\le1\), and denote the receiver-minus-complement metric difference by \(\Delta_\Phi(\sigma,X)\). On the fixed image supports,

\[
\Delta_{\Phi}(\sigma,X)\le
t\Delta_{\Phi_0}(\sigma,X)+(1-t)\Delta_{\Phi_1}(\sigma,X).
\tag{14}
\]

For clarity, the receiver term is bounded above by joint convexity (5); if individual outputs have different fixed supports, use a common strictly positive regularization on the union support and take its limit. Each tangent is supported on its channel's image support because the input is faithful. For the complementary term use the actual Stinespring isometry
\[
V=\sqrt t\,V_0\oplus\sqrt{1-t}\,V_1
\]
with direct-sum environment. Dephasing its two branch flags gives exactly \(t\Phi_0^c\oplus(1-t)\Phi_1^c\), and likewise for the tangent. The BKM metric cannot increase under this dephasing: this is the second derivative of data processing for relative entropy at a faithful reference input, with the metric obtained by differentiating the logarithm via (1). More explicitly \(D(A+\delta Y\|A)=\delta\operatorname{Tr}Y+\delta^2 g_A(Y)/2+o(\delta^2)\) on the fixed support, and the channel preserves trace. The direct-sum dephased metric is precisely the weighted sum of the individual metrics by homogeneity. This gives the lower bound on the complementary term, establishing (14). There is no assumption here that the complementary channel of a mixture is a classical mixture; the ignored inter-branch coherence can only increase its metric. Nonminimal dilations preserve the metric under the induced environmental isometry, with the support convention above.

The endpoint \(\Lambda_1\) is antidegradable for \(d\ge3\). For completeness its normalized Choi state is the normalized projection onto \(\bigwedge^2\mathbb C^d\). The normalized projection onto \(\bigwedge^3\mathbb C^d\) is a symmetric two-receiver extension of this Choi state: antisymmetric vectors change sign under a transposition but their projection is invariant, and each pair marginal is the normalized identity on the antisymmetric pair subspace. The latter assertion follows either by summing the standard wedge basis or by unitary invariance on the irreducible exterior-square representation. This extension has maximally mixed input marginal and hence is the Choi state of a two-output channel with both marginals \(\Lambda_1\). A Stinespring dilation of that two-output channel realizes the second receiver by processing the first receiver's environment; uniqueness of minimal Stinespring dilation gives the antidegrading channel. Thus relative-entropy data processing applied from its complement to the receiver shows \(\Delta_{\Lambda_1}(\sigma,X)\le0\) at every faithful input.

For \(x_m<x<1\), the noisy Werner–Holevo channel is the convex mixture
\[
\Lambda_x=t\Lambda_{x_m}+(1-t)\Lambda_1,\qquad
t=\frac{1-x}{1-x_m}\in(0,1).
\]
Apply (14) at each \(\sigma_\epsilon\), multiply by \(\epsilon>0\), and take the limit. The root-case obstruction and endpoint nonpositivity imply
\[
L_x(\psi,\tau,X)\le t L_{x_m}(\psi,\tau,X)\le0.
\]
The limit of the left-hand side exists by (3); the last argument does not require a finite limit of the endpoint term since it may simply be dropped before taking the limit. This proves necessity at all larger noise values.

For sufficiency \(x<x_m\), \(z>z_m\) so (11) has positive direction \(c_1=1,\ c_2=B/C\). Continuity of (7) at zero gives some fixed \(s>0\) small with \(D_s(c)>0\); the resulting \(\tau,X\) in (6) satisfy the required faithfulness condition. This completes the theorem. The preceding [1] converts this particular strict inequality to positive private coding and then to positive quantum capacity through its explicit support activation theorem. We emphasize that no such converse follows from an absence of leading positivity.

## 6. Interpretation and source scope

The cubic threshold is now intrinsic to the whole class of tests (2), rather than a threshold of a hand-picked circular ansatz. At the threshold it is attained only on the limiting boundary of the two-coordinate optimization, where the entire admissible interval \(s>0\) lies strictly below zero in (9). More noise cannot recover a positive witness by changing the background, by adding off-diagonal fixed tangents, or by changing the faithful linear direction.

The argument leaves open metrics at non-pure backgrounds, leading terms along nonlinear approaches with successively vanishing eigenvalue scales, moving tangents, subleading terms even at pure backgrounds, global private Holevo optimizations, and arbitrary tensor-power tests. In particular it does not establish a zero-capacity upper bound in any larger dimension.

The channel family and its genuine capacity question are those of Roofeh–Karimipour [2]. Hirche [3] gives the exact qutrit private/antidegradability thresholds; Zhu–Wang [4] gives the observable-shadow and activation machinery. He [5] gives earlier explicit real logical witnesses including a noise value below \(1/2\) at large dimension. The positivity proof in [1] and the independently proved support-block activation [6] are exact antecedents of the present theorem. The current related orthogonal-covariant capacity literature [7] discusses the qutrit interval, not a necessity theorem for this leading higher-dimensional witness class.

## References

[1] *Noisy Werner–Holevo channels in every higher dimension: positive quantum capacity above one half via a singular Fisher threshold*, [immutable proof](https://github.com/blakestone-x/math/blob/f4743c5d5684e39177b457980cfb50f03d78da1c/Quantum-Information/ZhuWang-Hirche-Karimipour-NoisyWernerHolevo-HigherDimensions-QuantumCapacityPositiveAboveHalf-SingularFisherThreshold-20270101/paper.pdf), 2027. This paper uses its exact cubic and kernel compressions.

[2] S. Roofeh and V. Karimipour, *The noisy Werner–Holevo channel and its properties*, [arXiv:2402.07700v5](https://arxiv.org/abs/2402.07700).

[3] C. Hirche, *Quantum estimation, channel orders, and private capacity*, [arXiv:2610.03706v1](https://arxiv.org/abs/2610.03706v1), Theorem 5.1.

[4] C. Zhu and X. Wang, *Quantum incapacity from observable shadows*, [arXiv:2607.24693v3](https://arxiv.org/abs/2607.24693v3).

[5] Z. He, *Biased logical qubits above the maximally mixed threshold of noisy Werner–Holevo channels*, [WRS-P005685 v1](https://worldresearchstate.com/research/papers/WRS-P005685/v/1/paper.pdf).

[6] *Exact quantum-capacity threshold of the noisy qutrit Werner–Holevo channel, and a universal support-block activation criterion*, [immutable proof](https://github.com/blakestone-x/math/blob/538e590e79310721a56b9e812a8cdb4d129b4590/Quantum-Information/ZhuWang-Hirche-Karimipour-NoisyWernerHolevo-ExactQutritQuantumThreshold-UniversalSupportActivation-AllDimensionsLower-20270101/paper.pdf), 2027.

[7] Bhalerao, Bhatia and Leditzky, *On the capacities of orthogonally covariant quantum channels*, [arXiv:2612.25015](https://arxiv.org/abs/2612.25015).

Two independent cold mathematical reviews reconstructed the entire proof, including the joint covariance twirl, weighted least-squares slope and flagged complementary mixture, without finding a gap. Focused current primary-source, repository, full WRS (14,045 records) and live AIRR (5,284 records) screening found no exact matching higher-dimensional leading singular Fisher witness threshold. The exact lower-bound witness and cubic are established antecedents, credited in [1]; the present result proves its necessity within the class (2).

