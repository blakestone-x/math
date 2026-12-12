# Missing integers in the spectrum of the transposition graph

Let \(S_n^*\) be the set of **distinct** adjacency eigenvalues of the
Cayley graph of the symmetric group on all transpositions. Write
\(b_n=\binom n2\), \(G(n)=2b_n+1-|S_n^*|\), and let \(L(n)\) be the
largest radius of an all-integer interval centered at zero in \(S_n^*\)
(for large \(n\)). We use the standard content formula and the central
interval theorem of [Ku and Xu, Theorem 1.3 and Section 2](https://arxiv.org/pdf/2506.14419).
In particular, Ku and Xu already proved the conjectured quadratic interval;
we use that result as an input, not as a claim of priority.

**Theorem.** As \(n\to\infty\),
\[
 L(n)=b_n-n^{3/2}+O(n^{5/4}),\qquad
 G(n)=\frac43 n^{3/2}+2\sum_{k\le\sqrt n}G(k)+O(n).
 \tag{1}
\]
Consequently for every fixed positive integer \(J\),
\[
 G(n)=\sum_{j=1}^J c_j n^{1+2^{-j}}+
 O_J(n^{1+2^{-J-1}}),\qquad
 c_1=\tfrac43,\quad c_{j+1}=\frac{2c_j}{2+2^{-j}}.
 \tag{2}
\]
The first three coefficients are \(4/3,16/15,128/135\).
This counts missing integers, not adjacency multiplicities.

## First-row bands

An eigenvalue indexed by a partition is the sum of column minus row
over its cells. Conjugating the partition negates this value.
A first row of length \(n-k\) contributes \(b_{n-k}\); moving the
remaining diagram of size \(k\) down one row subtracts \(k\).
For \(0\le k\le n/2\) every partition of \(k\) fits, so this class
contributes exactly
\[
 C_k+S_k^*,\qquad C_k=b_{n-k}-k,\qquad
 I_k=[C_k-b_k,C_k+b_k],
\]
where \(S_0^*=\{0\}\) and \(G(0)=0\). Its full band \(I_k\)
has exactly \(G(k)\) holes before accounting for other classes.
The centers are separated by \(C_k-C_{k+1}=n-k\), and the signed
number of integers strictly between consecutive bands is
\[
 g_k=n-k-b_k-b_{k+1}-1=n-k-k^2-1. \tag{3}
\]
Upper endpoints decrease for \(k<n/2\), since consecutive upper
endpoints differ by \(n-2k\). Partitions with first row at most
\(n/2\) have content at most \(n^2/4\), by bounding each row's
contribution by its length times \(n/4\). Thus near the positive
extreme, no unaccounted shorter row can fill a band hole or gap.

## Bootstrapping the central interval

By Ku and Xu for \(k\ge76\), \(L(k)\ge b_{\lfloor(2k+1)/3\rfloor}\);
in particular \(L(k)\ge k^2/5\) for sufficiently large \(k\).
Use the guaranteed intervals \([C_k-L(k),C_k+L(k)]\) for
\(\lceil2\sqrt n\rceil\le k\le\lfloor n/2\rfloor\).
Adjacent intervals overlap since \(L(k)+L(k+1)\ge n-k\),
and the last center is \(n^2/8+O(n)\), already within the original
guaranteed interval for \(n\). By reflection we obtain
\(b_n-L(n)=O(n^{3/2})\), since
\[
 b_n-C_k=nk-k(k-1)/2.
\]
In particular \(G(n)=O(n^{3/2})\).

Apply this bound for \(L(k)\) again. For a sufficiently large
absolute constant \(A\), the same overlap holds throughout
\[
 K_+=\lceil\sqrt n+A n^{1/4}\rceil\le k<\lfloor n/2\rfloor.
\]
Indeed \(L(k)+L(k+1)\ge k^2-O(k^{3/2})\); up to \(2\sqrt n\)
the error is \(O(n^{3/4})\), absorbed by the excess of \(k^2\)
over \(n\), and beyond that point the first argument applies.
It follows that every integer from zero through \(C_{K_+}\) occurs.
Conversely, at \(K_-=\lfloor\sqrt n\rfloor-2\),
\(g_{K_-}>0\) and this gap cannot be covered by any other first row,
by monotonicity and the shorter-row estimate. The gap is at distance
\(n^{3/2}+O(n)\) from \(b_n\), proving the first part of (1).

## Counting the holes

On the positive side all bands and following gaps indexed
\(0\le k\le K_-\) are disjoint and unaffected by other classes.
They account for precisely
\[
 \sum_{k=0}^{K_-}(g_k+G(k))
\]
missing integers. Between there and \(C_{K_+}\), the number of
additional missing integers is bounded by
\[
 \sum_{k=K_-+1}^{K_+}\bigl(G(k)+\max(0,g_k)\bigr)=O(n).
\]
Indeed there are \(O(n^{1/4})\) terms, each \(O(n^{3/4})\);
overlapping bands can only reduce this upper bound. Summing (3)
gives \(\sum_{k=0}^{K_-}g_k=\frac23 n^{3/2}+O(n)\).
Changing the cutoff on \(G(k)\) to \(\lfloor\sqrt n\rfloor\)
costs \(O(n^{3/4})\). Reflecting proves the recurrence in (1).

Finally \(G(k)=O(k^{3/2})\) in that recurrence gives (2) for
\(J=1\). Each further substitution uses
\[
 2\sum_{k\le\sqrt n}k^{1+\alpha}
 =\frac{2}{2+\alpha}n^{1+\alpha/2}+O(n^{(1+\alpha)/2}),
 \qquad 0<\alpha\le1/2,
\]
which proves (2) by induction. No uniformity in \(J\) is required.

Run `python3 check.py` for an exact first-row dynamic program,
a direct partition cross-check, and finite counts. The large-size
claims follow from the proof, not an extrapolation.
