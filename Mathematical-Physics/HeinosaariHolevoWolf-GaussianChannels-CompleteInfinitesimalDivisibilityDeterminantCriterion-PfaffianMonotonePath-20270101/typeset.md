# Complete infinitesimal-divisibility criterion for Gaussian quantum channels: a determinant theorem and monotone Pfaffian paths

## Abstract

Heinosaari, Holevo and Wolf's 2010 study of the semigroup of bosonic Gaussian channels left the characterization of infinitesimally divisible channels open. They established that the linear phase-space matrix must have nonnegative determinant, and that every positive-determinant matrix occurs with some sufficiently large noise covariance in an infinitesimally divisible channel. A later 2025 article states the determinant criterion, but invokes the 2010 source without supplying its missing general sufficiency argument. We give a constructive proof of the converse for the given channel's actual noise covariance in the original **closed** definition: a finite-mode Gaussian channel is infinitesimally divisible if and only if its linear phase-space matrix has nonnegative determinant. For a positive-determinant channel, an arbitrarily small additional real noise covariance suffices for exact factorization into Gaussian channels arbitrarily close to identity, and every strictly completely positive positive-determinant channel admits such exact factorizations without increasing its noise. The proof constructs monotone paths of positive Hermitian uncertainty matrices by one- and two-column updates; a Pfaffian identity for orthogonalized complex columns supplies a positive two-update path and a local extra-noise detour removes simultaneous degeneracies. A symplectic lift gives piecewise differentiable, invertible, time-dependent Gaussian Markovian evolutions. Conversely, an even-mode quantum-limited phase-conjugating channel has positive determinant but cannot be reached by any exact finite-time continuous invertible Gaussian CP-divisible evolution, demonstrating why closure in the historical definition matters.

## 1. The historical questions

We use the covariance convention with vacuum covariance \(I\) and standard real skew matrix
\[
J=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
\Omega=\bigoplus_{j=1}^n J.
\]
For a fixed finite mode count \(n\), a centered Gaussian channel is specified by a real matrix \(X\) and a real symmetric matrix \(Y\) via the action \(V\mapsto XVX^{\mathsf T}+Y\). Define its positive Hermitian uncertainty matrix in the sign convention of [1] by
\[
H(X,Y)=Y+i(X\Omega X^{\mathsf T}-\Omega)\succeq0.
\qquad \text{(1)}
\]
This is the complete positivity condition; complex conjugation gives the equivalent opposite sign convention. Products of channels act by
\[
(X,Y)(Z,W)=(XZ,Y+XWX^{\mathsf T}),\qquad
H((X,Y)(Z,W))=H(X,Y)+XH(Z,W)X^{\mathsf T}. \qquad \text{(2)}
\]
The left factor is applied after the right factor. The topology in this paper is finite-dimensional convergence of \(X,Y\), as in [1]; it is not unconstrained diamond-norm convergence on an infinite-dimensional Fock space.

In [1, Sec. 6], two possibilities enter the definition of infinitesimal divisibility:
- (a) for every \(\epsilon>0\), the channel is a finite product of Gaussian channels each \(\epsilon\)-close to the identity \((I,0)\), with product exactly equal to the channel;
- (b) the channel is a limit of channels of type (a).

The two types combined are what [1] calls infinitesimally divisible. We use *exact infinitesimal divisibility* for type (a), and *closed infinitesimal divisibility* for the combined definition. They need not coincide.

Proposition 7 of [1] gives the necessary condition \(\det X\ge0\). Proposition 8 gives only the existence of at least one noise covariance permitting divisibility for each \(X\) with \(\det X>0\). Proposition 9 observes that adding real positive noise to a divisible channel preserves divisibility. Section 10 explicitly leaves a full characterization open, together with the question of which time-dependent evolutions correspond to the class. A subsequent paper by Gyhm, Rosa and Šafránek [4, Theorem 4 and Appendix D, PDF p. 19] states the determinant criterion, including in its multimode appendix, citing [1]. The cited [1] gives only the necessary and existential-noise assertions just described, and Appendix D of [4] invokes the criterion rather than constructing the missing CP factorization. Moreover, [4, p. 6] describes infinitesimal divisibility in terms of an exponential of a Lindbladian or its limit, whereas [1, Sec. 6] explicitly uses arbitrary products close to identity and their limits. Here we prove the criterion in the precise product/closure sense of [1], keeping the exact and closed classes separate; we do not claim the first statement of the determinant condition. The related finite-dimensional quantum channel division theory [2] is a different setting. We do not address decompositions by non-Gaussian channels or embeddability in a single time-homogeneous semigroup.

