# A sharp three-largest-coefficient separability criterion for the two-qutrit Weyl Bell basis

**Verified constructive companion theorem, 2027-01-02.** A simple spectrum-based separability criterion for every labelling of the two-qutrit Weyl–Heisenberg Bell basis is established by four explicit families, two of which use nonstabilizer product states. We also determine exactly the permutation-PPT states of minimum possible rank. This is not an unrestricted permutation-PPT separability theorem: the separate explicit counterexample gives strictly permutation-PPT entangled states.

## 1. Statements

Use the standard basis
\[
 X|j\rangle=|j+1\rangle,\quad Z|j\rangle=\omega^j|j\rangle,\quad
 \omega=e^{2\pi i/3},\quad
 |\Phi_{k,l}\rangle=\tfrac1{\sqrt3}\sum_j\omega^{lj}|j,j+k\rangle
\]
with indices in \(\mathbb F_3\), and denote by \(\rho_p\) the Bell-diagonal state with probability law \(p_{k,l}\). Write \(p_{(1)}\ge\cdots\ge p_{(9)}\) for the decreasingly sorted coefficients. As in Patra–Hiesmayr, permutation-PPT means PPT under every permutation of the nine Bell coefficients, not under all global unitaries.

**Theorem A.** For every labelled law,
\[
 \boxed{\ p_{(1)}+p_{(2)}+p_{(3)}\le\frac12
       \quad\Longrightarrow\quad
       \rho_p\text{ is separable and permutation-PPT.}\ }
 \tag{1}
\]
The constant \(1/2\) cannot be increased in any universal implication depending only on this sum: isotropic states arbitrarily close on the other side are NPT. The criterion is incomparable with the earlier Patra–Hiesmayr sufficient region \(p_{(1)}\le p_{(7)}+p_{(8)}+p_{(9)}\). For example, the new region permits all uniform laws on six points (three zeros), which violate the old inequality; the old region permits the law with three entries \(1/5\) and six entries \(1/15\), whose top-three sum is \(3/5\).

**Theorem B.** Every permutation-PPT Weyl Bell law has rank at least six. At rank exactly six, permutation-PPT holds if and only if all six positive entries equal \(1/6\). Every such state is separable, including the noncollinear-hole configurations that do not lie in the convex hull of affine line laws.

**Source and distinction.** A. Patra and B. C. Hiesmayr, arXiv:2610.12000v1, https://arxiv.org/html/2610.12000v1, §III (absolute-PPT qutrit outer polytope) and §IV (two-ququart tensor-Pauli permutation-PPT). Their qutrit criterion, their explicit 84-state separable generating family, and their line mixtures are prior. The new sufficient symmetric region (1) is not contained in their region and is shown here by different explicit product profiles with two or three zeros. Their §V explicitly suggests other Bell-family permutation-separability criteria. The present result also complements the exact counterexample to full qutrit permutation-PPT separability (same authors credited), at immutable https://github.com/blakestone-x/math/blob/46425cb6c78bb5ebe509ad56c869a11f48f6eb27/Quantum-Information/PatraHiesmayr-ChoKyeLee-QutritWeylBell-PermutationPPTBoundEntangledCounterexample-ExactCyclotomicCertificate-20270102/proof.md, proof blob 196216b97c4c04d8a11c6b32c069c1e4328d104c. The tensor-Pauli octit companion is at https://github.com/blakestone-x/math/blob/46425cb6c78bb5ebe509ad56c869a11f48f6eb27/Quantum-Information/PatraHiesmayr-TensorPauliBell-PermutationPPT-TwoOctitExactLagrangianSeparability-AllDimensionHoleConfigurations-20270102/proof.md, proof blob 8c6d47cf6310e5478f28aa172ef766be14feb2fa. General absolute-PPT classification is not settled by either result.

## 2. Matrix identities and symmetry

