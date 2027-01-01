# Exact one-copy Werner entanglement distillation frontiers: one-way and two-way LOCC, separable operations, complete PPT and DNE, and cone-preserving maps

Blake Stone — January 1, 2027

## Abstract

We determine the entire single-input-copy fidelity–success-probability tradeoff for arbitrary Werner states on \(\mathbb C^d\otimes\mathbb C^d\) and maximally entangled targets of every integer local dimension \(m\ge2\). The answer is elementary and closed-form, but differs for four operational levels. One-way LOCC, with a shared herald that must be known to the sender without feedback, has an explicit square-root optimum and a stricter useful-fidelity threshold. Two-way LOCC attains the exact separable-instrument optimum: an elementary pair-subspace POVM followed by a conditional projection, with thinning or accepted separable failures, achieves the whole optimal boundary. Completely PPT-preserving and dually non-entangling instruments coincide in this task, with an explicit minimum of four elementary expressions obtained by eliminating a single scalar. Merely non-entangling and merely PPT-cone-preserving instruments also coincide, at a still larger boundary. In particular a single antisymmetric state yields an exact heralded ebit with optimal probabilities \(1/(d-1)\) by two-way LOCC or separable operations and \(2/d\) by complete PPT or DNE operations, and their corresponding deterministic qubit-target fidelities differ. For all dimensions, the optimal expected entanglement in a heralded exact pure-output ensemble under separable instruments is also \(1/(d-1)\) ebits. These are finite-resource operational results, not an evaluation of the asymptotic collective LOCC distillable entanglement of the antisymmetric state.

## 1. Setting and theorem statements

Write \(V_d\) for the swap on \(\mathbb C^d\otimes\mathbb C^d\), \(P_\pm=(I\pm V_d)/2\), and
\[
 \rho_a=\frac{I-aV_d}{d(d-a)}
       =\pi_+\frac{P_+}{\operatorname{tr}P_+}
        +\pi_-\frac{P_-}{\operatorname{tr}P_-},\qquad
 \pi_+=\frac{(d+1)(1-a)}{2(d-a)},\quad
 \pi_-=\frac{(d-1)(1+a)}{2(d-a)}.
\tag{1}
\]
Here \(d\ge2,\ -1\le a\le1\). The endpoint \(a=1\) is the normalized antisymmetric state. Put
\[
 \delta=\pi_--\pi_+=\frac{da-1}{d-a},\qquad
 \Phi_m=|\phi_m\rangle\langle\phi_m|,\quad
 |\phi_m\rangle=m^{-1/2}\sum_{i=1}^m|ii\rangle .
\]
A binary instrument has a completely positive (CP) success branch \(\Lambda_s\) and failure branch \(\Lambda_f\) whose sum is trace preserving. The output contains local systems of dimension \(m\); on failure these can always be discarded and replaced by a fixed local product state. The success is a shared herald (local classical flags known to both parties). For each exact \(0<p\le1\) let \(F_{\mathcal C}(p)\) be the largest normalized target fidelity
\[
 p=\operatorname{tr}\Lambda_s(\rho_a),\qquad
 F=\operatorname{tr}(\Phi_m\Lambda_s(\rho_a))/p
\tag{2}
\]
over the class \(\mathcal C\). Outcome-dependent local correction to the target is permitted before merging branches. All formulas concern one input copy and no entangled ancillary resource. Local randomness and local ancillas are free.

We distinguish the following classes.

* \({\rm LOCC}_{\to}\): local operations with classical messages only from Alice to Bob. The success flag is shared, so is determined on Alice's side and sent to Bob; Bob cannot return a postselection flag. Equivalently for each accepted Alice transcript Bob performs a trace-preserving channel. The direction can be reversed with the same optimum by swap symmetry. At \(p=1\) this is the standard deterministic one-way LOCC class.
* \({\rm LOCC}_{\leftrightarrow}\): arbitrary rounds of two-way communication. \({\rm SEP}\): both branches have product Kraus operators.
* \({\rm cPPT}\): each branch remains CP after partial transpose on Bob's input and output (completely PPT-preserving, including the flagged instrument). \({\rm DNE}\): each branch and its adjoint preserve the cone of separable positive operators (including unnormalized effects).
* \({\rm NE}\): each branch preserves the cone of separable positive operators. \({\rm PPT}_{\rm cone}\): each branch preserves the PPT positive cone, without the complete condition. These last two need not preserve the same cones upon adding ancillas.

The branchwise convention matters for heralding; only requiring the discarded-flag average to preserve a cone would define another problem.

For \(a\le1/d\), \(\rho_a\) is separable and all seven frontiers are \(F(p)=1/m\); an accepted product target attains this. For the remaining range define \(\lambda_* =a-d/2+\frac12\sqrt{(d-2)^2+4a^2}\) and \(x_+=\max(x,0)\).

**Theorem 1 (exact LOCC and SEP).** For every \(0<p\le1\), \(d,m\ge2\) and \(a>1/d\),
\[
 \boxed{\displaystyle m F_{{\rm LOCC}_{\to}}(p)-1
       =\frac{(\lambda_*)_+}{d-a}.}
\tag{3}
\]
In particular one-way shared-flag single-copy useful fidelity \(F>1/m\) is possible exactly when \(a>(d-1)/d\). It is independent of the heralding probability. In contrast,
\[
 \boxed{\displaystyle mF_{{\rm LOCC}_{\leftrightarrow}}(p)-1
 =mF_{\rm SEP}(p)-1
 =\min\left\{\frac{(2a-1)_+}{2-a},
                   \frac{(2a-1)_+}{(d-a)p}\right\}.}
\tag{4}
\]
Thus two-way single-copy useful fidelity is possible exactly when \(a>1/2\), the classical one-copy Werner distillability threshold. Every point on the optimal boundary is attained by finite LOCC. Formulas (3)–(4) hold even when \(m>d\).

**Theorem 2 (exact cone-relaxed hierarchy).** Suppose \(a>1/d\), and put
\[
\begin{aligned}
 b_C(p)=\min\bigg\{&
   \frac2d,\quad \frac{(d-a)p+1+a}{d+1},\\
 &\frac{2(d-a)p}{d(1-a)+2(d-1)/(m-1)},\\
 &\frac{2(d-a)p}{(d+1)(1-a)+(d-1)(1+a)/(m-1)}
 \bigg\},\\
 b_N(p)&=\min\left\{1,\frac{p}{\pi_++\pi_-/(m-1)}\right\}.
\end{aligned}
\tag{5}
\]
Then
\[
 \boxed{\displaystyle
 mF_{\rm cPPT}(p)-1=mF_{\rm DNE}(p)-1
        =\delta\,b_C(p)/p,\qquad
 mF_{\rm NE}(p)-1=mF_{{\rm PPT}_{\rm cone}}(p)-1
        =\delta\,b_N(p)/p .}
\tag{6}
\]
Explicit CP instruments realizing these expressions will be given below. The equality of frontiers does not assert equality of the underlying operation classes.

