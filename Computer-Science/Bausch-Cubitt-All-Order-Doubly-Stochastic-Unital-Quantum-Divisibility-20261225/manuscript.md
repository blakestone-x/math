# Exact all-fixed-order doubly stochastic matrix divisibility is complete for the existential theory of the reals, even for strictly positive input

Mathematical research note, 25 December 2026. This revision preserves the all-order proof and records its two independent internal mathematical audits, both of which passed the exact previous manuscript (28,484 UTF-8 bytes, SHA-256 `d9e9a81d242567c14fb9e37adc88739c8bab42d18214a6c84d838a83c7b0f969`). We reduce nonnegative rank to the exact existence of a doubly stochastic matrix root of every fixed order \(p\ge2\), including square roots. This standalone all-order revision preserves the odd-order predecessor's nilpotent gadget, flag matrix, spectator and target, and adds a new argument forcing the two spectator sign branches to agree up to one global sign for even exponents. The input matrix is rational, strictly entrywise positive, and doubly stochastic, although it is singular. The construction uses a nilpotent rank gadget coupled to a positive spectator matrix with simple and separated nonzero spectrum. Unlike a reduction phrased in terms of a supplied family of roots, this proof treats **all real roots** of the given matrix, including the nonprimary roots in the nilpotent sector. The earlier work of Bausch–Cubitt [1, Corollary 27, Theorem 1 and §4] established NP-hardness for square roots and used an orthogonal flag-space encoding; that mechanism is explicitly credited. The present theorem covers every fixed order \(p\ge2\) and the binary-variable-order decision problem. The even-order step is exactly where additional work beyond unique scalar odd roots is essential.

## 1. Statement

Fix an integer \(p\ge2\). Given a rational doubly stochastic matrix \(Q\), decide whether there is a real doubly stochastic matrix \(T\) of the same order with \(T^p=Q\). Doubly stochastic means every entry is nonnegative and every row and column sums to one. The input is specified explicitly by binary rational entries. The witnesses may be arbitrary real matrices; no rational-witness promise or finite supplied list of candidates is made.

**Theorem.** This language is \(\exists\mathbb R\)-complete under deterministic polynomial-time many-one reductions, already for strictly entrywise positive rational doubly stochastic \(Q\) such that the nonzero eigenvalues are positive, simple, and real, and the zero generalized eigenspace carries a nilpotent operator of index exactly three. In particular the nonzero spectral modes have only discrete scalar root choices, while the singular generalized-zero sector can carry genuine continuous root freedom. The input \(Q\) is singular and is not promised non-derogatory. The membership upper bound is with respect to the ordinary real-witness exact decision model. The classification implies membership in NP iff \(\mathrm{NP}=\exists\mathbb R\); this is conditional, not an unconditional complexity-class separation.

Membership is immediate: introduce \(T\)'s entries as real variables, express nonnegativity and its row/column sums, and impose the polynomial equations \(T^p=Q\). For fixed \(p\) this has polynomial length (e.g. by using matrix-product intermediates). For the variable-order problem with \(p\ge2\) given in binary, repeated squaring and binary exponentiation use only \(O(\log p)\) auxiliary matrices and matrix-product identities. Thus membership also holds with binary \(p\); hardness follows by restricting to \(p=2\). Well-formed rational doubly stochastic input can also be verified in polynomial time.

The proof is a companion to the nonnegative/stochastic matrix and CPTP channel exact divisibility theorems. Here we cannot use the absorbing-state trick: uniform stationarity of a doubly stochastic matrix rules out nontrivial transient states. Instead we use a zero-spectrum encoding in a mean-zero direction of an auxiliary flag space, with simple separated nonzero modes; odd scalar roots are unique, and the additional even-order argument exploits entrywise domination and near-permutation rigidity.

## 2. A polynomially bounded nilpotent nonnegative-rank gadget

