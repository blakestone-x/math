# The fixed-colour generalized pancake spectral-gap conjecture

## Abstract

We resolve the fixed-colour spectral-gap limit conjectured by Greaves and Zhu for generalized pancake graphs: for every fixed number \(m\ge3\) of colours, their unnormalized adjacency spectral gap tends to \(2\) as the number \(n\) of symbols tends to infinity. The burnt case \(m=2\), whose limit is \(1\), follows from a prior exact result of Nistal and his scalar estimate. We prove a quantitative lower bound \(2-O_m(n^{-1/9})\) for \(m\ge3\). The mechanism is a uniform positive comparison for all nonzero effective Fourier charge sectors. The one- and two-charge sectors have gap at least \(1-O_m(n^{-1/9})\) on the averaged-colour, sum-of-prefixes scale. A retained-bond compression, inspired directly by Nistal's work on the separate quotient-gap equality classification, reduces any sector containing at least three nonzero effective charges to nonzero smaller sectors. This yields a scalar recurrence which forces the sharp constant. The proof needs no character-ratio estimate or enumeration of high-dimensional representations, and addresses the earlier asymptotic conjecture rather than re-proving the already reported quotient-gap equality classification.

## 1. Statement and prior scope

Fix \(m\ge2\), let \(P(m,n)\) be the undirected generalized pancake graph on \(\mathbb Z_m\wr S_n\) where a move reverses a prefix and advances or decreases every colour in that prefix by one. The two directions coincide when \(m=2\). Set \(q_m=1\) when \(m=2\), and \(q_m=2\) otherwise. The degree is \(q_m n\). Write \(\psi_{m,n}\) for the unnormalized adjacency spectral gap, the largest adjacency eigenvalue minus the second largest, or equivalently the second eigenvalue of the combinatorial Laplacian.

Greaves and Zhu [GZ, Conjecture 1] explicitly conjectured
\[
 \lim_{n\to\infty}\psi_{m,n}=
 \begin{cases}1&m=2,\\2&m\ge3.\end{cases}                         \tag{1}
\]
Direct source: arXiv:2509.09425v1, Conjecture 1, which combines earlier conjectures of Blanco–Buehrle. Their Theorem 1.1 proves the strict upper bounds in (1) for all \(n\ge2\). Blanco [B, Theorem 1.1] proved that the normalized gap is of order \(1/n\) for every fixed \(m\), with a nonsharp lower constant depending on \(m\). The September 3 revision [B] also introduces a distinct Conjecture 5.1 on when the full spectral gap equals the gap of the one-symbol colour-position quotient, following Gu's strict counterexample at \(m=6,n=2\). Nistal [N] reported a complete Lean-backed resolution of that distinct classification: equality precisely when \(2\le m\le5\), or \(m=6,n\ge7\). His actual written proof and scalar supplement are directly inspected and credited below; in particular the burnt case equals its one-mark natural block whose explicit lower bound tends to one. For \(m\ge7\), [N, Section 5] gives strict inequality against the quotient using the positive opposite-pair upper comparison, but does not obtain the sharp asymptotic lower bound for the full gap in those colours. Our result does not claim first solution of that equality classification.

**Theorem 1.** For every fixed \(m\ge3\), there is a positive constant \(C_m\) such that for all sufficiently large \(n\),
\[
            2(1-C_m n^{-1/9})\le\psi_{m,n}\le2.                \tag{2}
\]
Hence the \(m\ge3\) part of (1) holds. The \(m=2\) part is the immediate consequence of [N] and [N-scalar] explained in Section 6. Thus the conjectured limits hold for every fixed number of colours.

The rate in (2) is not claimed optimal, nor uniform as \(m\) grows. The result for large \(m\) at fixed \(n\), including exact spectral reduction and a heat mixing profile, is a separate result with entirely different scale and is not needed here.

## 2. Fourier form and a positive comparison problem

Represent a coloured permutation as an unsigned symbol list \(\sigma=(\sigma_1,\ldots,\sigma_n)\) with a colour attached to each symbol. Fourier transform in the \(n\) symbol colours. For a fixed vector of charges \(a\in(\mathbb Z_m)^n\), the invariant sector consists of functions
\[
 \exp(2\pi i\sum_j a_j b_j/m) u(\sigma),
\]
where \(b_j\) is the colour attached to symbol \(j\). The Fourier basis of the colour group makes these sectors exhaustive and mutually orthogonal. This is the same exact decomposition used in [N, Section 1], and we include the formula to make the normalization clear.