For \(a=1\), (4) becomes \(mF_{\rm SEP}-1=\min\{1,((d-1)p)^{-1}\}\). In particular for \(m=2\) the largest perfect-target success probability is
\[
 p_{\rm LOCC}^{\rm exact}=p_{\rm SEP}^{\rm exact}=\frac1{d-1},
 \qquad
 p_{\rm cPPT}^{\rm exact}=p_{\rm DNE}^{\rm exact}=\frac2d,
 \qquad
 p_{\rm NE}^{\rm exact}=p_{{\rm PPT}_{\rm cone}}^{\rm exact}=1 .
\tag{7}
\]
For example when \(d=3,a=1,m=2,p=1\), one-way LOCC gives \((3+\sqrt5)/8\), two-way LOCC and SEP give \(3/4\), complete PPT and DNE give \(5/6\), and NE and PPT-cone-preserving give 1. All inequalities are strict. In general at \(p=1\), (5) gives \(b_C(1)=2/d\) and \(b_N(1)=1\), so the deterministic complete-PPT fidelity for NPT Werner states is \(\|\rho_a^\Gamma\|_1/m\). This includes Rains's known antisymmetric deterministic formula [2, Corollary 5.6], which is explicitly antecedent, not a separate novelty claim.

**Theorem 3 (exact pure-output yield).** For \(\rho_1\), consider any SEP instrument with arbitrary finite-dimensional output registers and any number of heralded outcomes whose normalized output is exactly pure. Unused or impure failure branches may be discarded. The sum over these reported pure outputs of probability times the entropy of entanglement in bits is at most \(1/(d-1)\). It is attained by the perfect-ebit protocol in (7). The same bound holds if the pure entropy is replaced by the two-qubit concurrence on each nonproduct pure output, since such an output necessarily has Schmidt rank two.

These results concern the complete one-copy fidelity/heralding boundary, including arbitrary target size and postselection, and exact pure-output ensembles, rather than the much harder collective LOCC problem. The latter remains open here, including the exact asymptotic \(E_D(\rho_1)\) at \(d=3\) and the value of the large-\(d\) limiting coefficient.

## 2. Product-Kraus formula and the conditional cap

Let \(D=d(d-a)\). For one product Kraus \(A\otimes B\) with \(A,B:\mathbb C^d\to\mathbb C^m\), set
\[
 P=\|A\|_F^2\|B\|_F^2,\quad
 X=AB^*,\quad S=\|X\|_F^2,\quad R=-\operatorname{tr}(X\overline X),\quad
 D_0=P-\operatorname{tr}\big(AA^*(BB^*)^T\big).
\tag{8}
\]
Here \(R\) is real; the overbar means entrywise conjugation, while \(T\) is transpose. Write \(p_K=\operatorname{tr}[(A\otimes B)\rho_a(A\otimes B)^*]\) and \(f_K=\operatorname{tr}[\Phi_m(A\otimes B)\rho_a(A\otimes B)^*]\), where \(f_K\) is **unnormalized**. Direct index contraction using the swap gives
\[
 D p_K=P-aS,\qquad
 D(m f_K-p_K)=\Delta:=a(R+S)-D_0 .
\tag{9}
\]
Indeed the trace of the swap term is \(\operatorname{tr}(A^*A B^*B)=S\); contraction with the maximally entangled vector yields \(\operatorname{tr}(AA^*(BB^*)^T)/m\) for the identity term and \(\operatorname{tr}(X\overline X)/m\) for the swap term. Also
\[
 R\le S,\qquad R+S=\sum_{i<j}|X_{ij}-X_{ji}|^2 .
\tag{10}
\]

The transformations \(A\mapsto U A W,\ B\mapsto\overline U B W\) for unitaries \(U,W\) leave (9) unchanged. They correspond to a common input unitary (Werner invariance) and conjugate paired output unitaries (target invariance). We may therefore use singular-value decomposition to put \(A_{ij}=\sqrt{u_i}\,1_{i=j}\) with \(u_i\ge0\). Rectangular matrices are zero-padded to the common size \(k=\max(d,m)\), and \(u_i=0\) outside the original rectangular diagonal; no new nonzero Kraus columns or rows are introduced. Put \(U_0=\sum_i u_i\). Then
\[
 D_0=\sum_j(U_0-u_j)\sum_i|B_{ji}|^2
     =\sum_{i\ne j}u_i\sum_k|B_{jk}|^2 ,
\quad
 R+S=\sum_{i<j}
       |\sqrt{u_i} B_{ji}-\sqrt{u_j} B_{ij}|^2 .
\tag{11}
\]
Conjugating entries in the latter expression has no effect on squares. By the elementary inequality \(|z-w|^2\le2(|z|^2+|w|^2)\), and since each of the terms \(\sum_{i\ne j}u_i |B_{ji}|^2\) is included in \(D_0\),
\[
 R+S\le2D_0 .
\tag{12}
\]

If \(0\le a\le1/2\), equations (9),(12) imply \(\Delta\le0\) on every product branch. If \(1/2<a\le1\), they give
\[
 \Delta\le(a-\tfrac12)(R+S)\le(2a-1)S .
\tag{13}
\]
In addition, for \(a>1/2\) we claim the sharp conditional cap
\[
 \Delta\le c(P-aS),\qquad c=\frac{2a-1}{2-a}.
\tag{14}
\]
To see it, use
\[
 P-aS=\sum_{i,j}(U_0-a u_i)|B_{ji}|^2 .
\]
The numerator from each unordered pair \(i<j\) involves only \(B_{ji},B_{ij}\). Its two diagonal coefficients in \(\Delta\) are \(a u_i-(U_0-u_j)\) and \(a u_j-(U_0-u_i)\), with mixed coefficient bounded in magnitude by \(a\sqrt{u_i u_j}\). In the difference in (14) the two diagonal coefficients are therefore
\[
 (c+1)U_0-(ca+a)u_i-u_j,\qquad
 (c+1)U_0-(ca+a)u_j-u_i .
\]
Using \(U_0\ge u_i+u_j\), they are bounded below respectively by
\[
 (c+1)(1-a)u_i+c u_j,\qquad
 (c+1)(1-a)u_j+c u_i .
\tag{15}
\]
They are nonnegative, and their product is at least
\[
 u_i u_j\big[(c+1)(1-a)+c\big]^2=a^2u_i u_j
\]
by the arithmetic–geometric mean inequality and \(c(2-a)+1-a=a\). Thus each two-variable Hermitian block is positive semidefinite. The diagonal entries \(B_{ii}\), and terms not paired owing to zero padding, have no positive numerator contribution; the same estimate includes them. This proves (14) including \(a=1\), without any full-rank assumption on \(A\) or \(B\).

