# Strict quartic coherence loss for affine tangents to the paired Lindblad-data orbit

## Abstract

We consider two initially identical primitive finite-dimensional Lindblad sectors and allow simultaneous affine perturbations of the Hamiltonian and of each *paired* noise operator in one sector. The known quantum Markov information geometry of Guţă and Kiukas identifies the scalar/unitary orbit of output-equivalent dynamical data and its positive transverse metric. For the off-diagonal coherence eigenvalue of the two-sector generator we give a short direct stationary Dirichlet-form derivation of this metric, with its precise factor. The main result is a strict higher-order rigidity: every nonscalar affine tangent to the orbit has a positive quartic coherence-decay coefficient. All other nontrivial affine perturbations have positive quadratic coefficient. No higher vanishing order is possible for affine paired data, although curved paths can be chosen with arbitrary even orders. We also give an explicit jump-only example. Noise channels are fixed and paired; we do not quotient by independent Kraus mixing or displacement of the two lists.

## 1. Model, statements and exact antecedent

Let $D=(H,L_1,\ldots,L_m)$ be a finite-dimensional Lindblad datum with Hermitian $H$, and let
$$
G(X)=i[H,X]+\sum_k(L_k^*XL_k-\tfrac12\{L_k^*L_k,X\}).
$$
Assume that zero is a simple eigenvalue of $G$ with right eigenvector $I$, all other eigenvalues have strictly negative real part, and the dual has a faithful stationary density $\rho$ of trace one. Equip data tuples with the real Hilbert--Schmidt norm squared
$$
\|(K,M)\|^2=\operatorname{Tr}(K^2)+\sum_k\operatorname{Tr}(M_k^*M_k).
$$
Take the second-sector datum $D'=(H',L'_1,\ldots,L'_m)$ sufficiently close to $D$. The off-diagonal Heisenberg generator is
$$
W_{D,D'}X=iHX-iXH'+\sum_k(L_k^*XL'_k-\tfrac12 L_k^*L_k X-\tfrac12 XL_k'^*L'_k).
$$
The simple eigenvalue continuing zero is denoted by $\lambda(D')$, and $\Gamma(D')=-\operatorname{Re}\lambda(D')$. Near $D$ this branch dominates all other eigenvalues in real part.

The reference source Liu--Zhou--Gu, [arXiv:2612.47812v1](https://arxiv.org/abs/2612.47812v1), discusses the reduced inter-sector blocks (in particular Eqs. 3, 12 and the discussion of off-diagonal gaps). The precise general mathematical antecedent is Guţă--Kiukas, *Information geometry and local asymptotic normality for multi-parameter estimation of quantum Markov dynamics*, J. Math. Phys. **58** (2017), 052201, DOI [10.1063/1.4982958](https://doi.org/10.1063/1.4982958), [arXiv:1601.04355](https://arxiv.org/abs/1601.04355). Their Theorem 1, Lemma 1 and Appendix Lemma 2 already establish the unitary/scalar orbit, its smooth free action, and the equivalent purely imaginary cross-eigenvalue characterization. Their Eqs. (18), (24), (26) and §5.3 give the precise horizontal tangent and Markov covariance metric; §7.2 and the Trotter--Kato argument use the same deformed generator for local asymptotic normality. We make no novelty claim to that geometry, quadratic form, peripheral criterion or second-order semigroup scaling. Our main contribution is the strict *affine* quartic obstruction in Theorem 1(iii), deduced from the second fundamental form of the orbit and an invariant real pairing, with a direct cross-coherence formulation and exact example. The fixed-jump Hamiltonian special case is developed in the companion manuscript.

For a perturbation $B=(K,M_1,\dots,M_m)$ with $K=K^*$, put
$$
K_{\mathrm{eff}}=K+\frac{i}{2}\sum_k(L_k^*M_k-M_k^*L_k),\quad
GY=K_{\mathrm{eff}}-\operatorname{Tr}(\rho K_{\mathrm{eff}})I,\quad \operatorname{Tr}(\rho Y)=0.
$$
The unique solution $Y$ is Hermitian. Define
$$
Q(B)=\tfrac12\sum_k\operatorname{Tr}\big(\rho(M_k-i[L_k,Y])^*(M_k-i[L_k,Y])\big).
$$
In Guţă--Kiukas notation the Fisher-information rate in direction $B$ is $8Q(B)$.

**Theorem 1.** (i) As $\|B\|\to0$, $\Gamma(D+B)=Q(B)+O(\|B\|^3)$. Its nullspace is exactly
$$
\mathcal T=\{(cI+i[H,Y],\,i[L_1,Y],\dots,i[L_m,Y]):c\in\mathbb R,\;Y=Y^*\}.
$$
This is the tangent to the orbit
$$
\mathcal O=\{(U^*HU+cI,U^*L_1U,\dots,U^*L_mU):U\ \mathrm{unitary}, c\in\mathbb R\}.
$$
(ii) Locally at $D$, $\Gamma(D')$ is bounded above and below by positive constants times $\operatorname{dist}(D',\mathcal O)^2$. Each analytic path has an analytic gauge-normal residual $R(\epsilon)$ in a fixed orthogonal complement of $\mathcal T$. If its first nonzero coefficient is $R_r$ at order $r$, then $\Gamma(D'(\epsilon))=\epsilon^{2r}Q(R_r)+O(|\epsilon|^{2r+1})$, with positive leading coefficient. If the residual vanishes identically, there is no coherence decay.
(iii) For any affine path $D+\epsilon B$, if $B\notin \mathcal T$ then $\Gamma=\epsilon^2Q(B)+O(|\epsilon|^3)$ with $Q(B)>0$. If $B\in\mathcal T$ and $B$ is not a pure scalar Hamiltonian shift, write $B$ as in (i) and set
$$
B_2=\tfrac12([Y,[Y,H]],\,[Y,[Y,L_1]],\dots,[Y,[Y,L_m]]).
$$
Then $\Gamma=\epsilon^4Q(B_2)+O(|\epsilon|^5)$ and $Q(B_2)>0$. For a pure scalar shift, $\Gamma=0$ exactly. In particular an affine paired-data direction cannot have positive finite leading decay order larger than four.

## 2. Direct stationary identity and the known quadratic metric

The full block-diagonal generator with datum $D$ on the first sector and $D'$ on the second has invariant faithful density proportional to $\rho\oplus\rho'$, where $\rho'$ is the continued stationary density of the second sector. The stationary density exists, is analytic and remains faithful by the simple zero eigenvalue and trace-preserving dual evolution. The same argument preserves an open primitive neighborhood.

For the off-diagonal eigenoperator $X$ with $W_{D,D'}X=\lambda X$, the stationary Lindblad identity on the full block matrix with upper-right entry $X$ gives exactly
$$
-2\operatorname{Re}\lambda\,\operatorname{Tr}\rho' X^*X
 =\sum_k\operatorname{Tr}\rho'\,(L_kX-XL'_k)^*(L_kX-XL'_k). \tag{1}
$$
Indeed for any full-block observable $A$ the identity
$G_{\mathrm{full}}(A^*A)-G_{\mathrm{full}}(A^*)A-A^*G_{\mathrm{full}}(A)=\sum_k[\widehat L_k,A]^*[\widehat L_k,A]$
follows by expansion and its first term has zero stationary expectation. Here $\widehat L_k=\operatorname{diag}(L_k,L'_k)$; the lower-right block gives (1). This also proves nonpositive real part without perturbative assumptions.

Along $D+\epsilon B$, normalize analytic eigenvector $X(\epsilon)$ by $\operatorname{Tr}\rho X=1$. The first variation of $W$ at $I$ is $-iK_{\mathrm{eff}}$. Applying $\operatorname{Tr}\rho$ to the eigenvalue equation gives $\lambda'(0)=-i\operatorname{Tr}\rho K_{\mathrm{eff}}$, and the centered first derivative solves $G X'(0)=i(K_{\mathrm{eff}}-\operatorname{Tr}\rho K_{\mathrm{eff}})$. Thus $X'(0)=iY$. The commutator defect in (1) is
$$
L_kX-X(L_k+\epsilon M_k)=\epsilon(i[L_k,Y]-M_k)+O(\epsilon^2),
$$
and $\rho'=\rho+O(\epsilon)$. Since $X^*X=I+O(\epsilon)$, (1) yields the coefficient $Q$ and the stated cubic remainder. Analyticity in all finite-dimensional real tuple variables gives a uniform local remainder in $\|B\|$.

Faithfulness shows $Q=0$ iff $M_k=i[L_k,Y]$ for every $k$. Substituting into $K_{\mathrm{eff}}$ gives
$$
\frac{i}{2}\sum(L_k^*M_k-M_k^*L_k)
=\sum(L_k^*YL_k-\tfrac12\{L_k^*L_k,Y\}).
$$
The Poisson equation now implies $K=cI+i[H,Y]$. Conversely this tangent form implies $K_{\mathrm{eff}}=cI+GY$, so the centered Poisson solution is $Y-\operatorname{Tr}(\rho Y)I$ and $Q=0$. This reproduces the known Markov covariance nullspace precisely.

## 3. Gauge normalization and exact analytic path orders

For a unitary $U$ and real $s$, replace second datum by $(UH'U^*+sI,UL'_kU^*)$. Right multiplication of the cross eigenoperator by $U^*$ conjugates the cross generator, apart from spectral shift $-is$. Thus $\Gamma$ is invariant.

The tangent mapping from traceless Hermitian $Y$ and scalar $c$ to $\mathcal T$ is injective: if $cI+i[H,Y]=0$, trace gives $c=0$, and if $[L_k,Y]=0$ for all $k$ then $GY=0$, so $Y$ is scalar and consequently zero. Denote by $P$ the real orthogonal projection onto $\mathcal T$. For second datum near $D$, impose that the residual after gauge normalization by $U=\exp(iY)$ and a scalar shift has zero $P$ component. The derivative in $(Y,s)$ at zero is the signed tangent isomorphism, so the analytic implicit function theorem gives a unique small solution and an analytic residual $R(D')\in\mathcal T^\perp$. Consequently $\Gamma(D')=Q(R(D'))+O(\|R(D')\|^3)$. On $\mathcal T^\perp$, $Q$ is positive definite, giving two-sided comparison with $\|R(D')\|^2$.

For completeness $\|R(D')\|$ is comparable to Euclidean distance to $\mathcal O$: the nearby normalized orbit representative belongs to $\mathcal O$, hence distance is at most $\|R\|$, by unitary invariance of the tuple norm. Conversely the residual map is locally Lipschitz and zero on the local orbit. A nearest orbit point exists, since the compact unitary orbit times the scalar shift is closed with compact bounded restrictions. As $D'\to D$ that nearest point tends to $D$. Its local orbit membership follows from the compactness of the projective unitary group and trivial stabilizer: a limiting unitary fixing $D$ commutes with $H,L_k$ and is scalar by simplicity, and trace bounds force its limiting scalar shift zero. Thus the residual map vanishes there and the Lipschitz bound gives the reverse estimate. For analytic paths the analytic residual vanishes identically or has a first nonzero coefficient of a finite integer order. Taylor expansion of $Q$ and its positive definiteness give the exact leading even order. These facts are direct consequences of the known orbit and metric; the next section uses affine geometry to exclude any further order.

## 4. Strict affine quartic obstruction

For a tangent $B$ represented by $Y,c$, remove the scalar $\epsilon cI$ and conjugate the perturbed second datum by $U=\exp(i\epsilon Y)$. For each component $A$ of the unperturbed tuple (including the Hamiltonian), the perturbed component after removing the scalar is $A+\epsilon i[A,Y]=A-\epsilon i[Y,A]$. Thus
$$
e^{i\epsilon Y}(A-\epsilon i[Y,A])e^{-i\epsilon Y}
=A+\tfrac{\epsilon^2}{2}[Y,[Y,A]]+O(|\epsilon|^3). \tag{2}
$$
The first-order term cancels and the factor $1/2$ in the second is the sum of the second BCH term and the commutator with the affine perturbation. Therefore $\Gamma=\epsilon^4 Q(B_2)+O(|\epsilon|^5)$.

It remains to show $Q(B_2)>0$, not merely nonnegative. Define the real functional on tuple perturbations
$$
\ell(K,M)=\operatorname{Tr}((H-d^{-1}\operatorname{Tr}(H)I)K)
+\operatorname{Re}\sum_k\operatorname{Tr}(L_k^*M_k).
$$
It vanishes on $\mathcal T$: scalar Hamiltonian shifts pair with the traceless factor; the remaining tangent pairs are derivatives of invariant squared Hilbert--Schmidt norms under simultaneous conjugation. Explicitly $\operatorname{Tr}(H[H,Y])=0$ and $\operatorname{Re}\operatorname{Tr}(L^*i[L,Y])=0$ by cyclicity and Hermiticity of $Y$. The map $A\mapsto[Y,A]$ is self-adjoint for the complex Hilbert--Schmidt inner product, as follows directly by cyclicity and $Y=Y^*$. Each double commutator therefore satisfies $\operatorname{Tr}A^*[Y,[Y,A]]=\|[Y,A]\|_{HS}^2$. Since a commutator has trace zero, this yields
$$
\ell(B_2)=\tfrac12\left(\|[Y,H]\|_{HS}^2+\sum_k\|[Y,L_k]\|_{HS}^2\right). \tag{3}
$$
Unless $B$ is a pure scalar Hamiltonian shift the right side is strictly positive. Consequently $B_2\notin \mathcal T$ and $Q(B_2)>0$ by Section 2. This proves the strict quartic dichotomy for every affine paired tuple. The pure scalar case is an exact imaginary eigenvalue shift and gives no decay.

The obstruction has a simple geometric interpretation. Center the Hamiltonian by removing its trace; the entire remaining tuple orbit lies on a Euclidean sphere. A nonconstant tangent line to that sphere has strictly positive second-order normal deviation. Equation (3) computes this deviation invariantly in the coordinates of the Lindblad dynamics.

## 5. Rescaled coherence and jump-only example

For any analytic path with positive leading coefficient $q$ and order $2r$, let $\nu(\epsilon)=\operatorname{Im}\lambda(D'(\epsilon))$ and denote the spectral projection of the simple branch by $P_\lambda(\epsilon)$. For fixed $t>0$,
$$
e^{-i\nu(\epsilon)t/\epsilon^{2r}} e^{(t/\epsilon^{2r})W_{D,D'(\epsilon)}}\longrightarrow e^{-qt}P_0,\qquad
P_0X=(\operatorname{Tr}\rho X)I.
$$
This follows from spectral separation: all other eigenvalues remain in $\operatorname{Re}z<-g$ for some fixed $g>0$, with uniformly bounded resolvent on a fixed contour enclosing them but excluding the simple eigenvalue. The fast exponential is bounded by $Ce^{-g t/\epsilon^{2r}}$, after reducing $g$ if necessary. The branch contribution converges by its scalar real expansion and continuity of its spectral projection. This is not a uniform assertion at $t=0$.

For an example let $X_P,Y_P,Z_P$ be Pauli matrices, $H=\Omega X_P$ with $\Omega\ne0$, and $L=\sqrt{\gamma} Z_P$ with $\gamma>0$. The unperturbed state is $\rho=I/2$. The only zero-real-part eigenoperators are scalars (by the stationary identity, commutation with $Z_P$, and the action of $X_P$); the zero eigenvalue is simple by boundedness of the semigroup. Set $K=0$, and $M=i[L,X_P]=-2\sqrt{\gamma} Y_P$. This is tangent but changes only the jump. There exists a unitary rotation about the $X_P$ axis taking $L+\epsilon M$ to $L'=\sqrt{\gamma}\sqrt{1+4\epsilon^2}Z_P$ while preserving $H$. In that gauge
$$
W_{D,D'}I=-\tfrac{\gamma}{2}(\sqrt{1+4\epsilon^2}-1)^2 I.
$$
The eigenvalue continuing zero is exactly that scalar. Thus
$$
\Gamma(\epsilon)=\tfrac{\gamma}{2}(\sqrt{1+4\epsilon^2}-1)^2
=2\gamma\epsilon^4+O(\epsilon^6).
$$
The coefficient does not rely on Hamiltonian detuning: it arises from the quadratic radial change of the jump norm. It agrees with (2): the first residual coefficient is $M_2=2L$, giving $Q(B_2)=2\gamma$ directly, since its effective Hamiltonian correction is zero.

## 6. Scope

All statements concern prescribed fixed paired noise channels and two sectors near the same primitive faithful finite-dimensional datum. A basis change of the entire joint noise representation is a different physical equivalence from independent channel changes on one side; no claim is made concerning unpaired data, independent Lindblad gauge freedom, nonprimitive stationary manifolds, or experimental implementation. Exact quadratic information geometry and the equivalence orbit are explicitly antecedent (Guţă--Kiukas 2017). The substantive extension is the strict affine quartic obstruction for simultaneous Hamiltonian and paired-jump variations and its jump-only realization.
