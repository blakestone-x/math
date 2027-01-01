# Two-way communication cannot repair positive definite Schur channel simulation

## Exact arbitrary-dimensional own-Choi simulation under separable operations

Blake Stone — January 1, 2027

## Abstract

For a Schur multiplier channel with an arbitrary positive definite correlation matrix \(C\), we prove an exact classification of deterministic simulation from one copy of its normalized Choi state under arbitrary separable operations. It is possible exactly when the phase-permutation symmetry group of \(C\) is transitive, which is also exactly the condition for forward-only LOCC simulation. Thus unlimited two-way classical communication does not improve the exact own-Choi feasibility for this entire arbitrary-dimensional class. The converse uses partial-transpose trace-norm *equality*, not just monotonicity. For dense matrices it forces every nonzero product Kraus branch to be a full weighted monomial permutation and separately realize the target channel up to a scalar. For arbitrary zero patterns a second exact mechanism applies: the effective coefficients yield a bistochastic CP map fixing the correlation matrix, whose Kraus matrices must commute with it. This makes every used connected component map onto an entire target component and forces phase-permutation isomorphisms. The result strengthens the entire positive definite case of our companion forward-LOCC theorem, which also covers certain singular correlation matrices under a weaker projector-Gram condition.

## 1. Exact problem

Let \(C\) be a Hermitian positive semidefinite matrix of size \(d\) with unit diagonal, and let
\[
 {\cal N}_C(X)=C\odot X,\qquad
 J_C=\frac1d\sum_{j,l}C_{jl}|jj\rangle\langle ll|
\tag{1}
\]
be the Schur channel and its normalized Choi state. Alice holds an actual arbitrary input \(S\) and the first register \(A\) of one copy of \(J_C\); Bob holds \(B\). A deterministic simulation is a bipartite trace-preserving CP operation on \(SA:B\) whose Bob output realizes \({\cal N}_C\) on \(S\) with that fixed resource, including arbitrary input correlations with a reference. No other shared entangled state, quantum communication or use of the target channel is permitted. A separable operation (SEP) has product Kraus operators on the Alice–Bob cut. It includes arbitrary two-way LOCC and forward-only LOCC.

As in the companion [2], define
\[
 G(C)=\{\pi\in\mathfrak S_d:\ \exists\,|\eta_i|=1,\
        C_{ik}=\eta_i\overline{\eta_k}C_{\pi(i)\pi(k)}
                                  \text{ for all }i,k\}.
\tag{2}
\]
It is a finite permutation group. Its transitivity means every coordinate can be moved to every other by some member.

**Theorem 1.** Suppose \(C\succ0\), with arbitrary support zeros. Then the following are equivalent:

1. One copy of \(J_C\) permits exact deterministic simulation of \({\cal N}_C\) by a separable CPTP operation.
2. It permits such simulation by arbitrary two-way LOCC.
3. It permits such simulation by forward-only LOCC.
4. \(G(C)\) is transitive.

Moreover, when every off-diagonal entry of \(C\) is nonzero, in any deterministic SEP simulator, after discarding Alice's final quantum output and refining product Kraus operators, every nonzero product branch has a full permutation structure: the insertion on the input is a scalar times a monomial unitary, the associated Bob matrix is a scalar times a monomial unitary implementing the inverse permutation, and their phases certify (2). Each such branch induces a nonnegative scalar multiple of the exact target channel. The scalars sum to one.

The proof of branch rigidity in §§3–5 uses the additional dense-support assumption. We then prove the full positive definite classification, including arbitrary zero patterns, by a separate fixed-point argument in §6. We do not infer SEP necessity for singular \(C\). The initial forward-LOCC classification [2] covers certain singular matrices through a weaker Gram condition. We also do not equate SEP with completely PPT-preserving operations.

## 2. Product Kraus representation and two constraints

Let a deterministic SEP simulator be given. Discard Alice's final system, refining its local Kraus outputs in an orthonormal basis. The resulting CPTP map from \(SA:B\) to Bob's simulated output has product Kraus operators
\[
 \langle m_x|_{SA}\otimes B_x .
\]
Local auxiliary systems and any classical communication records have been included or discarded in this product Kraus representation. Define insertion matrices \(A_x\in M_d\) by the convention
\[
 |m_x\rangle=\sqrt d\sum_{i,j}\overline{(A_x)_{ji}}
                                     |i\rangle_S|j\rangle_A .
\tag{3}
\]
The Bell resource identity
\((\langle m_x|\otimes I)(z\otimes|\phi_d\rangle)=A_x z\), where \(|\phi_d\rangle=d^{-1/2}\sum_i|ii\rangle\), gives the effective success-free simulation identity
\[
 \sum_x B_x\,{\cal N}_C(A_x X A_x^\ast)\,B_x^\ast
                   ={\cal N}_C(X)
                    \qquad\text{for all }X .
\tag{4}
\]
In particular for basis input \(e_i\) the positive sum on the left has range on the output line \(\mathbb C e_i\).