Let \(R_k\) reverse the first \(k\) positions. Averaging over the two colour directions (or using the one distinct direction when \(m=2\)), then summing over prefix lengths, gives the sector operator
\[
 (L_a u)(\sigma)=n u(\sigma)-
     \sum_{k=1}^n\cos\left(\frac{2\pi}{m}\sum_{i\le k}a_{\sigma_i}\right)
                                          u(R_k\sigma).        \tag{3}
\]
The actual unnormalized Laplacian multiplies these blocks by \(q_m\). Each multiplier is unchanged under its own prefix reversal. Thus the matrix is Hermitian, and each generator term \(I-DR_k\) is positive semidefinite: the diagonal \(D\) is real, has norm at most one, and commutes with the symmetric involution \(R_k\).

We abstract the positive comparison in (3). Let \(G\) be any fixed finite abelian group, written additively, and \(w:G\to[0,1]\) satisfy
\[
        w(0)=1,\qquad w(g)\le c<1\quad(g\ne0),                 \tag{4}
\]
for a fixed constant \(c\in(0,1)\). No additional hypothesis on \(w\) is needed. For a charge vector \(a\in G^n\), define
\[
       E_a(u)=\sum_{\sigma\in S_n}\sum_{k=1}^n
       \left(|u(\sigma)|^2
         -w\!\left(\sum_{i\le k}a_{\sigma_i}\right)
                 \operatorname{Re}(\overline{u(\sigma)}u(R_k\sigma))\right),
                                                                  \tag{5}
\]
with counting-measure norm \(\|u\|^2=\sum_\sigma |u(\sigma)|^2\).
The corresponding matrix is Hermitian and positive. The following identity, since reversal is an involution preserving its coefficient, will be used throughout:
\[
 E_a(u)=\sum_{\sigma,k}(1-w_{\sigma,k})|u(\sigma)|^2
       +\frac12\sum_{\sigma,k}w_{\sigma,k}
                    |u(\sigma)-u(R_k\sigma)|^2.               \tag{6}
\]
In particular all displayed terms are nonnegative.

For any nonzero charge vector and any deck order, at least one prefix sum is nonzero: otherwise successive differences of all zero prefix sums would make every charge zero. Thus (4),(6) give the elementary uniform gap
\[
                        E_a(u)\ge(1-c)\|u\|^2,\quad a\ne0.      \tag{7}
\]

**Theorem 2 (positive retained-prefix comparison).** There exists a constant \(C_c\), depending only on \(c\), such that for every finite \(G\), every multiplier (4), every \(n\ge2\) and nonzero \(a\in G^n\), one has
\[
                  E_a(u)\ge(1-C_c n^{-1/9})\|u\|^2.           \tag{8}
\]
The key is that the bound is independent of the number of nonzero charges, the finite group size and the detailed values of the multiplier.

We prove this theorem before returning to the signed cosine coefficients.

## 3. The one- and two-marked position forms