## 3. Two-way LOCC and SEP: exact probability–fidelity curve

For a SEP instrument, refine every success and failure CP branch into product Kraus operators. In finite dimension such a finite refinement exists by separability of its Choi operator; closure or limits of instruments satisfy the same bounds by continuity. Their effects \(E_\ell=A_\ell^*A_\ell,\ G_\ell=B_\ell^*B_\ell\) satisfy
\[
 \sum_{\ell\ {\rm all}} E_\ell\otimes G_\ell=I_{d^2}.
\tag{16}
\]
Each \(S_\ell=\operatorname{tr}(E_\ell G_\ell)\ge0\). Taking swap trace in (16) gives the exact identity \(\sum_{\ell\,{\rm all}}S_\ell=d\). Sum (13) only on accepted branches to find
\[
 D p(mF-1)\le (2a-1)d .
\tag{17}
\]
Also summing (14) gives \(mF-1\le c\). For \(a\le1/2\) the previous nonpositive branch bound applies, and for \(a\le1/d\) separability already suffices. These upper bounds prove the right side of (4).

For the matching protocol, suppose \(a>1/2\). Alice measures the rank-two pair POVM \(E_{ij}=P_{ij}/(d-1)\), one element for each unordered pair \(1\le i<j\le d\), where \(P_{ij}\) is the coordinate-plane projector. Completeness follows since each coordinate belongs to \(d-1\) pairs. She announces \((i,j)\) to Bob. He tests whether his system is in the same pair plane, then announces the answer. On a hit both retain the corresponding qubit and perform local unitaries aligning the antisymmetric vector with the embedded two-level maximally entangled vector inside \(\mathbb C^m\otimes\mathbb C^m\). Every hit has the same normalized two-level Werner output. Its singlet probability before embedding is \((1+a)/(4-2a)\). The probability of a hit and its fidelity after embedding are
\[
 p_0=\frac{\binom d2}{d-1}\frac{4-2a}{D}
       =\frac{2-a}{d-a},\qquad
 mF_0=\frac{1+a}{2-a}=1+c .
\tag{18}
\]
At \(p=p_0\) both bounds are equalities. For smaller \(p>0\), accept an independent fraction \(p/p_0\) of hits. For larger \(p\), include an appropriate fraction of misses, and on those branches have both parties prepare the same target product basis vector \(|11\rangle\), with fidelity \(1/m\). In the latter case \(p(mF-1)=p_0 c=(2a-1)/(d-a)\). These protocols attain (4) for every allowable \(p\) using just the stated messages and local randomness.

The distinction from a fixed projective partition into pair planes is material: the POVM covers every coordinate pair, including when \(d\) is odd. At \(a=1,d=3\) its exact perfect-ebit probability is \(1/2\), rather than the \(1/3\) of a single predetermined two-dimensional projection.

## 4. One-way shared-herald protocol: the square-root bound

A one-way protocol with a success flag known to Alice without feedback can be written, after refining her accepted local instrument into Kraus operators \(A\), as a sum of branches of the form
\[
 (A\otimes B_r),\qquad \sum_r B_r^* B_r=I_d .
\tag{19}
\]
There may be a different Bob channel for each Alice transcript, with arbitrary private Bob outcomes that are merged in the final state. Earlier Bob actions may be postponed across Alice's local operations; allowing every Alice Kraus label to be communicated cannot harm the upper bound. Thus (19) covers arbitrary one-way protocols in this shared-herald convention.

Fix a nonzero \(A\), apply the diagonalization of Section 2, and normalize \(\sum_i u_i=\|A\|_F^2=1\): both sides of the ensuing conditional bound are homogeneous in this factor. Permute to make \(u_1\) largest. Define
\[
 T_{ji}=\sum_r |(B_r)_{ji}|^2,\quad \sum_j T_{ji}=1
        \quad (i\text{ an original input column}).
\tag{20}
\]
Rows and columns outside their original dimensions are zero as above. Since \(\rho_a\) has maximally mixed local marginal, the probability of this Alice outcome before Bob's channel is \(1/d\). Directly \(\sum_rP_r=d,\ \sum_rS_r=1\) by (19), so the unnormalized denominator in (9) is \(d-a\).

We bound the numerator \(\Delta_{\rm tot}=\sum_r\Delta_r\). As \(D_{0,r}=\sum_{j,i}(1-u_j)|(B_r)_{ji}|^2\), and by Cauchy–Schwarz in \(r\) for each offdiagonal pair, we obtain
\[
\begin{aligned}
 \Delta_{\rm tot}\le
  -d v +\sum_i(u_i-u_1)T_{ii}
  +\sum_{i<j} \big[
    (a u_i+u_j-u_1)T_{ji}
    +(a u_j+u_i-u_1)T_{ij}\\
   \hspace{42mm}
      +2a\sqrt{u_i u_j T_{ji}T_{ij}}\big],
 \qquad v=1-u_1 .
\end{aligned}
\tag{21}
\]
For each input column, \(-v\) is the baseline cost of sending that column to row 1. This accounts also for columns or rows beyond one of the original dimensions; the zero padding introduces no spurious positive terms. Cauchy–Schwarz is used only when \(a\ge0\), which holds for all the nonseparable inputs under consideration.

