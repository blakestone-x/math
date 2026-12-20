# Further weakening for real-type local controls

**Companion to [gateaudit.md](gateaudit.md).** Keep the same setup and connected irreducible local groups. On each individual wire it suffices to assume (A) of that paper, existence of an invertible skew in the local Lie algebra, or
$$
\operatorname{End}_{H_i}(U_i)=\mathbb R I . \tag{B}
$$
The choice may vary by wire. Real type here refers to this commutant of the action, not to the scalar field of a quantum theory. We give the additional proof for wires satisfying (B). The disconnected argument and the mixed factorization in §§3–4 of the main proof use only irreducibility, connectedness and the local obstruction, so carry over unchanged. No transitive-group classification is needed.

## The spectral shortcut

Suppose the local commutant is nonscalar and the local Lie algebra contains an invertible $Z$. Let $\omega>0$ be its largest frequency, and $v$ a unit real vector in a rotation plane of frequency $\omega$. Every $Jv$ for an intertwiner $J$ lies in the real space of that frequency. For any equivariant family of spatial skews the vector $a_v Jv$ has only frequencies $0$ and $\pm2\omega$, since its orbit under $\exp(tZ)$ is bilinear in two vectors with frequencies $\pm\omega$. None are frequencies of $Z$ on the vector space. Therefore $a_v Jv=0$. The pure-input argument of §2 in [gateaudit.md](gateaudit.md) now eliminates the mixed terms for this $v$. The mixed projection in that argument is an injective equivariant map on the irreducible copy, so vanishing at just one nonzero $v$ gives the contradiction.

## 1. Extracting a distinguished skew family

Enlarge each $H_i$ to the full identity component of rotations freely implementable at that wire in the compact gate closure, with identity on all others. Both (A) and (B) persist when the group is enlarged. They remain independent subgroups. Denote the local Lie algebra at a chosen wire by $\mathfrak h$. Every wire with nonscalar commutant has no mixed $B$ terms by §2 of the main proof or the spectral shortcut above. Here and below $B$ for a matrix is distinct from condition (B).

Fix a wire with commutant real and a putative nonzero mixed term. Use $U,H,\mathfrak h,W,u,f$ as before. For an $H$-equivariant linear family with nonzero mixed projection write
$$
 X_v=\sum_\alpha A(a^\alpha_v)\otimes R_\alpha+B_v\otimes S,\quad S\ne0 ,
$$
where $v\mapsto a^\alpha_v$ run through an orthonormal basis of $\operatorname{Hom}_H(U,\mathfrak{so}(U))$ in the inner product
$$
(a,b)=d^{-1}\sum_j\langle a_{e_j},b_{e_j}\rangle_F .
$$
The orthonormal basis may be empty. We have not assumed $a^\alpha_v v=0$.

Take a $G$-invariant inner product by averaging. Since $U$ has scalar commutant, its matrix on $W\oplus(U\otimes W)$ is $D_0\oplus (I_U\otimes D_1)$ for positive definite $D_0,D_1$. Indeed there are no fixed vectors in $U$, and in a basis of $W$ all blocks on $U$ of the spatial metric commute with $H$. Also $D_1u=c_1 f^\mathsf T$ with $c_1>0$ by invariance under the other independent local groups. Skew-adjointness of $X_v$ for this metric gives
$$
D_1 R_\alpha=R_\alpha^\mathsf T D_1,\qquad
D_0 S=-S^\mathsf T D_1 .
$$
The first follows from linear independence of the families of spatial skew matrices. Hence $s=\operatorname{tr}S^2=-\operatorname{tr}(D_0^{-1}S^\mathsf TD_1 S)<0$.

Equation (4) and the first evaluation in §2 of the main proof use no alternation. In the present orthonormal basis the evaluation gives
$$
\sum_\alpha\left[\operatorname{tr}(R_\alpha^2)-(\dim W)fR_\alpha^2u\right]=2s<0. \tag{5}
$$
Explicitly $\langle a^\alpha_v,a^\beta_w\rangle_F=\delta_{\alpha\beta}\langle v,w\rangle$ by the scalar commutant. Each $R_\alpha$ belongs to the product of the remaining tangent spaces and satisfies $\operatorname{tr}R_\alpha=(\dim W)fR_\alpha u$. If every $R_\alpha u$ were a multiple of $u$, then $fR_\alpha^2u=(fR_\alpha u)^2$. Since $R_\alpha$ is self-adjoint for a positive metric, Cauchy–Schwarz on its real eigenvalues would make every summand on the left nonnegative. Thus some $R_\alpha u$ lies outside the scalar line. In particular no generator invariant under all other local groups can have a $B$ term here. Otherwise extracting an $H$-equivariant copy inside that invariant subspace gives the same contradiction.

Select an irreducible summand $E$ of $\mathfrak g$ under all independent local groups with a nonzero $B$ term here. Its restriction to $H$ is isotypic of type $U$, since the other groups preserve each $H$-isotypic summand. Evaluation identifies $E=U\otimes L$ with $L=\operatorname{Hom}_H(U,E)$, using the scalar commutant. This is an irreducible real module of the other groups in its second factor. For $l\in L$, write the corresponding generators as $X_v(l)$ with coefficients $R_\alpha(l),S(l)$. Each map
$$
l\longmapsto R_\alpha(l)u
$$
intertwines the other local groups with their action on $W$. Its image has scalar positions at every wire with nonscalar commutant, because the $B$ terms there vanish and the remaining local tangent terms send a scalar vector to a scalar or zero.

