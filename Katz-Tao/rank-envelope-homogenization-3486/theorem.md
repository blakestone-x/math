# Homogenizing linear-projection entropies by a rank envelope

**Abstract.** Subtract \(t\) times the dimension from the entropy of each row space, take the increasing lower envelope, then normalize at zero. We prove that the resulting profile is a uniform limit of scaled entropy profiles of actual linear images. A single finite set in the original dimension realizes every projection simultaneously, even for real subspaces chosen after the set is constructed. Both support sizes and largest fibers have logarithmic errors \(O(\log n)\) at scale \(n\). Integer input admits integer sets. One consequence is a homogeneous strengthening of weighted arithmetic projection inequalities for outputs and tests of arbitrary rank.

## 1. Problem and results

[Pohoata–Zakharov, Theorem 1][PZ] proved that an arithmetic Kakeya entropy inequality for a scalar output and scalar tests has the same optimal exponent after adding a conditional-entropy term. They ask on p. 2 which further arithmetic entropy inequalities admit homogeneous upgrades. An affine-slice proof of their scalar-output result appears in [§2 of the three-slope note][S]. Here we give a profile-level operation, with no bound on the number of projections and no requirement of scalar images. Compare also [Matúš–Csirmaz, §§1–2][MC] on convolution for the ordinary entropy region of coordinate subsets. Our issue is realization with the specified linear maps, not just abstract random variables having prescribed marginal entropies. References checked December 17, 2026; no exhaustive priority claim is made.

Let \(Z\) have a finite nonempty support \(\mathcal A\subset\mathbb R^k\), \(k\ge1\), with positive mass on each support point. Denote by \(E=(\mathbb R^k)^*\) the row space. For \(U\le E\) let \(A_U\) be any matrix whose rows form a basis of \(U\), with the empty matrix permitted. Set
\[
 h(U)=H(A_U Z),\qquad
 f_t(U)=h(U)-t\dim U,\qquad
 m_t(U)=\min_{W\supseteq U} f_t(W),\qquad
 F_t(U)=m_t(U)-m_t(0),\qquad t\ge0 .
 \tag{1}
\]
Here \(H\) is Shannon entropy in natural units. Everything is independent of the chosen bases. The minima exist: only finitely many partitions of \(\mathcal A\) by fibers, and finitely many ranks, occur.

**Theorem 1 (simultaneous realization).** For every fixed \(t\ge0\) and all sufficiently large integers \(n\), there is a nonempty finite set \(C_n\subset\mathbb R^k\) such that for **all** \(U\le E\),
\[
 \begin{aligned}
 \log|A_U C_n|&=n F_t(U)+O(\log n),\\
 \log\max_y|\{x\in C_n:A_U x=y\}|
    &=n\big(F_t(E)-F_t(U)\big)+O(\log n).
 \end{aligned} \tag{2}
\]
The constants can depend on \(Z,k,t\) but are uniform over all \(U\). If \(\mathcal A\subset\mathbb Z^k\), one can take \(C_n\subset\mathbb Z^k\). For \(Z_n\) uniform on \(C_n\) this also gives
\[
 H(A_U Z_n)=n F_t(U)+O(\log n)
 \tag{3}
\]
uniformly, since entropy lies between minus the log of the largest atom and log support size.

Here is one application. Fix row spaces \(Y,U_1,\ldots,U_\ell\le E\), with \(d=\dim Y<k\), and put
\[
 s_i=\dim(U_i+Y)-d,\qquad
 \tau=\min_{W\supsetneq Y}
       \frac{h(W)-h(Y)}{\dim W-d},\qquad
 \Xi=\max_{V\le Y}\big(\tau\dim V-h(V)\big).
\]
In particular \(s_i\) is the rank of the test on the kernel of the output.

