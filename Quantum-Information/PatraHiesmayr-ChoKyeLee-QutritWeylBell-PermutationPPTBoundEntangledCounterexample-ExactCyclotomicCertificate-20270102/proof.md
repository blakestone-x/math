# Permutation-PPT does not imply separability for two-qutrit Weyl Bell states

**Verified explicit counterexample, 2027-01-02.** In contrast to the two-ququart tensor-Pauli theorem of Patra–Hiesmayr and the companion two-octit tensor-Pauli theorem, permutation-PPT is not sufficient for separability in the standard two-qutrit Weyl–Heisenberg Bell basis. Every matrix in the counterexample is strictly PPT. The state is not absolutely PPT under arbitrary global unitaries, and does not constitute a counterexample to the general absolute-PPT/absolute-separability conjecture.

## 1. Exact theorem and source

Let \(\omega=e^{2\pi i/3}\), \(X|j\rangle=|j+1\rangle,\ Z|j\rangle=\omega^j|j\rangle\), with indices in \(\mathbb F_3\). Let
\[
 |\Phi_{k,l}\rangle=3^{-1/2}\sum_{j\in\mathbb F_3}\omega^{lj}|j,j+k\rangle,\qquad
 B_{k,l}=|\Phi_{k,l}\rangle\langle\Phi_{k,l}|.
\]
For \(p=(p_{k,l})\) a probability array, \(\rho_p=\sum p_{k,l}B_{k,l}\). A law is permutation-PPT if all states obtained by permuting its nine Bell coefficients have positive partial transpose.

**Theorem 1.** The two-qutrit Bell-diagonal state with the explicit rational array
\[
 \boxed{\quad p=\frac1{1000}
       \begin{pmatrix}
       325&66&66\\
       66&66&66\\
       115&115&115
       \end{pmatrix}\quad}
 \tag{1}
\]
is entangled, and all permutations of its nine coefficients have strictly positive partial transpose. Moreover every probability array \(q\) with \(\|q-p\|_1<1/10000\) has the same two properties. Thus this is not a boundary or exact-degeneracy effect.

**Antecedents and distinction.** A. Patra and B. C. Hiesmayr, *On the separability of Bell-diagonal states with absolutely positive partial transposition*, arXiv:2610.12000v1 (8 October 2026), https://arxiv.org/html/2610.12000v1. Their §III proves two-qutrit absolute-PPT Bell-diagonal states are separable by the stronger necessary absolute-PPT inequality \(p_{(1)}\le p_{(7)}+p_{(8)}+p_{(9)}\), where coefficients decrease; their §IV proves two-ququart tensor-Pauli permutation-PPT states are separable. These are different basis-specific assertions. The present theorem shows the permutation-PPT strengthening of their qutrit result is false. Their concluding §V explicitly proposes further Bell-basis permutation/separability criteria. Our result does not contradict either of their theorems.

The positive-map witness below is the classical Cho–Kye–Lee generalized Choi map, *Generalized Choi maps in three-dimensional matrix algebra*, Linear Algebra Appl. 171 (1992), 213–224, DOI https://doi.org/10.1016/0024-3795(92)90260-H. The precise positivity criterion and witness matrix are also stated in Ha–Kye, arXiv:1107.2720v1, pp. 1–2, https://arxiv.org/pdf/1107.2720, directly read. We credit this imported positivity theorem; the counterexample is the new coefficient choice and the exact all-permutation PPT proof.

## 2. Partial transpose reduces to one three-dimensional phase-point matrix

Define Hermitian phase-point matrices on \(\mathbb C^3\) by
\[
 A_{x,z}|j\rangle=\omega^{2z(x-j)}|2x-j\rangle,\qquad x,z,j\in\mathbb F_3.
 \tag{2}
\]
They are selfadjoint involutions, since applying the index reflection twice cancels the phase. Their trace is one because the unique fixed index is \(j=x\), of phase one. In particular \(\|A_{x,z}\|=1\). They satisfy \(\sum_{x,z}A_{x,z}=3I\), either by the root-of-unity sum in (2) or by checking matrix entries.