For completeness we recall the exact earlier classical reduction. We use Shitov's nonnegative rank completeness theorem [2, arXiv:1606.09068, Theorem 2]: given a nonnegative rational \(m\times n\) matrix \(M\), decide if \(M=XY\) for nonnegative real factors with inner dimension at most \(r\), where \(r\) is supplied. This is \(\exists\mathbb R\)-complete. Removing zero rows and columns does not alter nonnegative rank. If the matrix is empty or \(r\ge\min(m,n)\), answer yes directly; if \(r=0\) and \(M\ne0\), answer no directly. These exceptions can be sent to fixed yes/no instances from the same construction below. Thus we work with nonzero \(M\), every row and column nonzero, and \(1\le r<\min(m,n)\). We can pad a factorization with zero columns/rows to use exactly \(r\) slots.

Construct the nonnegative square matrix \(A=A_p(M,r)\) with vertex indices
\[
 \{o\},\quad d_1,\ldots,d_{p-1},\quad I=\{i_1,\ldots,i_m\},
 \quad H_1,\ldots,H_{p-1},\quad K=\{k_1,\ldots,k_n\},
\]
with each \(H_j\) of size \(r\). The order is \(N=m+n+p+(p-1)r\). Put the following nonzero blocks in \(A\), and all other entries zero:
\[
 A_{o,I}=\mathbf1_m^{\mathsf T},\qquad A_{d_j,H_j}=\mathbf1_r^{\mathsf T},
 \qquad A_{I,K}=M .
 \tag{1}
\]
Then \(A^3=0\), \(A^2\ne0\), and every directed support path of length two of \(A\) passes through \(o\). Let
\[
 R=2+m+r+\sum_{i,k}M_{ik} .
 \tag{2}
\]
This rational has polynomial bit length and bounds all entries of \(A\).

We prove the exact statements
\[
 \operatorname{rank}_+(M)\le r\iff
 \exists B\ge0,\ B^p=A,
 \qquad
 \operatorname{rank}_+(M)\le r\Longrightarrow
 \exists B\ge0,\ B^p=A,\ \max_{i,j}B_{ij}\le R .
 \tag{3}
\]
Here \(B\ge0\) is entrywise, not PSD.

**Forward.** Normalize the nonzero columns of \(X\) so their sums are one, compensating by the inverse scaling in the corresponding rows of \(Y\). Empty factor slots may be assigned any fixed probability column in \(X\) and zero row in \(Y\). In this normalization \(X_{ij}\le1\) and the sum of all entries of \(Y\) equals the sum of all entries of \(M\). Construct \(B\) as a consecutive-level directed path of blocks:
\[
 o\to d_1\to\cdots\to d_{p-1}\to I\to H_1\to\cdots\to H_{p-1}\to K .
\]
The singleton transitions are weight one; \(d_{p-1}\to I\) has all weights one; \(I\to H_1\) is \(X\); consecutive \(H_j\to H_{j+1}\) are identity matrices; \(H_{p-1}\to K\) is \(Y\). All entries not belonging to these consecutive transitions are zero. A \(p\)-step walk from \(o\) ends in \(I\) with weight one per endpoint; a \(p\)-step walk from each \(d_j\) ends in \(H_j\) with weight one per endpoint, since columns of \(X\) sum to one; and the \(p\)-step block from \(I\) to \(K\) equals \(XY=M\). No other nonzero \(p\)-step block is possible from the consecutive levels. Thus \(B^p=A\) and (2) bounds the entries of our chosen witness.

**Reverse.** Suppose \(B\ge0\) with \(B^p=A\), with no assumption on its support. Then \(B^{3p}=0\), so its support graph is a DAG. If a directed support path had length at least \(2p+1\), its vertices at positions \(0,p,2p\) and \(1,p+1,2p+1\) would give two vertex-disjoint directed length-two support paths of \(A\), since \(B\ge0\) ensures every existing path contributes a positive entry to the required power. This contradicts their shared vertex \(o\). So the maximum length in the support DAG of \(B\) is at most \(2p\).