**Theorem 2 (homogeneous upgrade).** Suppose for all finitely supported real \(k\)-vectors one has
\[
 h(Y)\ \le\ \Psi\big((h(U_i))_i\big),
 \tag{4}
\]
where \(\Psi\) is continuous, coordinatewise nondecreasing and positively homogeneous on the nonnegative orthant. Then for every such vector
\[
 \boxed{\displaystyle
 h(Y)-d\tau+\Xi
 \ \le\ \Psi\big((h(U_i)-s_i\tau)_i\big).}
 \tag{5}
\]
The same implication holds if both premise and conclusion are restricted to integer vectors. In particular for \(\Psi(x)=\sum_i w_i x_i,\ w_i\ge0\), this adds \((\sum_i w_i s_i-d)\tau+\Xi\) to the left side of (4).

**Example.** Write \(Z=(X,\mathbf Y)\) with \(X\) scalar and \(\mathbf Y\) a \(d\)-vector. Let the output be \(\mathbf Y\) and the tests \(X+r_i\cdot\mathbf Y\). If \(H(\mathbf Y)\le\beta\max_i H(X+r_i\cdot\mathbf Y)\) holds universally, then the same \(\beta\) gives
\[
 H(\mathbf Y)+(\beta-d)H(X\mid\mathbf Y)+
 \max_{V\le(\mathbb R^d)^*}
 \big(\dim V\cdot H(X\mid\mathbf Y)-H(A_V\mathbf Y)\big)
 \ \le\ \beta\max_i H(X+r_i\cdot\mathbf Y).
 \tag{6}
\]
Indeed \(s_i=1\) and \(\tau=H(X\mid\mathbf Y)\). For \(d=1\), dropping the nonnegative maximum recovers the homogeneous form of [Pohoata–Zakharov, (4)][PZ]. For example, if \(\mathbf Y\) is constant, the extra maximum is \(dH(X)\) and (6) is exact.

## 2. Proof of the upgrade

The function \(h\) is increasing and submodular on row spaces. Indeed \(A_{U+V}Z\) carries the combined information of \(A_U Z,A_V Z\), while \(A_{U\cap V}Z\) is a function of each; the entropy inequality follows from the chain rule and nonnegative conditional mutual information. Subtracting a multiple of dimension preserves submodularity.

By (3) and homogeneity, (4) holds for the profile \(F_\tau\). The choice of \(\tau\) gives \(m_\tau(Y)=f_\tau(Y)\). If \(W_0\) minimizes \(f_\tau\) globally, submodularity gives
\[
 f_\tau(W_0\cap Y)
 \le f_\tau(W_0)+f_\tau(Y)-f_\tau(W_0+Y)
 \le f_\tau(W_0).
\]
Thus a global minimizer \(V\) lies inside \(Y\), and \(m_\tau(0)=-\Xi\). Hence \(F_\tau(Y)=h(Y)-d\tau+\Xi\). For the tests,
\[
 0\le F_\tau(U_i)
 \le f_\tau(U_i+V)-f_\tau(V)
 \le h(U_i)-s_i\tau .
\]
Indeed the entropy increment is at most \(h(U_i)\), and the dimension increment is at least \(s_i\) since \(V\subseteq Y\). Monotonicity of \(\Psi\) proves (5). \(\square\)

## 3. Preparations for the simultaneous construction

For this proof fix \(t\) and abbreviate \(f=f_t,\ m=m_t,\ F=F_t\).

**Only finitely many word projections need estimates.** If \(U,U'\) give the same partition on \(\mathcal A\), then \(F(U)=F(U')\). In fact for any \(W\supseteq U\), adjoining \(U'\) does not change \(h(W)\), because on the support the \(U'\)-value is already determined by the \(U\)-value. Thus \(f(W+U')\le f(W)\), giving \(m(U)=m(U+U')\); use symmetry. Choose one row space for each realized partition, including \(0,E\) as additional choices if necessary. Call this finite family \(\mathcal U\). For each \(U\in\mathcal U\) fix \(W_U\supseteq U\) attaining \(m(U)\), and fix a global minimizer \(V\) of \(f\). For words with letters in \(\mathcal A\), the equivalence relations of equality of projected words depend only on the single-letter partitions. We address possible new coincidences in compressing words in §5.