**Theorem 1 (closed infinitesimal divisibility).** A Gaussian channel \((X,Y)\) on any finite number of modes is infinitesimally divisible in the definition of [1, Sec. 6] if and only if
\[
\boxed{\det X\ge0.} \qquad \text{(3)}
\]
For \(\det X>0\) and every \(\epsilon>0\), there is a real positive semidefinite \(E\), \(\|E\|<\epsilon\), such that \((X,Y+E)\) is exactly infinitesimally divisible. In particular, if \(H(X,Y)\) is positive definite and \(\det X>0\), the original channel is exactly infinitesimally divisible.

**Theorem 2 (dynamical version and exact/closed distinction).** Every Gaussian channel in the closed class (3) is a coefficientwise limit of endpoints of continuous invertible Gaussian CP-divisible paths from the identity; the approximating paths may be chosen piecewise continuously differentiable and generated by time-dependent Gaussian drift and diffusion matrices that are bounded on each finite path interval. For an invertible channel, exact infinitesimal divisibility is equivalent to being the endpoint of such a path. However, an even positive number of modewise quantum-limited phase-conjugating channels gives an invertible positive-determinant channel in the closed class that is not in the exact class.

We prove these statements constructively.

## 2. Monotone uncertainty paths

For real skew-symmetric matrices of size \(2n\) use the Pfaffian with \(\operatorname{Pf}(\Omega)=1\) and
\[
\operatorname{Pf}(M\Omega M^{\mathsf T})=\det M.
\qquad \text{(4)}
\]
Thus the component of nondegenerate skew forms compatible with positive determinant is characterized by \(\operatorname{Pf}>0\).

Let \(H_*=H(X,Y)\) for a target invertible channel with \(\det X>0\), and \(A_*=\Omega+\operatorname{Im}H_*=X\Omega X^{\mathsf T}\). Consider a piecewise continuously differentiable Hermitian path \(H(t)\) such that
\[
H(0)=0,\qquad H(1)=H_*,\qquad
H(t)-H(s)\succeq0\ \ (s\le t),\qquad
\operatorname{Pf}(\Omega+\operatorname{Im}H(t))>0.
\qquad \text{(5)}
\]
We first establish that this path implies exact infinitesimal divisibility and the time-dependent dynamics claimed in Theorem 2.

Put \(A(t)=\Omega+\operatorname{Im}H(t)\), \(Y(t)=\operatorname{Re}H(t)\). A real continuously differentiable lift on each smooth piece is obtained from the linear matrix ODE
\[
\dot X(t)=\tfrac12\dot A(t)A(t)^{-1}X(t),\qquad X(0)=I. \qquad \text{(6)}
\]
Its fundamental solution is invertible. Differentiation shows \(X(t)\Omega X(t)^{\mathsf T}=A(t)\): the matrix \(A(t)\) solves the corresponding linear equation for the skew Gram, since for \(D=\frac12\dot A A^{-1}\) one has \(DA+AD^{\mathsf T}=\dot A\). The initial Gram agrees and uniqueness gives the identity. Hence \(P(t)=(X(t),Y(t))\) is a Gaussian channel with uncertainty matrix \(H(t)\).

At the endpoint \(X(1)\) may differ from the specified \(X\), but \(S=X(1)^{-1}X\) is symplectic. The real symplectic group is connected, so append a smooth symplectic interpolation on the right from \(I\) to \(S\), keeping \(Y,H\) fixed. This is possible, for example by the symplectic polar decomposition and connectedness of the orthogonal symplectic group and of the positive-definite symplectic factors. We can rescale the appended interval to obtain (5) on a finite interval with the correct endpoint channel.