For any vertex \(x\), let \(a_B(x)\) and \(b_B(x)\) be the greatest lengths of incoming and outgoing paths in the support of \(B\), respectively. Since the graph is acyclic they concatenate without a repeated vertex, hence their sum is at most \(2p\). Define \(a_A,b_A\) analogously. A longest \(B\) path may be sampled at every \(p\)-th step finishing (for incoming paths) or starting (for outgoing paths) at \(x\), and a longest \(A\) path can be lifted to \(B\) by replacing every arc by a length-\(p\) support path; acyclicity prevents repetitions. Thus
\[
 a_A(x)=\lfloor a_B(x)/p\rfloor,\qquad
 b_A(x)=\lfloor b_B(x)/p\rfloor .
 \tag{4}
\]
By the input's no-zero-row/column condition, \(i\in I\) has \(a_A(i)=b_A(i)=1\), so \(a_B(i)=b_B(i)=p\). Every \(k\in K\) has \(a_A(k)=2\), hence \(a_B(k)=2p\). For \(1\le j\le p-1\), any intermediate vertex \(x\) at position \(j\) along a \(B\) path of length \(p\) from \(i\in I\) to \(k\in K\) must satisfy \(a_B(x)\ge p+j\), \(b_B(x)\ge p-j\), and their sum is at most \(2p\). Equality holds, so by (4), \(a_A(x)=1,b_A(x)=0\). In (1) the only such vertices are those in \(H=\bigcup_j H_j\). The sets
\[
 E_j=\{x\in H:a_B(x)=p+j,\ b_B(x)=p-j\},
 \qquad 1\le j\le p-1
\]
are pairwise disjoint, and since \(|H|=(p-1)r\), some \(j\) has \(|E_j|\le r\). For each entry of \((B^p)_{I,K}\), expansion through the position-\(j\) intermediate index has only \(E_j\) contributing nonzero terms: a nonzero product of the nonnegative powers corresponds to two support paths concatenating to the required length-\(p\) path. Therefore
\[
 M=(B^j)_{I,E_j}(B^{p-j})_{E_j,K}.
\]
The factors are nonnegative, have inner size at most \(r\), and \(M\ne0\) rules out empty \(E_j\). This establishes (3). A fixed yes source may be \(M=(1)\), \(r=1\); a fixed no source may be \(M=I_2\), \(r=1\); both satisfy (3) without needing the strict upper bound on \(r\). Thus preprocessing is valid.

This gadget is unchanged from our direct classical companion; its no-zeros assumptions have no application restriction on the ultimate doubly stochastic input, which will be strictly positive.

## 3. A rational flag matrix with exactly one zero mode

Let
\[
 u=(1,1,-2)^{\mathsf T}/\sqrt6,\quad
 U=uu^{\mathsf T}=\frac16
 \begin{pmatrix}1&1&-2\\1&1&-2\\-2&-2&4\end{pmatrix},\qquad
 P=\begin{pmatrix}
 2/3&0&1/3\\
 0&2/3&1/3\\
 1/3&1/3&1/3
 \end{pmatrix}.
 \tag{5}
\]
The vector \(u\) is unit and orthogonal to the all-ones vector of order three. In particular \(U\) is a rational orthogonal projector with all row and column sums zero. The matrix \(P\) is rational, symmetric and doubly stochastic; it annihilates \(u\). Its eigenvectors \(\mathbf1_3,(1,-1,0)^{\mathsf T},u\) are mutually orthogonal, with eigenvalues respectively \(1,2/3,0\), as verified by direct multiplication. In particular \(PU=UP=0\) and \(P^p\) has the same zero eigenspace as \(P\).

We will use the zero position \(P_{12}=0\) with \(U_{12}=1/6>0\). The only zero positions of \(P\) are \(12,21\), and \(U\) is positive on both. Each nonzero entry of \(P\) is at least \(1/3\). Direct multiplication shows every entry of \(P^2\) is at least \(1/9\): the smallest entry \(12\) or \(21\) equals \(1/9\). Since left or right multiplying by a suitable stochastic matrix averages existing entries, every entry of \(P^j\) is at least \(1/9\) for \(j\ge2\). This flag construction is elementary and related in spirit to [1, Lemmas 25–26 and Corollary 27] but is designed for a nilpotent generalized eigenspace with separated positive spectator modes.