**Types.** Round the masses of \(Z\) to counts totaling \(n\) with individual errors at most one in the counts. Use all \(k\)-by-\(n\) matrices \(z\) whose columns have these exact counts. For all large \(n\) the rounded masses are positive, and the entropy of any induced partition changes by \(O(1/n)\), uniformly because the partitions are finite in number. For \(L\le W\le E\) the number of distinct \(A_W\)-words with the prescribed projected counts and a fixed compatible \(A_L\)-word equals
\[
 \exp\big(n(h(W)-h(L))+O(\log n)\big).
 \tag{7}
\]
This follows by taking multinomial counts within each block of positions of the fixed coarser word and applying \(\log j!=j\log j-j+O(\log(j+2))\). Counts of finer labels determine the compatible coarser counts. The estimate is uniform in \(L,W\).

**A rank-preserving finite field.** Choose an invertible \(k\)-by-\(k\) matrix \(B\) whose first \(\dim V\) rows are \(A_V\). For the matrices \(I_k\) and \(A_{W_U}\) (\(U\in\mathcal U\)), consider all the corresponding finite lists of projected digit differences \(A(a-b)\), \(a,b\in\mathcal A\), for each such matrix \(A\). We can reduce the entries of the digits and the matrices \(B,B^{-1},A\) into a single finite field \(K\) of order \(q\), preserving addition and multiplication among these entries and the ranks of **all** matrices whose columns come from any one such list. It suffices to invert the finitely many nonzero minors from those lists before reduction. The field is fixed independently of word length.

Here are details of the specialization. For the finite list of real numbers including the required inverses, choose a maximal algebraically independent sublist \(x_1,\ldots,x_j\) over \(\mathbb Q\). Each other number satisfies a polynomial relation over \(\mathbb Z[x_1,\ldots,x_j]\) with nonzero leading coefficient. Invert the product \(g\) of these leading coefficients, taking \(g=1\) if the product is empty. Over \(R=\mathbb Z[x_1,\ldots,x_j,1/g]\) the algebra \(S\) obtained by adjoining the listed numbers is a finite module, by the resulting monic relations. Choose integer specializations of the \(x_i\) at which \(g\) is nonzero and reduce modulo a prime not dividing that value; this maps \(R\) onto a finite field with kernel \(\mathfrak m\). The ring \(S/\mathfrak m S\) is finite and nonzero. Indeed if \(S=\mathfrak m S\), a finite list of module generators would be fixed by a matrix with entries in \(\mathfrak m\). The determinant of the identity minus that matrix would annihilate every generator, hence \(1\), although it is one modulo \(\mathfrak m\). Taking a maximal-ideal quotient of this nonzero finite ring gives the field \(K\). Inverting the nonzero minors prevents their vanishing, and zero minors remain zero.

## 4. A common random slice

Fix one compatible \(A_V\)-word and restrict the full type class to that word, leaving a family \(\mathcal C_0\) of size \(\exp(n(h(E)-h(V))+O(\log n))\) by (7). Put \(b=\lceil nt/\log q\rceil\). Choose an \(n\)-by-\(b\) matrix \(\Lambda\) of independent uniform field entries. Independently choose a uniform \((k-\dim V)\)-by-\(b\) matrix \(R_0\). Keep the words \(z\in\mathcal C_0\) for which the **last** \(k-\dim V\) rows of
\[
 \overline B\,\overline z\,\Lambda
\]
equal \(R_0\). Bars denote the finite-field reduction. The first \(\dim V\) rows are automatically common to all words since \(A_V z\) was fixed. Write \(\mathcal C\) for the retained family. Empty matrices give the evident no-restriction convention.

