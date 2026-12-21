# A sharp local isolation radius for the two-interval convex \(S_2\) construction

Füredi–Mubayi–O'Neill–Verstraëte [Construction 7](https://arxiv.org/html/2010.11100), in their paper establishing the lower bound \(\lfloor n^2/4\rfloor-1\), uses the triangles \(X=\{\{a_i,b_j,b_{j+1}\}\}\) for two consecutive cyclic intervals \(A=(a_1,\ldots,a_p), B=(b_1,\ldots,b_q)\), and the consecutive triples \(Y\) internal to the linear interval \(B\). Here \(p\ge2,q\ge4,n=p+q\). Write \(H_*=X\cup Y\), and let \(H\) be any \(S_2\)-free family on the same polygon, with \(k=|X\setminus H|\). Let \(\delta=\min(p-1,q-3)\).

**Theorem.** If \(k<\delta\), then \(H\subseteq H_*\), and therefore \(|H|\le (p+1)(q-1)-1-k\). The radius is sharp in the natural sense that there is an \(S_2\)-free \(H\) with \(k=\delta\) and a triangle outside \(H_*\). For arbitrary \(k\),
\[
 |H\setminus H_*|\le \frac{3(2n-5)}{\delta}k,\qquad
 |H\triangle H_*|\le \bigl(|H_*|-|H|\bigr)+\frac{6(2n-5)}{\delta}k .
\]
In particular these are linear edit bounds in the missing mixed-triangle count at fixed positive interval proportions; the unrestricted extremal problem is not resolved.

## Conflict certificate

A conflict is a pair of triangles meeting in just a vertex \(v\), whose opposite edges are strictly nested in the linear order starting immediately after \(v\). This is exactly \(S_2\) (source §9). Each triangle outside \(H_*\) conflicts with the following number of distinct elements of \(X\):

1. For \(a_i,a_l,a_t\) with \(i<l<t\), the link at \(a_l\) puts the entire B block strictly between \(a_t,a_i\); all \(q-1\) consecutive B pairs in its row are nested.
2. For \(a_i,a_l,b_j\) with \(i<l\), the link at \(a_i\) has at least \((j-2)_+\) consecutive B pairs strictly nested in \(a_l b_j\); these have index \(s\le j-2\). At \(a_l\), indices \(s\ge j+1\) give at least \((q-j-1)_+\) such pairs inside \(b_j a_i\). The rows are distinct, and their total is at least \(q-3\).
3. For \(a_i,b_j,b_t\) with \(t\ge j+2\), use the link at \(b_j\): for each \(l>i\), \(b_{j+1}a_l\) strictly contains \(b_ta_i\) in the relevant linear order. At \(b_t\), for each \(l<i\), \(a_l b_{t-1}\) strictly contains \(a_i b_j\). Thus there are at least \(p-1\) distinct conflicting templates.
4. For \(b_i,b_j,b_t\) with \(i<j<t\), if \(j\ge i+2\), at \(b_i\) the edge \(b_{i+1}a_l\) contains \(b_jb_t\) for every \(a_l\). If instead \(t\ge j+2\), at \(b_t\) the edge \(a_l b_{t-1}\) contains \(b_i b_j\) for all \(a_l\). A bad BBB triple has one of these gaps, giving \(p\) certificates.

Every counted conflict is with a missing template triangle, which proves the isolation assertion. For the global edit statement, a nonnesting link on \(n-1\) ordered vertices has at most \(2n-5\) edges: no distinct edges have the same sum of endpoint positions, as that gives proper nesting, and the sums range from 3 to \(2n-3\). Each missing X triangle can thus conflict with at most \(3(2n-5)\) H triangles by counting its three possible shared vertices. Double count the conflicts above. The second stated bound uses \(|H\triangle H_*|=(|H_*|-|H|)+2|H\setminus H_*|\).

## Sharpness

When \(q-3\le p-1\), start from only \(X\), add \(a_1a_pb_j\) with \(2\le j\le q-1\), and remove its exact \(q-3\) conflicts from \(X\). At the two shared A vertices these are exactly the prefix/suffix pairs in part 2: all opposing template pairs are consecutive B edges so none can strictly contain an opposite edge with an A endpoint. At \(b_j\), template link edges \(b_{j+1}a_l\) and \(a_l b_{j-1}\) cannot contain \(a_1a_p\), since the A endpoints are extreme; nor can \(a_1a_p\) contain a pair with a B endpoint. So there are no further conflicts. When \(p-1\le q-3\), add \(a_i b_j b_{j+2}\) to \(X\) for \(1\le j\le q-2\), removing exactly the \(p-1\) listed conflicts. At \(a_i\) the shorter gap has only one internal point and cannot contain a template edge. At \(b_j\) the only conflicts are with the next-B template edge paired to \(a_l\), \(l>i\); previous-B edges run to the opposite extreme of the linear link and can only cross or be separated or incident. At \(b_{j+2}\) the mirror gives only the previous-B template edges with \(l<i\). In both constructions the retained \(X\) was already \(S_2\)-free, and the single addition introduces no remaining conflict. Sharpness concerns local isolation, not whether these witnesses are near-optimal in size by another benchmark.

The finite checker independently verifies all four certificate lower bounds and a sharp minimum on 99 interval profiles \(2\le p\le12,\ 4\le q\le12\), through 56,595 tested triangles. The proof itself is analytic. Main through 4248 and targeted primary search did not supply this isolation result. No priority, external-review or full-extremal assertion.
[Exact checker](check.mjs) checks 99 size profiles and 56,595 triples. A fresh independent internal audit reconstructed the four nesting witnesses, threshold examples, and edit count; not external peer review.
