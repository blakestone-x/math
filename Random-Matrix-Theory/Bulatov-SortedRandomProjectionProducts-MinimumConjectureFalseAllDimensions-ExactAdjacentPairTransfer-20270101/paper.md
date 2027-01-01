# Sorted random projection products: reversal is maximal, but repetition is not minimal in any fixed dimension

## 1. Named problem and theorem

Let \(d\ge2\) and let \(P_i=I-v_i v_i^T\), where \(v_1,\ldots,v_m\) are iid uniform on the real unit sphere in dimension \(d\). For a permutation \(\pi\in S_m\) define
\[
 F_{d,m}(\pi)=\mathbb E\operatorname{tr}
                 (P_1\cdots P_m P_{\pi(1)}\cdots P_{\pi(m)}).
\]
The literal question by Y. Bulatov, *Sorted products of random projections*, Mathematics Stack Exchange, May 7, 2025 [1], conjectures that this expectation is smallest when \(\pi\) is the identity and largest when \(\pi\) is reversal. The source does not restrict to a particular relation between dimension and number of factors.

**Theorem.** Reversal always maximizes \(F_{d,m}\), with value \(d(1-1/d)^m\). But in every fixed dimension \(d\ge2\), the identity fails to minimize \(F_{d,m}\) for **all sufficiently large \(m\)**. In fact let \(\pi_m\) swap each consecutive pair in the second half:
\[
 \pi_{2b}=(2,1,4,3,\ldots,2b,2b-1),\qquad
 \pi_{2b+1}=(2,1,4,3,\ldots,2b,2b-1,2b+1).
\]
Then
\[
 \frac{F_{d,m}(\pi_m)}{F_{d,m}(\operatorname{id})}
      \longrightarrow0
\]
exponentially in \(m\), for every fixed \(d\ge2\). We give exact closed formulas and a dimension-dependent effective sufficient threshold. Already \(d=2,m=4\) is an exact counterexample:
\[
 F_{2,4}(\operatorname{id})=18/256,\qquad
 F_{2,4}((2,1,4,3))=16/256.
\]
Thus both parts of the stated conjecture are decided, although we do not classify the true minimizing permutations in general. The upper part is the elementary Cauchy–Schwarz argument already suggested by Ben Grossmann in the comments of [1], and is credited. Our contribution is the precise paired-permutation transfer and the all-fixed-dimension counterexample, including exponential separation.

## 2. The largest expectation is exactly the reversal value

Put \(A=P_1\cdots P_m\), \(Y=P_{\pi(1)}\cdots P_{\pi(m)}\). By the Frobenius Cauchy–Schwarz inequality in the Hilbert space of square-integrable random matrices,
\[
 \mathbb E\operatorname{tr}(A Y)
       =\mathbb E\langle A,Y^T\rangle_F
       \le (\mathbb E\|A\|_F^2)^{1/2}
            (\mathbb E\|Y\|_F^2)^{1/2}
       =\mathbb E\|A\|_F^2 ,
\]
where exchangeability gives the last equality. Reversal makes \(Y=A^T\) since each \(P_i\) is symmetric, and achieves equality. If \(\alpha=(d-1)/d\), conditional expectation over the last independent projection gives
\[
 \mathbb E\|P_1\cdots P_j\|_F^2
 =\alpha\,\mathbb E\|P_1\cdots P_{j-1}\|_F^2
\]
because \(P_j^2=P_j\) and \(\mathbb E P_j=\alpha I\). Starting from \(\|I\|_F^2=d\) yields exactly \(d\alpha^m\). We do not claim uniqueness of this maximizer.

## 3. Transfer on matrix space

Use the \(d^2\)-dimensional real Hilbert space \(\mathcal V=\mathbb R^{d\times d}\) with its usual Frobenius inner product. Write \(\mathcal J(V)=V^T\) for the transpose involution. Its three natural invariant spaces are the scalar line \(\mathbb RI\), the symmetric trace-zero matrices \(\mathcal S_0\), and the antisymmetric matrices \(\mathcal A_0\), of respective dimensions
\[
 1,\qquad d_s=d(d+1)/2-1,\qquad d_a=d(d-1)/2 .
\]
It acts as \(+1,+1,-1\) on these spaces.