The partial transpose in this basis is unitarily equivalent to three identical blocks \(H(p)/3\), where, up to the fixed phase label reflection,
\[
 H(p)=\sum_{x,z}p_{x,z}A_{x,z},\qquad
 A_{x,z}|j\rangle=\omega^{2z(x-j)}|2x-j\rangle,\quad
 A_{x,z}^2=I,\quad \sum_{x,z}A_{x,z}=3I .
 \tag{2}
\]
To check it, expand each Bell projector and transpose the first tensor factor:
\[
 B_{k,l}^\Gamma=\tfrac13\sum_{i,j}\omega^{l(i-j)}
                  |j,i+k\rangle\langle i,j+k| .
\]
It preserves the total index \(r\) with basis \(|s,r-s\rangle\). In that basis the term is \(A_{(r-k)/2,-l}=A_{k-r,-l}\) divided by three. All three \(r\) blocks are conjugate by cyclic shifts. Formula (2) follows directly; the involution is Hermitian, so its operator norm is one.

Affine transformations of \(\mathbb F_3^2\) preserve separability and permutation-PPT. This is the standard qutrit Weyl Clifford covariance, used already in Patra–Hiesmayr. In particular the Fourier and quadratic-phase unitaries implement rotation and shear on Weyl operators up to scalar phases, generate \(\operatorname{SL}(2,3)\), and coordinate conjugation implements the determinant-minus-one reflection. Local unitaries \(\bar U\otimes U\) preserve \(|\Phi_{0,0}\rangle\) and implement such conjugations of the Weyl labels; translations are implemented by one-party Weyl unitaries. Global coordinate conjugation maps separable states to separable states. For (2) the same covariance is explicit: \(X,Z\) translate the labels, diagonal phases shear \(z\) by \(2cx\), Fourier rotates \((x,z)\mapsto(-z,x)\), and conjugation changes \(z\) to \(-z\). Hence it suffices to prove separability on the stated affine representatives.

A uniform law on any affine line in \(\mathbb F_3^2\) is separable: the three Weyl unitaries in an origin line are the commuting powers (up to phases) of one nonidentity Weyl operator with three one-dimensional eigenspaces, so their corresponding Bell vectors span the vectorization of the diagonal algebra in its eigenbasis. The uniform sum of Bell projectors is the same as the uniform sum of the three rank-one product projectors in that basis; translation is local unitary. This is exactly the standard Lagrangian-line argument credited to the prior literature.

For explicit nonline product states, given nonzero complex columns \(u,B\in\mathbb C^3\), take the normalized product \(\bar u/\|u\|\otimes\bar B/\|B\|\) and twirl into the Bell basis. Its coefficient law is
\[
 p_{k,l}=\frac{|B^T X^kZ^l u|^2}{3\|u\|^2\|B\|^2}.
 \tag{3}
\]
Indeed the Bell overlap is the conjugate of the displayed bilinear expression divided by the normalization. The Bell twirl is the uniform mixture of local conjugations \(\bar P_v\otimes P_v\) by the Weyl unitaries; their distinct character eigenvalues on Bell vectors remove all off-diagonal Bell matrix entries. This is a separability-preserving mixture of local unitaries, so every law (3) is separable. We use the bilinear cross product \(u\times v\) in \(\mathbb C^3\), whose dot product without complex conjugation with either \(u\) or \(v\) is zero.

## 3. Exact convex reduction and the permutation-PPT side

The symmetric polytope \(\sum_{i=1}^3p_{(i)}\le1/2\) is the convex hull of the laws
\[
 q_{x,F}(x)=4-t,\quad q_{x,F}(f)=0\ (f\in F),\quad
 q_{x,F}(v)=1\ (v\notin F\cup\{x\}),\quad
 t=|F|\le3,\quad x\notin F;
 \qquad p=\frac{q_{x,F}}{12-2t}.
 \tag{4}
\]
Here is the concise elementary argument. The ordered simplex vertices are \(u_j=(1/j)^j,0^{9-j}\), since any sorted law is their mixture by successive differences. The sum of the top three entries of \(u_j\) is \(\min(1,3/j)\). Clipping by the one halfspace leaves vertices among \(u_j\) for \(j\ge6\), and edge intersections from \(u_i\) for \(i<6\) to \(u_j\) for \(j>6\). For \(i\ge3\), an intersection has largest entry \(1/6\); every law with all entries at most \(1/6\) is a convex mixture of uniform six-element laws (the vertices of the capped simplex). For \(i\le3\), let \(F\) be the \(9-j=t\) missing coefficients. Its positive entries are a common base \(c\) and an extra mass \(b\) divided uniformly over the first \(i\) coordinates. The total mass and top-three equality give \(jc+b=1,\ 3c+b=1/2\), hence \(c=1/(12-2t)\), \(b=(3-t)/(12-2t)\). It is the equal mixture of (4) with the spike \(x\) running over those first \(i\) positions. The uniform \(u_j\) for \(j\ge6\) is likewise the average of (4) with the spike running over its support. Conversely each normalized (4) has top-three sum \(1/2\), proving the asserted symmetric convex hull.