First suppose \(u_1\ge1/2\), so \(u_i+u_j\le v\le u_1\) whenever \(i,j>1\). A pair \(i,j>1\) with \(x=T_{ji}, y=T_{ij}\) has contribution at most
\[
\begin{aligned}
 a(u_i x+u_j y+2\sqrt{u_i u_jxy})
                      +(u_j-u_1)x+(u_i-u_1)y
 &\le (2a-1)(u_i x+u_j y)
       +(u_i+u_j-u_1)(x+y)\\
 &\le a(u_i x+u_j y).
\end{aligned}
\tag{22}
\]
Here \(2\sqrt{u_i u_jxy}\le u_i x+u_j y\) and \(a\le1\). In the optimization of the right side of (21), move each such column mass \(T_{ji}\) or \(T_{ij}\) to row 1 in its own column. This removes that non-star pair and increases the linear star contribution by \(a(u_i x+u_j y)\); its star square-root term cannot decrease. Also move any diagonal assignment \(T_{ii}, i>1\), or assignment to an unused non-star row, to row 1: its removed coefficient is nonpositive or the same argument (22) with the appropriate zero factor applies. Consequently the right side of (21) is bounded by its supremum with **every original input column except 1 sent entirely to row 1**. This is only an optimization of a scalar upper bound; we need not assert that each intermediate set of assignments is realized by the same Kraus operators.

In the reduced scalar optimization let \(t=\sum_{j>1}T_{j1}\in[0,1]\). The only nontrivial star terms, together with the baseline, have value at most
\[
\begin{aligned}
 -dv+\sum_{j>1}[(a-1)u_1+u_j]T_{j1}
       +a v+2a\sqrt{u_1}\sum_{j>1}\sqrt{u_j T_{j1}}
 &\le [(a-1)u_1+v]t +2a\sqrt{u_1 v t}+(a-d)v .
\end{aligned}
\tag{23}
\]
The linear estimate uses \(u_j\le v\), and the last mixed estimate is Cauchy–Schwarz. All these bounds can be tight at rank two. Since \(u_1+v=1\), the last expression is the quadratic form of the unit vector \((\sqrt{u_1},\sqrt v)\) in
\[
 M(t)=
 \begin{pmatrix}
  -(1-a)t & a\sqrt t\\
  a\sqrt t & t+a-d
 \end{pmatrix}.
\tag{24}
\]
Its largest eigenvalue is maximized, after clipping at zero, at \(t=1\). In fact for any \(\lambda>0\), both diagonal entries of \(M(t)\) are at most zero for \(0\le t\le1,\ d\ge2\). Its characteristic determinant
\[
 g_\lambda(t)=(\lambda+(1-a)t)(\lambda+d-a-t)-a^2t
\tag{25}
\]
is concave in \(t\), since its quadratic coefficient is \(-(1-a)\le0\), and \(g_\lambda(0)>0\). If \(M(t)\) has largest eigenvalue at least \(\lambda\), then \(g_\lambda(t)\le0\) (the other eigenvalue is nonpositive), so by concavity \(g_\lambda(1)\le0\). Thus \(M(1)\) has eigenvalue at least \(\lambda\). Its top eigenvalue is
\[
 \lambda_*=a-\frac d2+\frac12\sqrt{(d-2)^2+4a^2}.
\tag{26}
\]

It remains to check \(u_1<1/2\), an issue absent for a rank-two filter but essential for arbitrary target dimension. Using (10), \(\sum_r(R_r+S_r)\le2\sum_r S_r=2\), and \(D_{0,{\rm tot}}\ge d(1-u_1)\), we get
\[
 \Delta_{\rm tot}\le2a-d(1-u_1)<2a-d/2 .
\tag{27}
\]
For \(d\ge4\) the last upper bound is nonpositive. For \(d=3\) it is smaller than \(\lambda_*\), since
\[
 \lambda_*-(2a-3/2)=\tfrac12\sqrt{1+4a^2}-a>0.
\]
For \(d=2\) the case \(u_1<1/2\) is impossible because \(A\) has rank at most two. Equations (23)–(27) prove the upper bound \(\Delta_{\rm tot}\le(\lambda_*)_+\) for arbitrary rectangular filters. Rescaling the original \(A\) and dividing by the branch probability gives the same conditional value \((\lambda_*)_+/(d-a)\), hence also for their mixture. This proves the upper half of (3).

For attainment when \(\lambda_*>0\), choose a nonnegative unit top eigenvector \((\sqrt u,\sqrt v)\) of \(M(1)\). Its first coordinate can be chosen at least the second because the first diagonal entry exceeds the second by \(d-2\ge0\), and the offdiagonal entry is nonnegative. For each ordered pair \(i\ne j\), Alice uses the Kraus
\[
 A_{ij}=(d-1)^{-1/2}
            \big[\sqrt u\,|1\rangle\langle i|
                     +\sqrt v\,|2\rangle\langle j|\big].
\tag{28}
\]
The effects sum to the identity because \(u+v=1\). Announcing the ordered pair, Bob applies a channel whose first Kraus maps \(|i\rangle\mapsto|2\rangle,\ |j\rangle\mapsto-|1\rangle\), zero otherwise; each outside input coordinate is mapped by a separate Kraus into \(|1\rangle\). These Kraus operators form a trace-preserving channel. The relative sign makes the two terms of the antisymmetric contraction in (11) add. Every Alice outcome has the same normalized fidelity, attaining all bounds (21),(23) at \(t=1\). If \(\lambda_*\le0\), a product target attains the clipped value. Alice's independent thinning and announcement realizes any desired exact \(p\); no feedback from Bob is necessary.

The criterion \(\lambda_*>0\) is equivalently
\[
 a^2>(1-a)(d-1-a)\quad\Longleftrightarrow\quad a>(d-1)/d,
\]
by the determinant of \(M(1)\). It concerns the fidelity of a single output from one input copy. It is not the threshold for positive asymptotic one-way distillable entanglement.

## 5. Twirled CP instruments: complete PPT, DNE, and merely cone-preserving

Let \(\tau_m=(I-\Phi_m)/(m^2-1)\). The shared-randomness input twirl by \(U\otimes U\) and output twirl by \(W\otimes\overline W\) preserve the input and its target fidelity. They are local mixtures of unitaries; both the maps and adjoints preserve the separable cone, and the partial-transpose conjugated maps are CP. Thus they preserve every operational class used in this section. After both twirls the success branch has the form
\[
 \Lambda_s(Z)=\sum_{\sigma=\pm}\operatorname{tr}(P_\sigma Z)
              \big[f_\sigma\Phi_m+(p_\sigma-f_\sigma)\tau_m\big],
 \quad 0\le f_\sigma\le p_\sigma\le1 .
\tag{29}
\]
The coefficients are the success probability and unnormalized fidelity respectively for the normalized symmetric and antisymmetric input states. Conversely all such choices define a CP trace-nonincreasing map, by its explicit measure-and-prepare representation (not necessarily a local representation).