Each word survives with probability \(q^{-b(k-\dim V)}\), so
\[
 \mathbb E|\mathcal C|
 =\exp\big(n(f(E)-f(V))+O(\log n)\big)
 =\exp\big(n F(E)+O(\log n)\big).
 \tag{8}
\]
Fix a word \(z\in\mathcal C_0\) and condition on its retention. The matrix \(\Lambda\) remains uniform, because whatever \(\Lambda\) is, the independent label has the same probability of matching. Every retained \(z'\) then satisfies
\[
 (\overline {z'}-\overline z)\Lambda=0
\]
by invertibility of \(\overline B\). For any fixed matrix of rank \(a\) over \(K\), the probability that it annihilates \(\Lambda\) is \(q^{-ba}=\exp(-nta+O(1))\), for ranks at most \(k\).

**Fibers through the retained word.** For \(U\in\mathcal U\), split possible words \(z'\) with \(A_U z'=A_U z\) by the real left kernel \(W\) of \(z'-z\). It contains \(U\). There are only a bounded number of possible kernels, as each is the annihilator of a span of a subset of the finite digit-difference list. For each such \(W\), at most \(\exp(n(h(E)-h(W))+O(\log n))\) words are possible by (7). The rank of the reduced difference is \(k-\dim W\) by specialization. Therefore, conditional on retaining \(z\), the expected size of its \(U\)-fiber in \(\mathcal C\) is at most
\[
 \exp\big(n(f(E)-m(U))+O(\log n)\big)
 =\exp\big(n(F(E)-F(U))+O(\log n)\big).
 \tag{9}
\]

**Total projection counts.** For the same \(U\) take \(W=W_U\). A projected \(W\)-word \(w\) appearing in \(\mathcal C\) must satisfy
\[
 (\overline w-\overline{A_W z})\Lambda=0.
\]
We need only this necessary condition. Split candidates by the subspace \(L\le W\) corresponding, via the basis \(A_W\), to the left kernel of \(w-A_Wz\). Again there are only a bounded number of choices. For each \(L\), (7) bounds the number of candidates by \(\exp(n(h(W)-h(L))+O(\log n))\), as the \(L\)-word is fixed. The reduced rank is \(\dim W-\dim L\). Thus, still conditional on retaining \(z\), the expected number of distinct \(U\)-words in \(\mathcal C\) is at most the expected number of \(W\)-words, which is at most
\[
 \exp\big(n(f(W)-m(0))+O(\log n)\big)
 =\exp\big(n F(U)+O(\log n)\big).
 \tag{10}
\]
Here \(f(L)\ge m(0)\) for every \(L\), and \(f(W)=m(U)\).

By Markov's inequality, conditional on retaining any fixed \(z\), with probability at least \(1/2\) all its fiber counts and all the total projection counts obey (9) and (10) with an extra factor \(4|\mathcal U|\) on the corresponding deterministic upper bounds. Call such a retained word good. By (8) and linearity of expectation some outcome has at least half the expected retained count in good words. Keep just those words, writing the result as \(\mathcal C_*\). This is nonempty, its size is \(\exp(nF(E)+O(\log n))\) using also the \(E\)-projection upper bound, and it satisfies all the upper bounds of (2) at word level. Indeed every nonempty fiber through a good word can only shrink upon pruning. The partition observation in §3 makes these estimates uniform for **all** real row spaces.

## 5. Compression without losing uniformity

Encoding words by a large base works for any fixed finite list of projections. For (2), however, a projection can depend on the chosen encoding. We use a stronger compression observation.

Let \(\mathcal C_*\) be any finite collection of \(k\)-by-\(n\) real word matrices on the alphabet \(\mathcal A\), and put \(D_0=|\mathcal A-\mathcal A|\). There is an integer column \(c\in\mathbb Z^n\) such that the map \(z\mapsto zc\) is injective on \(\mathcal C_*\) and, for every real matrix \(A\) with \(k\) columns, each fiber of \(z\mapsto Azc\) combines at most \(D_0^k\) distinct values of the **matrix** \(Az\).

To choose \(c\), take the finite set of differences \(D=z'-z\) of word matrices. Consider all minors of matrices with up to \(k\) columns of the form
\[
 [\,D_1 x\ \cdots\ D_j x\,],\qquad x\in\mathbb R^n .
\]
Choose \(c\) avoiding the zeros of every nonidentically-zero minor. This is possible because a nonzero real polynomial (here the product of these minors) cannot vanish on the whole integer grid, by induction on the number of variables. The size-one minors give injectivity.

Fix a fiber of \(Azc\) and a base word \(z_0\) in it. Choose differences \(D_i=z_i-z_0\), \(1\le i\le r\), within the fiber so that the columns \(D_i c\) are a basis of the span of all \((z-z_0)c\) there. A singleton fiber needs no argument. For any \(D=z-z_0\) in that fiber, near \(c\) one has
\[
 D x=\sum_{i=1}^r a_i(x)D_i x
\]
with differentiable coefficients. Indeed a pivot minor stays nonzero, and when \(r<k\) all augmented minors of order \(r+1\) vanish identically because they vanish at \(c\). When \(r=k\) the pivot alone suffices. Solving on the pivot rows gives rational functions of \(x\), regular there. Differentiate in any direction at \(c\) and apply \(A\). Since \(A D_i c=0\), the terms from differentiating coefficients vanish. Hence, as matrices,
\[
 A D=\sum_i a_i(c) A D_i .
\]
All such \(AD\) therefore lie in a space of dimension at most \(r\). At most \(r\) matrix entries suffice to distinguish points of that space, by choosing pivot coordinates. At each entry there are at most \(D_0\) possible values, as it is one fixed row applied to a digit difference. This proves the observation.

Apply the observation to the family in §4 and take \(C_n=\{zc:z\in\mathcal C_*\}\). No projection count increases, and a largest fiber can grow by at most the constant \(D_0^k\). The size of \(C_n\) equals \(|\mathcal C_*|\). Since the product of the number of images and the largest fiber size is at least \(|C_n|\), the two upper estimates give both matching lower estimates. Integer digits give integer vectors. This proves Theorem 1. \(\square\)

## 6. Composition and scope

Write \(\mathcal T_t h=F_t\) for the operation (1). It has the semigroup law
\[
 \mathcal T_s(\mathcal T_t h)=\mathcal T_{s+t}h\qquad (s,t\ge0).
\]
Indeed in the composed minimum over \(U\subseteq W\subseteq L\), the expression before normalization is \(h(L)-t\dim L-s\dim W\), up to a common additive constant. For fixed \(L\), take \(W=L\). Normalizing at zero cancels the common constant. Also \(\mathcal T_0 h=h\), since \(h\) is increasing.

The operation is \(2\)-Lipschitz in the uniform norm, since each of the two minima changes by at most the uniform error, and \(\mathcal T_t(a h)=a\mathcal T_{t/a}(h)\) for \(a>0\). Thus it preserves the uniform closure of the profiles \(a h_Z\) of scaled finite laws, by (3), including the integer version. More generally any continuous positively homogeneous inequality on linear-projection profiles passes to this envelope. Theorem 2 spells out one usable one-sided consequence. The construction is asymptotic; it does not assert exact finite realization of arbitrary real-valued profiles, or settle the arithmetic Kakeya conjecture.

[PZ]: https://arxiv.org/pdf/2411.13395v1#page=2
[S]: https://github.com/blakestone-x/math/blob/e67e705a2a98cedc6086f689d838ad1161bd9721/Katz-Tao/three-slope-minimum-and-folded-entropy-coefficient-3479/theorem.md
[MC]: https://arxiv.org/pdf/1310.5957#page=3
