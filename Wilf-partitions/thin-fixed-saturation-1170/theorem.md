# A thin saturation law for Wilf fixed partitions

A partition counted by [OEIS A217605](https://oeis.org/A217605) is
an involution on distinct positive integer labels: each label occurs
as many times as its image. Indeed, interchanging sizes and multiplicities
would shrink the support if two positive multiplicities coincided;
otherwise interchange reverses the arrows. Write \(D_{k,f}(n)\) for the
count at weight \(n\), with \(k\) labels of which exactly \(f\) are
one-cycles, and \(D_f(n)=\sum_k D_{k,f}(n)\).
[Wagner's Theorem 1](https://arxiv.org/pdf/1307.6391) gives the leading
logarithmic equivalent without prescribing the number of one-cycles.
Here we prescribe nearly the maximum possible number.

Use natural logs and put
\[
 U=(6n-f^3)^{1/3},\qquad h=\log U,\qquad T=U-f,\qquad R=T/2,
 \qquad L=\log\frac{U^2}{2hR}.
\]
Assume \(U\to\infty\) and
\[
             Th/U\to\infty,\qquad T\sqrt h/U\to0.
\]
For local counts require \(k=f+2r\) with \(r\) a nonnegative integer,
and write \(c_n=(U-k)h/T\).

**Theorem.** At exact integer weights,
\[
 \log D_f(n)=R[L+1]+o(R).
\]
For every sequence with \(c_n\to c\in(0,\infty)\),
\[
 \log D_{k,f}(n)=R[L+2+\log c-c]+o(R).
\]
Consequently the support statistic \(c_n\) concentrates at **1**,
with exponentially small tails on the scale \(R\) outside any fixed
neighborhood. Its local rate is \(c-1-\log c\). In contrast the
[larger-window law](../prescribed-one-cycles-1162/theorem.md) has center \(1/2\).
This treats a subrange below the [critical free-column window](../critical-free-column-entropy-1165/theorem.md),
not the still thinner regime \(T=O(U/h)\).

## Upper bound: crossing pairs carry the entropy

Let the labels in order be \(i+e_i\), with \(e_i\) nondecreasing
nonnegative integers, and let \(\sigma\) be the involution on ranks.
Write
\[
 B_k=k(k+1)(k+2)/6,\quad A_f=f(f^2-1)/6,\quad M=n-B_k-A_f.
\]
Expanding the weight and completing squares yields
\[
 n=B_k+\tfrac12\sum_i(i+\sigma(i)-k-1)^2
       +2\sum_i e_i\sigma(i)+\sum_i e_i e_{\sigma(i)}.
\]
For the fixed ranks \(r+j+z_j\), \(1\le j\le f\), the nondecreasing
integers \(z_j\) give fixed contribution to the half-square sum
\[
 A_f+2\sum_j z_j^2+2\sum_{j<f}j(f-j)(z_{j+1}-z_j).
\]
This follows by expansion and summation by parts. Thus \(M\ge0\)
for any nonzero count, \(k\le U\), and \(0\le r\le R\).

Fix \(a>0\) and take \(t=ah/U^2\). We prove uniformly in these ranks
\[
 D_{k,f}(n)\le
 \exp(tM+o(R))\frac{(2t)^{-r}}{r!}. \tag{1}
\]
Use exponential weights \(e^{-t\,\mathrm{excess}}\) on the contributions
above after removing \(B_k+A_f\); the exact weight then costs \(e^{tM}\).
The fixed-rank choices have weighted log count at most
\[
 \log(k+1)+2\sum_{j\ge1}-\log(1-e^{-tfj})
       =O(\log U+1/(tf))=o(R),
\]
by choosing \(z_1\), using \(2j(f-j)\ge f\min(j,f-j)\),
and expanding the log and summing the geometric series.

Split ranks into low \(i<f/2\) and high \(i\ge f/2\).
Call a transposition crossing if its ends belong to different classes.
Let \(s\) be the number crossing, \(d=r-s\).
For the gap increments \(g_j=e_j-e_{j-1}\), \(e_0=0\), the linear
term has weights \(w_j=2\sum_{i\ge j}\sigma(i)\).
Retain only the increments at the high ends of crossing pairs.
Conditional on the rank involution, all other increments have weighted
log count \(o(R)\), uniformly:
* For low \(j\), at least \(f/2\) distinct ranks remain, so
  \(w_j\ge f^2/4\). Their log product is
  \(O(f e^{-tf^2/4})=o(R)\), since \(f\sim U\).
* The other discarded indices are high with high images. The
  \(m\)-th in decreasing order has \(w_j\ge mf\), at total log
  cost \(O(1/(tf))=o(R)\).

Given fixed ranks, select the \(2d\) noncrossing ends and their pairing
in at most \(\binom{2r}{2d}(2d)^d\) ways, using 1 for \(d=0\).
The remaining low and high lists must have \(s\) ranks each.
Let their ascending lists be \(l_i\) and \(q_j\); match \(l_i\)
to \(q_{\pi(i)}\). Write \(b_j=\sum_{m\le j}g_{q_m}\).
The retained linear term is at least \(2\sum_i i b_{\pi(i)}\)
since \(l_i\ge i\). The vector
\(y_i=\pi(i)+b_{\pi(i)}\) determines both the permutation (by
ranking) and the retained increments. Dropping distinctness, the
combined weighted count for these choices is at most
\[
 e^{2t\sum_{i=1}^s i^2}\prod_{i=1}^s\sum_{y\ge1}e^{-2tiy}
 \le e^{O(tr^3)}(2t)^{-s}/s!.
\]
Here \(\sum i\pi(i)\le\sum i^2\); the discarded-increment bound can
be applied after recovering the permutation. Other nonnegative terms
in the energy are simply dropped.

Relative to \((2t)^{-r}/r!\), the extra factor for \(d\ge1\),
apart from the common exponential errors, is bounded by
\[
 \binom{2r}{2d}(2d)^d(2t)^d r!/(r-d)!
 \le (C t r^3/d)^d\le (C t r^3)^d/d!
\]
for an absolute constant \(C\). Summing costs at most \(e^{Ctr^3}\),
which is \(e^{o(R)}\) since \(tR^2\to0\). This proves (1).

## Local and global optimization

Since \(M\le (U^3-k^3)/6\le (U-k)U^2/2\), (1) and Stirling give
\[
 \log D_{k,f}(n)\le a c_n R+
 r[L+1-\log a+\log(R/r)]+o(R), \tag{2}
\]
with the second term zero at \(r=0\). For \(c_n\to c>0\),
\(r/R=1-c_n/h\) and \(L/h\to1\). Choosing \(a=1/c\)
gives the stated local upper bound. For \(c_n\to0\) choose an
arbitrarily large fixed \(a\); the normalized excess above \(RL\)
has limsup at most \(1-\log a\). For \(c_n\to\infty\) use
\(a=1/2\); the normalized excess is at most
\(-(L/h-1/2)c_n+O(1)\). Thus neither endpoint can dominate.
The function \(2+\log c-c\) has unique maximum 1 at \(c=1\).
After the local lower bound below, taking the nearest permitted
support to \(U-T/h\) (mesh \(2h/T\to0\)), and maximizing along
subsequences proves the global formula and exponential concentration,
since there are at most \(O(U)\) supports and \(\log U=o(R)\).

## Exact-weight lower bound from a weighted simplex

Now \(c_n\to c\in(0,\infty)\). Then
\[
 M=(c+o(1))RU^2/h,\qquad M/r^3\to\infty.
\]
Indeed the quadratic correction to \((U^3-k^3)/6\) is \(O(U^2)\),
negligible since \(R/h\to\infty\). Fix \(0<\epsilon<1\).
For \(i=2,\ldots,r\) take nonnegative integer coordinates \(x_i\) with
\[
 \sum_{i=2}^r i x_i\le S=(1-\epsilon)M/2,\qquad
                   \max_i x_i\le M/\sqrt r.
\]
Their number is at least
\[
 (1-o(1))\frac{S^{r-1}}{(r-1)!\,r!}. \tag{3}
\]
Indeed round the continuous simplex down coordinatewise; each lattice
point receives volume at most 1. Removing the real region with any
coordinate above the given bound costs at most a fraction
\(r\exp[-2(r-1)M/(S\sqrt r)]=o(1)\), by translation and rescaling.

In increasing order of \(i\), let \(y_i\) be the \((x_i+1)\)-st
unused positive integer. This is reversible, with
\(x_i<y_i\le x_i+r\). Fix the central labels \(r+1,\ldots,r+f\);
pair \(i=2,\ldots,r\) with \(r+f+y_i\); temporarily fix 1.
The consecutive baseline, with the same central fixed block and
pairs \((i,k+1-i)\) for \(1\le i\le r\), has weight \(B_k+A_f\).
Our provisional weight differs from it by
\[
 1-2k+2\sum_{i=2}^r i(y_i-(r+1-i))
       \le (1-\epsilon)M+O(r^3).
\]
If the central sum has the wrong parity for \(n\), exchange the labels
\(r\) and \(r+1\) throughout the assignment. This toggles the fixed
sum's parity at cost in absolute value \(O(U+M/\sqrt r)=o(M)\).
In either case the resulting weight \(W\) has parity \(n+1\) and
\(n-W\ge(\epsilon-o(1))M\). Therefore \(v=(n-W+1)/2\) is an integer
larger than every used label, all of which are \(o(M)\).
Replace the temporary one-cycle 1 by the pair \((1,v)\). This attains
exact weight \(n\), support \(k\) and exactly \(f\) one-cycles.
Removing the filler, undoing the deterministic exchange and inverting
the unused-integer assignment recovers every coordinate.

By Stirling the log of (3) is
\[
 r[\log((1-\epsilon)M/(2r^2))+2]+o(R)
 =R[L+2+\log c-c+\log(1-\epsilon)]+o(R).
\]
Letting \(\epsilon\downarrow0\) proves the theorem.

Run `python3 check.py` for small exact checks of the rank decomposition,
crossing encoding, weighted simplex and parity/filler construction.
These checks are not a substitute for the asymptotic proof.
