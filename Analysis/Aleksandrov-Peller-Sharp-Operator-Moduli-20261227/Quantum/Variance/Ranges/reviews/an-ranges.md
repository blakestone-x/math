# Independent analytic review of the additional Ranges results

28 December 2026. Initial source digests (SHA-256 prefixes) were 9a160159522a for size.tex, a98d91f6e795 for local.tex, 02b37e4c4e3c for degree.tex, efc2b5554a8b for span.tex, and 47936b1cbf31 for unused.tex. I checked the relevant frame and rank conventions in star.tex, rotation.tex and lower.tex. My review did not depend on the other review reports.

**Verdict.** I found no invalid implication in the five drafts. I give suggested simplifications and a further dimension-dependent statement below. The latter is an additional proposed result requiring a separate review.

## Size threshold and cyclic obstruction

* Lines 10–46. In [Zhang v2](https://yuxuanzhang1995.github.io/assets/pdf/agentic/tough-error-models-v2.pdf), Theorem 2.1, the hypothesis is \(2\le k\le n,\ n\ge Dk-1\) for the **complex dimension** of the unital operator system. Here \(k=N=N_\mathbb C(m-1,d)=\min((m-1)d,md-\lceil m/2\rceil)\), and the actual system dimension is at most \(D=m+1\). Thus \(DN-1\) does suffice. On diagonal lists Tverberg costs \(D(N-1)+1\). At \(m=3\), \(N=2d\), these numbers are \(8d-1\) and \(8d-3\). The proposed rank \(\lceil n/4\rceil\) theorem would indeed lower the former to \(8d-3\). The Li–Poon comparison agrees with [Theorem 3.4](https://arxiv.org/abs/0812.4772v1). Both estimates are squeezed between \(1-1/d\) and 1 after division by \((m^2-1)d\), with no hidden dependence on \(m\).
* Lines 51–139. I checked the cyclic shifts including wrap-around. The formulas in \(D=4\) have the stated sign pattern and barycentric weights. For \(D\ge5\), the two equations for \(b,c\) have determinant 215. The column at \(D-1\) in the sparse minor isolates the \(B\) row, then column 0 isolates the \(A\) row. The remaining two-by-two determinant is controlled by \(119 b-53 c\ne0\). For \(D=5,6,7,8\) I found the actual lower values for \(L(B_i),i\ge2\) equal to \(2762/215,2762/215,1,1\), with the minimum for nonzero shifts of \(G\) always \(11414/1419\). Beyond 8 only the number of identical constant windows changes. The printed integer lower bounds are valid.
* Lines 141–192. Openness is being used for each fixed \(D\). The parameter need not work independently of \(D\). Perturbing \(A\) leaves its last two entries zero and makes the entries from 2 through \(D-3\) negative. Therefore \(p_0=0\) identically. For positions 4 through \(D-2\) the two shifted entries are both \(-\epsilon\), and at \(D-1\) they are \(0,-\epsilon\). The new terms subtracted in forming \(\bar G\) are \(O_D(\epsilon^2)\) in those positions. The \(v_j\) have zero sum and zero \(L\)-value. The differences of the split points span their directions because the matrix on these difference coordinates is the identity plus the all-ones matrix. At \(D=5\) the difference space has dimension zero. Choose a small fixed \(\delta>0\) first for the strict shifted inequalities at \(C\), then choose \(\epsilon>0\) small for all remaining conditions. The modified coefficient of \(\bar G\) is \(1-\tau-\alpha-\alpha/\delta\), positive in this order of choices. No limiting simplex of full rank is required after the splitting.
* As a separate check I recomputed the shifts, signs, positive weights and nonzero full determinants after adjoining \(B_2\) by exact rational Gaussian elimination for \(D=4,\ldots,14,16,24,32,40,64\), using \(\epsilon=10^{-6}/D,\delta=1/100\) for \(D\ge5\). These finite tests are supplementary to the argument for all \(D\).
* Lines 196–244. The count is \(D(1+(k-1)+k+(D-4)k)=D(D-2)k\). The \(k\) simplex columns need \(k\) distinct copies of each common vertex and the single segment column uses only \(A_1,A_2\). Even \(k=1\) works without \(C\). In the zero-block set \(Q\), the two simplex representations are endpoints of the entire feasible line of aggregated weights. Each has positive total weight on every block. Thus every linear combination of a rank-\(k\) frame with reading \(p\) has nonzero projection on each block unless the combination is zero. Each block has size \(k\), hence each restricted frame matrix is invertible. A functional zero on the common vertices and nonzero on both \(A_0,C_0\) exists since each exceptional vertex is outside the span of the common ones. This proves the injective mixed map. It is not necessary that the matrix of the code itself use disjoint supports.
* Lines 245–280. One can impose the single vanishing coordinate \(A_2\) on \(k=d-1\) code columns. All remaining nonzero \(L\)-values are strictly positive. Compactness now gives a uniform lower singular value on the zero-block parts of those frames, by passing to a hypothetical singular limit. In each mixed equation the complex-linear projection along \(A_1\) acts identically on all of \(Q\) and kills the only uncontrolled term. The \(O(\sqrt{L(y)})\|v_R\|\) estimate therefore has the necessary **product**, valid even for \(v_R=0\). On \(P\), \(H=0\), and on \(R\), \(H\) has positive minimum. This proves \(H(y)\ge0\) locally and rules out every star center by the coordinate sum and cyclic symmetry.
* Lines 282–316. Enlarging each simplex by \(B_2\) uses exactly \(k\) available rows and no row in the segment. The new barycentric coefficient is \(L(p')/L(B_2)>0\), and positivity of the other weights holds by continuity. For the horizontal derivative, the annihilator condition is exactly the displayed combination, since \((M_i-p'_i)F\) is already orthogonal to the code. Each simplex uses \(D\) affinely independent vertices and positive weights. Independence of the \(D-1\) centered columns on its support holds over \(\mathbb C\) as well as \(\mathbb R\). All rows of the multipliers except possibly the segment row vanish. Hermiticity and tracelessness then kill that row too. The implicit-function argument supplies perturbed codes, without requiring that their readings remain exactly \(p'\). Compactness at the centers and at each point of each segment suffices. The approximating \(p'\) may be fixed before taking the list limit, then sent to \(p\). This avoids any assertion of lower semicontinuity at the original singular code.
* Lines 318–330. The dimension cap follows from the codomain \((\ker L)^k\) and the nonnegative index of \(H|_Q\) forced by its neutral \(k\)-plane. Counting one positive coordinate per diagonal point and using symmetry gives at least \(n/D\) negative entries of the supporting \(H\). This is a limitation on the stated mechanism, not an upper bound on every possible construction.

## Local index

* Lines 9–39. The derivative uses the horizontal chart and the real trace pairing. The multiplier of the unconstrained third trace is the identity, yielding the factor \(d\) in the trace condition. Multiplying the full unnormalized graph equations by the \(K_i\) cancels both mixed sums. The remainder \(\sum y_i\operatorname{Tr}K_iY^*Y\) is cubic. On the code manifold the Hessian is \(2q/d\) on the real tangent.
* Lines 60–113. The stacked multiplier map is injective under the stated full-support assumption, giving \(\operatorname{rank} F\le2d\). A negative four-plane at \(d=2\) can be sliced by \(F_3^*z=0\) and projected injectively since every vector in the upper block alone is neutral. If \(K_1\) or \(K_2\) is nonzero then the target dimension is two, which forces \(4-b=2\). Otherwise \(F_3=0\) and the target has dimension four. In the independent case the real pencil has no singular real member and the determinant has real coefficients. The two eigenvalues of \(G\) are conjugates and nonreal. The two neutral directions for \(K_1,K_2\) give positive \(K_3\) readings by the nonzero \(\ker F^*\) test. The displayed variations do cancel the mixed terms and force negative sum. See below for a shorter argument that avoids the nonzero kernel requirement.
* Lines 115–161. Independence of the two inclusion blocks reduces the derivative annihilator to the common commutant as stated. The Schur complement on \(\operatorname{ran}F_3\) gives \(d\) negative and \(d\) positive directions. For the Pauli choice \(G e_1=e_2\). A rank-deficient matrix with scalar Hermitian part must have zero Hermitian part by testing on its kernel. Skew-Hermitian rank-one matrices with the two prescribed distinct ranges cannot have the same row space. The mixed equations indeed eliminate the other planes in \(X\oplus E\).
* Lines 162–208. For \(d\ge3\) the average of the first \(d-1\) powers of two is greater than one, and cannot equal any larger power of two since its numerator is odd. The initial spectrum is simple. Real perturbation preserves real simple eigenvalues locally and the common commutant becomes scalar via the nonzero last-column entries. Prescribing the form of \(D_2\) in the \(r_j\)-basis is valid even though that basis is not orthonormal. Left eigenvectors give \(b=\lambda_j a\). Then conjugation by the inverse eigenvector matrix and its adjoint gives precisely the stated skew form for \(J\). The stronger choice \(t_j b_j>d\|r_j\|^2\) at line 197 controls the ordinary Hilbert–Schmidt norm in that nonorthogonal expansion. In the second property the two mixed conditions imply \(GS\subset S\) by dimension even if \(G\) is singular. A nonzero invariant complex subspace contains an eigenvector, and its lifted expectation of \(A_2-\lambda_jA_1\) really is \(t_j\ne0\).
* Lines 210–249. Both compactness arguments are valid. In the uniqueness argument one must normalize before passing to the limit, since the \(M\)-term may diverge compared with the raw graph variable. The identity \(q(Y)=0\) gives the needed \(O(M^{-1/2})\) control of its normalized projection off \(E\), and the first two graph equations have no \(M\)-terms. Local uniqueness persists by positive definiteness in a small coordinate ball. Global uniqueness over the continued reading uses the compactness argument separately. The asserted locally supporting plane does not claim a global extremum.
* I separately constructed the real-linear tangent derivative and restricted Hessian numerically at \(n=3d+1\), \(2\le d\le10\), using off-diagonal entries \(10^{-3}\), \(t_j b_j=(d+1)\|r_j\|^2\) for \(d\ge3\). The derivative ranks were exactly \(3(d^2-1)\) to numerical tolerance. A fixed \(M=10^8\) failed the Hessian test at \(d=9\), but \(M=10^{10}\) there gave a positive minimum near \(8.996\). This illustrates why \(M\) must be taken sufficiently large for the chosen data as stated, with no dimension-independent numerical choice claimed. Inertias at such conditioning should be computed by congruence as in the proof.

## Additional compression lemmas

* **degree.tex.** The transverse approximation is available over all three fields for \(n\ge2d\). If \(U,V\) span the right kernels of \(A,A^*\), respectively, transversality gives full rank of \(U^*A\) and \(AV\). The separate dense rank conditions on \(Q\) intersect the strict contraction ball densely. The allowed basis changes on \(U,V\) are independent. Expanding \(T^*AT\) in the indicated order gives \(Z+W+ZMW=0\) beyond \(Q^*AQ\), also over the quaternions. The identity \(D^{-1}=I+WM\) and injectivity of \([U,V]\) imply the uniform escape bound. On the singular-\(Z\) boundary the two forms are both strictly negative on \(\ker Z\). On the other two faces positive trace suffices even at intersections. The homotopy stays continuous on the closure for the fixed positive singular-value cutoff. Brouwer degree is taken in a finite-dimensional real vector space. Passing back from the perturbed \(A,Q\) uses compactness. The sharpness is precisely as a rank-only criterion with \(n\ge2d\).
* **unused.tex, distinguished column.** There are at most \(m(d-1)\) further homogeneous conditions after the restriction to \(PD^\perp\). The projected endpoint \(C\) retains the indicated compressions because \(p\) is orthogonal to \(A_iQ'\) and \(A_i q\) and neutral. The strict difference \(H^2-M^*M=I-t C^*C>0\) is enough in the lifting proof. For \(d=2\) the threshold comparison uses \(N_\mathbb C(m,1)=\lfloor m/2\rfloor+1\le m\). Both ordinary and compressed cross terms of the appended column are correct.
* **unused.tex, unused rows.** The free-block dimension inequality also holds when \(p<d\), since \(p-d+a\ge0\). It reduces to \((m+2)(a-c)\le2((m+1)d-K)-mc\). At equality and \(a=c+1<d\) the dimension of \(L\) is at least \(d-a+ma/2\), hence at least \(d\). This allows orthogonality to the whole range of \(Y\) of dimension at most \(a\). The unknown \(Z\) is real-square after imposing the orthogonality and cross and diagonal conditions. Initial invertibility is exactly extremality. Either the norm reaches one along the nonsingular interval or a bounded limit at the first singularity can be varied in its nonzero kernel. Defect drops by at least one. In the example with \(K=N-1\) the right side of the strict criterion is 2 for even \(m\) and 1 for odd \(m\), so \(c\ge1\) suffices for \(m\ge3\).
* **span.tex.** The real adjoint test with \(S_i=vv^*\) gives \(\Re(Dv)^*U_i Xv=0\) for each \(i\). Thus \(Xv=0\) whenever \(Dv\ne0\), using the real spanning assumption. This proves surjectivity including when \(D\) has rank one. Continuity and boundedness of the pseudoinverse on the compact set of normalized directions follow from constant full row rank. With \(Y=VD\) the imaginary terms cancel as \(iDS_iD/\|D\|\) and its adjoint. The fixed point has no eigenvalue one because \(G\) would have expectation 1 there and \(t<1\); hence \(J^2=tG>0\). In the example the four Pauli rotations give real orthogonality, and the four normalized blocks really are a nullspace frame realizable by taking the six-row operator on its orthogonal complement. The unconditional \(N_\mathbb C(4,2)\) is 7.

## Additional result proposed for separate review

The following proof removes the full-support assumption in the large-size result and computes the maximum at all smaller sizes compatible with surjectivity. The only vacuous case is (d=3,n=7), whose tangent has dimension zero. The maximum there refers to the usual positive-definiteness convention on the zero vector space.

```tex
\paragraph{A sharper local index statement.}
The necessary dimension condition for regularity is
\[
                2d(n-d)\ge 3(d^2-1).
\]
In every such size, the largest possible index of the shifted
third form under regularity and positive definiteness of the
restricted Hessian is
\[
              3\quad(d=2),\qquad \min(n-d,2d)\quad(d\ge3).
\]
No multiplier support assumption is needed. The examples
can have full-support multipliers and the uniqueness and
stability stated in Proposition~\ref{prop:prindex}.

\paragraph{Upper bounds without full support.}
For $n>3d$ the full-support property is automatic. Indeed
suppose $W=\bigcap_i\ker K_i$ has positive dimension $w$.
If $0\ne z\in\ker F^*$, take $Y=zv^*$ for $0\ne v\in W$.
It is tangent and $q(Y)=0$. Otherwise the image of $F^*$
has codimension
\[
       3d-(d-w)-(n-d)=3d-n+w<w
\]
inside $\ker[K_1\ K_2\ K_3]$.
It contains $(v,0,0)$ for some $0\ne v\in W$.
Taking a preimage $z$, the variation $Y=i z v^*$ is
tangent because its first mixed matrix is $i vv^*$
and the other two vanish. Again $q(Y)=0$.
For $n\le3d$ the neutral $d$-plane already gives the
bound $n-d$. At $d=2,n=6$ the full-support argument
still works: $w$ could only be one, since $\Tr K_3=2$.
The image of $F^*$ then has real codimension two in the
displayed kernel and intersects the real three-space
$\{(a_1 v,a_2 v,a_3 v):a_j\in\R\}$ nontrivially.
Use the same variation $i z v^*$.

Here is a shorter contradiction for the independent case
at $d=2$, also covering $n=6$. With $G=-K_2^{-1}K_1$,
both $iK_1,iK_2$ lie in the real quaternion algebra
spanned by $I,i\sigma_x,i\sigma_y,i\sigma_z$.
Thus $G$ lies there as well. Lift $(I,G)$ to $T$ as
in the proof. For $U$ one of these four basis elements,
$Y=TU$ is tangent since $U,GU$ have scalar Hermitian
parts. By Pauli averaging,
$\sum_U q(TU)=4\Tr(T^*D_3T)<0$.
In the dependent case the existing argument never used
$n>3d$. This proves all the upper bounds.

\paragraph{Sharpness in smaller dimensions.}
The constructions in Proposition~\ref{prop:prindex} work
unchanged for $n_0=3d$, allowing a zero-dimensional last
summand. To reduce the dimension by $h=3d-n>0$ restrict
the tests to $X\oplus W^\perp$, where $W$ is a complex
$h$-plane in $X^\perp=\C^{2d}$. The supported multipliers
still satisfy \eqref{eq:prmult}. Tangent directions of
the restriction are among those of the original example.
Consequently positivity, stationarity and uniqueness over
the zero reading all persist whenever the restricted
derivative is onto.

For $d\ge3$ the original third form has $2d$ negative
directions, so the restriction has at least $2d-h=n-d$,
which is the upper bound. For $d=2$ the only smaller
size is $n=5$. Remove the positive line orthogonal to
$\ran F_3$ and $E$ inside $X^\perp$. The restricted
third form has inertia $(2,3)$, listing the positive
count first. In both cases the third form on the
restriction is nonsingular by the dimension count
and neutrality: a nonzero kernel vector in $X$ would
require $\ran F_3$ to meet $W$. We choose $W$ transverse
to $\ran F_3$, an open dense condition since $h\le d$.
Indeed with $P_{W^\perp}F_3$ injective the form has at
least $d$ positive directions by its off-diagonal block.
For $d=2$ keep $W$ close to the specified positive line.

It remains to make the restricted derivative onto.
We may perturb the traceless Hermitians $K_1,K_2$ by
arbitrarily small amounts, with $K_3=I$ and
$F_3=-F_1K_1-F_2K_2$, before restriction. The unrestricted
code at $X$ retains stationarity at the same zero readings.
Regularity, positive definiteness and uniqueness persist by
the same local and compactness argument as in the proposition.
We show that for generic $(K_1,K_2,W)$ the restriction
has onto derivative.

By duality it suffices to exclude a nonzero triple of
traceless Hermitians $J_i$ such that
\[
 Y=\begin{pmatrix}J_1-K_1J_3\\J_2-K_2J_3\end{pmatrix}
       \quad\text{has range contained in } W .
\]
We work where $K_1,K_2$ have scalar common commutant,
an open condition holding in the examples. Thus $Y=0$
is impossible. Stratify by $1\le r=\rank Y\le h$ and
put $u=d-r$. Choosing $U=\ker Y$ costs $2ur$ real
parameters. In the decomposition $U\oplus U^\perp$ write
\[
               J_3|_U=\binom{A}{B},\qquad A=A^*.
\]
The first columns $J_i|_U$ for $i=1,2$ are fixed as
$K_i J_3|_U$. Their upper blocks must be Hermitian.
After imposing this condition the remaining free blocks
of $J_1,J_2,J_3$ cost $3(r^2-1)$ real parameters by
the trace constraint.

Let $A$ have distinct eigenspaces of dimensions
$p_1,\ldots,p_\ell$, and let $q_j$ be the dimension of
the kernel of $B$ within the $j$th eigenspace.
The real parameter counts for $A,B$ are respectively
\[
 u^2-\sum_j p_j^2+\ell,\qquad
                  2\sum_j(p_j-q_j)(r+q_j).
\]
These follow from the unitary flag dimension and the
rank strata of rectangular complex matrices.
For each $K_i$, writing $L,C$ for its upper left and
upper right blocks, the Hermitian condition on the fixed
columns reads
\[
                 LA-AL+CB-B^*C^*=0.
\]
Its real codimension is $u^2-\sum_j q_j^2$.
In fact the real adjoint kernel, after identifying
skew-Hermitians with Hermitians by multiplication by $i$,
consists of the Hermitians $T$ with $[T,A]=0$ and $BT=0$.
The blocks $L,C$ were unrestricted since $r\ge1$ allows
trace adjustment in the lower block.

Subtracting both codimensions from the parameter counts
for $A,B$ leaves
\[
 e=-u^2+2ru+\sum_j\big(1-p_j^2+2q_j(p_j-r)\big)
                         \le\max(1,2ru-u^2).
\]
Indeed terms with $p_j\le r$ are nonpositive and the
others are at most $1+p_j^2-2rp_j$. Positive upper
bounds require $p_j\ge2r$ and their sum is at most
$1+u^2-2ru$ by merging the corresponding parts.
The condition that $W$ contain the range of $Y$ costs
$2r(2d-h)$ further real dimensions. Finally normalize the
nonzero $J$-triple to unit norm, removing one dimension
by common positive scaling. Relative to the dimension
of all parameters $(K_1,K_2,W)$, the incidence dimension
is therefore at most
\[
       2ur+3(r^2-1)+e-2r(2d-h)-1
       =r^2-2r(d-h)+e-4.
\]
If $h\le d/2$, then $u\ge r$ and $e\le ru$, so this is
at most $r(2h-d)-4<0$. The regularity dimension condition
gives $h\le(d^2+3)/(2d)$, hence the only larger possibility
is $d=3,h=2$. For $r=1,2$ one has $e\le1,3$, respectively,
so the same expression is strictly negative in each case.
All dimension counts use finite real semialgebraic strata
and upper bounds on fiber dimensions. Their projection
cannot contain an open set. Thus suitable arbitrarily
small perturbations exist, proving regularity on the
restriction. The same implicit-function argument as before
gives open sets for these sharp examples.

```