For the permutation-PPT implication, every placement of (4), before normalization, gives the phase-point matrix
\[
 3I-\sum_{f\in F} A_f+(3-t)A_x\succeq0
\]
by the norm-one property of every \(A_v\): the perturbation to \(3I\) has operator norm at most \(t+3-t=3\). This remains true after arbitrary coefficient permutation, and \(\operatorname{PermPPT}\) is convex (an intersection of inverse-image PSD cones). Thus it suffices now to prove each generator (4) separable.

## 4. Constructive exact separability of the generators

We translate the spike to zero. Label phase-space positions in the order \(00,01,02,10,11,12,20,21,22\); displayed arrays will use \(k\) as row and \(l\) as column. If \(t=3\), the spike is immaterial and any affine movement of the holes is allowed.

### 4.1 Zero or one hole

For zero holes, sum the indicators of the four affine lines through zero. This gives weight four at zero and weight one elsewhere, exactly \(q_{\emptyset}\). Division by twelve is a convex combination of their uniform laws.

For one hole, affine equivalence lets \(F=\{01\}\). Let \(R\) be the product-state law (3) from \(u=(1,1,0)^T,\ B=(1,-\omega^2,0)^T\). Then
\[
 R=\begin{pmatrix}1/4&0&1/4\\1/12&1/12&1/12\\1/12&1/12&1/12\end{pmatrix}.
\]
Indeed on the zero-shift row the squared bilinear amplitudes are \(3,0,3\), and on the other rows each is one, with denominator \(3\|u\|^2\|B\|^2=12\). Let \(S\) be the average of the three line laws through zero that avoid the hole, i.e. all origin directions except the \(01\) direction. It gives weight \(1/3\) at the origin, weight \(1/9\) at the six points outside the forbidden direction, and zero at the other two points on the forbidden direction. Thus
\[
 (2/5) R+(3/5)S=
 \frac1{10}\begin{pmatrix}3&0&1\\1&1&1\\1&1&1\end{pmatrix},
\]
exactly the normalized one-hole generator.

### 4.2 Two holes: collinear with the spike

If the holes are collinear with zero, they are the two nonzero points of some origin line \(L\). Take the three other line indicators through zero each with weight \(2/3\), and the two nonzero affine cosets of \(L\) each with weight \(1/3\). This gives origin weight two, each point outside \(L\) weight one, and the two holes zero. Division by eight yields the desired mixture.

### 4.3 Two holes: independent directions, an exact nonline product law