Introduce
\[
 y_\sigma=m f_\sigma-p_\sigma,\qquad
 -p_\sigma\le y_\sigma\le(m-1)p_\sigma .
\tag{30}
\]
The observed success and excess numerator are
\[
 p=\pi_+p_++\pi_-p_-,\qquad
 z=p(mF-1)=\pi_+ y_++\pi_-y_- .
\tag{31}
\]

### 5.1 Complete PPT instruments

Let \(\Gamma\) denote partial transpose on Bob. The Choi operator of (29) is
\[
 \sum_{\sigma=\pm}P_\sigma^T\otimes
                (f_\sigma\Phi_m+(p_\sigma-f_\sigma)\tau_m)
\]
up to the fixed tensor permutation separating the input and output spaces. Its partial transpose on Bob's input and output factors is diagonal on the products of the input \(\Phi_d\) sector and its orthogonal complement and the output swap-symmetric and antisymmetric sectors:
\[
 P_\pm^\Gamma=(I\pm d\Phi_d)/2,\qquad
 \Phi_m^\Gamma=V_m/m,\qquad
 \tau_m^\Gamma=(I-V_m/m)/(m^2-1).
\]
On output swap sign \(+1\) the corresponding eigenvalue of the output combination is \((2p_\sigma+y_\sigma)/(m(m+1))\); on swap sign \(-1\) it is \(-y_\sigma/(m(m-1))\). Positive semidefiniteness of the partially transposed Choi operator therefore gives exactly
\[
\begin{aligned}
 y_++y_-&\le0,\\
 (d+1)y_+-(d-1)y_-&\le0,\\
 (d+1)(2p_++y_+)-(d-1)(2p_-+y_-)&\ge0 .
\end{aligned}
\tag{32}
\]
The remaining sign combination is nonnegative by \(2p_\sigma+y_\sigma\ge p_\sigma\ge0\).

The success and failure trace effects must be PPT, since taking an output trace of a complete-PPT-preserving branch leaves a positive functional under partial transpose. Writing
\[
 s=(d+1)p_+-(d-1)p_- ,
\]
this is precisely \(0\le s\le2\): the success effect is \(p_+P_++p_-P_-\), and the failure effect is its complement. Conversely for a success branch satisfying (30),(32) and \(0\le s\le2\), complete it with the failure map
\[
 \Lambda_f(Z)=\operatorname{tr}[(I-p_+P_+-p_-P_-)Z]\,\omega_m ,
\]
where \(\omega_m\) is any fixed isotropic separable density operator. This map is CP and its partial-transpose conjugate is CP because its positive effect and output are PPT. Success and failure sum to a trace-preserving map. Thus these constraints are both necessary and sufficient for a complete-PPT-preserving binary instrument.

### 5.2 NE, PPT-cone-preserving and DNE instruments

A separable Werner density operator has antisymmetric weight in \([0,1/2]\), and conversely every Werner operator with such a normalized weight is separable. This follows by twirling product pure states: their swap expectation ranges from zero to one, and their antisymmetric weight is half of one minus this expectation. Necessity follows from nonnegative swap expectation on every separable operator. By \(P_\pm^\Gamma\) the same condition is also precisely PPT. Likewise an isotropic density operator is separable iff its \(\Phi_m\) overlap is at most \(1/m\), and the same criterion is PPT; separability of the whole interval follows by twirling product pure states with overlap ranging from zero to \(1/m\).

It follows that the success map (29) is NE iff
\[
 y_+\le0,\qquad y_++y_-\le0 ,
\tag{33}
\]
checking the endpoints of the incoming separable Werner weight interval. The same holds for a merely PPT-cone-preserving map. The failure map can be any fixed separable output with the complementary effect; for NE and PPT-cone-preserving operations no constraint on the adjoint or partial-transpose complete positivity is required. Thus (30),(33) are exact for these instrument classes.

For DNE require additionally the adjoint map to preserve the separable positive cone. Twirling the output test, it suffices to consider isotropic separable operators with normalized \(\Phi_m\) overlap 0 or \(1/m\). At overlap zero the adjoint's Werner coefficients are proportional to \(p_\sigma-f_\sigma=((m-1)p_\sigma-y_\sigma)/m\); at overlap \(1/m\) they are proportional to \(2p_\sigma+y_\sigma\). A positive Werner effect \(x_+P_++x_-P_-\) is separable iff \((d+1)x_+-(d-1)x_-\ge0\). The two adjoint conditions are therefore
\[
\begin{aligned}
 (d+1)((m-1)p_+-y_+)-(d-1)((m-1)p_--y_-)&\ge0,\\
 (d+1)(2p_++y_+)-(d-1)(2p_-+y_-)&\ge0 .
\end{aligned}
\tag{34}
\]
Also \(s\le2\) is necessary for the failure effect by applying its adjoint to the identity, which is separable. The success adjoint similarly implies \(s\ge0\). Conversely whenever (30),(33),(34) hold and \(0\le s\le2\), the same fixed separable-output failure map above is DNE because its effect is now separable. These are exact linear constraints. No equivalence of complete PPT and DNE operations in general is claimed.

### 5.3 Optimizing all these linear constraints

