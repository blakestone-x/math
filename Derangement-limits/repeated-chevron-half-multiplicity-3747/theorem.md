# Distinct permutations are asymptotically half the marks in every fully occupied double-chevron grid

For fixed \(k\ge1\), take \(k\) columns with top decreasing and bottom increasing. Let \(A_{k,n}\) count marked plots and \(N_{k,n}\) count distinct permutations. Then
\[
 A_{k,n}\sim \frac{k^{k/2}(2k)^n}{(\pi n)^{(k-1)/2}},
 \qquad
 N_{k,n}\sim \frac12\,\frac{k^{k/2}(2k)^n}{(\pi n)^{(k-1)/2}}.
\]
Moreover, for a uniformly selected marked plot, the number \(G\) of legal griddings of its underlying permutation has the limiting law
\[
 \Pr(G=m+1)\ \longrightarrow\
 (m+1)\bigl(a_m-2a_{m+1}+a_{m+2}\bigr),
 \qquad a_j=\frac{(k)_j}{(2k)^j},\quad j=0,1,\dots ,
\]
with \((k)_j=0\) for \(j>k\). The claim is for the fully occupied opposite-row-sign pattern and its symmetries, not arbitrary blanks or mixtures of signs.

## Exact marked formula and asymptotics

With top counts \(a_j\) and bottom counts \(b_j\), independent row and column words give weight
\[
 \binom{\sum a_j}{a_1,\ldots,a_k}
 \binom{\sum b_j}{b_1,\ldots,b_k}
 \prod_j\binom{a_j+b_j}{a_j}.
\]
This weight and hence the marked count are sign independent when all cells are occupied. By Vandermonde, \(\binom{i+j}{i}=\sum_r\binom{i}{r}\binom{j}{r}\), so the corresponding exponential cell series is
\[
 \sum_{i,j\ge0}\binom{i+j}{i}\frac{x^i y^j}{i!j!}
 =e^{x+y}\sum_{r\ge0}\frac{(xy)^r}{(r!)^2}.
\]
Raise this to the \(k\)th power, extract total top and bottom exponents \(a,n-a\), and multiply by \(a!(n-a)!\). Summing \(a\) and using
\(\sum_a\binom a\ell\binom{n-a}\ell=\binom{n+1}{2\ell+1}\) gives the exact formula
\[
 A_{k,n}=\sum_{\ell\ge0} k^{n-2\ell}\binom{n+1}{2\ell+1}
             \sum_{\ell_1+\cdots+\ell_k=\ell}\binom{\ell}{\ell_1,\ldots,\ell_k}^{\!2}.
\]
Write \(p_\ell\) for the probability of equality of the two independent uniform \(k\)-category multinomial count vectors of length \(\ell\). The last sum is \(k^{2\ell}p_\ell\). Thus \(A_{k,n}/(2k)^n\) equals the expectation of \(p_{(J-1)/2}\) for \(J\sim{\rm Bin}(n+1,1/2)\) conditional on odd \(J\). For \(k=1\), \(p_\ell=1\). For \(k>1\), Fourier inversion for the first \(k-1\) counts gives
\[
 p_\ell=(2\pi)^{-(k-1)}\int_{[-\pi,\pi]^{k-1}}
 \left|k^{-1}\left(1+\sum_{j=1}^{k-1}e^{it_j}\right)\right|^{2\ell}dt.
\]
The only point of modulus one on the integration torus is zero. Near zero the squared modulus is \(1-t^\mathsf{T}B t+O(|t|^3)\), with \(B=k^{-1}I-k^{-2}{\bf1}{\bf1}^{\mathsf T}\), determinant \(k^{-k}\). Gaussian rescaling (a uniform quadratic bound locally and exponentially small complement) gives \(p_\ell\sim k^{k/2}(4\pi\ell)^{-(k-1)/2}\). Exponential binomial concentration, unchanged up to factor two by conditioning on odd parity, yields the claimed marked asymptotic since \(\ell\sim n/4\).

## Typical cuts cannot move even when the height changes

Under the uniform marked law, all \(2k\) cell fractions tend to \(1/(2k)\), exponentially outside each fixed neighborhood. Indeed the exponential rate of a count profile from the displayed multinomial product is the weighted row entropy plus the weighted binary column entropy. The two bounds are \(\log k\) and \(\log 2\); equality forces both row letter distributions uniform where present and every nonempty column split equally. Thus the unique maximizer is uniform across cells. Compactness and polynomially many profiles, with the marked asymptotic above or a single rounded uniform profile, give the concentration. Conditional on a count profile all strip words are independent uniform shuffles with exactly those counts.