For \(s\le t\), define the algebraic factor
\[
Q(s,t)=
\bigl(X(s)^{-1}X(t),\ X(s)^{-1}(Y(t)-Y(s))X(s)^{-\mathsf T}\bigr).
\]
By direct calculation with (2),
\[
P(t)=P(s)Q(s,t),\qquad
H(Q(s,t))=X(s)^{-1}(H(t)-H(s))X(s)^{-\mathsf T}\succeq0. \qquad \text{(7)}
\]
Thus every such factor is a Gaussian channel. For any sufficiently fine partition of the compact parameter interval, all factors \(Q(t_j,t_{j+1})\) are uniformly close to the identity by continuity of \(X,Y\) and their inverses. Their product is exactly the specified channel. This proves exact infinitesimal divisibility.

For the chronological CP-divisible evolution, reverse the factor path by setting, on the interval \([0,T]\),
\[
R(t)=P(T-t)^{-1}P(T).
\qquad \text{(8)}
\]
Here inverse means algebraic inverse of the affine covariance maps, used only in this formula, not a claim that the inverse channel itself is CP. Equation (7) shows that \(R(t)\) is a Gaussian channel and that \(R(t)=Q(T-t,T-u)R(u)\) whenever \(t\ge u\). Thus \(R(0)=I\), \(R(T)=P(T)\), and every forward propagator is a Gaussian channel. For a differentiable piece of \(R(t)=(Z(t),W(t))\) its covariance equation is
\[
\dot V=F(t)V+VF(t)^{\mathsf T}+D(t),\qquad
F=\dot Z Z^{-1},\quad
D=\dot W-FW-WF^{\mathsf T}.
\qquad \text{(9)}
\]
The infinitesimal CP condition obtained by differentiating the forward propagators at identity is
\(D+i(F\Omega+\Omega F^{\mathsf T})\succeq0\).
These are the time-dependent Gaussian drift/diffusion coefficients, in the standard covariance formulation of Gaussian Markovian dynamics [1, Sec. 5]. Our constructed paths have finitely many smooth pieces, with nonsingular matrices on compact intervals, so their coefficients are bounded on each piece. This is a statement about the Gaussian channel propagators and their induced equations on Weyl operators and covariance data; no unbounded-generator domain assertion beyond this standard description is necessary.

Conversely, any exact infinitesimally divisible invertible channel gives a path (5). Choose a factorization with all factors \((Z_j,W_j)\) close enough to \((I,0)\) that
\(\|\operatorname{Im}H(Z_j,W_j)\|<1/2\). The norm of \(\Omega^{-1}\) is \(1\), so the linear path \(tH(Z_j,W_j)\) has \(\Omega+t\operatorname{Im}H(Z_j,W_j)\) nondegenerate and positive Pfaffian for all \(0\le t\le1\). The lift and symplectic endpoint adjustment just given produce an exact monotone path for each such factor. Concatenating these paths in the product order, with previous factors on the left, gives a monotone path for the whole channel by (2). The linear matrices have positive determinant throughout because every factor path does. Similarly any continuous invertible Gaussian CP-divisible path from identity to the target gives exact factorizations by partitioning its interval. Together these prove the exact path equivalences required in Theorem 2.

It remains to construct (5) after arbitrarily small additional real noise, for **every** positive-determinant \(X\). This is the main step.

## 3. Pfaffian update identities

Write \(A\) for any nondegenerate real skew form, and let \(u=a+ib\) be a complex column with real \(a,b\). Then
\[
\operatorname{Im}(uu^*)=ba^{\mathsf T}-ab^{\mathsf T}
=-RJR^{\mathsf T},\qquad R=(a\ b).
\]
A rank-two skew update has Pfaffian ratio
\[
\frac{\operatorname{Pf}(A+s\operatorname{Im}(uu^*))}{\operatorname{Pf}(A)}
=1+s a^{\mathsf T}A^{-1}b. \qquad \text{(10)}
\]
We also need the exact two-column formula. Let \(u_j=a_j+ib_j\), \(j=1,2\), and \(R=(a_1\ b_1\ a_2\ b_2)\), \(G=R^{\mathsf T}A^{-1}R\). For all \(s,t\in\mathbb R\),
\[
\frac{\operatorname{Pf}(A+s\operatorname{Im}(u_1u_1^*)+
t\operatorname{Im}(u_2u_2^*))}{\operatorname{Pf}(A)}
=1+sG_{12}+tG_{34}+st\operatorname{Pf}(G).
\qquad \text{(11)}
\]
Neither formula requires the columns of \(R\) to be independent.