If \(a\le1/d\), \(z\le0\) by (33) for NE and hence for every class. A product output attains zero. Suppose henceforth \(a>1/d\), so \(\delta>0\). The formulas below give strictly positive \(z\) for each \(p>0\); by this observation it suffices to optimize over candidates with positive \(z\), which necessarily have \(y_->0\), \(y_+<0\). Write \(y_-=b>0,\ y_+=-c'\). The first of (32) or (33) implies \(c'\ge b\). For complete PPT, replacing \(c'\) by \(b\) at fixed probabilities can only increase the objective; it preserves (30) and (32) since the minus-sign inequality on the input \(\Phi_d\) sector remains automatic, and the plus-sign inequality becomes easier. For NE, the same replacement preserves feasibility. In DNE the replacement makes the first inequality of (34) potentially harder, but this first inequality is automatic after the replacement because its left side is \((m-1)s+2db\ge0\); the second inequality only becomes easier. Hence it suffices in all cases to take
\[
 y_- =b,\quad y_+=-b,\qquad z=\delta b .
\tag{35}
\]

For NE and PPT-cone-preserving instruments the full condition becomes \(0\le b,\ b\le p_+\le1,\ b/(m-1)\le p_-\le1\). At fixed \(p\), solving this elementary interval condition gives \(b\le1\) and \(p\ge b(\pi_++\pi_-/(m-1))\). Conversely these are sufficient: choose the lower endpoint probabilities and move them linearly toward \((1,1)\) to realize any higher \(p\le1\) while keeping \(b\) fixed. This proves \(b_N\).

For both complete PPT and DNE, inserting (35) into (32) or (34) gives exactly
\[
 0\le b,\quad d b\le s\le2,\qquad
 b\le p_+\le1,\quad b/(m-1)\le p_-\le1 .
\tag{36}
\]
Indeed the first inequality of (34) is automatic as just noted, and (32)'s second inequality is automatic. Thus the two different classes reduce to the same problem. Solving the two linear equations for success probability and \(s\) gives
\[
 p_-=\frac{(d-a)p-(1-a)s/2}{d-1},\qquad
 p_+=\frac{(d-a)p+(1+a)s/2}{d+1}.
\tag{37}
\]
If \(a<1\), all the constraints on \(s\) are
\[
\begin{aligned}
 \max\bigg\{db,0,\frac{2[(d+1)b-(d-a)p]}{1+a},
                    \frac{2[(d-a)p-(d-1)]}{1-a}\bigg\}
 \ \le s\\
 \le \min\bigg\{2,\frac{2[(d+1)-(d-a)p]}{1+a},
                 \frac{2[(d-a)p-(d-1)b/(m-1)]}{1-a}\bigg\}.
\end{aligned}
\tag{38}
\]
As \(p\le1\), the middle upper bound is at least 2, and the last lower bound is at most 2. Comparing the two nonconstant lower bounds \(db\) and \(2[(d+1)b-(d-a)p]/(1+a)\) to the upper bound 2 gives the first two entries of \(b_C\) in (5). Comparing them to the last upper bound gives the third and fourth entries exactly. The remaining comparisons follow from these inequalities, \(b\ge0\) and \(b\le2/d\le1\le m-1\). In detail the lower bound zero is already covered by \(db\ge0\), and the last lower bound compared to the last upper bound gives only \(b\le m-1\). Thus (38) has a solution iff \(b\le b_C(p)\).

If \(a=1\), then \(p_-=p\) and \(p_+=((d-1)p+s)/(d+1)\). The constraints reduce to
\[
 b\le(m-1)p,\quad
 \max\{db,(d+1)b-(d-1)p,0\}\le s\le2 .
\]
(The \(p_+\le1\) bound follows since \(p\le1,s\le2\).) This is exactly the limiting \(b_C(p)\) in (5), without division by \(1-a\). All endpoint cases are therefore included.

For each optimum take \(b=b_C(p)\), sample \(s\) anywhere within the closed interval (38) or its just-described \(a=1\) version, use (37), set \(f_\pm=(p_\pm+y_\pm)/m\) and use (29) with the explicit fixed separable-output failure map. The same success and failure branches satisfy both sets of operational constraints. For NE choose \(b=b_N(p)\) and the interval probabilities described above. Inserting in (31) proves (6) with actual CP maps. At \(a=1,m=2\), (5) simplifies to \(b_C(p)=\min\{p,2/d\}\) (the second entry never lowers this minimum), giving (7).

## 6. Optimal expected entanglement among exact pure-output branches

Let \(a=1\). The range of \(\rho_1\) is the full antisymmetric subspace of \(\mathbb C^d\otimes\mathbb C^d\). If a branch with refined product Kraus \(A\otimes B\) has a pure entangled output, this entire subspace is mapped into the same pure-state line; this follows from positivity and the full support of \(\rho_1\) on that subspace. At least one decomposable wedge \(v\wedge w=v\otimes w-w\otimes v\) has nonzero image, since such vectors span the subspace. The image tensor has rank at most two, so any nonproduct pure output has Schmidt rank exactly two.

In fact both local image ranks of a nonzero entangled branch are exactly two. Pick \(v,w\) whose image is entangled; \(Av,Aw\) and \(Bv,Bw\) are each linearly independent and span the corresponding local support planes of the common pure target. For any \(z\), project the image of \(z\wedge v\) onto the orthogonal complement of the first local target plane. The contribution from \(Av\) vanishes, leaving the tensor of the complementary part of \(Az\) with \(Bv\), which must be zero. Since \(Bv\ne0\), the image of \(A\) is in its target plane. Exchanging parties proves the corresponding assertion for \(B\). Moreover if \(z\in\ker A\) but \(Bz\ne0\), choose \(w\) with \(Aw\ne0\). The image of \(z\wedge w\) is then a nonzero product tensor, impossible for the entangled line. Hence \(\ker A\subseteq\ker B\) and conversely; the two input support planes coincide.

On this common two-plane let \(E=A^*A,\ G=B^*B\) be the two positive definite \(2\times2\) restrictions. The probability of the product Kraus branch is
\[
 p_K=(\operatorname{tr}E\,\operatorname{tr}G-\operatorname{tr}EG)/[d(d-1)].
\]
The image of the antisymmetric line has coefficient matrix \(A J B^T\) with \(J=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)\) after orthonormal coordinates. Its squared Frobenius norm is the numerator of \(p_K\). The concurrence of a normalized rank-two pure state is twice the product of its Schmidt amplitudes, so
\[
 p_K\, C_K=
      \frac{2\sqrt{\det E\,\det G}}{d(d-1)}
      \le \frac{\operatorname{tr}EG}{d(d-1)}
\tag{39}
\]
by the arithmetic–geometric mean inequality on the positive eigenvalues of \(E^{1/2}G E^{1/2}\). Product outputs have concurrence zero. If a reported success branch has several product Kraus operators, pureness ensures that each nonzero refined output lies on that same line and its probabilities add.

For a pure state of Schmidt rank two having concurrence \(C\in[0,1]\), its entanglement entropy in bits is at most \(C\). One direct scalar verification is \(E(C)=h_2((1-\sqrt{1-C^2})/2)\), a convex function of \(C\) with endpoints \(E(0)=0,E(1)=1\). For \(0<C<1\) and \(r=\sqrt{1-C^2}\), its second derivative is \((\operatorname{artanh}(r)-r)/(r^3\ln2)\ge0\). Thus \(E(C)\le C\). Summing (39) and using the swap trace identity from (16), including discarded failures, proves
\[
 \sum_{\rm pure\ output\ }\Pr(\text{output}) E(\text{output})
 \ \le\sum p_K C_K \ \le \frac{1}{d-1}.
\tag{40}
\]
The rank-two projection protocol of Section 3 at \(a=1\) attains this value by exact ebits or discarded misses. This proves Theorem 3.

## 7. Operational consequences and limitations