For matrices \(X,Y\) let \(\mathcal U_{X,Y}(V)=X V Y^T\). The exact ordinary linear-operator trace identity is
\[
 \operatorname{Tr}_{\mathcal V}(\mathcal U_{X,Y}\mathcal J)
                         =\operatorname{tr}(XY).             \tag{1}
\]
Indeed on the matrix-unit basis \(E_{ij}\), the coefficient of \(E_{ij}\) in \(XE_{ji}Y^T\) is \(X_{ij}Y_{ji}\). Summing gives (1). Also
\[
 \mathcal U_{X_1,Y_1}\mathcal U_{X_2,Y_2}
                       =\mathcal U_{X_1X_2,Y_1Y_2}.
\]
Consequently, for independent matrix pairs \((X_j,Y_j)\), conditional expectation and independence show
\[
 \mathbb E\operatorname{tr}(X_1\cdots X_b Y_1\cdots Y_b)
 =\operatorname{Tr}_{\mathcal V}
       \left(\prod_{j=1}^b\mathbb E\mathcal U_{X_j,Y_j}\ \mathcal J\right).
                                                                    \tag{2}
\]
The product on the right is ordinary linear-map composition, and needs no independence between the two members of the same pair.

The following sphere moments are standard. Set
\[
 a_0=1-2/d,\qquad \beta=1/[d(d+2)],\qquad \alpha=1-1/d.
\]
For any deterministic real matrix \(V\),
\[
 \mathcal F(V):=\mathbb E[PVP]
    =a_0 V+\beta(V+V^T+\operatorname{tr}(V)I).                 \tag{3}
\]
Indeed first expand \(P=I-vv^T\), then use \(\mathbb E vv^T=I/d\) and
\[
 \mathbb E[v_i v_j v_k v_l]
     =(\delta_{ij}\delta_{kl}+\delta_{ik}\delta_{jl}
                                    +\delta_{il}\delta_{jk})/[d(d+2)].
\]
The latter follows directly from independent Gaussian direction and radius or the standard sphere fourth moment previously used by Xu and Beenakker in [2]. Formula (3) proves that \(\mathcal F\) acts as scalars
\[
             \alpha,\quad a_s=a_0+2\beta,\quad a_0
\]
on the three spaces, respectively. For \(d\ge2\) all are nonnegative, with \(a_0<a_s<\alpha\).

Therefore the identity permutation has the exact expectation
\[
 F_{d,m}(\operatorname{id})
     =\operatorname{Tr}_{\mathcal V}(\mathcal F^m\mathcal J)
     =\alpha^m+d_s a_s^m-d_a a_0^m.                            \tag{4}
\]
Equivalently this is the known ordinary second trace moment of the product, and agrees at \(m=d\) with Xu's formula in [2]. In particular the identity expectation is asymptotic to \(\alpha^m\) as \(m\to\infty\) for each fixed \(d\).

## 4. The exact pair-swapped transfer