For completeness the identities follow from block skew elimination. For invertible skew \(C\) of size \(2\) or \(4\), consider the skew block matrix
\[
\begin{pmatrix}A&R\\-R^{\mathsf T}&C^{-1}\end{pmatrix}.
\]
Triangular congruence using the two diagonal blocks gives its Pfaffian both as
\(\operatorname{Pf}(A)\operatorname{Pf}(C^{-1}+R^{\mathsf T}A^{-1}R)\)
and as
\(\operatorname{Pf}(C^{-1})\operatorname{Pf}(A+RCR^{\mathsf T})\).
The block swap has positive determinant because both blocks have even size, and the triangular congruences have determinant one. Use \(C=-sJ\) or \(C=-\operatorname{diag}(sJ,tJ)\), then expand the small Pfaffian. Continuity gives the formulas at zero parameters.

Now factor any remaining positive uncertainty matrix \(H_{\rm rem}\) as \(UU^*\), with \(U\) of full column rank \(r\). The matrix
\[
B=\frac{1}{2i}U^*A^{-1}U \qquad \text{(12)}
\]
is Hermitian, since \(A^{-1}\) is real skew-symmetric. Change the column basis of \(U\) by a unitary so that \(B\) is diagonal. Denote its real diagonal entries by \(\beta_j\). The sum \(UU^*\) is unchanged by this transformation. For each column the diagonal entry equals \(a_j^{\mathsf T}A^{-1}b_j\), so its one-column Pfaffian ratio is \(1+s\beta_j\).

For two such columns the offdiagonal condition \(u_1^*A^{-1}u_2=0\) implies
\[
G_{13}+G_{24}=0,\qquad G_{14}-G_{23}=0.
\]
Consequently
\[
\operatorname{Pf}(G)=G_{12}G_{34}-G_{13}G_{24}+G_{14}G_{23}
=\beta_1\beta_2+G_{13}^2+G_{14}^2.
\]
In the diagonalized complex column basis, (11) has the crucial factorization
\[
f(s,t)=(1+s\beta_1)(1+t\beta_2)+\gamma st,\qquad
\gamma=G_{13}^2+G_{14}^2\ge0. \qquad \text{(13)}
\]
This nonnegative cross term is the reason two potentially orientation-reversing increments can be grouped together without losing the positive orientation of their endpoint.

## 4. Safe one- and two-column paths

Throughout this construction \(A=\Omega+\operatorname{Im}H_{\rm used}\) is nondegenerate with positive Pfaffian. Adding a positive Hermitian increment makes the uncertainty path monotone. The original target uncertainty \(H_*\) is decomposed as the sum of the used original columns and a remaining positive matrix; small additional positive increments are tracked separately.

### 4.1 Removing borderline eigenvalues

If some \(\beta_j=-1\) at a current stage, take an arbitrarily small \(\delta>0\) and add the positive Hermitian matrix
\[
C_\delta=\delta(\|A\|I+iA)\succeq0.
\qquad \text{(14)}
\]
Here \(iA\) is Hermitian with spectrum in \([-\|A\|,\|A\|]\). The resulting skew form is \((1+\delta)A\). During this increment it is a positive scalar multiple of \(A\), so remains nonsingular and positively oriented. The matrix (12) is rescaled by \((1+\delta)^{-1}\). Avoiding finitely many values of \(\delta\) ensures no \(\beta_j=-1\). The total norm cost of this stage can be made arbitrarily small, independently of the previously attained form and the remaining columns. The remaining original positive matrix is unchanged.

### 4.2 A safe single column