If the hole labels are independent, translate and apply a linear affine equivalence to set \(F=\{01,10\}\). Let \(t\) be any root in \((0,1/2)\) of
\[
 t^3+3t^2-6t+1=0 .
\tag{5}
\]
Such a root exists since the polynomial is positive at zero and negative at \(1/2\). Put
\[
 u=(1,-\omega^2 t,-\omega^2(1-t))^T,\qquad
 B=(Zu)\times(Xu),\qquad N=\|u\|^2\|B\|^2 .
\]
The cross product is nonzero: if \(Zu\) and \(Xu\) were proportional, their equal norms force the scalar to have modulus one, so their coordinate magnitudes would force all three components of \(u\) to have equal magnitudes, impossible for \(0<t<1/2\). Thus \(N>0\). The two holes have zero amplitudes by the defining cross product. The other exact squared amplitudes are obtained by the algebraic reductions \(\omega^2=-1-\omega\) and (5). For transparency the reduced norm and the reduced squared-numerator table are
\[
 N=3564t^2-5022t+810,\qquad
 (|B^TX^kZ^l u|^2)_{k,l}
 =N\begin{pmatrix}
 2/3&0&1/2\\
 0&1/6&1/2\\
 1/2&1/2&1/6
 \end{pmatrix}.
\tag{6}
\]
For example the numerator at \(00\) reduces to \(2376t^2-3348t+540=2N/3\), the four \(N/2\) numerators to \(1782t^2-2511t+405\), and the two \(N/6\) numerators to \(594t^2-837t+135\); these are ordinary polynomial identities modulo (5) and \(\omega^2+\omega+1\). They are independently reproducible from the simple three-coordinate cross product and the attached exact symbolic checker.

Consequently (3) gives the separable law
\[
 R=\begin{pmatrix}
 2/9&0&1/6\\
 0&1/18&1/6\\
 1/6&1/6&1/18
 \end{pmatrix}.
\]
Let \(S\) be the uniform law on the line \(00,11,22\). Then
\[
 (3/4)R+(1/4)S
 =\frac18\begin{pmatrix}2&0&1\\0&1&1\\1&1&1\end{pmatrix},
\]
exactly the normalized two-hole generator. No numerical approximation to the cubic root is used.

### 4.4 Three holes: all six-positive equal spectra

With three holes the law is uniform on the remaining six points. If the holes are collinear, their complement is a disjoint union of two parallel affine lines, and the law is their equal mixture. Otherwise an affine map sends the noncollinear hole triple to \(\{00,01,10\}\). Let \(t\) now be a root in \((0,1/2)\) of
\[
 t^3-3t+1=0.
\tag{7}
\]
Again existence follows by opposite signs at the endpoints. Set
\[
 u=(1,t-1,-\omega t)^T,\qquad B=u\times(Zu),\qquad N=\|u\|^2\|B\|^2.
\]
Here \(B\ne0\), since the three coordinate magnitudes are nonzero and \(Z\) has distinct eigenvalues. The \(00,01\) amplitudes vanish directly. The \(10\) amplitude also vanishes because direct expansion and (7) give \(\det(u,Zu,Xu)=0\). The exact reduced norm and squared amplitudes are
\[
 N=216t^2-378t+108,\qquad
 (|B^TX^kZ^l u|^2)_{k,l}
 =N\begin{pmatrix}0&0&1/2\\0&1/2&1/2\\1/2&1/2&1/2\end{pmatrix}.
\tag{8}
\]
Here each nonzero numerator reduces to \(108t^2-189t+54=N/2\) modulo (7), as also verified by exact symbolic arithmetic. Formula (3) is therefore precisely the desired uniform six-point law. In particular it is separable even though it need not be a convex combination of line laws: with holes \(\{00,01,10\}\) the three avoiding affine lines are \(\{02,12,22\},\{20,21,22\},\{02,11,20\}\). Each line has exactly one of the labels \(12,21,11\) of incidence one and two of \(02,20,22\) of incidence two. A uniform positive six-point law cannot be a mixture of these three lines because the three incidence-one labels force three equal weights and then the incidence-two labels would be double-weighted. Our exact product state supplies the missing nonline generator.

This exhausts all hole configurations in (4) and proves the first implication of (1). The phase-point argument in §3 already establishes permutation-PPT as well.

For sharpness of the scalar constant in (1), take the isotropic law with coefficients \(p_0=s>1/3,\ p_{v\ne0}=(1-s)/8\). Its largest-three sum equals \(s+(1-s)/4=1/4+3s/4\), tending to \(1/2\) as \(s\downarrow1/3\). Such an isotropic state is entangled: every product state has squared overlap with a maximally entangled unit vector at most \(1/3\), by Cauchy–Schwarz, and therefore every separable state does too. Equivalently it is NPT by (2), since \(H=3(1-s)I/8+(s-(1-s)/8)A_0\) has a negative eigenvalue when \(s>1/3\). Thus no larger scalar top-three bound can universally guarantee separability.

