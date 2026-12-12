# How many partitions have a prescribed exact total content?

For an ordinary partition \(\lambda\vdash s\) let
\(T(\lambda)=\sum_{(i,j)\in\lambda}(j-i)\), and put
\(N_s(t)=\#\{\lambda\vdash s:T(\lambda)=t\}\).
These are **partition labels** for a single transposition-graph
eigenvalue, not its adjacency multiplicity. For the content formula
and a previously proved quadratic interval of eigenvalues see
[Ku and Xu, Theorem 1.3 and Section 2](https://arxiv.org/pdf/2506.14419).

**Theorem.** Let \(t=t(s)\) be integers and put
\(m=s-\sqrt{2|t|}\). Provided \(m/\sqrt s\to\infty\),
\[
 \log N_s(t)\sim \pi\sqrt{2m/3}. \tag{1}
\]
For example every sequence \(t=o(s^2)\), including exactly zero,
has the full leading partition entropy. In this latter case the lower
bound is attained in the following sense: for each fixed accuracy one
can restrict both the largest part and the number of parts to
\(\sqrt{2|t|}+O_{\rm accuracy}(\sqrt s)\) and lose at most that
accuracy in the normalized logarithm.

## Upper bound

By conjugation take \(t\ge0\). Write \(p(u)\) for the ordinary
partition number. The classical bound \(\log p(u)\le\pi\sqrt{2u/3}\)
follows by bounding its Euler product at \(e^{-v}\): expanding the log
gives \(\log p(u)\le uv+\sum_{j\ge1}1/(v j^2)\), then optimize.

For row lengths \(a_i\), we have \(2t\le\sum a_i^2\).
First suppose \(m\) is bounded below by a positive fraction of \(s\).
The rows longer than \(s^{3/4}\) have total length \(B\), and
\(2t\le B^2+s^{7/4}\), so \(s-B\le m+s^{7/8}\).
There are at most \((s+1)^{1+s^{1/4}}\) lists of long rows. The
remaining partition has at most \(m+o(m)\) cells, giving the desired
upper bound. If \(m=o(s)\), the largest row \(a\) satisfies
\(as\ge 2t=(s-m)^2\), so \(s-a\le2m\). Now
\((s-m)^2\le a^2+4m^2\) gives \(s-a\le m+O(m^2/s)\). Removing
that row gives the same estimate, since \(\log s=o(\sqrt m)\).
Subsequences cover the general case.

## Frobenius coordinates

A partition is equivalently a pair of finite sets \(A,B\) of distinct
nonnegative integers of equal cardinality, the arm and leg lengths at
diagonal cells in decreasing order. Indeed put the indicated row
and column extensions at each diagonal cell. The strict decreases
ensure all cells to the left and above are present; this recovers
the unique diagram. Size and content are
\[
 s=\sum_{j\in A}(j+1/2)+\sum_{j\in B}(j+1/2),\qquad
 T=\sum_{j\in A}D_j-\sum_{j\in B}D_j,\quad D_j=j(j+1)/2.
 \tag{2}
\]
We construct choices from disjoint ranges of indices. They need not
remain paired with each other after sorting, because (2) depends
only on the two sets.

Take \(d\) largest with \(D_d\le t\). Use \(d\) on the arm side and
0 on the leg side; this costs \(d+1=\sqrt{2t}+O(1)\) cells and leaves
content \(e=t-D_d\in[0,d]\). Avoid indices 0 and \(d\) in all
remaining steps.

## A high-entropy block with exactly zero content

Fix \(0<\epsilon<1/10\), and let
\[
 a=\pi/\sqrt{6(1-2\epsilon)},\qquad
 p(x)=1/(1+e^{ax}),\quad
 H(u)=-u\log u-(1-u)\log(1-u).
\]
By geometric series or integration by parts,
\[
 2\int_0^\infty x p(x)\,dx=1-2\epsilon,\qquad
 2\int_0^\infty H(p(x))\,dx=\pi\sqrt{2(1-2\epsilon)/3}.
\]
In fact \(\int_0^\infty\log(1+e^{-ax})\,dx=\pi^2/(12a)\),
and \(H(p)=\log(1+e^{-ax})+axp\).

Take indices \(1\le j\le K\sqrt m\) other than \(d\) for large
fixed \(K\). On a sufficiently fine fixed partition of \([0,K]\),
choose subsets by binning \(j/\sqrt m\), prescribing in each bin
the floor of its index count times the average of \(p\) on that bin.
The log of the number of subsets, divided by \(\sqrt m\), is at least
\(\int H(p)-\epsilon\) eventually. Their masses
\(\sum(j+1/2)/m\) differ from \((1-2\epsilon)/2\) by at most
\(\epsilon/4\). Indeed choose the two integral tails small, then
use Stirling on the finitely many binomial coefficients and the
oscillation of \(x\) within bins. Excluding one index has negligible
effect.

Group subsets by cardinality and by \(\sum D_j\). There are only
polynomially many groups in \(s\), since all indices are
\(O_K(\sqrt m)\). Keep the largest group and independently use two
members, one on each side. These choices have equal cardinality and
exactly equal triangular sums. Their combined size is within
\(\epsilon m/2\) of \((1-2\epsilon)m\), and their joint log count
is at least
\[
 \sqrt m\,[\pi\sqrt{2(1-2\epsilon)/3}-2\epsilon-o(1)].
 \tag{3}
\]

## Exact residual content

Reserve the next two consecutive blocks of length \(\lfloor\sqrt m\rfloor\)
for the size adjustment below. Beyond them we encode \(e\) using
\(O(\log(s+2))\) disjoint intervals. The elementary switch uses two
indices \(c-u,c+u\) on each side. Replacing the arm indices by
\(c-v,c+v\) with \(v>u\ge1\) shifts the content by \(v^2-u^2\)
without changing size. Switching the leg side instead changes the sign.

Write \(e=3l+8b\) with \(0\le l\le7\) and \(b\) an integer,
using invertibility of 3 modulo 8. Use \(l\) copies of
\((u,v)=(1,2)\) for the first part. For each set bit \(j\ge0\)
of \(|b|\), in increasing order, choose integers \(A>B\ge0\)
with \(A+B=j+1\), \(A-B\in\{1,2\}\). The radii
\[
 u=2^A-2^B,\qquad v=2^A+2^B
\]
give \(v^2-u^2=8\cdot2^j\). Use the appropriate sign.
Allocate the enclosing intervals of length \(2v+1\) consecutively,
skipping past \(d\) if it lies in a proposed interval.
The largest index is \(O_K(\sqrt m+\sqrt{d+1})\), and all switches
together use only
\[
 O_K(\sqrt m\log(s+2)+\sqrt{d+1})=o(m)
\]
cells. Indeed up to bit \(j\) the total interval length is
\(O(1+2^{j/2})\) by the geometric series, also allowing the single
skipped interval. Summing the center positions over the bits gives
the displayed cost since \(|b|=O(d+1)\) and \(m/\sqrt s\to\infty\).

## Exact size

There remain \(v_0\) cells to supply with zero content, with
\(\epsilon m\le v_0\le3\epsilon m\) for large \(s\).
Choose one of the two reserved consecutive blocks not containing
\(d\), of length \(B_0=\lfloor\sqrt m\rfloor\) and midpoint \(c_0\).
Adding the same indices on both sides costs their odd weights
\(2j+1\). Choose \(p_0\) nearest \(v_0/(2c_0+1)\) with the parity
of \(v_0\). Taking \(K\ge2\), both \(p_0\) and \(B_0-p_0\)
are bounded below by positive multiples of \(\sqrt m\) for fixed
\(K,\epsilon\). The sums of \(p_0\) distinct odd weights in this
block cover every integer of that parity within
\(p_0(B_0-p_0)\) of \(p_0(2c_0+1)\): begin with the smallest
indices and increase them one unit at a time until reaching the
largest. The required deviation is only \(O_K(\sqrt m)\), so the
exact adjustment is possible.

Distinct choices of the high-entropy block are recoverable by restriction
to its index range after removing the two initial entries. Thus (3)
and \(\epsilon\downarrow0\) prove (1). The largest arm or leg is at
most \(\max(d,O_K(\sqrt s))\); this proves the stated shape control.
A separate [application](squares.md) relates exact content to partitions
into a prescribed number of distinct squares.

Run `python3 check.py` for finite checks of the encodings and identities.