## 4. The strictly positive rational spectator with simple spectrum

For the order \(N\) of the nilpotent gadget, let \(J_N\) be the all-ones \(N\times N\) matrix, and \(L_N\) the usual unweighted graph Laplacian of a path on \(N\) vertices. (The construction here has \(N\ge2\).) Put
\[
 F= \frac{19}{20}I_N+\frac1{20N}J_N-\frac1{200}L_N .
 \tag{6}
\]
The matrix \(F\) is rational symmetric, row and column sums one, and strictly entrywise positive: each off-diagonal entry is at least \(1/(20N)\), and each diagonal entry is at least \(19/20-2/200+1/(20N)>1/(20N)\). Thus every entry of \(F^j\) is at least \(1/(20N)\) for \(j\ge1\), again by stochastic averaging.

We check its spectrum. The real symmetric tridiagonal \(L_N\) has nonzero consecutive off-diagonals \(-1\), hence every eigenvalue is simple: for an eigenvector, the first coordinate and a scalar eigenvalue determine the second coordinate from the first row equation, then each subsequent coordinate by the three-term recurrence; a zero first coordinate implies the vector is zero. Therefore each eigenspace has dimension at most one, and reality and symmetry imply algebraic multiplicity one. Also \(L_N\succeq0\) from its sum-of-difference-squares quadratic form, its kernel consists exactly of constants because the path is connected, and \(\lambda_{\max}(L_N)\le4\) from
\[
 x^{\mathsf T}L_Nx=\sum_{i=1}^{N-1}(x_i-x_{i+1})^2\le4\sum_i x_i^2.
\]
It commutes with \(J_N\); indeed \(L_NJ_N=J_NL_N=0\). Thus \(F\) has simple eigenvalue \(1\) on constants and the remaining \(N-1\) eigenvalues \(19/20-\lambda/200\) on \(L_N\)'s nonconstant eigenvectors, all distinct and between \(93/100\) and \(19/20\). There is no collision with \(1\). Therefore the \(2N\) nonzero eigenvalues of \(P\otimes F\) are all positive and simple: one family is the spectrum of \(F\) in \([93/100,1]\), and the other is \(2/3\) times that spectrum, in the disjoint band \([31/50,2/3]\). Its \(N\)-dimensional kernel is \(u\otimes\mathbb R^N\). This uniform spectral separation is why an otherwise natural rank-one spectator would be insufficient here: its zero modes would mix with the nilpotent sector.

## 5. The positive doubly stochastic target and all its roots

Set \(c=1/(1000 N R)\), a positive rational of polynomial bit length, with \(R\) as in (2). Define the \(3N\)-square rational target
\[
 Q=P^p\otimes F^p+ U\otimes c^p A .
 \tag{7}
\]
Every row and column sum of the first summand is one, whereas every row and column sum of the second is zero because \(U\) has those zero sums. We verify strict entrywise positivity without assuming the source yes. Since \(p\ge2\), every entry of the first summand is at least \(1/(180N)\) by the averaging bounds. Every entry of \(A\) lies in \([0,R]\), \(R\ge1\), and \(\max_{a,b}|U_{ab}|\le1\). The magnitude of every entry of the second summand is at most
\[
 c^p R \le (1000N)^{-p} < 1/(180N).
 \tag{8}
\]
Thus \(Q\) is strictly positive and doubly stochastic, in particular irreducible. This property holds on no-instances as well as yes-instances.

The rational matrix \(Q\) has generalized-zero eigenspace \(u\otimes\mathbb R^N\), on which it acts by \(c^p A\), of nilpotency index exactly three. On its complementary spectrum the eigenvalues are the positive simple \(p\)-th powers of the nonzero eigenvalues of \(P\otimes F\). These powers are distinct, real, and positive. This follows directly by taking the orthogonal decomposition of the flag space into eigenspaces of \(P,U\); the summands in (7) act in complementary flag sectors and annihilate each other. The target is singular, with a nontrivial nilpotent generalized-zero sector.