## 5. Exact minimum rank and its rigidity

First we show that the uniform law on five points is not permutation-PPT. Choose its four holes to contain an affine line and one further point, and use a translation and linear transformation to make the missing line \(x=0\). Formula (2) gives
\[
 \sum_z A_{0,z}=3|0\rangle\langle0|.
\]
For any \(f=(x,z)\) off this line (\(x\ne0\)), \(A_f|0\rangle\) is a unit vector perpendicular to \(|0\rangle\), and \(A_f^2=I\). Hence on \(\operatorname{span}\{|0\rangle,A_f|0\rangle\}\) the operator \(3|0\rangle\langle0|+A_f\) is represented by \(\begin{pmatrix}3&1\\1&0\end{pmatrix}\) and has largest eigenvalue \((3+\sqrt{13})/2>3\). Subtracting it from \(3I=\sum_v A_v\) proves that the allowed uniform five-point law has a negative partial transpose in this placement. This conclusion requires only a single bad arrangement to rule out permutation-PPT.

If any law of rank \(k\le5\) were permutation-PPT, averaging the permutations of its positive entries within its support would yield the uniform law on \(k\) points while preserving permutation-PPT. Averaging placements of that uniform law over all \(k\)-subsets of a fixed five-point set would then produce the uniform five-point law, again permutation-PPT by convexity. This contradicts the preceding calculation. Therefore rank is at least six.

At rank six, place the three zeros on the line \(x=0\) in (2). The only contribution to the \(00\) entry of \(H\) comes from this zero row, so \(H_{00}=0\). A PSD Hermitian matrix with a zero diagonal entry has its corresponding row and column zero (apply the nonnegative two-by-two principal minors). The two off-diagonal entries in that row are, up to a permutation and conjugation of the roots of unity, the sums
\[
 a+\omega b+\omega^2 c
\]
of the three positive coefficients in each of the two occupied rows. For real \(a,b,c\), this vanishes if and only if \(a=b=c\), since \(1,\omega\) are real-linearly independent and \(\omega^2=-1-\omega\). Every permutation of the six positive coefficients into the two triples is allowed. If the state is permutation-PPT, every such triple must therefore have equal entries, forcing all six entries equal. Conversely uniform six-point laws satisfy permutation-PPT by §3 and are separable by §4.4. This proves Theorem B.

## 6. Minimum-rank rigidity for every finite abelian Weyl basis

The spectral part of Theorem B admits a dimension-independent extension, including even as well as odd local dimensions. A direct partial-transpose argument avoids all parity-dependent block decompositions.

**Theorem C.** Let \(G\) be any finite abelian group of cardinality \(d\ge2\), written additively with dual group \(\widehat G\). Consider the Weyl Bell basis on \(\mathbb C^G\otimes\mathbb C^G\),
\[
 |\Phi_{k,\chi}\rangle=d^{-1/2}\sum_{j\in G}\chi(j)|j,j+k\rangle,\qquad
 k\in G,\ \chi\in\widehat G .
\]
Every permutation-PPT Bell-diagonal law has rank at least \(d^2-d\). At this minimum possible rank, permutation-PPT holds if and only if its positive coefficients all equal \(1/(d^2-d)\). In particular this covers arbitrary cyclic dimensions, all tensor-Weyl systems, and binary Pauli systems. No general separability claim for these rank-minimum laws is made beyond the proved qutrit case and the separately proved Pauli cases.

**Proof.** For every maximally entangled rank-one Bell projector \(B_{k,\chi}\), define \(C_{k,\chi}=dB_{k,\chi}^\Gamma\). It is a Hermitian involution: the standard maximally entangled projector has partial transpose equal to the swap divided by \(d\), and a Bell projector is its conjugate by a one-party unitary, which preserves the involution property after partial transpose on the other party. Consequently \(\|C_{k,\chi}\|=1\) and \(\sum_{k,\chi}B_{k,\chi}^\Gamma=I\), because the Bell projectors form a complete orthonormal family. Uniform support of cardinality \(d^2-d\) is therefore permutation-PPT for *any* maximally entangled orthonormal Bell basis: its unnormalized partial transpose equals \(I-\sum_{f\in F} B_f^\Gamma\succeq0\) by the norm bound when the omitted set has size \(d\).