If a diagonal entry satisfies \(\beta_j>-1\), add the entire column \(u_j u_j^*\) along the line \(s u_j u_j^*\), \(0\le s\le1\). By (10), the Pfaffian ratio is \(1+s\beta_j>0\). This consumes one original rank-one term and adds no extra noise.

### 4.3 A safe pair away from simultaneous degeneracy

If no such column is present, all \(\beta_j<-1\). If at least two columns remain, select any two. Set \(s_0=-1/\beta_1\in(0,1)\), \(t_0=-1/\beta_2\in(0,1)\). Increase \(s,t\) along the straight segment from \((0,0)\) to \((s_0,t_0)\), and then along the straight segment from \((s_0,t_0)\) to \((1,1)\). Both coordinates are nondecreasing. Along this path the two factors in the product term of (13) always have the same sign; both vanish only at the common joining point. The endpoint ratio is strictly positive. If \(\gamma>0\), the cross term is positive at that joining point as well, and the entire route has \(f(s,t)>0\), so it is a valid monotone path consuming the two columns.

### 4.4 The degenerate two-column case and its positive-noise detour

If instead \(\gamma=0\), then the offdiagonal conditions and the definition of \(\gamma\) give
\[
G=\operatorname{diag}(\beta_1J,\beta_2J),
\]
which is invertible. Thus \(R\) has independent columns, and there is a real invertible matrix \(L\) with
\[
LR=\binom{I_4}{0},\qquad LAL^{\mathsf T}=G^{-1}\oplus A_\perp. \qquad \text{(15)}
\]
One explicit construction uses the first four rows \(F=G^{-1}R^{\mathsf T}A^{-1}\); then \(FR=I_4\). Complete these rows by any basis \(E\) of the \(2n-4\) row vectors annihilating \(R\). Their union is independent. Directly \(F A E^{\mathsf T}=G^{-1}R^{\mathsf T}E^{\mathsf T}=0\) and \(F A F^{\mathsf T}=G^{-1}\). The remaining block \(A_\perp\) is nondegenerate because \(A\) and the first block are nondegenerate. In particular this case can occur only if \(2n\ge4\).

Under this congruence the baseline two-column path has the first block
\[
xJ\oplus yJ,\qquad
x=-1/\beta_1-s,\quad y=-1/\beta_2-t,
\qquad \text{(16)}
\]
and the fixed complement. On the chosen path \(xy\ge0\), and \(xy=0\) only at the joining point. Let
\[
Z=\operatorname{diag}(1,-1),\qquad
K=\begin{pmatrix}0&Z\\-Z&0\end{pmatrix}\oplus0,\qquad
K_0=L^{-1}K L^{-\mathsf T}.
\]
Add first a small extra positive Hermitian increment
\[
C_+=\rho(\|K_0\|I+iK_0)\succeq0,\qquad \rho>0, \qquad \text{(17)}
\]
along a line, which changes the skew block by \(\rho K\) in the congruence. Keeping it present while increasing \(s,t\) changes the first block to
\[
\begin{pmatrix}xJ&\rho Z\\-\rho Z&yJ\end{pmatrix}.
\]
Its Pfaffian is \(xy-\det(\rho Z)=xy+\rho^2>0\). Since the baseline first block at the beginning has strictly positive Pfaffian, and the complement is fixed, the full form remains nonsingular and retains its orientation during the initial interpolation, throughout this paired path, and during the final interpolation removing the offblock skew part. To perform the final removal while preserving Hermitian monotonicity, add the positive matrix
\[
C_-=\rho(\|K_0\|I-iK_0)\succeq0
\qquad \text{(18)}
\]
along a line. At the endpoint the two extra increments have zero net imaginary part and contribute only \(2\rho\|K_0\|I\) to the real noise. All changes in the uncertainty matrix were positive Hermitian increments, even though their skew parts cancel. The extra cost can be made arbitrarily small by choosing \(\rho>0\) small. This gives a strict positively oriented route also when the two-column baseline passes through a singular skew form.

This proves the safe pair construction in all cases.

## 5. Finite algorithm and arbitrarily small real repair