Let
\[
 W=\mathbf1_3\mathbf1_3^{\mathsf T}/3,\qquad
 V=vv^{\mathsf T},\quad v=(1,-1,0)^{\mathsf T}/\sqrt2.
\]
The rational orthogonal projectors \(W,V,U\) sum to the identity and \(P=W+(2/3)V\). We isolate all possible real roots, with no positivity assumption initially.

**Lemma 1 (all real roots of the target).** For every integer \(p\ge2\), every real matrix \(T\) satisfying \(T^p=Q\) necessarily has the form
\[
 T=W\otimes E+\frac23 V\otimes D+U\otimes cB,\qquad
 E^p=D^p=F^p,\quad B^p=A ,
 \tag{9}
\]
where \(E,D\) are real symmetric and simultaneously diagonal with \(F\) in its fixed real orthonormal eigenbasis, while \(B\) is an unrestricted real matrix of order \(N\). For odd \(p\), \(E=D=F\). For even \(p\), the eigenvalues of \(E\) and of \(D\) are each obtained by assigning an arbitrary sign to the corresponding eigenvalue of \(F\) in that basis. In particular then \(E^2=D^2=F^2\). Conversely all matrices of the displayed form with the given power identities satisfy \(T^p=Q\).

*Proof.* Every \(T\) with \(T^p=Q\) commutes with \(Q\), since \(T T^p=T^p T\). Thus \(T\) preserves each real eigenspace of \(Q\) associated with a nonzero eigenvalue, and also its generalized-zero eigenspace (indeed \(Q^\ell T=TQ^\ell\) ensures preservation of \(\ker Q^\ell\), in particular \(\ell=3\)). These spaces form a direct sum of the whole real vector space. Every nonzero eigenvalue is simple, so \(T\) acts by a real scalar on its real eigenline. On \(W\otimes\mathbb R^N\), the eigenlines are exactly \(w\otimes f_j\), where \(w=\mathbf1_3/\sqrt3\) and \(Ff_j=\lambda_j f_j\) in an orthonormal eigenbasis with positive \(\lambda_j\). Their target eigenvalues are \(\lambda_j^p\), and the real roots are uniquely \(\lambda_j\) for odd \(p\), or \(\pm\lambda_j\) for even \(p\). Similarly on \(V\otimes\mathbb R^N\) these lines are \(v\otimes f_j\) and have target eigenvalues \(((2/3)\lambda_j)^p\), with odd scalar root \((2/3)\lambda_j\) and even possibilities \(\pm(2/3)\lambda_j\). Dividing the latter roots by \(2/3\) defines the eigenvalues of \(D\). This describes \(E,D\) as claimed. There is no room for nilpotent mixing with the nonzero sectors or for additional complex-valued root choices, because \(T\) is real and each nonzero eigenline is one-dimensional over \(\mathbb R\).

On the generalized-zero space \(u\otimes\mathbb R^N\), use its isometric identification with \(\mathbb R^N\) via \(x\mapsto u\otimes x\), and denote the represented restriction of \(T\) by \(c B\), defining a real matrix \(B\). Its \(p\)-th power is \(c^p A\) by (7), so \(B^p=A\). On the entire space this restriction and zero elsewhere is \(U\otimes cB\). The three orthogonal flag sectors give exactly (9). Conversely, the three summands in (9) annihilate each other in both orders and \(W,V,U\) are projectors; thus raising (9) to the \(p\)-th power gives (7). \(\square\)

The remaining task is to show any doubly stochastic \(T\) of (9) forces \(B\ge0\), despite the even-order sign freedom. For odd \(p\) this immediately follows from the \(12\) flag block, because \(E=D=F\) and
\(T_{12}=cB/6\). We give the whole even case next.

**Lemma 2 (the two spectator signs must agree up to a global sign).** Suppose \(p\) is even and \(T\) in (9) is doubly stochastic. Then there is \(s\in\{-1,1\}\) with \(D=s E\). Consequently either \(T_{12}=cB/6\) or \(T_{11}=cB/6\), and necessarily \(B\ge0\).