1. **Three different useful-fidelity thresholds.** Completely PPT, DNE and the two cone-only classes can exceed \(1/m\) exactly for \(a>1/d\). Two-way LOCC or SEP can do so exactly for \(a>1/2\), the known Werner one-copy threshold. One-way shared-herald LOCC requires \(a>(d-1)/d\). The final two conditions concern different allowed communication or postselection, rather than conflicting definitions of conventional one-copy distillability.
2. **Exact one-shot antisymmetric yield.** For \(d\ge3\) the exact one-copy pure-output result distinguishes complete PPT from all SEP instruments, and distinguishes deterministic one-way from two-way LOCC. It supplies the elementary achievable asymptotic lower bound \(E_D(\rho_1)\ge1/(d-1)\) by independent applications and the law of large numbers; for \(d=3\) this is \(1/2\). This lower protocol uses overlapping pair POVMs. We do not claim it is historically the first such lower bound. Rains's asymptotic PPT rate \(\log_2(1+2/d)\) remains a general upper bound, and the one-copy converse (40) does **not** bound arbitrary collective LOCC pure outputs or approximate asymptotic distillation.
3. **Nonlocal operation levels are formal resource models.** The equality of certain frontiers is specific to single-copy Werner inputs with maximally entangled targets. It does not imply physical implementability of cPPT, DNE, or cone-only operations by LOCC, nor equality of their many-copy or channel capacities. In particular the one-way theorem explicitly does not allow Bob to herald his projection and send a feedback bit: doing so would implement the two-way protocol and generally violate (3).
4. **At-least versus exact success.** Each expression gives the optimum at *exactly* \(p\). The right sides are nonincreasing in \(p\), as follows immediately by dividing the minima of affine expressions by \(p\). Therefore the same formula gives the optimum when success at least \(p\) is required.

## 8. One-use coding consequence for Werner–Holevo channels

Consider the channel
\[
 {\cal W}_a(X)=\frac{(\operatorname{tr}X) I_d-a X^T}{d-a}.
\tag{41}
\]
Its normalized Choi state is \(\rho_a\), and it is completely positive and trace preserving for the full interval in (1). By direct substitution,
\({\cal W}_a(UXU^\ast)=\overline U{\cal W}_a(X)U^T\) for every unitary \(U\). Thus it can be simulated exactly by forward-only teleportation over its own Choi state, by the standard covariance argument [11,12].

**Corollary 4 (exact heralded one-use quantum coding).** Fix an input/output message dimension \(m\ge2\), one use of (41), and no preshared entanglement. Permit either forward-only LOCC (with the accepted flag shared and determined at the sender before requiring any return message) or two-way LOCC, in addition to that one quantum channel use. Require that the effective successful map on the message be \(p{\cal T}\), where \(p>0\) is independent of the input and \({\cal T}\) is a CPTP channel from the message to the receiver. Then the largest entanglement fidelity of \({\cal T}\) with the identity channel is exactly \(F_{\cal C}(p)\) in (3) or (4), respectively. Moreover the minimum conditional normalized diamond error satisfies the exact identity
\[
 \boxed{\inf_{\cal T}\frac12\|{\cal T}-\operatorname{id}_m\|_\diamond
     =1-F_{\cal C}(p).}
\tag{42}
\]

For the upper bound on fidelity, substitute the forward-only own-Choi simulation of (41) into any such one-use protocol. Send half a locally prepared maximally entangled \(m\)-level state as the message and retain the other half at Alice. The resulting LOCC instrument from the one Werner resource has the same communication direction and flag, and exactly the coding entanglement fidelity and success probability. Theorems 1–2 imply the claimed LOCC fidelity upper bounds (here only the LOCC classes of Theorem 1 are needed). The Bell probe also implies that the normalized diamond error is at least \(1-F\), by testing the output Choi state against \(\Phi_m\).

For attainment, Alice first uses (41) on one half of her locally prepared maximally entangled \(d\)-level state, obtaining precisely the shared resource \(\rho_a\). Run the corresponding optimal heralded distillation instrument constructed in Theorem 1, with its shared success flag, independently of the actual message. Conditional on acceptance, isotropically twirl the obtained state to
\[
 F\Phi_m+(1-F)\frac{I-\Phi_m}{m^2-1}
\]
using shared classical randomness and coordinated local unitaries. Standard \(m\)-dimensional Bell teleportation using this twirled state realizes the conditional channel as a mixture of generalized Weyl conjugations, with identity weight \(F=F_{\cal C}(p)\) and equal weights on the remaining \(m^2-1\) conjugations. These weights follow from the Bell basis diagonalization of the twirled resource. The normalized diamond difference from identity is at most \(1-F\) by the triangle inequality and the fact that the difference of two channels has diamond norm at most 2. Its output on the Bell probe has trace distance exactly \(1-F\), proving equality. The success flag was determined before touching the message, so its probability is input-independent. The protocol uses only forward communication for the one-way optimum, and ordinary two-way LOCC for the second optimum.

This operational consequence uses the classical channel–Choi simulation and coding/distillation relationship of Leung–Matthews [11] rather than asserting it as new. The new numerical frontiers follow by inserting our exact one-copy Werner LOCC values, including every input-independent success probability. We do not identify an arbitrary cone-preserving communication code with its state manipulation analogue, since its operational composition with local quantum ancillas would require separate justification.

## 9. References and scope

[1] R. F. Werner, *Quantum states with Einstein-Podolsky-Rosen correlations admitting a hidden-variable model*, Phys. Rev. A 40 (1989), 4277. Werner symmetry and separability are classical. The conventional \(a>1/2\) one-copy distillability threshold is also classical (D. P. DiVincenzo et al., *Evidence for bound entangled states with negative partial transpose*, Phys. Rev. A 61 (2000), 062312, arXiv:quant-ph/9910026). Our result does not claim these thresholds for the standard two-way class as new.

[2] E. M. Rains, *A semidefinite program for distillable entanglement*, IEEE Trans. Inf. Theory 47 (2001), 2921–2933, https://arxiv.org/abs/quant-ph/0008047 . Actual v2 Theorem 3.1 and §5 are the foundational PPT fidelity SDP and symmetry reduction; actual Corollary 5.6, Eqs. (5.39)–(5.42), gives the deterministic exact antisymmetric one-copy fidelity and exact PPT asymptotic rate. In particular our \(a=1,p=1\) complete-PPT specialization is fully contained there. We derive the full heralding frontier and comparisons across different operation classes, not the first deterministic PPT or asymptotic PPT result.