For the converse, explicit abelian Weyl geometry gives
\[
 \sum_{\chi\in\widehat G} B_{0,\chi}^\Gamma
   =P_{\rm diag}=\sum_{j\in G}|j,j\rangle\langle j,j|,
 \qquad
 C_{k,\chi}|j,j\rangle=\chi(k)|j-k,j+k\rangle .
 \tag{9}
\]
The first identity follows from the character sum \(\sum_{\chi}\chi(i-j)=d1_{\{i=j\}}\) within the zero-shift block, so even the untransposed sum is that same product-diagonal projector. The second follows from
\[
 C_{k,\chi}=\sum_{i,t\in G}\chi(i-t)|t,i+k\rangle\langle i,t+k|;
\]
on \(|j,j\rangle\) only \(i=j,t=j-k\) contributes. These identities hold without assuming two is invertible.

We show uniform support of the size \(d^2-d-1\) is not permutation-PPT. Choose its \(d+1\) omitted states to be the full zero-shift row and one off-row label \((k,\chi)\) with \(k\ne0\). The scaled sum of omitted partial transposes is \(dP_{\rm diag}+C_{k,\chi}\). If \(2k\ne0\), put \(u=|j,j\rangle\) and \(v=C_{k,\chi}u\) for any \(j\). These are orthonormal by (9), \(u\) is in the diagonal subspace, \(v\) is perpendicular to it, and \(C_{k,\chi}v=u\). Hence their span is invariant for the scaled omitted sum, with matrix \(\left(\begin{smallmatrix}d&1\\1&0\end{smallmatrix}\right)\), whose largest eigenvalue is \((d+\sqrt{d^2+4})/2>d\).

If \(2k=0\) instead, then \(k\) has order two because \(k\ne0\), so \(\chi(k)=\pm1\). By (9), \(C_{k,\chi}\) acts on the diagonal subspace in disjoint pairs \(j,j+k\), as \(\chi(k)\left(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\right)\). Each pair has a \(+1\) eigenvalue, so \(dP_{\rm diag}+C_{k,\chi}\) has eigenvalue \(d+1>d\). In either case the allowed uniform support is NPT in that placement, since its unnormalized partial transpose is \(I-P_{\rm diag}-B_{k,\chi}^\Gamma\).

If any law of rank \(k_0\le d^2-d-1\) were permutation-PPT, averaging permutations of its nonzero entries within its support would yield a uniform \(k_0\)-point law, also permutation-PPT by convexity. Averaging its placements over all \(k_0\)-subsets of a fixed \((d^2-d-1)\)-point set would give that forbidden uniform law. This proves the lower bound.

Now take a permutation-PPT law of rank exactly \(d^2-d\). Place its \(d\) zeros in the entire zero-shift row. By (9), each diagonal vector \(|j,j\rangle\) has expectation zero against its partial transpose (all remaining labels have nonzero shift). Positivity of the partial transpose forces it to annihilate every such diagonal vector. For fixed \(j\), the ordered pairs \((j-k,j+k)\) are distinct for distinct shifts \(k\) (the first coordinates already distinguish them); consequently (9) gives
\[
 \sum_{\chi\in\widehat G}p_{k,\chi}\,\chi(k)=0
 \quad\text{for every }k\ne0.
\]
Fix one nonzero \(k\). The list of character values \(\chi(k)\) has at least two distinct members, since the trivial character takes value one and the dual characters separate nonzero group elements. Assign any two arbitrarily chosen positive coefficients to positions with distinct character values in that row, and place the other coefficients arbitrarily in the other nonzero positions while leaving the zero row fixed. Permutation-PPT forces this equality before and after swapping the two chosen entries. Subtracting shows their difference is zero. Thus every pair of positive coefficients agrees, giving uniformity. Together with the sufficient norm bound this proves the theorem. \(\square\)