Take two independent projections \(P,Q\) with the given law, and use the paired matrices \(X=PQ,\ Y=QP\). Then \(Y^T=PQ\), so the corresponding independent-block transfer is
\[
                       \mathcal K(V)=\mathbb E[P Q V P Q].
\]
We calculate it exactly without assuming commutativity. Conditional on \(Q\), take the expectation over \(P\) using (3):
\[
 \mathcal F(QV)Q
  =(a_0+\beta) Q V Q+\beta V^T Q
                       +\beta\operatorname{tr}(QV)Q,
\]
where \(Q^T=Q^2=Q\). Also for any \(V\),
\[
 \begin{split}
 \mathbb E[\operatorname{tr}(QV)Q]
 &=\mathbb E[(\operatorname{tr}V-v^TVv)(I-vv^T)]\\
 &=(a_0+\beta)\operatorname{tr}(V)I+\beta(V+V^T).
 \end{split}
\]
Thus
\[
 \mathcal K(V)=(a_0+\beta)\mathcal F(V)+\beta\alpha V^T
          +\beta\big((a_0+\beta)\operatorname{tr}(V)I
                              +\beta(V+V^T)\big).              \tag{5}
\]
In particular, by direct substitution on the three subspaces, its respective eigenvalues are
\[
 \begin{split}
 \lambda_c&=(a_0+\beta)\alpha+\beta\alpha+
                         \beta[(a_0+\beta)d+2\beta],\\
 \lambda_s&=(a_0+\beta)a_s+\beta\alpha+2\beta^2,\\
 \lambda_a&=(a_0+\beta)a_0-\beta\alpha .
 \end{split}                                                   \tag{6}
\]
The scalar first value simplifies to
\[
 \lambda_c=\frac{d-2+3/[d(d+2)]}{d}
      =\alpha^2-\frac{d-1}{d^2(d+2)}.                        \tag{7}
\]
One can check (7) directly from the trace on \(I\): \(\mathcal K(I)=\mathbb E(PQ)^2\). The trace of \((PQ)^2\) is \(d-2+(v\cdot w)^4\), since the product acts as the identity on the \((d-2)\)-dimensional common perpendicular space and the remaining two-dimensional product of rank-one projections has eigenvalues \(0,(v\cdot w)^2\). The pair is nonparallel almost surely. The fourth inner-product moment is \(3/[d(d+2)]\) by the sphere identity. This checks both scale and sign in (7).

Moreover
\[
                   0<\lambda_s<\lambda_c<\alpha^2,
                         \qquad |\lambda_a|<\lambda_c.         \tag{8}
\]
To see this, \(a_0\ge0,\ \beta>0,\ \alpha>a_s>0\), so \(\lambda_s>0\), and subtracting the first two equations in (6) gives \((a_0+\beta)(\alpha-a_s)+\beta(a_0+\beta)d>0\). The strict upper bound on \(\lambda_c\) is exactly (7). For the skew eigenvalue, both nonnegative numbers \((a_0+\beta)a_0\) and \(\beta\alpha\) are less than \(\lambda_c\): the first is below \((a_0+\beta)\alpha\), and both this and \(\beta\alpha\) are strict parts of the sum defining \(\lambda_c\). Their absolute difference is at most their maximum and hence is strictly smaller as claimed.

For \(m=2b\) write the first half of the trace word as independent blocks \(X_j=P_{2j-1}P_{2j}\) and the second pair-swapped half as the corresponding \(Y_j=P_{2j}P_{2j-1}\) in block order. Equation (2) gives
\[
 F_{d,2b}(\pi_{2b})
                    =\lambda_c^b+d_s\lambda_s^b-d_a\lambda_a^b .
                                                                    \tag{9}
\]
For odd \(m=2b+1\) the last unpaired projection is identical in the two products and independent of all blocks; the corresponding last transfer is \(\mathcal F\), which is diagonal on the same three spaces. More generally with \(r=0,1\),
\[
 F_{d,2b+r}(\pi_{2b+r})
       =\alpha^r\lambda_c^b
                 +d_s a_s^r\lambda_s^b-d_a a_0^r\lambda_a^b.   \tag{10}
\]
All matrices and probabilities used in this derivation are precisely the iid uniform-sphere model of the source.

By (8), (10) is asymptotic to \(\alpha^r\lambda_c^b\) for fixed \(d\) and \(b\to\infty\). Dividing by (4) proves
\[
 \frac{F_{d,2b+r}(\pi_{2b+r})}{F_{d,2b+r}(\operatorname{id})}
  =\left(1-\frac1{(d-1)(d+2)}\right)^b(1+o(1)),               \tag{11}
\]
where the denominator is positive for sufficiently large \(b\) by its asymptotic, and the ratio tends to zero exponentially. This proves all-fixed-dimension eventual strict counterexamples.

## 5. Effective bound and smallest displayed example