[3] F. Rozpędek, T. Schiet, L. P. Thinh, D. Elkouss, A. C. Doherty, S. Wehner, *Optimizing practical entanglement distillation*, Phys. Rev. A 97 (2018), 062333, https://arxiv.org/abs/1803.10111 . The paper explicitly formulates the fidelity–success-probability problem and gives numerical semidefinite upper bounds and exact optimality for selected other protocols. Its framework is antecedent; our evaluation is analytic on the entire one-copy Werner family, and the SEP support and one-way communication upper bounds are not a mere PPT relaxation.

[4] B. Regula, K. Fang, X. Wang, M. Gu, *One-shot entanglement distillation beyond local operations and classical communication*, New J. Phys. 21 (2019), 103017, https://arxiv.org/abs/1906.01648 . General one-shot fidelity/entropy optimization and hierarchy of operations, including pure-state conversions and various PPT-preserving relaxations, are antecedent frameworks.

[5] L. Lami, B. Regula, *Distillable entanglement under dually non-entangling operations*, Nat. Commun. 15 (2024), 10150, https://arxiv.org/abs/2307.11008 . The definition of DNE, asymptotic theory and one-shot estimates are antecedent; actual Supplemental §F and Lemma S8/Proposition S9 treat twirled channels and general one-shot functions. Here we explicitly evaluate a branchwise heralded finite-copy Werner-to-isotropic problem and distinguish its exact DNE and NE frontiers. No claim follows about DNE equalities on arbitrary input states or collective copies.

[6] M. Christandl, N. Schuch, A. Winter, *Entanglement of the antisymmetric state*, Commun. Math. Phys. 311 (2012), 397–422, https://arxiv.org/abs/0910.4151 . Historical antisymmetric-state entanglement-cost and distillability questions. The LOCC asymptotic problem is distinct from our exact one-copy result.

[7] A. Kent, *Entangled mixed states and local purification*, Phys. Rev. Lett. 81 (1998), 2839, https://arxiv.org/abs/quant-ph/9805001 . The no-individual-copy fidelity improvement for the familiar two-qubit Werner/Bell setting is an antecedent, reflected in (3)–(4) for \(d=2\) with qubit output. The arbitrary-dimensional and success-probability theorem here covers a larger family and does not claim the qubit statement first.

[8] M. Horodecki et al., *Entanglement distillation by extendible maps*, Quantum Inf. Comput. (2013), https://arxiv.org/abs/1109.1779 . The paper records the conventional one-copy Werner threshold and obtains an exact single-copy fidelity under a distinct, extendible-map relaxation in its §4.1. This is adjacent, not the same operational classes.

[9] M. M. Wilde, *Squashed entanglement, PPT distillation, and the antisymmetric state*, Hexagon 2612.00097v1 (2026), https://hexagonmath.org/pdf/2612.00097v1 . Recent strong finite-error and asymptotic PPT-distillation converses and squashed entanglement results, with Rains's exact asymptotic PPT rate explicitly attributed. These are antecedent bounds, not assertions of the one-copy all-probability LOCC, SEP, or DNE frontier.

[10] Z. He, *Support criteria for deterministic single-copy distillation*, WRS-P010866 v1, 20 Dec 2026, https://worldresearchstate.com/research/papers/WRS-P010866/v/1/paper.pdf . Actual Theorems 1–2 give deterministic exact pure-output support criteria for general classes, including a qubit–qudit problem. This distinct prior does not give the probabilistic full Werner-to-target fidelity frontier or (40).

[11] D. Leung, W. Matthews, *On the power of PPT-preserving and non-signalling codes*, IEEE Trans. Inf. Theory 61 (2015), 4486–4499, https://arxiv.org/abs/1406.7142v2 . Actual Proposition 8, Eqs. (54)–(56) and (62) of §§VI–VII give the deterministic coding versus distillation relationship and own-Choi simulation of generalized Werner–Holevo channels via forward communication. These mechanisms are explicitly antecedent to Corollary 4.

[12] T. P. W. Cope, K. Goodenough, S. Pirandola, *Converse bounds for quantum and private communication over Holevo–Werner channels*, J. Phys. A 51 (2018), 494001, https://arxiv.org/abs/1804.07775 . The standard teleportation simulation of Holevo–Werner channels is antecedent; no claim of novelty for the covariance calculation or isotropic-resource teleportation itself is intended.

[13] F. Verstraete, H. Verschelde, *Optimal teleportation with a mixed state of two qubits*, Phys. Rev. Lett. 90 (2003), 097901, https://arxiv.org/abs/quant-ph/0303007 . The deterministic optimal two-qubit mixed-state teleportation fidelity and one-way LOCC construction are prior; our theorem concerns arbitrary input and target dimensions and the full shared-flag probability tradeoff, rather than first optimal deterministic qubit teleportation.

Current primary-source, own-repository, raw WRS/AIRR title/abstract screening, refreshed at the final freeze against WRS (14,045 records) and AIRR (5,212 records), identified the above related results and recent NPT Werner asymptotic developments, not an exact matching complete single-input-copy probability/fidelity hierarchy with the one-way and SEP optimizers and DNE/cPPT comparisons proved here. Scope is deliberately the finite-resource task of (1)–(2), not the open asymptotic LOCC distillability or NPT bound-entanglement problem.

Independent finite diagnostic: symmetry-reduced LP over the original four variables \((p_+,p_-,y_+,y_-)\), without imposing \(y_+=-y_-\), was compared to (5)–(6) on 1,764 parameter settings, including the antisymmetric endpoint, PPT threshold, several dimensions and exact \(p=1\); largest absolute discrepancy \(8.9\times 10^{-16}\). A separate direct complex-matrix test of 2,160 arbitrary \(A,B\) pairs, varying input/output sizes including rectangular matrices, evaluated full swap-state contractions and (9); relative error below \(9\times10^{-16}\), no violation of (13)–(14). These are diagnostics, not substitutes for the exact proof.

Independent proof checks: three separate cold mathematical reconstructions of Theorems 1–3 passed, including the one-way star optimization, SEP extremal estimates and attainments, the complete-PPT/DNE/PPT-cone elimination, and exact pure-output yield. Corollary 4 independently passed cold review including the shared-flag simulation converse and protocol, with the antecedent channel-simulation source explicitly cited. The standalone diagnostic script and recorded stdout are included as `diagnostic.py` and `diagnostic.txt`; the LP and complex-matrix checks were rerun at final freeze with the recorded values.
