# Shore concentration further lowers the convex S2 extremal bound

**Theorem.** Let \(H\) be a system of triangles on \(n\) cyclically ordered vertices in strictly convex position, with no \(S_2\) (two triangles meeting at exactly one vertex with strictly nested opposite sides in its link order). Then
\[
\limsup_{n\to\infty}\max_H |H|/n^2
\le \frac14+\frac{\sqrt3}{16}-\frac{3}{20000}
=0.358103175\ldots.
\]
This is an absolute improvement on both the published \(23/64\) and the earlier shadow-degree bound, not the conjectured \(1/4\). If the number \(R\) of red pairs satisfies \(R/n^2\to1/4\), the stronger bound in that regime is \(3/8-(1-1/\sqrt2)/16=0.35669417\ldots\).

## Preliminaries

We use the terminology and proved certificate construction of [Füredi–Mubayi–O'Neill–Verstraëte, §9](https://arxiv.org/html/2010.11100#S9) and [the shadow-degree bound](../shadow-degree-upper-4252/theorem.md). Red pairs have triangle witnesses in both open arcs; missing pairs lie in no triangle. Write \(N\) for the number of missing pairs, \(d_0\) for their degrees, \(r=R/n^2,\ x=N/n^2,\ h=|H|/n^2\), \(T_R\) for the red graph's triangle count. We have \(2|H|\le\binom n2+R-N\) and \(T_R\le |H|=O(n^2)\). The red graph neighborhood inequality gives \(r\le1/4+O(1/n)\). The previous shadow-degree proof gives
\[
h\le F(r)+O(1/n),\quad F(r)=1/4+r/2-(1-\sqrt{1-4r^2})/8,
\]
and, with \(w=n^{-3}\sum_y(d_0(y)-2N/n)^2\),
\[
w\le2(x-2x^2-r^2/2)+O(1/n).
\]
The latter just retains the exact squared-degree term before the old Cauchy bound.

Take odd \(n\); when \(n\) is even add an isolated polygon vertex, preserving cyclic order of the others. The endpoint-sum residue matchings number \(n\). Rotate each so that its unmatched vertex is labeled zero. Its chords are now \((j,n-j)\), so red chords have a fixed outer-to-inner order. For red chord \(i\) in this list choose once an outer witness \(o_i\) and an inner witness \(u_i\). Every \(i<j\) yields a missing-pair certificate \(o_i u_j\): in cyclic order the roots and witnesses are \(a<b<u_j<c<d<o_i<a\), and a third vertex for the witness pair gives a nested opposite-side pair at either \(o_i\) or \(u_j\). A fixed missing witness pair can occur at most once in a given residue. Indeed its two witness links, restricted to root pairs joining the two arcs between the witnesses, are chains in the product order of those arcs, since inversions would nest. Each chain has at most one root of a given sum, and the span of sums is less than \(n\). Thus the root pair is fixed, including the ordering of its two roots. The number of certificates is at least \(R^2/(2n)-R/2\).

## Cut estimate by monochromatic concentration

Fix any two-coloring of the vertices. In one residue with \(l\) red chords, write \(P_A,P_B\) for the numbers of certificates monochromatic in the two colors, \(M\) for mixed, \(T=\binom l2\). One certificate \((i,j)\) of color \(A\) and one \((k,b)\) of color \(B\) produce a mixed certificate \((i,b)\) or \((k,j)\): \(i<j\) and \(k<b\) guarantee at least one of the two needed inequalities. Charge the pair to one such mixed certificate. Its endpoint colors specify the orientation of the charge, and its two indices fix two of the four original indices. At most \(l^2\) pairs can charge it. Therefore \(P_A P_B\le l^2M\).

For \(l\ge50\), \(T\ge0.49l^2\). If \(M\le T/10\), then \(\max(P_A,P_B)\ge0.2205l^2\), and \(\min(P_A,P_B)\le5M\). If \(M>T/10\), then \(\min(P_A,P_B)\le (T-M)/2<4.5M\). Thus in every large residue we can discard at most \(6M\) certificates to keep one color; ties can be broken arbitrarily. The small residues cost \(O(n)\) in total. If \(N_A,N_B,N_X\) count missing pairs internal to each shore and across the cut, then \(\sum M\le n N_X\) by the residue uniqueness. Kept certificates number at most \(n\max(N_A,N_B)\), so
\[
R^2/(2n)-R/2\le n\max(N_A,N_B)+6nN_X+O(n).
\]

## Pick a cut and exclude a neighborhood of the old bound

Put \(d=1/4-r\), which is nonnegative in the limiting estimates. For a red edge \(uv\), let \(s(uv)=n-|N_R(u)\cup N_R(v)|\). Direct incidence counting and Cauchy give
\[
\sum_v(\deg_R(v)-n/2)^2\le d n^3+3T_R,\qquad
\sum_{uv\ {\rm red}}s(uv)\le r(1-4r)n^3+3T_R\le d n^3+O(n^2).
\]
For the first inequality use \(3T_R\ge\sum\deg_R(v)^2-nR\). For the second use inclusion–exclusion and \(\sum\deg_R(v)^2\ge4R^2/n\). The last bound uses \(4r\le1+O(1/n)\); the \(O(n^2)\) is uniform. Let \(A=N_R(v)\), \(B=V\setminus A\), \(a=|A|/n\). Every missing crossing pair is a nonred crossing pair, and the number of nonred crossing pairs is \(\sum_{u\in N_R(v)}s(vu)\). From \(2N_A+N_X=\sum_{y\in A}d_0(y)\) and Cauchy with the centered indicator of \(A\),
\[
\max(N_A,N_B)/n^2\le x/2+x|a-1/2|+\sqrt w/4.
\]
Indeed the centered sum has magnitude at most \(n^2\sqrt{w a(1-a)}\); divide by two and use \(a(1-a)\le1/4\). Averaging the joint charge \(x|a-1/2|+6\sum_{u\in N_R(v)}s(vu)/n^2\) over \(v\) shows some cut has charge at most \(x\sqrt{d+O(1/n)}+12d+O(1/n)\).

Suppose along a subsequence the limiting triangle density is at least \(c-\epsilon\), where \(c=F(1/4)\), \(\epsilon=3/20000\); take convergent subsequences of the bounded normalized quantities. Since \(F'\ge1/3\) on \([0,1/4]\), \(d\le3\epsilon\). The good-pair count implies \(x\le x_0+2\epsilon\), with \(x_0=(1-\sqrt3/2)/4\). In the bound on \(w\), \(x-2x^2\) is increasing near \(x_0\) and its derivative is at most one; also \(r^2/2\ge 1/32-d/4\), and \(x_0-2x_0^2=1/32\). Thus \(w\le5.5\epsilon\). The normalized certificate cap now gives
\[
(0.24955)^2/2\ \le\ r^2/2\ \le\ x/2+x\sqrt d+12d+\sqrt w/4
<0.017+0.034(0.02122)+0.0054+0.02873/4<0.03113 .
\]
But \((0.24955)^2/2>0.03113\). The numerical inequalities are rational guards, using \(x_0+0.00030<0.034\), \(0.02122^2>0.00045\), \(0.02873^2>0.000825\). This proves the global assertion.

## The Mantel-scale corollary

If \(r\to1/4\), the two average red charges tend to zero; choose a cut with \(a\to1/2\), \(N_X=o(n^2)\). The mixed-color certificate loss is \(o(n^3)\). Take convergent normalized shore counts \(x_A,x_B\) with \(x_A+x_B=x\), and let \(p\) be a limiting fraction of residues using shore \(A\). Kept certificates of shore \(A\), normalized by \(n^3\), are bounded by both \(p x_A\) and \(x_A-4x_A^2\). For the second bound sum the shadow-degree cap over internal missing pairs, using only the missing degrees internal to the shore and applying Cauchy there; the coefficient is \(2/a\to4\). Similarly for \(B\). Assume \(x_A\ge x_B\). If \(x>1/12\), the claimed conclusion already holds. Otherwise \(0\le1-4x_A\le1\), and
\[
\min(p x_A,x_A-4x_A^2)+(1-p)x_B
\le x_A-4x_A^2+4x_Ax_B
=x-4x^2+x_B(12x-1)-8x_B^2\le x-4x^2.
\]
The maximum of the first expression is at the indicated breakpoint since \(x_A\ge x_B\); the case \(x_A=0\) is immediate. Certificate counting yields \(1/32\le x-4x^2\), so \(x\ge(1-1/\sqrt2)/8\). Together with \(h\le3/8-x/2\) this proves the claimed tighter bound.

Prior art checked December 21, 2026, including the original article and related distinct \(S_3\) results. The new contribution is shore concentration across the residue certificates. The analysis is unconditional, uses no numerical search, and makes no priority assertion. Independently internally audited; not externally peer reviewed.