Here is an elementary sufficient threshold making the preceding separation nonasymptotic. For \(\delta=1/((d-1)(d+2))\), choose any integer
\[
 b\ge (d-1)(d+2)\log(4d^2),\qquad r\in\{0,1\}.
\]
Then (8),(10) give
\[
 F_{d,2b+r}(\pi_{2b+r})
 \le d^2\alpha^{2b+r}(1-\delta)^b
 \le\alpha^{2b+r}/4 .
\]
Indeed \(1+d_s+d_a=d^2\), the two absolute secondary eigenvalues are below \(\lambda_c\), \(a_s,a_0<\alpha\), and \((1-\delta)^b\le e^{-\delta b}\). On the other hand (4) yields
\[
 F_{d,2b+r}(\operatorname{id})
 \ge\alpha^{2b+r}
       \left[1-d_a\left(\frac{d-2}{d-1}\right)^{2b+r}\right]
 \ge\alpha^{2b+r}/2 .
\]
For the last bound use \(1-1/(d-1)\le e^{-1/(d-1)}\) (the left side is zero at \(d=2\)) and the displayed choice of \(b\). Since \(d_a\le d^2\), the subtracted term is at most \(d^2 e^{-2b/(d-1)}\le d^2(4d^2)^{-2(d+2)}<1/2\). Thus strict inequality holds for every such \(m\), with no limit argument. This threshold is not optimized.

For the particularly small example \(d=2\), the constants are
\[
 \alpha=1/2,\quad a_s=1/4,\quad a_0=0,\quad
 d_s=2,\ d_a=1,\qquad
 \lambda_c=3/16,\ \lambda_s=1/8,\ \lambda_a=-1/16.
\]
At \(m=4\), that is \(b=2,r=0\), equations (4) and (9) become
\[
 \begin{split}
 F_{2,4}(\operatorname{id})&=(1/2)^4+2(1/4)^4=18/256,\\
 F_{2,4}(\pi_4)&=(3/16)^2+2(1/8)^2-(1/16)^2=16/256.
 \end{split}
\]
This is an exact strict counterexample already with four random rank-one planar projections, not a numerical or limiting observation. We make no claim that these swapped words are extremizers among all other permutations, or that this particular counterexample persists at a load ratio \(m/d\) held fixed as both grow.

## References and scope

[1] Y. Bulatov, *Sorted products of random projections*, Mathematics Stack Exchange, May 7, 2025, https://math.stackexchange.com/questions/5062911/sorted-products-of-random-projections . Actual statement fixes the first half, permutes the second, and conjectures the same/reversal order are respectively minimum/maximum. The elementary Cauchy–Schwarz maximum was suggested by Ben Grossmann in the comments, duly credited.

[2] X. Xu, December 29, 2024 answer to Bulatov's *Why is the trace of this matrix equal to the squared Frobenius norm?*, https://math.stackexchange.com/questions/5015734/why-is-the-trace-of-this-matrix-equal-to-the-squared-frobenius-norm/5017119 . Exact scalar moment recursions and fourth sphere moments; Beenakker's comment gives the classical fourth sphere moment. The same-order expectation specializes to that known trace moment, not a first scalar-moment result. The pair-swap transfer is distinct.

Related January 2025 trace inequality and companion microscopic spectral, fixed-power and fluctuation results are different statistics. The present result concerns permutations of repeated independent projection labels, at fixed dimension and varying number of projections (and one explicit finite counterexample). No external submission or contact is asserted.


## Review and prior-scope receipt

Three independent cold mathematical reviews reconstructed the operator trace/swap identity, independent paired-block composition, fourth-sphere-moment map, all three eigenspaces and eigenvalue inequalities, parity cases, strict asymptotic ratio, effective comparison and planar finite arithmetic, with no identified gap. A supplemental exact discrete-angle sign enumeration independently reproduces the planar values. The actual May 7 source question and maximum comment, adjacent Xu second moments and current targeted literature were directly checked. The live WRS (14,045 records), AIRR (5,274 records), and multiple full own repository tree snapshots were searched for sorted projection, repeated-label permutation and relevant source aliases, with no matching result found. The prior projection manuscripts concern different statistics and the present maximum proof and ordinary scalar moment are explicitly credited. This is a negative answer to the proposed minimizer only, with the previously suggested maximum confirmed; the true minimum and growing-dimension regime are not classified.