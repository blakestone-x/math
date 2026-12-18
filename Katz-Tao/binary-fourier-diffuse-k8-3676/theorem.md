# Sharp binary Fourier certificate for diffuse arithmetic K8

**Scope.** An exact nonlinear result for two-element cyclic satellite alphabets, with integer binary representatives of the core and an exact native-lifting corollary. It does not prove unrestricted arithmetic K8. It includes a law where all 28 satellites, not just 25, are jointly indispensable, no nonconstant component is individually recoverable twice, and the native affine span is full. The structure is a uniform marginal for all non-anchor bits, not a sparsity or redundant-information hypothesis.

Let \(n\ge7\), \(m=\binom n2\), \(N=n+m\), and use weights \(w_{\emptyset}=w_{\{i\}}=1,\ w_{\{i,j\}}=6/(n-1)\), with four unit satellites per edge as in 3660–3673. First evaluate **all** row values in \(\mathbb F_2\), and write \(A=(Y,T)\in\mathbb F_2^N\) for the non-anchor vector. Each measured row is \(R_i=X+\lambda_i(A)\). The total row weight is \(W=4N+1\).

## Exact criterion for any binary row family

Let \(A\) be uniform on any affine subspace \(a_0+E\) of dimension \(d\), let \(X\in\mathbb F_2\) have completely arbitrary conditional law given \(A\), and group the rows by the character of the linear restriction \(\lambda_i|_E\). Define \(W_*=\max_\chi\sum_{i:\lambda_i|_E=\chi}w_i\). Then exactly
\[
\sum_i w_i H(R_i)\ \ge\ W-W_*\,[1-H(X\mid A)].
\]
The coefficient \(W_*\) is best possible, including at conditional entropy zero. When the total row weight is (4N+1), the weighted target \(4d+H(X\mid A)\) holds for **every** binary conditional anchor law on this marginal if and only if \(W_*\le4(N-d)+1\).

Proof. With uniform expectation on \(u\in E\), put \(f(u)=\mathbb E[(-1)^X\mid A=a_0+u]\). Each row's bias is, up to its fixed affine sign, the Walsh coefficient \(\widehat f(\chi)\). The bit entropy deficit
\[
\Delta(z)=1-h_2((1+z)/2)
=\frac1{\log 2}\sum_{j\ge1}\frac{z^{2j}}{2j(2j-1)}
\]
is even and has positive coefficients; the formula also holds at \(z=\pm1\) by monotone convergence. For each \(j\), Parseval and Jensen give
\[
\sum_\chi|\widehat f(\chi)|^{2j}
\le\left(\sum_\chi|\widehat f(\chi)|^2\right)^j
=(\mathbb E f^2)^j\le\mathbb E |f|^{2j}.
\]
Sum with positive coefficients to get \(\sum_i w_i\Delta(\mathbb E(-1)^{R_i})\le W_*\mathbb E\Delta(f)\). For sharpness choose \(X\) to be the additive binary linear form whose Walsh character maximizes the class weight. Exactly that group's rows are constant, all others uniform, and \(H(X\mid A)=0\). Algebra gives the claimed iff: the excess lower bound is \(W-4d-1-(W_*-1)[1-H(X\mid A)]\), nonnegative throughout \(0\le H(X\mid A)\le1\) under the criterion; the sharp deterministic endpoint rules out any greater \(W_*\).

## Why the criterion always holds for these K_n rows