*Proof.* First average over the two flag indices in \(T\): for every \(1\le i,j\le N\),
\[
 E_{ij}=\frac13\sum_{a=1}^3\sum_{b=1}^3 T_{(a,i),(b,j)} .
 \tag{10}
\]
Indeed the sum of entries of \(W\) is three, and the sums of entries of \(V,U\) are zero. Since \(T\ge0\), \(E\ge0\). Summing (10) over \(j\) or over \(i\) gives one in each case from the row or column sums of \(T\). Thus \(E\) is doubly stochastic, and Lemma 1 also makes it symmetric.

From \(W,V,U\) explicitly, the corresponding \(N\)-square flag blocks of \(T\) are
\[
 T_{11}=\frac13(E+D)+\frac16 cB,\qquad
 T_{12}=\frac13(E-D)+\frac16 cB,\qquad
 T_{13}=\frac13(E-cB).
 \tag{11}
\]
Nonnegativity of these three blocks implies, entry by entry,
\[
 2|D|-2E\ \le\ cB\ \le\ E ,
 \quad\text{and hence}\quad |D|\le \tfrac32 E,
 \tag{12}
\]
where \(|D|\) is the matrix of entrywise absolute values. This did not require any positivity or boundedness of \(B\).

We now exploit the near-identity choice (6). Every diagonal entry of \(F\) is at least \(19/20-2/200=47/50\). Because \(p\) is even, Lemma 1 gives \(E^2=F^2\), so for every row \(i\),
\[
 \sum_{j=1}^N E_{ij}^2=(E^2)_{ii}=(F^2)_{ii}
 \ \ge\ F_{ii}^2\ \ge\ (47/50)^2=2209/2500 .
 \tag{13}
\]
The first equality uses symmetry of \(E\), and the last lower bound uses symmetry of \(F\). Since \(E\) has nonnegative rows of sum one, the greatest entry in each row is at least that row's sum of squared entries. Define \(\epsilon=1-2209/2500=291/2500\). In each row select an index \(\pi(i)\) whose entry is at least \(1-\epsilon>1/2\). Such an entry is unique. Two different rows cannot select the same column, because the column sum is one. Therefore \(\pi\) is a permutation of the \(N\) indices. Let \(\Pi\) be the permutation matrix with \(\Pi_{i,\pi(i)}=1\). We have the exact row estimates
\[
 \sum_{j\ne\pi(i)}E_{ij}=1-E_{i,\pi(i)}\le\epsilon,
 \qquad \|E-\Pi\|_\infty\le2\epsilon ,
 \tag{14}
\]
where \(\|M\|_\infty=\max_i\sum_j|M_{ij}|\) is the induced row-sum matrix norm. No identification of \(\Pi\) or its action on \(F\)'s eigenbasis is necessary.

The constant vector \(\mathbf1_N\) is the unique \(F\)-eigenline of eigenvalue one. Since \(D\) acts diagonally in the same eigenbasis, \(D\mathbf1_N=s\mathbf1_N\) with \(s\in\{-1,1\}\), the sign of its scalar root on that line. By (12) and (14),
\[
 \sum_{j\ne\pi(i)}|D_{ij}|\le \tfrac32\epsilon .
\]
Using the signed row sum \(s\), it follows that
\[
 |D_{i,\pi(i)}-s|\le \tfrac32\epsilon,\qquad
 \|D-s\Pi\|_\infty\le3\epsilon .
\]
Consequently
\[
 \|D-sE\|_\infty \le \|D-s\Pi\|_\infty+\|\Pi-E\|_\infty
 \le 5\epsilon=\frac{291}{500}<1.
 \tag{15}
\]