For any law \(q\), the partial transpose on the first factor is
\[
 \rho_q^\Gamma=\frac13\sum_{k,l}\sum_{i,j}
                  q_{k,l}\,\omega^{l(i-j)}|j,i+k\rangle\langle i,j+k|.
 \tag{3}
\]
This preserves the three subspaces indexed by total index \(r\), spanned by \(\{|s,r-s\rangle:s\in\mathbb F_3\}\). On such a subspace the term with \((k,l)\) sends \(s\) to \(r-k-s\), with phase \(\omega^{l(2s+k-r)}\). Put \(x=(r-k)/2,\ z=-l\); this is exactly the operator \(A_{x,z}\) in (2). In \(\mathbb F_3\), \(x=k-r\), so all blocks are translates of the \(r=0\) block. Conjugating via the cyclic shift \(X\) realizes those translates. Thus the partial transpose is unitarily equivalent to a direct sum of three identical blocks:
\[
 \rho_q^\Gamma \simeq \frac13 H(q)\oplus\frac13 H(q)\oplus\frac13 H(q),
 \qquad
 H(q)=\sum_{k,l}q_{k,l} A_{k,-l}.
 \tag{4}
\]
Consequently strict PPT of every permutation of \(q\) is exactly positive definiteness of every coefficient placement in the \(3\times3\) Hermitian matrix \(\sum_{x,z}q'_{x,z}A_{x,z}\). The reflection \((k,l)\mapsto(k,-l)\) is just a fixed label permutation.

## 3. Three exact affine-orbit matrices certify every PPT permutation

We first record the exact affine covariance of (2), so the following small tables are a human proof, independently of the attached finite checker. Conjugation by \(X^u\) and \(Z^v\) translates \(x\) by \(u\) and \(z\) by \(v\) respectively. The diagonal unitary \(D_c|j\rangle=\omega^{cj^2}|j\rangle\) gives
\[
 D_c A_{x,z}D_c^*=A_{x,z+2cx};
\]
indeed the added exponent is \(c((2x-j)^2-j^2)=4cx(x-j)\). With the discrete Fourier matrix \(F_{s,j}=\omega^{sj}/\sqrt3\), direct summation gives
\[
 F A_{x,z}F^*=A_{-z,x}.
\]
The two linear transformations above generate \(\operatorname{SL}(2,\mathbb F_3)\): they include all elementary shears in both coordinates, via conjugation by the rotation, and elementary row operations over the field reduce any determinant-one matrix to identity. Ordinary coordinatewise complex conjugation sends \(A_{x,z}\) to \(A_{x,-z}\), adding an antiunitary determinant-minus-one transformation. Thus every affine invertible transformation of \(\mathbb F_3^2\) preserves the spectrum of the phase-point mixture (unitary or antiunitary conjugation).

Scale all weights by \(1000\). For (1) a placement has one entry 325 (spike), three entries 115 (medium points), and five entries 66. Translate the spike to zero. The remaining unordered medium set \(T\) consists of three distinct nonzero vectors in \(\mathbb F_3^2\). There are exactly three linear \(\operatorname{GL}(2,\mathbb F_3)\) orbit types:

1. \(T\) contains an antipodal pair \(u,-u\). The third point lies outside their line, so choosing \(u\) and the third point as a basis gives representative indices \(\{01,02,10\}\).
2. No antipodal pair and \(T\) is collinear. This is an affine line avoiding zero; choosing two of its independent points gives the unique third as the negative of their sum. A representative is \(\{10,11,12\}\).
3. No antipodal pair and \(T\) is noncollinear. Choose two independent points \(u,v\). The third must have both coordinates nonzero in that basis; otherwise it would be equal or antipodal to a previous point. It is one of \(u+v,u-v,-u+v,-u-v\). The last is exactly the collinear case; for each of the other three, one member of the unordered triple is the sum of the other two. Thus a representative is \(\{01,10,11\}\).

This classifies every placement by an affine covariance of the entire spectrum. In the lexicographic phase labels \(00,01,02,10,11,12,20,21,22\), the three corresponding scaled matrices \(M=1000H\) are, directly from (2),
\[
 M_1=\begin{pmatrix}555&0&49\\0&247&210\\49&210&198\end{pmatrix},
 \quad
 M_2=\begin{pmatrix}457&0&0\\0&345&259\\0&259&198\end{pmatrix},
\]
\[
 M_3=\begin{pmatrix}
 506&0&49+49\omega\\
 0&296&210-49\omega\\
 -49\omega&259+49\omega&198
 \end{pmatrix}.
 \tag{5}
\]
The entries in \(M_3\) use \(\bar\omega=-1-\omega\); the displayed conjugates are therefore exact. For all three \(M_{01}=0\). Their first, second and third leading principal minors are
\[
\begin{array}{c|r|r|r}
 & M_{00}&\det M_{\{0,1\}}& \det M\\\hline
 M_1&555&137085&2074283\\
 M_2&457&157665&561653\\
 M_3&506&149776&208706
\end{array}
\tag{6}
\]
All are strictly positive. The determinants are computed over \(\mathbb Z[\omega]\) with \(\omega^2=-1-\omega\); for example \( |49+49\omega|^2=2401\) and \(|210-49\omega|^2=56791\). Thus Sylvester's criterion proves each matrix strictly positive. By covariance and the exhaustive three-case classification, every placement is strictly positive.

As an independent finite verification, the attached standard-library checker enumerates the \(9\binom83=504\) distinct placements and evaluates every leading minor exactly as an integer pair in \(\mathbb Z[\omega]\). It returns
\[
 \min\text{ leading minors}=(198,1229,208706),
\]
and determinant histogram \(208706\) with multiplicity 216, \(561653\) with multiplicity 72, and \(2074283\) with multiplicity 216. These are exact integer results, not eigenvalue sampling. They agree with (5)–(6).

## 4. Strict entanglement detected by a classical positive map

Define the unnormalized generalized Choi map \(\Psi\) on \(3\times3\) matrices, with off-diagonal entries \(-x_{ij}\), and diagonal
\[
 (\Psi(X))_{00}=a x_{00}+b x_{11}+c x_{22},\quad
 (\Psi(X))_{11}=c x_{00}+a x_{11}+b x_{22},\quad
 (\Psi(X))_{22}=b x_{00}+c x_{11}+a x_{22},
\]
where
\[
 a=\frac1{10},\quad b=\frac{13}{20},\quad c=\frac54 .
\]
The Cho–Kye–Lee positivity criterion, checked in the actual Ha–Kye source above, states in the range \(0\le a\le1\) that positivity holds for \(a,b,c\ge0\), \(a+b+c\ge2\), and \(bc\ge(1-a)^2\). Normalizing by \(a+b+c\) does not affect positivity. Here the sum is exactly two and
\[
 bc=\frac{13}{16}=\frac{325}{400}>\frac{324}{400}=(1-a)^2.
\]
Thus the Choi matrix \(W=\sum_{i,j}|i\rangle\langle j|\otimes\Psi(|i\rangle\langle j|)\) is block-positive: for every product vector its quadratic form is \(\langle v,\Psi(|\bar u\rangle\langle\bar u|)v\rangle\ge0\). Its expectation on any separable state is consequently nonnegative.

In the Bell basis of §1, \(W\) is diagonal. On the zero-shift subspace \(\{|j,j\rangle\}\), the Choi matrix has diagonal \(a\) and all off-diagonal entries \(-1\). Its eigenvalues are \(a-2\) on the constant vector and \(a+1\) on the two orthogonal Fourier vectors. On the shift-one subspace \(\{|j,j+1\rangle\}\), \(W\) is the scalar \(c\); on the shift-two subspace it is \(b\), by the diagonal formula for \(\Psi(E_{jj})\). The ordered coefficient array (1) therefore gives
\[
 \begin{split}
 \operatorname{Tr}(W\rho_p)
 &=\frac1{1000}\{325(a-2)+132(a+1)+198c+345b\}\\
 &=-\frac{11}{20000}<0 .
 \end{split}
 \tag{7}
\]
This proves entanglement without any optimization, numerical witness, or unverified positivity test.

## 5. Robustness and exact distinction from absolute PPT

Each matrix in (5) has trace \(1000\). Since its three eigenvalues are positive and their product is at least \(208706\), the smallest eigenvalue is at least \(208706/(1000^2/4)=0.834824\); here the product of the two other positive eigenvalues is bounded by the square of their average, at most \(500^2\). Thus every normalized matrix \(H\) for a permutation of \(p\) has smallest eigenvalue at least \(0.000834824\). For any perturbation \(q\) with \(\|q-p\|_1<1/10000\), and for any permutation \(\pi\),
\[
 \|H(\pi q)-H(\pi p)\|
 \le\sum_v |q_v-p_v|\|A_v\|=\|q-p\|_1,
\]
because all \(A_v\) are involutions. This is smaller than the uniform smallest eigenvalue bound. Hence all partial transposes remain strictly positive. Also \(W\) has operator norm \(19/10\) from its Bell eigenvalues, and \(\|\rho_q-\rho_p\|_1=\|q-p\|_1\) by their common Bell basis. The absolute change in (7) is at most \(19/(10\cdot10000)=0.00019<11/20000\). Thus all those \(\rho_q\) remain entangled, proving the explicit relative-open neighborhood.

The state is not absolutely PPT. For any absolute-PPT bipartite state of dimensions at least two, its largest eigenvalue must be no greater than the sum of its three smallest eigenvalues: the partial transpose of a projector onto a two-dimensional maximally entangled vector embedded in the bipartite systems has one eigenvalue \(-1/2\), three eigenvalues \(+1/2\), and zeros elsewhere. A global unitary can arrange the largest state eigenvalue in the negative direction and the three smallest in the positive directions. For (1) the resulting expectation is \((-325+3\cdot66)/2000<0\). This also explains exactly why the Patra–Hiesmayr qutrit necessary condition for absolute PPT is not applicable. The result is a genuine failure of the permutation-PPT strengthening, not of the full absolute-PPT conjecture.

## 6. Source and audit status

Exact source gate: Patra–Hiesmayr arXiv:2610.12000v1 §III, IV, V actual read; Ha–Kye arXiv:1107.2720v1 pp1–2 actual explicit map and positivity theorem with Cho–Kye–Lee 1992 original DOI above. Native independent current dual 17:24 UTC AIRR 5408/WRS 14045 actual live: no matching two-qutrit Weyl Bell all-permutation PPT vs separability theorem or counterexample; closest WRS-P004422 concerns NPT stabilizer distillation, AIRR cyclic phase-invariant two-qutrit PPT/realignment and switches concern different problems. Direct exact search returned only Patra–Hiesmayr's qutrit absolute-PPT result and two-ququart permutation-PPT theorem, and the current E19 review explicitly distinguishes them. Own canonical complete untruncated tree at actual 46c0024298 (Linear-Algebra 871, Math-Physics 162, Mathematical-Physics 3771, Numerical-Linear-Algebra 179, Operator-Algebras 42, Quantum-Information 777 entries) checked broad Patra/Hiesmayr/PermutPPT/Qutrit PPT Bell/Choi aliases; no matching result, only the distinct previously published zero-error PPT-distillation Weyl-Bell support classification. Fresh 17:33 UTC direct exact search confirms scope: nearest 2026 group-theoretic qutrit magic-simplex PPT/realignment transformation work concerns affine subgroup invariance, not all S9 placements. Independent audits completed: root and prior/discovery peers all reconstructed the full proof with HARD receipts. Root and prior independently replayed the full exact Python checker (504 placements and exact witness PASS); discovery independently implemented the cyclotomic integer calculations in V8 and reproduced all minima and histogram counts. No gap found under the credited classical positivity theorem. A short standard-library integer cyclotomic checker verifies all 504 distinct placements plus the exact witness expectation; it is not needed for the three-orbit human proof.