The global operation is trace preserving on the full input space, not just on the promised resource. Thus
\[
 \sum_x |m_x\rangle\langle m_x|\otimes B_x^\ast B_x=I_{SAB}.
\tag{5}
\]
On the product basis vectors \(|i\rangle_S|j\rangle_A|l\rangle_B\) this gives the exact joint identity
\[
 \sum_x |(A_x)_{ji}|^2\,\|B_x e_l\|^2=1/d
                \qquad\text{for every }i,j,l .
\tag{6}
\]
We will use this joint trace test; an Alice-only POVM completeness or trace-preserving Bob correction conditional on her outcome would not be justified here.

There is a second CPTP map, from the shared \(A:B\) state to the reference \(R\) and Bob, obtained by feeding half of a locally prepared \(\Phi_d\) on \(R:S\) as input. Its product Kraus family is \(A_x^T\otimes B_x\): directly expand the local Bell vector and (3). This map is a deterministic SEP map on **arbitrary** shared input states, since it is the restriction of the original CPTP operation with an added normalized local ancilla. By exactness on the given resource it maps \(J_C\) to itself.

Put \(K=J_C^\Gamma\), partial transpose on Bob, with positive and negative parts \(K_+,K_-\ge0\). Conjugating this latter CPTP map by partial transpose gives a CPTP map
\[
 {\cal L}(Y)=\sum_x M_x Y M_x^\ast,
 \qquad M_x=A_x^T\otimes\overline {B_x},
 \qquad {\cal L}(K)=K .
\tag{7}
\]
The positive operators \({\cal L}(K_+)\), \({\cal L}(K_-)\) are therefore the *same* positive and negative parts of \(K\). To see this, their trace sum equals \(\operatorname{tr}(K_++K_-)=\|K\|_1\) by trace preservation. Their difference is \(K\). Equality in the trace-norm triangle bound for the difference of positive operators implies their supports are orthogonal. For example testing the positive spectral projection of the difference attains the trace of the first operator only when it contains its support and annihilates the second. Thus the two operators form the unique Jordan decomposition, proving the assertion. Since each is a positive sum of the corresponding branch terms, each term has support inside the indicated global support. In particular
\[
 M_x\bigl(\operatorname{Ran}K_-\bigr)
                         \subset\operatorname{Ran}K_-
                    \quad\text{for every }x .
\tag{8}
\]
Likewise the positive spectral support maps into itself. Here \(\operatorname{Ran}(M_x K_- M_x^\ast)=M_x(\operatorname{Ran}K_-)\), by taking the square root of \(K_-\).

No nonzero product vector can belong to \(\operatorname{Ran}K_-\): the partial transpose of a positive operator is block-positive, and every nonzero vector in the strictly negative spectral subspace has negative expectation. This elementary observation will force nonzero Alice rows and Bob columns to coincide. It is important that (8) is a rigidity statement for the *particular* fixed shared state; mere monotonicity of negativity would not suffice.