Let the original target be \(H_*=Y+i(X\Omega X^{\mathsf T}-\Omega)\succeq0\) with \(\det X>0\). The case \(H_*=0\) is already a symplectic channel and follows from connectedness of the symplectic group. Otherwise put \(r_0=\operatorname{rank}H_*>0\).

The openness of the positive-Pfaffian set gives a number \(b_*>0\) such that every real skew form within distance \(b_*\) of \(A_*=X\Omega X^{\mathsf T}\) is nondegenerate and positively oriented. Choose any desired extra noise bound \(\epsilon>0\), and a working budget \(e>0\) with \(e<b_*/4\) and \(3e<\epsilon\).

Start at \(H_{\rm used}=0\), \(A=\Omega\), \(H_{\rm rem}=H_*\). At each stage use a full-column-rank factor \(U\) of \(H_{\rm rem}\), diagonalize (12), remove any borderline eigenvalues as in Section 4.1, and then use either a safe single column or a safe pair. After consuming columns, their original contributions are removed from \(H_{\rm rem}\). The residual matrix remains positive and its rank decreases by precisely the number of consumed columns: in a full-column-rank factor, any subcollection of columns after unitary rotation remains linearly independent. The original used contributions plus \(H_{\rm rem}\) always sum to \(H_*\).

At each stage choose the size of the extra contributions (14), (17), (18) small enough that their combined norm is less than \(e/(2r_0+2)\). This is possible after the current \(A\) and \(L\) are known, because the detour and rescaling sizes may be arbitrarily small. There are at most \(r_0\) stages as long as each stage consumes an original column, so the sum of all extra positive uncertainty increments has norm less than \(e\).

The only potential failure of the stage rule would be a single remaining column with \(\beta_1<-1\). But in that case consuming that last original column would yield the skew form \(A_*+D_{\rm extra}\), where \(D_{\rm extra}\) is the sum of imaginary parts of additional increments already used. Its norm is less than \(e\), so this endpoint is positively oriented by our budget choice. On the other hand (10) would give a negative Pfaffian ratio \(1+\beta_1<0\) relative to the current positive form, a contradiction. A last single column is therefore always safe after removing the borderline value. The finite procedure consumes every original rank-one term.

The current uncertainty matrix is then \(H_*+C_{\rm extra}\), \(C_{\rm extra}\succeq0\), \(\|C_{\rm extra}\|<e\). Write \(D_{\rm extra}=\operatorname{Im}C_{\rm extra}\). Its norm is at most \(\|C_{\rm extra}\|\), because \(\operatorname{Im}C_{\rm extra}=(C_{\rm extra}-\overline{C_{\rm extra}})/(2i)\). Add the single final positive increment
\[
C_{\rm final}=\|D_{\rm extra}\|I-iD_{\rm extra}\succeq0
\qquad \text{(19)}
\]
to restore the exact target skew form, traversing its line segment. All skew forms in this last segment are within \(e<b_*\) of \(A_*\), and hence remain positively oriented. The final uncertainty matrix is \(H_*+E\) with
\[
E=C_{\rm extra}+C_{\rm final}
=\operatorname{Re}C_{\rm extra}+\|D_{\rm extra}\|I
\]
real, positive semidefinite, and \(\|E\|\le2e<\epsilon\). Therefore the entire constructed path is a strictly positively oriented piecewise linear monotone Hermitian path from zero to \(H_*+E\), with the original target skew endpoint unchanged. The lift in Section 2 realizes \((X,Y+E)\) exactly, with a piecewise differentiable Markovian path. This proves the positive-determinant approximation assertion of Theorem 1.

Notice that no lower bound on intermediate determinants independent of \(\epsilon\) is asserted: the small detours may be arbitrarily near singularity. Each individual constructed path nevertheless has strictly nonsingular skew forms on its compact time interval and produces exact arbitrarily fine factorizations. That distinction is essential for the closure result.

## 6. Completion of the determinant theorem

The necessary condition is [1, Proposition 7], and is also immediate: a sufficiently small neighborhood of the identity linear matrix has positive determinant; finite products preserve it, and limits have nonnegative determinant.