Put \(B=2k-1\). By [3744](https://github.com/blakestone-x/math/blob/d643dfd7f67c3baed1a9a257660373522b61552d/Derangement-limits/opposite-uniform-two-row-distinct-dfinite-3744/theorem.md), every alternative height differs from the original by at most \(B\). Impose the following typical event for the original mark: in each row's value word, both the first and last \(\lceil\log^2(n+2)\rceil\) letters contain at least \(B+1\) occurrences of every column label, and all cell counts exceed \(3B+3\). Its probability tends to one by concentration and uniform shuffling. In particular, after any deletion of at most \(B\) points, each original column still has, in each row, representatives near both ends of that row's value order.

At the original height, even after any such deletion, the inherited positional gridding is unique. For each internal column boundary, taking the next column's first point into the preceding column violates its row monotonicity: in the bottom row the preceding maximum exceeds the next minimum, and in the top row the preceding minimum is below the next maximum. The comparisons are guaranteed by the two disjoint value-end windows. The same inequalities prevent taking the preceding column's last point into the following column. Therefore both left-to-right maximal-prefix greedy and right-to-left maximal-suffix greedy return the inherited cuts. The usual hereditary greedy comparison makes these greedies, respectively, coordinatewise upper and lower bounds on all legal cut vectors. Hence all cuts agree.

Now compare a legal alternate height. Delete exactly the intervening values, at most \(B\) points, so that both markings give the same row subsets. The preceding uniqueness shows that all surviving points keep their columns; in the full plot each alternate cut differs by at most \(B\) positions from its original cut. All switched values are within the last \(B\) ranks of their **old row in their column** in position order: for increasing the height they are the smallest old top points, and for decreasing it the largest old bottom points. They cannot be shifted to an earlier column because they have more than \(B\) old same-row predecessors in their original column. They cannot cross two boundaries because of the diverging column sizes and bounded displacement. If they shift to the next column, they precede the surviving points of that column. This is impossible in the new row: an upward-switched point is larger than all surviving bottom points, whereas a downward-switched point is smaller than all surviving top points. These comparisons violate the required increasing and decreasing signs respectively. Therefore each legal alternate height has exactly the original positional cuts, including at its switched points.

## Limiting multiplicity and the factor one half

With fixed positional cuts, increasing the height by \(d\) is legal precisely when the \(d\) smallest old top values occupy distinct columns whose last position letter is top. Two switched values in the same column are ordered decreasingly in the old top cell, hence cannot share a new increasing bottom cell. A single switched value in a column is its last old top point and is larger than all surviving bottom values: the switch is legal exactly if that point is also the column's last position. For decreasing the height, the mirror statement uses the largest old bottom values and bottom-ending columns. This characterizes all legal heights on the typical event; feasibility in either direction is a prefix condition and gives a consecutive interval on that event. Other permutations may have holes, as in [3743](https://github.com/blakestone-x/math/blob/0e09bec6d6c4f6cfb501e317f6601a05f737f7e8/Derangement-limits/repeated-chevron-height-run-obstruction-3743/theorem.md).

Let \(U,V\) be the lengths of the allowable upward and downward moves. Conditional on typical counts, any bounded prefix of the top value word and bounded reversed suffix of the bottom value word tend jointly to independent uniform column labels. Their words are independent of the column words, and the final position letters of the \(k\) columns tend to independent fair top/bottom choices. For \(i,j\ge0\), to have \(U\ge i\) and \(V\ge j\), the combined \(i+j\) requested columns must all be distinct (a shared column cannot end in both row signs), and each of their \(i+j\) final position letters must have the prescribed row sign. Hence the joint survival probability tends to \((k)_{i+j}/(2k)^{i+j}=a_{i+j}\). Since \(U+V\le k\), differencing gives the stated law for \(G=1+U+V\).

Finally \(N_{k,n}/A_{k,n}=\mathbb E(1/G)\) under uniform marked sampling. The atypical contribution is negligible because \(1/G\le1\). In the limiting law \((m+1)\) cancels the denominator and the telescoping sum is
\[
 \sum_{m\ge0}(a_m-2a_{m+1}+a_{m+2})=a_0-a_1=\tfrac12.
\]
Under uniform distinct sampling, size unbiasing gives limiting mass \(2(a_m-2a_{m+1}+a_{m+2})\) at \(G=m+1\). For the opposite choice of row signs, reversing positions preserves the enumeration and takes the template to the one treated here.

Primary context: [Alshammari–Bevan, asymptotic enumeration and limit shapes](https://arxiv.org/abs/2408.00607) (marked concentration and the one-corner programme); [Bevan PP25 slides](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf) (monotone grid classification and marked enumeration); [OEIS A163824](https://oeis.org/A163824) (the known size-two-column double-chevron enumeration). This is a proof of the full fixed-k leading constant and marked multiplicity law for the stated family, not a general mixed-sign or unicyclic enumeration. No historical priority claim.