We may use a finite Kraus representation for the separable CPTP map in finite dimension, since its Choi operator is a finite conic combination of product rank-one Choi vectors (e.g. from compact convex generation of the separable positive cone, normalizing each nonzero term and using Carathéodory's theorem). Zero product Kraus operators can be omitted. Thus all sums below are finite, or equivalently the same positive-sum argument applies to a countable refinement.

## 3. Dense case: pair directions force matching support and one output label per coordinate

Throughout §§3–5 assume every off-diagonal entry of \(C\) is nonzero. We prove the stronger branch rigidity in this case. Section 6 handles the full positive definite case without this assumption.

From (1) the partial transpose is
\[
 K=d^{-1}\sum_{j,l} C_{jl}|j l\rangle\langle l j| .
\]
On each \(|jj\rangle\) it is positive. For distinct \(j,l\), write \(C_{jl}=c_{jl}e^{\mathrm i\theta_{jl}}\), where \(c_{jl}>0\) by the dense hypothesis and \(c_{jl}=c_{lj}\). Its negative line in the pair plane is
\[
 \mathbb C\bigl(|j l\rangle-e^{-\mathrm i\theta_{jl}}|l j\rangle\bigr).
\tag{9}
\]
The two eigenvalues of that block are \(\pm c_{jl}/d\), and (9) follows by immediate multiplication. The entire negative subspace is the orthogonal sum of these lines over unordered pairs and has zero coefficient on every \(|ii\rangle\).

Fix a nonzero product branch \(A=A_x\), \(B=B_x\). Since a nonzero product branch has both matrices nonzero, suppose row \(j\) of \(A\) is nonzero but \(B e_j=0\). Choose an \(l\) with \(B e_l\ne0\); necessarily \(j\ne l\). Its negative vector (9) is mapped by \(A^T\otimes\overline B\) to
\[
 (A^T e_j)\otimes \overline B e_l ,
\]
a nonzero product vector, contradicting (8). Conversely, if \(B e_j\ne0\) but row \(j\) of \(A\) is zero, pick any nonzero row \(l\) of \(A\) and use the other term of the same pair vector, with the same contradiction. Thus the nonzero row support of \(A\) equals exactly the nonzero column support of \(B\), denoted \(S_x\). It is nonempty. The dense \(C\) assumption is used here for every pair of distinct coordinates, not just a pathwise graph condition.

Now exactness (4) on basis input \(e_i\) implies that for every \(j\) with \(A_{ji}\ne0\), the column \(B e_j\) lies in the line \(\mathbb C e_i\), with zero allowed. Indeed \({\cal N}_C(Ae_i (Ae_i)^\ast)=D_i C D_i^\ast\) for \(D_i=\operatorname{diag}(Ae_i)\); since \(C\succ0\), its range is precisely the coordinate span of the nonzero entries of \(Ae_i\). After conjugating by \(B\), its range lies in \(\mathbb C e_i\) by positivity of the exact output sum. In the common support \(S_x\) the column \(B e_j\) is not zero. Therefore every row \(j\in S_x\) of \(A\) has exactly one nonzero entry, and \(B e_j\) is a nonzero multiple of the corresponding basis vector. Write
\[
 A_{j,f_x(j)}=a_{xj}\ne0,\qquad
 B e_j=b_{xj} e_{f_x(j)},\quad b_{xj}\ne0\quad (j\in S_x).
\tag{10}
\]
So far \(f_x:S_x\to\{1,\ldots,d\}\) is an arbitrary function, not assumed injective. There could a priori be collisions or missing output labels. We will rule both out using global trace preservation.

## 4. Pair-line alignment, including colliding labels

Continue fixing a branch \(x\). For distinct used coordinates \(j,l\in S_x\), put \(i=f_x(j)\), \(k=f_x(l)\). Under the conjugated product Kraus in (7), the negative vector (9) becomes
\[
 a_{xj}\overline{b_{xl}}\,|i k\rangle
      -e^{-\mathrm i\theta_{jl}}
          a_{xl}\overline{b_{xj}}\,|k i\rangle .
\tag{11}
\]
If \(i\ne k\), its image belongs to the unique negative line of that pair plane, by (8) and the direct pair decomposition of \(K\). Both coefficients are nonzero, so equality of the relative coefficients gives
\[
 \frac{e^{-\mathrm i\theta_{jl}}
                a_{xl}\overline{b_{xj}}}
      {a_{xj}\overline{b_{xl}}}=e^{-\mathrm i\theta_{ik}} .
\tag{12}
\]
If \(i=k\), the target vector is on the positive diagonal line, so by (8) it must vanish. In that case the ratio in (12) is instead exactly 1; interpret \(\theta_{ii}=0\), consistent with \(C_{ii}=1\). In particular, **in both cases**
\[
 |a_{xj}b_{xl}|=|a_{xl}b_{xj}| .
\tag{13}
\]
The ratio \(|a_{xj}|/|b_{xj}|\) is a single positive constant over all \(j\in S_x\); for a singleton support this remains true by definition.

Let \(w_{xj}=|a_{xj}b_{xj}|\) when \(j\in S_x\) and \(w_{xj}=0\) otherwise. For any distinct used pair, rearranging (12) shows that
\[
 C_{jl}\,a_{xj} b_{xj}\,
                 \overline{a_{xl}b_{xl}}
     =e^{\mathrm i\theta_{ik}}\, |C_{jl}|\, w_{xj}w_{xl} ,
       \qquad i=f_x(j),\ k=f_x(l),
\tag{14}
\]
with the stipulated phase \(1\) if the output labels collide. One can see the phase explicitly by multiplying the rearranged (12) by \(b_{xj}\overline{a_{xl}}\): it gives the phase \(e^{\mathrm i(\theta_{ik}-\theta_{jl})}\) times a positive quantity \(|a_{xl}|^2|b_{xj}|^2=w_{xj}w_{xl}\), by (13). Multiplying by \(C_{jl}\) yields (14). The same identity for \(j=l\) is immediate on the diagonal, so it holds for all used pairs. These exact phase-alignments exclude cancellations across different accepted product branches.

The joint trace constraint (6) also simplifies. If \(A_{ji}\ne0\) and \(B e_l\ne0\) then \(j,l\in S_x\), \(i=f_x(j)\), and (13) gives \(|A_{ji}|^2\|B e_l\|^2=w_{xj}w_{xl}\). Therefore (6), first for a fixed \(i\) and then summed over \(i\), implies
\[
 \sum_{x:\,j\in S_x,\ f_x(j)=i}w_{xj}w_{xl}=1/d,\qquad
 \boxed{\sum_x w_{xj}w_{xl}=1\quad\text{for every }j,l.}
\tag{15}
\]
The convention \(w=0\) for unused coordinates includes all terms correctly.

## 5. Collision exclusion and permutation rigidity

For any output label pair \(i,k\), the coefficient of the effective channel (4) on the input matrix unit \(|i\rangle\langle k|\) is
\[
 C_{ik}=\sum_x
        \sum_{\substack{j,l\in S_x\\ f_x(j)=i,\ f_x(l)=k}}
               C_{jl} a_{xj} b_{xj}
                      \overline{a_{xl}b_{xl}}.
\tag{16}
\]
This follows from (10) by multiplying the two column contributions through the Schur channel and Bob's matrix. Inserting (14) and taking the aligned phases out of the sum gives
\[
 |C_{ik}|=\sum_x
        \sum_{\substack{j,l\in S_x\\ f_x(j)=i,\ f_x(l)=k}}
                       |C_{jl}|\,w_{xj}w_{xl}.
\tag{17}
\]
For the diagonal pairs \(i=k\), sum (17) over \(i\). Its left side is \(d\). The right includes all \(j=l\) terms \(\sum_{x,j} w_{xj}^2=d\) by (15). Every additional collision \(j\ne l\) with \(f_x(j)=f_x(l)\) contributes a strictly positive amount because both weights and \(|C_{jl}|\) are nonzero. Hence there can be no additional collision at all:
\[
 f_x\ \text{is injective on } S_x\quad
                           \text{for every nonzero branch }x.
\tag{18}
\]

For every output label \(i\) define \(v_{xi}\) to be \(w_{xj}\) if \(j\in S_x\) maps to \(i\), and zero if no used coordinate maps to \(i\). This is well-defined by (18). The diagonal equation of (17) now says \(\sum_x v_{xi}^2=1\). Hence
\(\sum_x v_{xi}v_{xk}\le1\) for every \(i,k\) by Cauchy–Schwarz. But the global sum of these nonnegative quantities equals
\[
 \sum_{i,k}\sum_x v_{xi}v_{xk}
       =\sum_x \left(\sum_j w_{xj}\right)^2
       =\sum_{j,l}\sum_x w_{xj}w_{xl}=d^2
\]
by (15). Every one of the \(d^2\) upper bounds is consequently exact. The nonnegative column vectors \((v_{xi})_x\) and \((v_{xk})_x\) both have norm one and inner product one; they are identical. It follows that
\[
 v_{xi}=t_x\quad\text{independent of }i,\qquad
 \sum_x t_x^2=1.
\tag{19}
\]
In a nonzero branch some used weight is positive, and (19) forces every output label to be attained. The injective map \(f_x\) is thus a full permutation of all \(d\) coordinates. Set \(\pi_x=f_x^{-1}\). Equations (13) and (19) also imply that \(|a_{xj}|\) and \(|b_{xj}|\) are each separately constant over \(j\), because their positive product is \(t_x\) and their ratio is constant. Together with (10) this proves the asserted scalar-monomial structure of both matrices.

Let \(H=(|C_{ik}|)\) be the real entrywise magnitude matrix, and \(H^{\pi_x}\) its permuted version with entries \(H_{\pi_x(i),\pi_x(k)}\). Equation (17) becomes the convex combination
\[
 H=\sum_x t_x^2 H^{\pi_x}.
\tag{20}
\]
The squared Frobenius norm of every summand matrix equals \(\|H\|_{\rm HS}^2\), while the weights sum to one. Expanding the square of the centered matrices gives
\[
 \sum_x t_x^2\|H^{\pi_x}-H\|_{\rm HS}^2
  =\sum_x t_x^2\|H^{\pi_x}\|_{\rm HS}^2-\|H\|_{\rm HS}^2=0.
\]
Thus \(H^{\pi_x}=H\) in every nonzero branch. Denote by \(\zeta_{xj}\) the unit phase of \(a_{xj} b_{xj}\). The exact alignment (14) and this magnitude identity now give for each \(i,k\)
\[
 C_{ik}=\zeta_{x,\pi_x(i)}\,
          \overline{\zeta_{x,\pi_x(k)}}\,
                   C_{\pi_x(i)\pi_x(k)} .
\tag{21}
\]
Indeed the product on the right has the target phase by (14) and the target magnitude by (20). Hence every \(\pi_x\in G(C)\). Substitution into (16) before summing also verifies that each branch separately realizes \(t_x^2{\cal N}_C\).

Finally (15) with \(l=j\) for any prescribed \(i,j\) says
\(\sum_{x:f_x(j)=i} w_{xj}^2=1/d>0\). Some nonzero branch therefore has \(\pi_x(i)=j\). Since all such permutations lie in \(G(C)\), the group is transitive. This proves (1)\(\Rightarrow\)(4) of Theorem 1, including the stronger rigidity statement, without assuming a sender-only herald, a unitary Bob correction, or a prescribed teleportation measurement.

## 6. Arbitrary zero patterns: a bistochastic fixed-matrix mechanism

We now keep \(C\succ0\) but no longer require \(C_{jl}\ne0\) for every pair. We retain the exact representation (3)–(8). The negative line formula (9) still applies for each *edge* \(j\ne l\) with \(C_{jl}\ne0\), with zero pair subspaces for the nonedges. We do not assume matching total row and column supports of product branches, or full permutations in each branch. We show how to recover precisely the same transitivity criterion despite these additional possibilities.

### 6.1 Active coordinates and weighted component maps

For each branch \(x\), call a coordinate \(j\) *active* if row \(j\) of \(A_x\) and column \(B_xe_j\) are both nonzero. For an active coordinate, the positive definite range argument of §3 still applies verbatim: pure basis outputs in (4) give a unique nonzero row entry \(a_{xj}\) at the label \(f_x(j)\), and a column \(B_xe_j=b_{xj} e_{f_x(j)}\), both coefficients nonzero. So (10) holds with \(S_x\) the active coordinates, even though there may also be nonzero rows of \(A_x\) whose Bob columns vanish, or nonzero Bob columns whose Alice rows vanish.

For a source pair \(j,l\) with \(C_{jl}\ne0\), suppose a given term \(|(A_x)_{ji}|^2\|B_x e_l\|^2\) in the joint trace test (6) is nonzero. If \(j=l\), the coordinate is active by definition. If \(j\ne l\), mapping its negative vector (9) by \(M_x\) has first term nonzero. If either \(A_x^Te_l=0\) or \(B_x e_j=0\), the other term vanishes, producing a nonzero product vector in the negative subspace, forbidden by (8). Thus *both* \(j,l\) are active. This is the needed replacement for global matching support.

For any distinct active pair \(j,l\) with \(C_{jl}\ne0\), write \(i=f_x(j), k=f_x(l)\). The image (11) has two nonzero coefficients. If \(i\ne k\) and \(C_{ik}=0\), its pair plane lies in the zero spectral subspace of \(K\), so (8) would force the image zero, impossible because the basis vectors are distinct. Therefore in the distinct-label case \(C_{ik}\ne0\), and the exact negative line ratio (12) holds. For a colliding label \(i=k\), the image must vanish and the ratio is one as in §4. In both cases (13)–(14) hold on every nonzero source edge, including the positive phase in (14) when labels collide. A diagonal pair \(j=l\) needs no argument beyond its definition.

Define \(w_{xj}=|a_{xj}b_{xj}|\) on active coordinates and zero otherwise. Combining the just-proved support fact with the pair modulus relation (13), the joint trace test (6) now gives
\[
 \sum_{x:\,j\in S_x,\ f_x(j)=i}w_{xj}w_{xl}=1/d
        \quad\text{whenever }j=l\text{ or } C_{jl}\ne0.
\tag{22}
\]
Indeed every nonzero term on the left of (6) is precisely such a paired active term in the cases at issue. After summing over \(i\), we obtain \(\sum_x w_{xj}^2=1\) for each \(j\), and
\[
 \sum_x w_{xj}w_{xl}=1\quad
            \text{for every nonzero edge }j\ne l.
\tag{23}
\]
No analogous equality is claimed when \(C_{jl}=0\).

The two nonnegative outcome vectors \((w_{xj})_x,(w_{xl})_x\) have norm one, and by (23) inner product one, whenever \(j,l\) are adjacent. Therefore they coincide along every edge. Let \(\mathcal G\) be the support graph with edges \(C_{jl}\ne0\), \(j\ne l\). For every branch \(x\), each connected component \(\beta\) is consequently either entirely inactive or entirely active with a single constant weight \(t_{x,\beta}>0\).

The exact coefficient identity (16) remains valid: a row/column pair which is not active contributes zero to the effective coefficient, because one of its two factors vanishes. For nonzero source entries, phase alignment (14) has just been established, while zeros contribute nothing. Thus the diagonal collision test still applies: summing (16) over diagonal target pairs gives the real sum of \(w_{xj}w_{xl}|C_{jl}|\) for all active source pairs whose image labels coincide. The diagonal \(j=l\) terms sum to \(d\) by (22), which already equals the left side \(d\). Hence no active nonzero source edge can have colliding output labels.

Together with the fact that nonzero source edges cannot map to zero target pair subspaces, this proves: for each active source component \(\beta\), the map \(f_x\) takes every edge of \(\beta\) to a genuine edge of the target graph. In particular its image is contained in one connected target component \(\alpha\). A singleton \(\beta\) is contained in the component of its single image vertex. At this stage \(f_x|_\beta\) need not be injective: nonadjacent source labels could still collide. The following fixed-point argument resolves the entire component issue.

### 6.2 A bistochastic CP map fixing the original correlation matrix

Introduce a new \(d\times d\) matrix \(L_x\) defined coordinatewise:
\[
 L_x e_j=
 \begin{cases}
   a_{xj} b_{xj}\,e_{f_x(j)},&j \text{ active},\\
   0,&j \text{ inactive}.
 \end{cases}
\tag{24}
\]
Thus each column has at most one nonzero entry. The effective coefficient identity (16) is exactly
\[
                    \sum_x L_x C L_x^\ast=C .
\tag{25}
\]
Furthermore
\[
             \sum_x L_x L_x^\ast=I_d,\qquad
             \sum_x L_x^\ast L_x=I_d .
\tag{26}
\]
For the first identity, \(L_x L_x^\ast\) is diagonal because every column is supported on at most one target label. By the no-nonzero-edge-collision result of §6.1, the diagonal output equation (16) reduces to \(\sum_{x,j:f_x(j)=i}w_{xj}^2=1\) for every label \(i\): all possible off-diagonal collision terms have \(C_{jl}=0\). This proves the first equality in (26).

The second equality is from the **full joint trace preservation** (5), not from an unjustified Alice or Bob conditional completeness. For fixed \(i,j,l\), test its matrix element between \(|i\rangle_S|j\rangle_A|j\rangle_B\) and \(|i\rangle_S|l\rangle_A|l\rangle_B\). The result, by (3), is
\[
 d\sum_x\overline{(A_x)_{ji}}(A_x)_{li}
                      \langle B_x e_j,B_x e_l\rangle=\delta_{jl}.
\tag{27}
\]
If either \(j,l\) is not active, the corresponding summand is zero. If they are both active, a nonzero contribution for this \(i\) requires \(f_x(j)=f_x(l)=i\) by uniqueness of their nonzero row entries (or \(j=l\) with the unique label). In that case the summand is \(\overline{a_{xj}b_{xj}}a_{xl}b_{xl}\). Sum (27) over \(i\) and divide by \(d\). The left sum is exactly the \((j,l)\) entry of \(\sum_x L_x^\ast L_x\); the right is \(\delta_{jl}\). This proves the second equality in (26), including all the off-diagonal entries even for source nonedges and possible collisions.

Consequently the CP map \(\Psi(X)=\sum_x L_x X L_x^\ast\) is both unital and trace preserving, and fixes the Hermitian matrix \(C\). The usual fixed-matrix property of bistochastic CP maps implies that every \(L_x\) commutes with \(C\). For clarity, no operator-algebra theorem is necessary: expand squared Hilbert–Schmidt commutators using (25)–(26) to obtain
\[
\begin{split}
 \sum_x\|L_x C-C L_x\|_{\rm HS}^2
 &=\operatorname{tr}\bigl(C^2\sum_x L_x^\ast L_x\bigr)
     +\operatorname{tr}\bigl(C^2\sum_x L_x L_x^\ast\bigr)
     -2\operatorname{tr}\bigl(C\sum_x L_x C L_x^\ast\bigr)\\
 &=2\operatorname{tr}C^2-2\operatorname{tr}C^2=0.
\end{split}
\tag{28}
\]
The two cross terms are conjugate and equal to the real trace displayed, by Hermiticity and cyclicity. Every summand is nonnegative; hence
\[
                      L_x C=C L_x\quad\text{for every }x.
\tag{29}
\]

### 6.3 Surjectivity of component maps and equal-cardinality rigidity

Take an active source connected component \(\beta\) of \(\mathcal G\) in an arbitrary branch \(x\), and its target component \(\alpha\), which contains the image of \(f_x|_\beta\) by §6.1. Let \(L_{\alpha\beta}\) denote the corresponding rectangular block of \(L_x\) and \(C_\alpha,C_\beta\) the respective diagonal blocks of \(C\). Because \(C\) has no cross-component entries, (29) gives
\[
 C_\alpha L_{\alpha\beta}= L_{\alpha\beta} C_\beta .
\tag{30}
\]
Taking adjoints and multiplying shows that \(L_{\alpha\beta}L_{\alpha\beta}^\ast\) commutes with \(C_\alpha\). It is a nonzero diagonal matrix whose support is exactly the image of \(f_x|_\beta\): its \(i\)-th entry is a sum of positive \(|a_{xj}b_{xj}|^2\) over preimages of \(i\). Its coordinate support projection also commutes with \(C_\alpha\). Hence no nonzero graph edge of \(\alpha\) can connect this support to its complement. Since \(\alpha\) is connected and the support is nonempty, it equals all of \(\alpha\).

Thus \(f_x|_\beta:\beta\to\alpha\) is surjective and in particular \(|\beta|\ge|\alpha|\). By the diagonal case \(j=l\) of (22), for *every* source coordinate \(j\) and target label \(i\) there is some active branch with \(f_x(j)=i\). Choose \(j\) from a smallest component and \(i\) from a largest component. The surjectivity inequality in that branch forces their cardinalities to be equal. All components of \(\mathcal G\) consequently have one common size.

For a used component block \(L_{\alpha\beta}\), the surjective map is now bijective. Also by (23) the column magnitudes equal a single positive number \(t_{x,\beta}\) on the entire source component. Hence \(L_{\alpha\beta}=t_{x,\beta}U_{\alpha\beta}\), where \(U_{\alpha\beta}\) is a monomial unitary between the two coordinate blocks. Dividing (30) by the scalar and conjugating gives
\(C_\alpha=U_{\alpha\beta} C_\beta U_{\alpha\beta}^\ast\). This is precisely a phase-permutation isomorphism from the coordinate labels of \(\alpha\) to those of \(\beta\), with underlying permutation \(f_x|_\beta^{-1}\). In particular it takes \(i=f_x(j)\) to \(j\).

For every desired pair \(i,j\), select such an active branch by (22). Extend its phase-permutation component isomorphism to the full graph: if the two components coincide, use identity on all others; otherwise swap these two components using the obtained isomorphism and its phase-adjusted inverse, and fix the rest. Since the cross-component entries of \(C\) all vanish, this gives a member of \(G(C)\) taking \(i\) to \(j\). The group is transitive. Thus the general SEP necessity holds for **all positive definite** \(C\), with no dense-support assumption. In the dense case our earlier §§3–5 additionally classified every entire product branch; in the disconnected case this section classifies the feasibility and the component blocks but does not assert that each product branch is a full permutation on the whole graph.

## 7. Attainment and distinction from the negativity-marginal test

By Theorem 1 of [2], or by the following explicit construction, a transitive \(G(C)\) permits exact forward-only simulation. For completeness take the phase mask \(Z_\ell=\operatorname{diag}(\omega^{\ell(i-1)})\), \(\omega=e^{2\pi\mathrm i/d}\), and let \(P_\pi e_i=e_{\pi(i)}\). Use the insertion matrices \(A_{\pi,\ell}=P_\pi Z_\ell/\sqrt{d|G(C)|}\). The sum of their vectorized outer products equals \(I_{d^2}/d\): the \(\ell\)-sum destroys off-diagonal coordinate cross terms, and transitivity gives exactly \(|G|/d\) permutations sending each \(i\) to each \(j\). By (3) Alice has a legitimate finite POVM. Bob conjugates by
\(\operatorname{diag}(\eta_{\pi,i}\omega^{-\ell(i-1)})P_\pi^\ast\), where \(\eta_{\pi,i}\) witnesses (2). The effective branch equals \({\cal N}_C/(d|G|)\) by (2), so summing over all outcomes is exact. This is forward-only LOCC. The inclusions of classes finish the proof.

The four-dimensional matrix in [2, Eq. (25)] provides a geometric consequence that is stronger here than in that companion: take diagonal entries 1, all off-diagonal magnitudes \(r=1/10\), upper entries \(C_{1j}=r\) for \(j>1\), \(C_{23}=r e^{\mathrm i/10}\), \(C_{24}=r e^{2\mathrm i/10}\), \(C_{34}=r e^{4\mathrm i/10}\), and fill by Hermitian conjugation. It is positive definite by its off-diagonal row-sum bound \(3r<1\). The four unordered triangle products have pairwise distinct real parts, \(r^3\cos(a/10)\) with \(a=1,2,3,4\). Since the phase factors cancel on every triangle, every element of \(G(C)\) fixes each triple and hence every vertex. The group is trivial.

The Choi partial transpose has negative-part first marginal with entries \((2d)^{-1}\sum_{k\ne i}|C_{ik}|\), a constant for this matrix. Thus the general negativity-marginal test of [3] cannot rule out its deterministic simulation. The present theorem, however, rules it out even for arbitrary **two-way LOCC and SEP**, not just forward-only LOCC. The proof relies on the additional sign-support equality (8) and full joint constraint (6), rather than the first derivative of the negativity. We do not infer from this example a no-go under all complete-PPT operations.

## 8. Scope and sources

[1] D. Leung, W. Matthews, *On the power of PPT-preserving and non-signalling codes*, IEEE Trans. Inf. Theory 61 (2015), 4486–4499, https://arxiv.org/abs/1406.7142v2. Actual pp.10,13 ask which channels can be simulated exactly by a single own Choi state and forward classical communication. Equations (54)–(56) give teleportation covariance sufficient. Our result completely answers that question on all positive definite Schur channels, and gives an exact converse even if forward communication is replaced by SEP.

[2] B. Stone, *Exactly which Schur channels can be simulated by their own Choi states? Transitivity of phase-permutation symmetries and a complete arbitrary-dimensional forward-LOCC classification in the nonsingular projector-Gram class*, January 1, 2027, https://github.com/blakestone-x/math/blob/d7fc36466654c396bf38c91424309b5ad13635f2/Mathematical-Physics/LeungMatthews-Pirandola-SchurChannels-AllDimension-ExactOwnChoiSimulation-TransitivePhasePermutation-20270101/paper.md. Companion proves the broader forward-only criterion, including arbitrary correlation zero patterns and matrices with merely positive definite entrywise squared-modulus Gram. The constructive direction used in §6 is common; the SEP necessity here is a distinct proof, not obtained from the forward necessity by assuming unilateral measurement transcripts.

[3] B. Stone, *Exact simulation of a qubit channel from one copy of its own Choi state*, January 1, 2027, https://github.com/blakestone-x/math/blob/966979f58f12da35eff93bc8905f63f44a0963a0/Mathematical-Physics/LeungMatthews-Pirandola-QubitChannels-ExactOwnChoiSimulationClassification-QuantitativeNegativityObstruction-20270101/paper.md . The deterministic qubit classification and general negative-part marginal condition are antecedent. For higher-dimensional Schur channels the sign-support equality yields a stronger obstruction than that marginal condition.

[4] G. Vidal, R. F. Werner, *Computable measure of entanglement*, Phys. Rev. A 65 (2002), 032314, https://arxiv.org/abs/quant-ph/0102117. Negativity and its LOCC monotonicity are classical; M. B. Plenio, *Logarithmic negativity: a full entanglement monotone that is not convex*, Phys. Rev. Lett. 95 (2005), 090503, https://arxiv.org/abs/quant-ph/0505071, gives complete-PPT monotonicity. We use the exact equality support mechanism in this particular problem; no first general negativity monotonicity claim.

[5] S. Pirandola, R. Laurenza, C. Ottaviani and L. Banchi, *Fundamental limits of repeaterless quantum communications*, Nat. Commun. 8 (2017), 15043, https://arxiv.org/abs/1510.08863. Actual Eq. (8) and Proposition 2 give own-Choi simulation for teleportation-covariant channels. T. P. W. Cope et al., *Simulation of non-Pauli channels*, Phys. Rev. A 96 (2017), 022323, https://arxiv.org/abs/1706.05384, distinguishes general simulation and specified noisy-teleportation models. These mechanisms are credited in the constructive direction, not claimed new.

Targeted current primary-source searches for exact Choi-stretchability of Schur/dephasing/Hadamard channels under arbitrary LOCC and separable maps located the above sufficient covariance, different-resource or capacity results, but no matching arbitrary-positive-definite all-dimensional SEP necessity. The broad own and raw WRS/AIRR checks for this source and topic found unrelated mixed-unitary Schur decomposition rank results and magic-resource simulation; they do not overlap the task (1)–(2). The theorem remains restricted to the expressly stated positive definite class, exact deterministic simulation from one copy of the fixed normalized Choi state, and separable operations or their LOCC subclasses. Nothing in the proof identifies an approximate simulation cost or a completely PPT-preserving classification.

Independent proof audit: separate cold reconstructions passed the original dense-case product Kraus rigidity, the trace-norm Jordan equality, nonzero-pair support and phase alignment, joint trace constraints, and the complete arbitrary-zero-pattern extension. In particular the off-diagonal trace test (27), bistochastic commutator identity (28), diagonal image support in (30), and forced component surjectivity were checked independently. The previously verified three-fixture numerical diagnostic in the immutable companion [2] also includes the dense four-label obstruction and exact affirmative POVM examples; the present stronger necessity is proved analytically, not inferred from that diagnostic.