For an arbitrary target channel with \(\det X>0\), Section 5 proves it is a limit of exact infinitesimally divisible channels at the same \(X\). If moreover \(H(X,Y)>0\), choose \(a>0\) with \(H(X,Y)-aI\succeq0\). The theorem applied to the channel \((X,Y-aI)\) supplies an exactly divisible channel \((X,Y-aI+E)\) for some \(E\succeq0\), \(\|E\|<a\). The remaining additive real noise \(aI-E\succeq0\) is itself exactly infinitesimally divisible: divide it into arbitrarily many equal pieces with linear matrix \(I\). Composing on the left restores \((X,Y)\) exactly. This proves the strict-CP assertion.

For \(\det X=0\) take real invertible \(X_j\to X\) with positive determinants. Such approximants exist by singular value decomposition: replace all zero singular values by small positive ones and, if necessary, flip the sign of one replacement to select the positive determinant orientation without changing the limit. Set
\[
Y_j=Y+\|X_j\Omega X_j^{\mathsf T}-X\Omega X^{\mathsf T}\| I.
\]
Then \(H(X_j,Y_j)\succeq0\), because the added real scalar matrix dominates the norm of the Hermitian uncertainty perturbation. These Gaussian channels converge to \((X,Y)\). Each has a positive determinant and hence is a limit of exact divisible channels; choose a diagonal approximating sequence to obtain the same conclusion at the singular target. This proves the sufficiency of \(\det X\ge0\) and Theorem 1.

The Markovian endpoints in Section 2 give exactly the same constructed approximants, proving the closed dynamical statement of Theorem 2. Exact continuous paths necessarily have determinant \(>0\) when they stay invertible, so the closure is required here as well.

Any displacement component can be appended by a Gaussian displacement with zero added noise and identity linear matrix. This is a one-parameter family whose arbitrarily fine increments are Gaussian displacements; it has a corresponding time-dependent displacement path. Thus inclusion of first moments does not change any determinant result.

## 7. A boundary channel in the closed but not the exact class

Let \(n>0\) be even, and take the modewise quantum-limited phase-conjugating channel:
\[
X=\bigoplus_{j=1}^n\operatorname{diag}(1,-1),\qquad Y=2I.
\]
Then \(X\Omega X^{\mathsf T}=-\Omega\), \(\det X=(-1)^n=1\), and \(H_*=2(I-i\Omega)\succeq0\). Theorem 1 proves closed infinitesimal divisibility. We show there is no exact path (5).

For any \(0\preceq H(t)\preceq H_*\), its support is contained in the support of \(H_*\). The latter is precisely the eigenspace of the Hermitian matrix \(i\Omega\) with eigenvalue \(-1\); \(H_*\) is a positive multiple of the identity on this subspace and zero on its orthogonal complement. Therefore \(H(t)\) commutes with \(i\Omega\), and its real and imaginary parts both commute with the real matrix \(\Omega\). The latter assertion follows by taking real and imaginary parts of the commutator with \(\Omega\).

Consequently the real skew matrix \(A(t)=\Omega+\operatorname{Im}H(t)\) commutes with \(\Omega\). The real matrix
\[
M(t)=-\Omega A(t)
\]
is symmetric (as the two skew factors commute), continuous, and is invertible whenever \(A(t)\) is invertible. However \(M(0)=I\) and \(M(1)=-I\). A continuous real symmetric path from a positive definite to a negative definite matrix must have a zero eigenvalue at some intermediate time. This contradicts the nondegeneracy of (5). Hence the exact monotone path is impossible. Section 2's converse shows this channel is not exactly infinitesimally divisible; nor is it the endpoint of a continuous invertible Gaussian CP-divisible path. This proves the asserted strict distinction between exact and closed infinitesimal divisibility.

The obstruction vanishes under arbitrarily small positive added uncertainty in the sense proved in Section 5: a finite skew detour can pair simultaneous orientation transitions and avoid the symmetric-path singularity. Thus the distinction is not attributable to an odd determinant sign (which would forbid even the closed class), but to the boundary noise support.

## 8. Scope and references