For context, in odd \(d\) one can also use the dimension-independent phase-point proof: multiplication by two is invertible, and the matrices \(A_{x,\chi}|j\rangle=\chi(2(x-j))|2x-j\rangle\) are Hermitian involutions with \(\sum_{x,\chi} A_{x,\chi}=dI\). The total-index-\(r\) block of the partial transpose is \(\sum_{k,\chi}p_{k,\chi} A_{(r-k)/2,\bar\chi}/d\), and all \(d\) blocks are related by label translation and a basis translation unitary. This follows by exactly the same group expansion as §2. The cyclic odd-dimensional block equivalence was already established by D. Chruściński, A. Kossakowski, K. Młodawski and T. Matsuoka, arXiv:1004.1655v1, printed p.7 Theorem 2 and Corollary 1, https://arxiv.org/abs/1004.1655 (actual PDF formula (47)); our group expression is just the direct extension to arbitrary odd abelian groups.

The elementary clipped-simplex shape in §3 also extends with \(N=d^2,\ M=d(d-1)/2\): the condition \(\sum_{i\le M}p_{(i)}\le1/2\) is the convex hull of normalized one-spike generators with spike \(d+1-t\), precisely \(t\le d\) zeros and all other entries one. The same proof as §3 gives it by replacing \(9,3,6,12\) with \(N,M,2M,N+d\), respectively. Their unnormalized scaled partial-transpose matrices for **any maximally entangled orthonormal Bell basis in any dimension** are \(dI+(d-t)C_x-\sum_{f\in F}C_f\succeq0\), where \(C_v=dB_v^\Gamma\) are involutions with sum \(dI\), by the norm bound. Thus this sum condition is a dimension-independent sufficient condition for permutation-PPT in every such basis, not claimed necessary and not claimed sufficient for separability beyond the specific bases and dimensions proved here. In contrast the same sum is exactly necessary and sufficient for the tensor-Pauli case in the separate companion theorem.

## 7. Exact symbolic verification and scope

The accompanying CAS checker simply performs polynomial remainders modulo each of the two cubics and \(\omega^2+\omega+1\), with conjugation represented by \(\omega\mapsto\omega^2\). It verifies every entry of (6),(8) and the indicated determinant identity exactly. No search routine, eigenvalue computation, or approximate roots enter the proof. Root and both independent prior/discovery peers each reconstructed the complete constructive proof, minimum-rank theorem including all finite abelian groups, and universal norm sufficiency with HARD receipts. Root and prior independently ran the exact CAS checker (both reduced norms, all eighteen amplitudes and the three-hole determinant identity PASS); discovery independently implemented integer quotient-ring arithmetic and reproduced the two exact tables.

Current exact source and registry gate as in the separate qutrit counterexample: Patra–Hiesmayr arXiv2610.12000v1 actual §III–V, distinct old qutrit region; current AIRR5408/WRS14045 native live two-qutrit Bell permutation-PPT/separability dual, no identical result surfaced. This companion adds a different sufficient condition and a complete minimum-rank theorem. Fresh direct exact 17:36 UTC top-three threshold and rank-six statement, 17:37 all-odd minimum-rank rigidity, and 17:43 all finite abelian Weyl including even cyclic minimum-rank rigidity scoped GREEN, only known cyclic ordinary PPT block equivalence just cited, Patra qutrit APPT and familiar ordinary separability works. Own canonical current actual main 86a65b7 / pre-companion tree 46c00242 exact qutrit prior scope GREEN as reported in the separate counterexample; no duplicate other than these credited parent results. Root exact symbolic checker replay also PASS both norm reductions, all 18 squared amplitudes, and the determinant identity. Both prior and discovery also independently reconstructed the final all-finite-abelian delta and the universal top-M sufficient PPT norm condition, HARD, and final 17:43 current scope GREEN. No gap found. No all-PermPPT separability, all-APPT, or higher-dimensional Weyl separability assertion is made. The higher-dimensional separability-independent Weyl theorem is the exact minimum-rank and support-uniformity criterion for all finite abelian groups in §6, plus the sufficient spectral norm criterion for every maximally entangled orthonormal Bell basis.