Use the same weight-capacity idea as [3660](https://github.com/blakestone-x/math/blob/08104527241d37b9622311ee24482c3780ebfd30/Katz-Tao/joint-affine-stochastic-repair-3660/theorem.md), now over \(\mathbb F_2\). Every proper linear subspace \(U\subset\mathbb F_2^{N+1}\) has weighted nonzero-row capacity at least \(4\dim U\). Here is a field-specific justification to avoid implicitly importing rational geometry.

Let \(P\) be the core projection of \(U\), \(B\) its pure-satellite kernel, \(k=\dim B\), and \(q\ge k\) the number of active satellite coordinates on \(B\). The active coordinate edges already supply \(4q\) units. If \(P\) is proper and contains the \(X\)-axis then all core rows are nonzero on \(P\), paying \(4n+1\ge4\dim P\). Otherwise \(P\) proper injects into its \(Y\) projection. On the uniform law on \(P\) the entropy of each row is exactly the indicator that it is nonzero, and the core weighted entropy ordering of [3494, §3](https://github.com/blakestone-x/math/blob/6534e41673c745cbd6bf8b8bc681c57269be3eec/Katz-Tao/simplicial-kakeya-and-graph-exponents-3494/theorem.md) pays \(4H(Y)+H(X\mid Y)=4\dim P\). That ordering is valid over \(\mathbb F_2\): at every pairing, observing \(X+\sum_{j\in F}Y_j\) and \(X+\sum_{j\in F}Y_j+Y_i\) recovers \(Y_i\) by subtraction, and the required nonempty face hit weight is \(s+6[\binom n2-\binom{n-s}2]/(n-1)\ge4s\). No use of characteristic zero is needed. If \(P\) is full, the core capacity is \(4(n+1)-3\). When \(q>k\) the active coordinates compensate the deficit. Otherwise \(q=k\) and properness of \(U\) forces \(k<m\). On an inactive coordinate, \(T_e\) descends to a linear form on full \(P\); its four satellite restrictions are distinct (their mutual differences are distinct nonzero \(Y\) forms), so at least three are nonzero. This pays the deficit too.

For a character class on \(E\), put \(U=\{(X,A):A\in E,\ X=\chi(A)\}\). This proper subspace has dimension \(d\) and precisely the class's rows vanish. Therefore \(W-W_*\ge4d\) as required. In particular, for the full uniform marginal all measured characters are distinct, so \(W_*=1\); there is no structural restriction whatever on the stochastic channel \(X\mid A\).

## Cyclic and native consequences

Take the integer representatives \(X,Y_i\in\{0,1\}\), retaining the actual integer core rows and using \(T_e\) cyclic modulo two. Reducing an integer core row mod two cannot increase its entropy; the target \(4H(Y,T)+H(X\mid Y,T)\) is unchanged by the representation. The binary inequality therefore proves the fixed-weight cyclic arithmetic inequality for these laws. More strongly, lift all fresh variables to native integers via \(D_e=T_e+2Q_e\), where the random integer vector \(Q\) is finitely supported and independent of all the bits; its coordinates may be arbitrarily dependent. For each native satellite, the residue mod two is its binary row, and conditional on the full bit vector its quotient is a translate of \(Q_e\), giving entropy at least the binary row entropy plus \(H(Q_e)\). The native target adds exactly \(4H(Q)\), since the lifts record \((T,Q)\) injectively and \(Q\) is independent. The four satellite rows per edge add at least \(4\sum_e H(Q_e)\ge4H(Q)\). This proves the **native rational fixed-weight** inequality exactly on these lifts, and hence the ordinary 145 max-row bound at \(n=8\).

Example: Take all \(Y_i,T_e\) independent fair bits and let \(X=\bigoplus_{e}T_e\). Choose \(Q_e\) independent with at least two possible values each. Given \(Y\) and any proper subset of native \(D\) coordinates, the missing parity makes \(X\) uniform, while all 28 reconstruct it. Also native \(D\) coordinates are mutually independent; any random component individually determined by two distinct coordinates must be constant (its two reconstructions are independent and equal). The joint rational affine span is full: varying any \(Q_e\) alone forces any proposed affine relation to have zero coefficient at that \(D_e\); varying \(Y\), then \(X\), kills all remaining coefficients. Consequently this example is genuinely diffuse in the sparse and redundant senses and not an affine-deficient law. This does not say that no earlier certificate of any kind could prove it.

Primary context [Pohoata–Zakharov](https://arxiv.org/abs/2411.13395); cyclic context [3671](https://github.com/blakestone-x/math/blob/8363bf6fc4b1cee38f892674c6302645885f67ba/Katz-Tao/redundantly-decoded-latent-k8-3671/theorem.md) and [3673](https://github.com/blakestone-x/math/blob/7d8ba321976395e5e2e64bbe7e3cb818f92e2341/Katz-Tao/sparse-and-redundant-satellite-k8-3673/theorem.md). No claim of priority, publication or independent peer review.

## Higher binary powers via a causal digit filtration

The exact cyclic and native result extends to any common modulus \(2^r\). Choose representatives \(X,Y_i\in\{0,\ldots,2^r-1\}\) and let \(T_e\) be modulo \(2^r\). Read all digits from least significant to most. At position \(j\) write \((X_j,A_j)\) for their bit vector, and let \(\mathcal F_{j-1}\) be the full earlier input bits. Assume the conditional law of \(A_j\) given \(\mathcal F_{j-1}\) is uniform on some affine binary subspace that may depend on \(A_{<j}\) but not on \(X_{<j}\). Given \(\mathcal F_{j-1}\) and \(A_j\), the channel for \(X_j\) is arbitrary. In particular, \(A\) may be uniform on the full product, with any causal anchor channel; dimension and affine shift of each allowable marginal may also depend on its earlier bits.

For a measured sum mod \(2^r\), its \(j\)-th digit is exactly the binary sum of the input \(j\)-th digits plus the carry from earlier positions; conditional on \(\mathcal F_{j-1}\) this carry is a constant. Earlier digits of each row are determined by \(\mathcal F_{j-1}\). Hence its entropy is at least the sum of the entropies of its individual digits conditioned on \(\mathcal F_{j-1}\). The already proved binary inequality applies for every positive-probability earlier history, and thus summing the conditional targets gives
\[
\begin{aligned}
\sum_j\{4H(A_j\mid\mathcal F_{j-1})+
                H(X_j\mid A_j,\mathcal F_{j-1})\}
&=3\sum_j H(A_j\mid\mathcal F_{j-1})+H(X,A)\\
&=3H(A)+H(X,A)=4H(A)+H(X\mid A).
\end{aligned}
\]
The second line uses precisely the nonanticipation condition on \(A_j\), which says its earlier-anchor bits reveal no extra information about its next marginal digit after its own earlier digits are known. This step does not presume the future anchor bits independent or erase correlations from the target. It proves the fully mod-\(2^r\) row statement and thus the cyclic-satellite arithmetic statement by retaining the larger entropy of the actual integer core rows. The native lifting proof above works verbatim with \(D_e=T_e+2^rQ_e\). Moduli not powers of two and arbitrary anticipatory anchor laws with more than one digit are not claimed.

### An explicit anticipation ledger

More generally suppose only that each \(A_j\mid\mathcal F_{j-1}\) is uniform affine, allowing the subspace to depend on earlier anchor bits. For each history let \(d_j\) and \(W_j\) be its dimension and maximum collision weight, and \(e_j=1-H(X_j\mid A_j,\mathcal F_{j-1}=\text{that history})\). The same argument gives the following lower bound for the fully modular weighted excess:
\[
\sum_j\mathbb E[4(N-d_j)-(W_j-1)e_j]
-3\sum_j I(A_j;X_{<j}\mid A_{<j}).
\]
Indeed the bracket is the exact surplus supplied by the sharp binary estimate over the conditional target; the discrepancy between the sum of conditional targets and the true target is the displayed information term by the entropy chain rule. This is only a sufficient inequality, not an exhaustive treatment of noncausal channels.

For a concrete genuinely anticipatory example in \(\mathbb Z/4\mathbb Z\) at \(n=8\), take \(A\) completely uniform and let \(X_0\) be the parity of the 28 high satellite bits. Let \(X_1\) be arbitrary conditional on the inputs. At digit 0 the marginal is full and \(W_0=1\). At digit 1, given the past including \(X_0\), the next non-anchor digit is uniform on the affine hyperplane cut out by the dense satellite parity. No two distinct measured characters restrict identically there: their difference has Hamming support at most six, whereas the normal has support 28. Thus \(W_1=1\), with surplus \(4\) against anticipation cost exactly \(3\) bits. No proper subset of the 28 coordinates retains all anchor information since it does not determine the low anchor bit, even given \(Y\). The lift to native arithmetic applies unchanged.

### Nonuniform mixing of parallel affine supports

In the one-bit result, one may take \(A\) to be an arbitrary mixture of uniform laws on cosets of one fixed direction space \(E\). Write \(B\) for the coset, \(v=H(X\mid A)\), and use \(W_*\) calculated on \(E\). Conditioning each row on \(B\), applying the binary estimate within each coset, and forgetting the conditioning gives
\[
\sum_iw_iH(R_i)-4H(A)-v
\ \ge\ 4(N-H(A))-(W_*-1)(1-v).
\]
Here \(H(A)=d+H(B)\) and \(H(X\mid A,B)=v\). In particular, if \(E^\perp\) contains none of the nonzero differences of measured forms (so \(W_*=1\)), arbitrary nonuniform mixing of its cosets obeys the inequality for any binary anchor channel. Examples include biasing a dense parity of all 28 satellite bits by an arbitrary amount. This is a distinct nonuniform class, not a result for unrestricted marginals.