The determinant criterion concerns the closure of products of arbitrarily small Gaussian factors exactly as defined in [1]. It resolves the sign criterion and identifies this class as the closure of the endpoints of finite-time Gaussian Markovian paths, but does not characterize all boundary channels in the exact class by determinant alone. The monotone path criterion in Section 2 is exact for the latter; Section 7 disproves equality of the exact and closed classes. No result for arbitrary non-Gaussian factorizations, infinite mode counts, uniform generator bounds across approximants, or time-homogeneous semigroup embeddability is claimed. To emphasize why the distinction from single-exponential embeddings matters, a one-mode linear matrix \(X=\operatorname{diag}(-2,-3)\) has positive determinant and admits Gaussian channels (for example \(Y=5I\), satisfying (1)). It has no real matrix logarithm, and neither does any sufficiently close real \(2\times2\) matrix, because two distinct negative real eigenvalues persist and each has odd algebraic multiplicity (the real logarithm condition in [1, Proposition 1]). A Gaussian homogeneous semigroup necessarily has a real-exponential linear part. Thus this channel is not even a coefficientwise limit of endpoints of Gaussian homogeneous semigroups, whereas Theorem 1 puts it in the product-closure class. The two formulations must not be identified.

[1] T. Heinosaari, A. S. Holevo, and M. M. Wolf, *The semigroup structure of Gaussian channels*, Quantum Information & Computation **10**, 619–635 (2010); https://arxiv.org/abs/0909.0408 and https://www.rintonpress.com/xxqic10/qic-10-78/0619-0635.pdf. Sec. 6 gives the exact and closed definitions; Proposition 7 gives determinant necessity, Proposition 8 the existence of some sufficiently noisy divisible channel at each positive determinant, and Proposition 9 preservation under extra noise. Sec. 10 explicitly asks for the full characterization and the corresponding dynamical description. The positive uncertainty matrix and product identity (2) are also in [1, Sec. 7].

[2] M. M. Wolf and J. I. Cirac, *Dividing quantum channels*, Communications in Mathematical Physics **279**, 147–168 (2008), https://doi.org/10.1007/s00220-008-0411-y. Finite-dimensional channel divisibility antecedent, not the same Gaussian problem.

[3] M. C. Caro and B. Graswald, *Necessary criteria for Markovian divisibility of linear maps*, https://arxiv.org/abs/2009.06666. General finite-dimensional determinant/singular-value obstructions; different from the finite-mode Gaussian channel coefficient representation used here.

[4] J.-Y. Gyhm, D. Rosa, and D. Šafránek, *Gaussian Open Quantum Dynamics and Isomorphism to Superconformal Symmetry*, https://arxiv.org/abs/2507.04932 (version dated 22 September 2025), Theorem 4 and Appendix D (PDF p. 19). Prior statement of the determinant condition, with reference [48] to [1]; the proof here establishes the original product-closure assertion directly and additionally distinguishes the exact class.

## Verification and prior scope

The direct historical open questions and the exact definitions in [1] were checked. In particular the paper includes closure in the definition, which is decisive to the theorem here. Current direct searches for the positive-determinant multimode converse returned the original necessary/existential-noise statements, the later assertion [4] explicitly discussed above, and adjacent finite-dimensional work. The substantive contribution claimed here is the complete constructive Pfaffian-path proof for the original definition, exact strict-CP result, and exact/closed boundary distinction, not first announcement of the determinant condition. Independent cold mathematical reviews reconstructed the Pfaffian update identities, positive two-column detour, finite-rank budget, path chronology and boundary obstruction. The direct primary source and the later assertion [4] were checked against their actual statements; fresh recursive repository paths and the public WRS/AIRR catalogues contained no additional exact constructive product-closure proof in the checked scope. The supplied `HHWGaussianDivisibilityPfaffianDiagnostic-20270101.py` and `.txt` give a reproducible SymPy check: symbolic cross-term and detour identities, 60 seeded exact rational rank-four update identities in dimensions 2, 4 and 6, and the two explicit boundary/logarithm examples all pass. These are diagnostics, not a replacement for the analytic proof.