This restricted tensor space is a multiplicity-free sum of real-type irreducibles. Indeed each support chooses trivial or standard representations at distinct factors. An endomorphism commuting with one active factor is identity there tensored with some matrix on the rest, by its scalar commutant. Repeating leaves only scalars, proving irreducibility by compactness. Different supports are inequivalent since a factor acts trivially on one but nontrivially on the other. By (5) some intertwiner above is nonzero. Consequently all are multiples $\kappa_\alpha P$ of a common injection $P:L\to W$. Fix $l$ with $S(l)\ne0$ and drop it in the notation. Then
$$
 fR_\alpha R_\beta u
 =c_1^{-1}(R_\alpha u)^\mathsf T D_1(R_\beta u)
 =b\,\kappa_\alpha\kappa_\beta,\qquad
 b=c_1^{-1}(Pl)^\mathsf T D_1(Pl)>0.
$$
Define $a_v=\sum_\alpha\kappa_\alpha a^\alpha_v$. This is a nonzero equivariant family and thus injective. The spatial block of $[X_v,X_w]$ between $f$ and $u$ is exactly $b[a_v,a_w]$, since $Su=0$.

## 2. Why that bracket belongs to the local Lie algebra

Average the commutator over the other local groups. This fixes its compression between $f$ and $u$. The average has no $B$ terms at the other sites by their irreducibility. It has none at the distinguished site by the invariant-generator conclusion following (5). It therefore exponentiates to independent rotations. Indeed scalar and spatial sectors are preserved at each position, the marginal generators are skew by (1), and product purity and spanning give the tensor action.

Let $Z=b[a_v,a_w]$ be its generator projected to the chosen site. For $Y\in\mathfrak h$, bracketing with the free local action of $Y$ isolates the freely implementable generator $[Z,Y]$ at that site. Hence $[Z,\mathfrak h]\subseteq\mathfrak h$. The component of $Z$ orthogonal to $\mathfrak h$ commutes with $\mathfrak h$ by invariance of the Frobenius inner product. Since $H$ is connected and has scalar commutant, this skew component vanishes. Thus $[a_v,a_w]\in\mathfrak h$.

## 3. A cyclic identity forces alternation

Let $\Pi$ be the Frobenius projection onto $\mathfrak h$ and $\lambda>0$ the invariant constant $\langle a_v,a_w\rangle_F=\lambda\langle v,w\rangle$. Pairing the bracket with an arbitrary $Z\in\mathfrak h$ as in the first evaluation of the main proof gives
$$
[a_v,a_w]=-\frac{\lambda}{2}\Pi(F_{vw}),\qquad F_{vw}=vw^\mathsf T-wv^\mathsf T .
$$
The Jacobi identity, equivariance and injectivity of $v\mapsto a_v$ now give a first Bianchi identity
$$
\Pi(F_{vw})z+\Pi(F_{wz})v+\Pi(F_{zv})w=0 .
$$
For an orthonormal basis $Z_j$ of $\mathfrak h$, this implies
$$
\sum_j Z_j T Z_j=-\tfrac12\Pi(T)\qquad(T\in\mathfrak{so}(U)).
$$
Indeed set $T=F_{vw}$ and use $\Pi(F_{vw})=-2\sum_j\langle Z_jv,w\rangle Z_j$. The cyclic identity rewrites $\sum_j\langle Z_j v,w\rangle Z_j z$ as $\sum_j Z_j F_{vw} Z_j z$. Such $F_{vw}$ span.

The invariant symmetric matrix $-\sum_j Z_j^2$ equals $c I_U$ where $c=\dim(\mathfrak h)/d>0$, by taking its trace. The double commutator on any spatial skew satisfies
$$
-\sum_j [Z_j,[Z_j,T]]=2cT-\Pi(T).
$$
For any equivariant family $T=t_v$, the left side also equals $t_{-\sum_j Z_j^2v}=c\,t_v$. Hence $\Pi(t_v)=c\,t_v$. The nonzero family $a$ forces $c=1$ by idempotence. Every equivariant $t_v$ therefore lies in $\mathfrak h$. If $t$ is nonzero it is injective and
$$
t_{t_vv}=[t_v,t_v]=0,
$$
so $t_vv=0$. Thus **every** equivariant spatial family is alternating as required by the second evaluation in the main proof. Equation (5) now also equals $(d-1)s$. Since $s<0$ we get $d=3$.

## The strengthening is strict

For example take the action of $\mathrm{SO}(3)$ on traceless symmetric real three-by-three matrices by conjugation. Its dimension is five. An endomorphism commuting with the rotations must carry each $vv^\mathsf T-I/3$ for unit $v$ to a scalar multiple of itself by the stabilizer of $v$. Those matrices span and the multiple is constant by transitivity on the auxiliary sphere of $v$, so the commutant is scalar and the action is irreducible. The nonzero equivariant quadratic $X\mapsto X^2-\operatorname{tr}(X^2)I/3$ violates (A). Thus this case genuinely uses the additional argument. The theorem makes no assertion here about a nonscalar commutant combined with a nonzero equivariant quadratic and only singular infinitesimal rotations.