For any nonnegative weight function constant on fibres of a finite quotient and any bijective prefix reversal between two fibres, one can replace the amplitudes on each fibre by their Euclidean norm. Explicitly, if \(S\) is a fibre, \(S'\) its image, and \(f_S\) is the restricted vector, then
\[
 \operatorname{Re}\sum_{\sigma\in S}
       \overline{f(\sigma)}f(R_k\sigma)
              \le \|f_S\|_2\|f_{S'}\|_2 .
\]
The equality of fibre cardinalities is automatic for a bijection. The diagonal part preserves the sum of squared fibre norms. Thus the full energy is bounded below by the corresponding quotient form evaluated on the nonnegative fibre norm function, with exactly the same total norm. Furthermore, on such nonnegative functions an increase in a multiplier can only decrease the form (5). These facts justify all the following reductions with arbitrary initial complex \(u\).

### 3.1. A single nonzero charge

If exactly one symbol has nonzero charge, use the fibre of its position \(i\). Prefix reversals with \(k<i\) leave it unchanged and have multiplier one, while those with \(k\ge i\) have multiplier at most \(c\) and send \(i\) to \(k+1-i\). By the aggregation just given, we may replace the latter multiplier by \(c\) and work with a nonnegative function on positions. Reverse the position index, putting \(d=n+1-i\). The resulting matrix is
\[
       B_n(c)=D-cH,\quad D=\operatorname{diag}(1,\ldots,n),
             \quad H_{de}=1_{\{d+e\ge n+1\}}.                   \tag{9}
\]
In particular \(D\) is the diagonal of row sums of \(H\) (including possible loops), and the form can be written as total potential \((1-c)\sum_d d|u_d|^2\) plus nonnegative weighted squared differences. We show directly that the least eigenvalue is at least \(1-O_c(n^{-1/9})\).

It suffices to treat functions with norm one and energy at most one, since larger energies already satisfy the intended bound. Let \(D_0=\lfloor n^{1/9}\rfloor\) and \(D_1=D_0^4\); for large \(n\) these are positive and \(D_0+D_1<n\). The potential bound gives
\[
      \sum_{d>D_\ell}|u_d|^2
                         \le\frac{1}{(1-c)(D_\ell+1)},
                   \quad \ell=0,1.                           \tag{10}
\]
Write \(u_{\rm lo}\) for the projection on indices \(d\le D_0\), \(u_{\rm hi}\) for its complement. There are no entries of \(H\) between low indices, and every edge of \(H\) from a low index goes to an index at least \(n+1-D_0>D_1\). The low-low form therefore has lower bound \(\|u_{\rm lo}\|^2\). The high-high principal compression is positive semidefinite by (6). The crossing submatrix of \(H\) has every row sum and every column sum at most \(D_0\): a low row has exactly \(d\le D_0\) neighbors, and there are only \(D_0\) low rows. Its operator norm is at most \(D_0\) by Cauchy–Schwarz with the two degree bounds. Hence, using (10) and \(\|u_{\rm lo}\|\le1\),
\[
 \begin{split}
 \langle u,B_n(c)u\rangle
 &\ge \|u_{\rm lo}\|^2-2cD_0\|1_{d>D_1}u\|\\
 &\ge 1-\frac{1}{(1-c)(D_0+1)}
           -\frac{2cD_0}{\sqrt{(1-c)(D_1+1)}}
  =1-O_c(n^{-1/9}).                                          \tag{11}
 \end{split}
\]

### 3.2. Two nonzero charges, with arbitrary sum

If exactly two symbols have nonzero charge, aggregate directly onto the unordered two marked positions \(i<j\). All prefix lengths \(i\le k<j\) touch exactly one charge, so their corresponding weights are at most \(c\), irrespective of which marked symbol is first. All other weights are at most one. Replace the cross weights by \(c\) and the other weights by one. This is a legitimate lower comparison after fibre aggregation, even if the two charges do not sum to zero. If their original weights differed by which mark was inside the prefix, first replace them by \(c\) on every individual deck (taking moduli of amplitudes if necessary), then aggregate; the enlarged weights now are constant on each unordered-position fibre.

Let \(d=j-i\) be the marked distance; the reference positive pair operator is precisely the one used as an upper comparison in [N, Section 5], but here we bound it sharply from below for every fixed \(0<c<1\). Its form on \(v=v(i,j)\) is
\[
\begin{split}
 E_{\rm pair}(v)
 &=\sum_{i<j}d |v(i,j)|^2
    + E_{\rm same}(v)
    -c\langle v,A_{\rm cross}v\rangle,                         \tag{12}\\
 E_{\rm same}(v)
 &=\frac12\sum_{i<j,\ k\ge j}
                  |v(i,j)-v(R_k\{i,j\})|^2 .
\end{split}
\]
Here \(A_{\rm cross}\) is the symmetric nonnegative matrix obtained by summing the permutation transitions corresponding to \(i\le k<j\), which are precisely the \(d\) crossing lengths; it counts loops with their multiplicities. Prefixes \(k<i\) do nothing and hence contribute zero. The terms \(k\ge j\) touch both marks, preserve their distance and have multiplier one. Expanding the crossing summands \(I-cR_k\) proves (12) and also the nonnegative representation
\[
 E_{\rm pair}(v)=(1-c)\sum_{i<j} d|v(i,j)|^2
                   +E_{\rm same}(v)
          +\frac c2\sum_{i<j,\ i\le k<j}
                   |v(i,j)-v(R_k\{i,j\})|^2 .                 \tag{13}
\]
All of these statements include possible loops. Again restrict to norm-one functions of energy at most one. Equation (13) gives the same tail bound (10) with \(d=j-i\).

We need a simple front-position estimate for each fixed gap layer. On the layer with distance \(d\), write \(v_d(i)=v(i,i+d)\), \(1\le i\le n-d\). Noncrossing reversals \(k\ge i+d\) carry the marked pair to \((k+1-i-d,k+1-i)\); the first coordinate then ranges without repetition over \(1,\ldots,n-d+1-i\). For any \(i\le D_1\) and \(d\le D_0\), the number \(M=n-d+1-i\) of such destinations is at least \(n-D_0-D_1+1\). Since the entire same-distance energy is at most one, the sum of squared differences from this vertex to those destinations is at most two (the factor \(1/2\) in (12) is taken into account). A possible self-loop contributes zero. Therefore
\[
 M |v_d(i)|^2
 \le 2\sum_{i'=1}^M |v_d(i)-v_d(i')|^2
             +2\sum_{i'=1}^M |v_d(i')|^2
 \le 4+2=6 .
\]
We used the global norm-one bound on the last sum. Put \(F=\{(i,i+d): d\le D_0,\ i\le D_1\}\). Summing gives
\[
              \|1_F v\|^2
                     \le\frac{6D_0D_1}{n-D_0-D_1+1}.          \tag{14}
\]
This estimate is deterministic for every unit vector of sufficiently small energy; no probabilistic distribution on marked positions is assumed.

Now set \(v_{\rm lo}=1_{d\le D_0}v\) and \(v_{\rm hi}=1_{d>D_0}v\). The crossing matrix between low-gap rows and all columns has row sums at most \(D_0\), since a state of gap \(d\) has exactly \(d\) crossing lengths. Its column sums are also at most \(D_0\): at a fixed destination pair \((i',j')\), reversal of its first mark alone sends that first position to some \(q\in[1,j'-i']\) and fixes \(j'\); as the crossing prefix varies, each resulting distance \(j'-q\) occurs at most once. Consequently at most \(D_0\) of these reversals lead to a low-gap pair. Symmetry of the crossing matrix identifies this with its column count, so the crossing submatrix has operator norm at most \(D_0\).

In addition, a crossing from \((i,i+d)\) to a pair of gap \(d'\le D_1\) is possible only when \(i\le D_1\): the new first position is \(q\in[1,d]\), the second remains \(j=i+d\), and \(d'=j-q\ge i\). Thus every low-gap starting row which crosses to a pair with distance at most \(D_1\) belongs to \(F\). The high-high principal compression of the positive form (13) is nonnegative. Inside the low subspace \(E_{\rm same}\ge0\) and \(d\ge1\), so the noncrossing part of (12) has lower bound \(\|v_{\rm lo}\|^2\). Dropping the high-high form and bounding the low-low and low-high crossing terms using the two preceding facts gives
\[
\begin{split}
 E_{\rm pair}(v)
 &\ge\|v_{\rm lo}\|^2
       -2cD_0\left(\|1_F v\|+\|1_{d>D_1}v\|\right)\\
 &\ge1-\frac1{(1-c)(D_0+1)}
       -2cD_0\sqrt{\frac{6D_0D_1}{n-D_0-D_1+1}}
       -\frac{2cD_0}{\sqrt{(1-c)(D_1+1)}}.                   \tag{15}
\end{split}
\]
For clarity, the low-low cross term appears only once in (12), whereas its low-high counterpart appears twice; the coefficient two in the bound simply covers both. When splitting destinations into \(d\le D_1\) and \(d>D_1\), for the first set use only the source rows \(F\) and total remaining norm at most one, and for the latter use norm \(\|1_{d>D_1}v\|\) with all low source rows. This gives exactly the first line of (15).

Taking \(D_0=\lfloor n^{1/9}\rfloor\), \(D_1=D_0^4\), the first and last errors are \(O_c(n^{-1/9})\). The middle is \(O(D_0^{7/2} n^{-1/2})=O(n^{-1/9})\), since \(D_0+D_1=o(n)\). Thus (15) proves
\[
            E_{\rm pair}(v)\ge(1-O_c(n^{-1/9}))\|v\|^2 .
                                                                    \tag{16}
\]
Together with fibre norm aggregation this handles every charge vector of support size exactly two. All constants in (11),(16) depend only on the fixed upper multiplier \(c<1\).

## 4. Retained-bond compression for three or more charges

We now derive the recurrence for arbitrary numbers of charges without a spectral classification of each charge pattern. The signed-bond compression mechanism is inspired by and explicitly credits the exact finite-modulus arguments of [N, Sections 2 and 4]. We give the all-group analogue and its exact multiplicities, since both the general weight function and the new asymptotic induction matter.

A signed auxiliary deck is a list \((\varepsilon_1\sigma_1,\ldots,\varepsilon_n\sigma_n)\) with \(\varepsilon_i\in\{-1,+1\}\) and all absolute labels distinct. For a prefix flip of length \(k\), reverse the first \(k\) entries and negate each of them. Call this involution \(R_k^{\rm s}\). These auxiliary signs are used only to encode orientations; they are not part of the original colour group or its charges. Lift \(u\) from unsigned permutations to signed decks by making it independent of the signs. Equip the signed-deck space with counting-measure norm. Its norm squared and energy (5), with \(R_k^{\rm s}\) instead of \(R_k\), are exactly \(2^n\) times their unsigned values. The prefix multiplier depends only on the absolute symbols in the prefix.

Define an internal bond to be an oriented pair of consecutive signed entries, taken modulo the identification
\((x,y)\sim(-y,-x)\). A bottom bond is the signed last entry paired with a distinguished sentinel outside the deck; its sign is part of the bond. Each signed deck contains exactly \(n\) distinct bonds (the \(n-1\) internal ones plus the bottom one).

**Bond facts.** Each prefix flip preserves exactly \(n-1\) of the old bonds, and a fixed bond fibre with its retaining moves is isomorphic to the signed-deck graph on \(n-1\) absolute symbols.

To prove the first fact, a flip reverses and negates a contiguous prefix, so every bond within the prefix is unchanged as an equivalence class. Bonds wholly outside it are unchanged. If \(k<n\), the sole cut between the flipped and unflipped parts changes its bond; the absolute labels at the cut change when \(k>1\), and for \(k=1\) the first sign changes, so even then the bond class changes. If \(k=n\), the bottom bond changes to the negative of the original first signed entry (different from the previous bottom since \(n\ge2\)). All internal bonds are preserved. No replacement bond equals another old one: adjacent absolute pairs are distinct, and for the length-one case the changed orientation with the same absolute pair is not equivalent under the identification. For the bottom case the sentinel distinguishes it. Thus each flip loses exactly one old bond as asserted. Retaining a bond is a symmetric relation because a flip is an involution.

For the fibre of an internal bond choose one of its two ordered signed representations \((x,y)\). Replace the adjacent occurrences \((x,y)\) or \((-y,-x)\) in the fibre by a single signed super-symbol, with sign positive in the first representation and negative in the second. The other symbols and their signs stay. This is a bijection from the fibre to all signed decks on the \(n-1\) disjoint labels (one super-symbol, the other \(n-2\) original labels). A prefix flip retaining the bond cannot cut the merged pair. If its prefix includes both entries, the flip reverses and negates their ordered pair, thereby toggling the super-symbol sign exactly as a signed flip does. If it includes neither, their order/sign is unchanged. Thus the \(n-1\) retaining prefix lengths correspond bijectively, in each deck, to all \(n-1\) prefix lengths of the compressed deck, and their moves correspond. For a bottom bond the last signed entry is prescribed; retain lengths \(k<n\) and delete the last entry. This gives exactly the same bijection and correspondence for bottom fibres. The bond facts follow.

Assign the merged symbol the sum in \(G\) of the charges of its two absolute labels; a deleted bottom entry simply removes that charge. The prefix charge sum of every retaining move is unchanged by compression. The new multiplier function on the compressed deck is exactly the original \(w\), evaluated at the new prefix charge. If the original vector has at least three nonzero charges, the compressed charge vector still has at least one: an internal merge removes at most two nonzero charges, and bottom deletion removes at most one. This is the only support-count property we need.

A restriction of the lifted function to a retained fibre, after compression, need not be independent of the auxiliary signs, since its orientation can record the order of a merged pair. We do not make this assumption. Instead norm-aggregate all signed compressed functions over the orientations for each compressed unsigned permutation. Each retaining prefix move maps the sign choices bijectively to sign choices of the destination unsigned permutation, and its multiplier is independent of those signs. The Cauchy–Schwarz inequality of Section 3 therefore shows that the signed compressed energy is bounded below by (5) for the unsigned compressed function of fibre norms, with its norm squared exactly equal to the fibre's total squared norm. This is a deterministic inequality for arbitrary compressed amplitudes.

Let \(g_n\) be the least Rayleigh quotient of (5) over all nonzero vectors of charges in \(G^n\). It is positive by (7), including \(n=1\) where the single-prefix potential gives the same bound. On every retained bond fibre of any vector with at least three nonzero charges, the restricted energy from retaining moves is thus at least \(g_{n-1}\) times that fibre's squared norm.

Sum these inequalities over all bonds (including both orientations modulo the equivalence and the distinct bottom signed labels). Each vertex lies in \(n\) bond fibres, so the squared norms sum to \(n\) times the total norm squared. Each prefix energy summand in (5) is counted exactly \(n-1\) times: for a specific ordered vertex and prefix length, both endpoints lie in precisely its \(n-1\) retained old bond fibres. The form on a fibre counts the same oriented vertex-prefix summand, with exactly the same multiplier by the charge preservation; no factor two is lost in this counting. Hence
\[
 (n-1) E_a^{\rm signed}(u)
                     \ge n g_{n-1}\|u\|_{\rm signed}^2 .
\]
Dividing out \(2^n\) for the lifted function gives the comparison
\[
        E_a(u)\ge \frac n{n-1}g_{n-1}\|u\|^2
         \qquad\text{if at least three charges are nonzero}.   \tag{17}
\]
In particular (17) does not assume that the compressed deck remains in a particular Fourier representation of a signed group. All orientations have been explicitly aggregated by their norms. It also needs no count of the exceptional bonds merging charged symbols, since every fibre retains a nonzero charge.

## 5. Solving the recurrence uniformly in all charge vectors

By (11) and (16), there is a constant \(A_c\) such that the one- and two-charge Rayleigh minima are bounded below by \(1-A_c n^{-1/9}\) for every \(n\ge2\), after increasing the constant for bounded \(n\). In addition (7) gives the uniform lower floor \(1-c\). Write
\[
            b_j=\max\{1-c,1-A_c j^{-1/9}\}.
\]
Choose \(A_c\) large enough that \(b_1=1-c\), which is a valid bound for \(n=1\). Equation (17), together with the one- and two-charge estimates for the lower-support cases, yields for \(n\ge3\)
\[
                 g_n\ge\min\left\{b_n,\frac n{n-1}g_{n-1}\right\}.
                                                               \tag{18}
\]
For \(n=2\) only the one- and two-charge cases exist, so \(g_2\ge b_2\), and (18) trivially continues to hold there. Dividing (18) by \(n\) and iterating gives
\[
                 g_n\ge\min_{1\le j\le n} \frac n j b_j.        \tag{19}
\]
To extract the rate, choose a fixed \(J=J(c)\) so large that \(b_j\ge1/2\) whenever \(j\ge J\). For \(j<J\), the fixed positive floor \(1-c\) makes \(nb_j/j\ge1\) for all sufficiently large \(n\). For \(J\le j\le n/2\), the bound \(b_j\ge1/2\) gives \(nb_j/j\ge1\). For \(j>n/2\) we have
\[
 nb_j/j\ge b_j\ge1-2^{1/9} A_c n^{-1/9}.
\]
Therefore (19) proves (8), increasing the constant once more for the finitely many remaining \(n\). This establishes the asserted uniform rate over all nonzero charge vectors, arbitrary lengths and any detailed multiplier (4).

## 6. Return to the coloured pancake graph

For odd \(m\ge3\), use \(G=\mathbb Z_m\) and \(w(g)=|\cos(2\pi g/m)|\). This equals one only at \(g=0\) (because \(m\) is odd). Thus (4) holds with any fixed \(0<c<1\) at least the maximum absolute nonzero cosine. Each nonzero Fourier sector of (3) satisfies
\[
     \langle u,L_a u\rangle
          \ge E_a(|u|)\ge(1-O_m(n^{-1/9}))\|u\|^2 ,
\]
by taking the modulus of each coefficient and amplitude in the cross term. Its zero Fourier sector is the ordinary uncolored prefix reversal Laplacian, whose nonzero gap is at least one by Cesi [C] (for \(n=2\) it is two).

For even \(m\ge4\), pass the charges in (3) to their residues in \(G=\mathbb Z_{m/2}\). The assignment \(w(g)=|\cos(2\pi a/m)|\) is well-defined on this group because adding \(m/2\) negates the cosine and leaves its modulus unchanged. It equals one only at its identity. Again choose \(c\in(0,1)\) bounding all its nonzero values (for \(m=4\) these are zero, so \(c=1/2\) suffices). If the effective charge vector is nonzero, the same positive comparison applies to its quotient charges. If its effective vector is zero, each original charge is either zero or \(m/2\). Write \(a_j=(m/2)\xi_j\) with \(\xi_j\in\{0,1\}\). Then (3) is precisely the signed Fourier block with multipliers \((-1)^{\sum_{i\le k}\xi_{\sigma_i}}\) of the burnt \(m=2\) graph on the averaged-colour, sum-of-prefixes scale.

The burnt graph's gap is exactly the least eigenvalue \(b_n(-1)\) of the one-mark natural matrix \(B_n(-1)=D+H\), by the already reported exact equality classification of Nistal [N, Section 2; N-scalar, lines 10–29]. The latter source gives the explicit bound
\[
       b_n(-1)\ge1-\frac{1}{n-S_{n-2}},\qquad
       S_l=\frac l{l+1}\sum_{i=1}^l\frac1i,\quad S_0=0 ,
                                                               \tag{20}
\]
and \(b_n(-1)<1\) for \(n\ge3\), with the small order checked there. Since \(S_{n-2}\le H_{n-2}=O(\log n)\), this proves \(b_n(-1)\to1\), with lower error \(O(n^{-1})\). We import the stated prior result and bound as mathematical inputs, not infer them from the conjecture. Consequently every nonzero effective-zero sector for even \(m\ge4\) is bounded below by the burnt gap. The all-zero charge sector is again the ordinary prefix reversal graph, whose nonconstant gap is at least one. This exhausts all original Fourier sectors.

For completeness the upper bound on the averaged-colour graph gap is one: use a frequency vector with a single nonzero charge, and a trial permutation function which equals one when that symbol is the bottom entry and zero otherwise. It has global mean zero by the nonzero colour character. On its support the \(n-1\) shorter prefixes leave that symbol at the bottom and have coefficient one; their energy is zero. The length-\(n\) reversal maps the support to decks with the marked symbol at the top (disjoint since \(n\ge2\)); its Rayleigh contribution is exactly one in the \(I-D R_n\) form. Thus the full Rayleigh quotient is one. The strict upper bound is already [GZ, Theorem 1.1], not needed here.

Combining all the sectors on the averaged-colour scale gives a gap in \([1-O_m(n^{-1/9}),1]\). Multiplying by \(q_m=2\) for \(m\ge3\) proves (2). For \(m=2\) equation (20) and the same upper trial, with \(q_m=1\), prove the already consequent burnt limit one. This completes all fixed-colour cases of (1).

## 7. Sources and exact scope

[GZ] Gary R. W. Greaves and Haoran Zhu, *A note on some spectral properties of generalised pancake graphs*, Discrete Mathematics 349 (2026), 115102, arXiv:2509.09425v1, actual Conjecture 1 (HTML lines 141–147). https://arxiv.org/html/2509.09425v1 . Their strict upper bound Theorem 1.1 is explicitly prior; this proof supplies the sharp lower limit.

[B] Saúl A. Blanco, *On the Laplacian spectral gap of generalized pancake graphs*, arXiv:2608.15398v2 (September 3, 2026), Theorem 1.1 and printed pp.23–24. His fixed-colour order estimate, different fixed-size expander disproof, Gu counterexample, and formulation of the equality-classification conjecture are credited. https://arxiv.org/pdf/2608.15398v2

[N] Jaime Nistal with OpenAI Codex, *Exactly when the full generalized pancake gap equals the color-position gap*, Conjecture Lab (December 2, 2026), actual immutable written proof, https://github.com/n1stal/conjecture-lab/blob/aa2f3fa455a9ba206861f2ddacb3fbac14c60e59/PalomarPackages/BlancoPancakeGap/PROOF.md . Sections 1, 2 and 4 explicitly supply the underlying Fourier and auxiliary signed-bond mechanisms and the prior signed graph gap theorem; Section 5 uses the positive opposite-pair comparison as an upper witness to prove all-colour strict inequalities for the other conjecture. We do not claim novelty for those mechanisms or exact equality classification. The distinctive additional step here is the uniform positive-sector lower comparison for arbitrary finite charge groups, including the two-mark front localization estimate and the all-support recurrence in Theorem 2, which gives the previously missing sharp lower limit in the strict cases.

[N-scalar] Same immutable source, *Exact scalar comparisons used in the Blanco proof*, lines 10–29 explicitly give the normalized signed block and bound (20). https://raw.githubusercontent.com/n1stal/conjecture-lab/aa2f3fa455a9ba206861f2ddacb3fbac14c60e59/PalomarPackages/BlancoPancakeGap/SCALAR_PROOF.md . In particular the burnt limit and some low-colour equality limits are already consequences of Nistal's result. The bound (20) here is explicitly imported, not proposed as new.

[C] Filippo Cesi, *Cayley graphs on the symmetric group generated by initial reversals have unit spectral gap*, Electronic Journal of Combinatorics 16(1), N29 (2009). Classical uncolored prefix-reversal unit gap.

We do not claim an optimal error power or uniformity for varying \(m\), nor an exact all-parameter gap formula. The exact quotient-gap comparison and prior low-colour cases are distinct from the all-fixed-colour sharp convergence established here. Independent audits and fresh live prior checks are recorded below.


The separate fixed-stack, large-colour gap and exact mixing-profile theorem is published at immutable commit abac273f90f25353fbe605c4636e992a56a41267: https://github.com/blakestone-x/math/blob/abac273f90f25353fbe605c4636e992a56a41267/Graph-Theory/GreavesZhu-Blanco-Patel-GeneralizedPancakeGraphs-ExactLargeColourSpectralGap-TwoMarkedPositionSector-20270102/proof.md . That theorem concerns the opposite asymptotic direction and is not an input to the retained-bond argument here.

## Independent audit and scoped prior receipt (2 January 2027)

The exact 30,406-byte mathematical manuscript was independently cold-reconstructed by the prior/source and combinatorics lanes, and by the director (all HARD). All three checked the one- and two-mark front/tail estimates, the signed retained-bond compression and exact incidence multiplicities, the support reduction recurrence, the even-colour order-two exceptional sectors and the exact imported burnt lower bound. Fresh live registry search at approximately 02:14 UTC checked 14,045 WRS and 5,307 AIRR records under pancake, Greaves–Zhu, Blanco, Nistal and retained-bond aliases. The adjacent He WRS-P007031 cubic pancake diameter work and AIRR ARR-2026-5JCWRAQEMD96P8H9 ordinary/burnt fastest-shuffle work are distinct. No matching all-fixed-colour m≥3 sharp gap limit was found. The actual full Nistal immutable proof and scalar companion were read and credited above; the existing burnt limit and relevant low-colour cases and mechanisms are not claimed anew. The own repository tree check at immutable 8d18d019088c03b0a38d379640e8642ca10423d7 found zero Greaves|Zhu.*Pancake|Blanco.*Pancake|GeneralizedPancake|Pancake.*Spectral paths before the separate fixed-stack result was published. These are scoped searches, not an absolute novelty guarantee.