But \(E,D\) are diagonal in one fixed orthonormal \(F\)-eigenbasis, and each of their scalar eigenvalues is one of the two signs of the corresponding \(\lambda_j(F)\). If \(D\ne sE\), then some coordinate has opposite sign and \(D-sE\) has an eigenvalue of absolute value \(2\lambda_j(F)\ge 186/100>1\), by the minimum spectral bound from (6). This contradicts (15), since the absolute value of every eigenvalue is bounded by any induced operator norm (apply the norm to an eigenvector). Therefore \(D=sE\) exactly. This is an exact equality, not an approximate recovery or a small-tolerance guarantee.

If \(s=1\), (11) gives \(T_{12}=cB/6\). If \(s=-1\), (11) gives \(T_{11}=cB/6\). In either case the nonnegativity of that full \(N\)-square submatrix forces \(B\ge0\) entry by entry. \(\square\)

This supplies the complete reverse implication for all fixed \(p\ge2\): any unrestricted real doubly stochastic \(T\) satisfying \(T^p=Q\) yields \(B\ge0\) with \(B^p=A\), and (3) gives \(\operatorname{rank}_+(M)\le r\). The crucial even-order lemma requires only \(D=\pm E\), not uniqueness of the individual stochastic root \(E\) or its underlying approximate permutation.

Conversely, for a yes source choose \(B\ge0\) with \(B^p=A\) and entries bounded by \(R\), as constructed in §2, and use \(E=D=F\) in (9). Thus \(T=P\otimes F+U\otimes cB\). All entries of either of its zero-baseline flag blocks \(12,21\) are nonnegative by \(U_{12}=U_{21}>0\). On every nonzero-baseline flag block each entry of the first term is at least \(1/(60N)\) by (5)–(6), whereas the magnitude of the second term is at most \(cR=1/(1000N)\). These entries are strictly positive. Consequently \(T\ge0\). Since \(U\) has zero row and column sums, this \(T\) has row and column sums exactly one. Therefore it is doubly stochastic, and \(T^p=Q\) by Lemma 1.

This proves the iff between nonnegative rank at most \(r\) and doubly stochastic root existence of the strictly positive target (7). For fixed \(p\), the dimensions \(N,3N\), rational bit lengths in all formulas, and the work to compute powers in (7) are polynomially bounded in the source description. The scalar \(c\) requires a rational sum in (2), with bit length bounded by the sum of the input denominator bit lengths plus logarithmic dimension terms. Powers have fixed exponent. No approximation, diagonalization computation, irrational coordinates in the input, or eigenvalue extraction is needed. Although the proof expresses \(U\) using the unit vector involving \(\sqrt6\), \(U\) itself is exactly the rational matrix in (5). The same proof covers square roots \(p=2\) directly. This completes the proof of the theorem.

## 6. Exact comparison and limitations

The problem of doubly stochastic square-root existence was considered by Bausch–Cubitt [1], and NP-hardness is already part of their Corollary 27, Theorem 1 and conclusion. Their Lemma 25 uses an orthogonal flag-space encoding that maps candidate matrices in a supplied family to doubly stochastic matrices when nonnegative; Lemma 26 compares roots using that encoding. This is prior conceptual credit for flag-sector constructions. The underlying root-family approach is different from the current exact arbitrary-real-root setting on a singular nilpotent generalized eigenspace. In particular, a spectator with additional zero eigenmodes cannot be presumed to isolate the embedded zero sector. Here this is addressed explicitly by (6), which has full positive spectrum with simple eigenvalues separated between the two nonzero flags, and Lemma 1. In the odd case scalar signs are forced; the even case cannot be settled by the same linear argument. Lemma 2 supplies the additional mechanism: entrywise domination \( |D|\le3E/2\), near-permutation concentration of \(E\), and the spectral gap force \(D=\pm E\), exposing a nonnegative copy of the nilpotent root \(B\) in either flag block. The new theorem also has strictly positive input, rather than an absorbing-state construction. The earlier NP-hardness, orthogonal-flag method and finite-family results remain credited.

Bausch–Cubitt's statement of NP containment in Lemma 21 is based on a polynomial-sized matrix witness that can be powered and checked, without a general real-root bit-size representation theorem. Our classification is consistent with their NP-hardness and says that NP membership in this exact unrestricted model (including square roots) is equivalent to an open equality \(\mathrm{NP}=\exists\mathbb R\); no unconditional contradiction is claimed. It is also not a claim about the complexity of checking a given candidate root.

We have not proved hardness for invertible or non-derogatory inputs: all our targets have a nontrivial nilpotent generalized-zero space. No result is claimed about arbitrary unital quantum channels or continuous-time stochastic embedding. The distinction between strictly entrywise positive input and invertible input is essential here.

## 7. Prior search and references

The primary Bausch–Cubitt text [1], arXiv:1411.7380v2, §2.5 Lemmas 25–26 and Corollary 27, and §4 were screened; the prior square-root result and orthogonal flag method are explicit above. Direct WRS catalog (12,447 works) searched doubly stochastic matrix root existential theory reals, odd order doubly stochastic matrix root, and doubly stochastic divisibility, each zero. Exact 1411.7380 was zero in the preceding classical companion gate. Conventional searches combining doubly stochastic root/divisibility, ETR, odd orders, and Bausch–Cubitt yielded [1] and general unrelated stochastic-matrix literature, with no exact matching classification. Direct EvidencePress release search for doubly stochastic divisibility returned no match. Internal repository searches for doubly stochastic divisibility and doubly stochastic root returned unrelated science/optimization and catalog mentions, not an all-fixed-order classification. The earlier completed classical companion explicitly excludes doubly stochastic matrices. This standalone revision extends the exact odd-order predecessor (21,763 bytes, SHA-256 `b5ddde89606ad5cb0e2e77374dbe7065dd36fb41d7d0a3b513637530b6f9492b`), whose two independent mathematical audits passed. The reviewed odd-order predecessor (22,313 bytes, SHA-256 `701e107efa6b503bd1c34f9cbd136c16110f58ee5e18f0c37cc9e375d60a36cb`) is preserved unchanged. The all-order extension is in §5 Lemmas 1–2 and positivity bound for p≥2; the even case was additionally explored by Taranenko3 independently with a different, more elaborate spectator-sign argument, not needed for Lemma 2. The exact all-order v2 manuscript passed the Director's independent direct mathematical review and Taranenko3's independent even-sector delta cold audit (5,382 bytes, SHA-256 `69eef0288ce23d287c37b60e631e338b117eec36974cbe27a890f5b56a71de53`). Taranenko3 independently explored an alternative sign-rigidity proof as disclosed above and reviewed the exact simpler Lemma 2 used here. Both auditors verified the unrestricted spectral decomposition, near-permutation estimate, signed-row rigidity, exact nonnegative-block extraction and p=2 positivity. Prior Hexagon direct HTTP403 limitation was not circumvented. Priority remains provisional. This revision changes status text only; all mathematical statements, estimates and bibliography are unchanged. No human expert acceptance, external peer review, or Lean formalization is claimed.

[1] J. Bausch and T. Cubitt, *The Complexity of Divisibility*, Linear Algebra and its Applications 504 (2016),64–107, DOI10.1016/j.laa.2016.03.041, https://arxiv.org/pdf/1411.7380v2 , Theorem 1 and Lemma 21, §2.5 Lemmas 25–26, Corollary 27 (physical p14), §4. Prior NP-hardness and orthogonal flag-space encoding explicitly credited.

[2] Y. Shitov, *A universality theorem for nonnegative matrix factorizations*, https://arxiv.org/pdf/1606.09068 , Theorem 2. Prior exact nonnegative rank completeness.

Companion dependency record: *Nonnegative and stochastic matrix root existence is complete for the existential theory of the reals in every fixed root order*, exact original 22,542 bytes SHA-256 9f5c2ee9cb26ca3c7dc51e65b41b26181493d49a10a88770e79bfbe9b9ec6510; reviewed version 23,074 bytes SHA-256 13961829d839837a93ca603609f0070e8b0b3f64f320dfe193e9cd7d0c0e4988. The due prior credit and its exact nilpotent gadget are recalled in §2, including the uniform bound on a constructed yes-root, so no external unpublished argument is needed.

**End of research note.**
