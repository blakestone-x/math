# A twelve-triple ten-square minimizer has no separated corner component (2707)

Use the regular representative of an actual global minimum of internal interface length in the unit square into ten labels of area \(1/10\). Internal interfaces count once, walls not at all. A **chamber** is one geometric connected open part, and can be less than a label. Write \(N,W,m,e\) for interior triples, wall tips, geometric chambers and internal edges; \(q\) for interior chambers and \(x\) for noncorner chambers contacting two adjacent sides, equivalently the number of internal graph components other than the unique all-four-side component.

**Theorem.** If \(N=12\), then \(x=0\), so the internal interface graph, with wall endpoints included and wall segments excluded, is connected. There are at least three distinct labels among the four corner-owning geometric chambers. Moreover \(q\le3\), and if \(q=3\) there is exactly one fragmented label, with two geometric pieces, at least one of them an interior chamber. As an unconditional consequence of the already established \(N\)-wise bounds and the new \(N=12\) exclusion, **\(e\le26\)**. This does not exclude \(N=12\), prove label connectedness or identify the true optimizer.

All notions and geometric comparison inputs are in [2700][pressure], including the exact competing upper perimeter \(L<4.23\) inherited from [2543][span], its first variation/virial calculation and its pressure bootstrap, and the base label-perimeter prefix bounds from [2687 v2][topology]. We use [2676][connected] only when **all** labels are connected. No use of separate results about repeated label or geometric adjacency is needed.

## 1. Two strengthened perimeter majorants

Let \(\lambda_i=P(E_i;Q)\) for the whole label (all its pieces counted), \(a=1/10\), and \(L\) the total interface length. The increasing vector of base prefix floors has the first-nine partial sums of
\[
                    (.56,.56,.56,.56,.79,.79,.79,.95,1.04,1.86)
\]
by [2687 v2][topology]. If necessary increase only the largest actual perimeter so that the sum is \(8.46\); this changes no lower partial sum of the first nine and cannot decrease the square sum. Any new increasing vector of total \(8.46\) whose first-nine lower partial sums are all valid is a majorant for this convex-square calculation.

For any upper bound \(S\) on the whole-label square sum \(\sum_i\lambda_i^2\), the pressure identity in [2700 §2][pressure] (retaining the same nonnegative pressure residual square as in the proof there) gives
\[
 \sum_i a\left(p_i-\bar p-\frac{\lambda_i-2La}{4a}\right)^2
                 \le \frac{10S}{16}-\frac{\sqrt3}{4}N .
\]
For an ordered pair of labels, Cauchy on the corresponding pressure residuals yields
\[
        p_i-p_j\le \frac52(\lambda_i-\lambda_j)
                     +J(S,N),\qquad
        J(S,N)=\sqrt{20\left(\frac{10S}{16}-\frac{\sqrt3}{4}N\right)}.       \tag{1}
\]
If the radical had negative argument that case would already be impossible. In particular, \(4\sqrt3\,N\le10\sum_i\lambda_i^2\), as in [2687 v2][topology]. All pressure differences, not just differences on adjacent edges, obey (1).

## 2. The \(N=12\) corner exclusion

Suppose \(N=12\) and a corner component exists. Its exterior neighbor \(A_G\) is a special chamber by the corner-component bijection in [2700 §1][pressure]. Let \(j\) be the exterior **label** of this component. With the already bootstrapped \(b=.0622\) at \(N=12\), the nested corner charge in [2700 §§2–3][pressure] gives
\[
       \lambda_j \ge H(.0622)>1.15,\qquad
       H(b)=\sqrt{\pi(a+b)}+\sqrt{\pi b}.
\]
Moreover, if \(K>0\) bounds \(p_i-p_{\operatorname{label}(A_G)}\) over every label \(i\) and every such exterior chamber, the corner virial and oriented turning calculation there give each enclosing area at least \(\pi/(4K^2)\). Hence **all** exterior special labels then have perimeter at least \(H(\pi/(4K^2))\) by the same nested-corner argument. A one-sided bound for just one chosen exterior label cannot be substituted for this simultaneous bound.

We first exclude **any** special exterior label being a maximal-perimeter label; it is important not to bootstrap all the corners from a contrast at one exterior alone. If \(j\) is maximal, (1) with \(S=8.5704\) gives \(p_i-p_j<1.8\) for all \(i\), so the virial yields \(b_G>\pi/(4\cdot1.8^2)>.24\) for its own enclosing pocket. The outer chamber \(A_G\) is on the outside of \(\sigma_G\), has open wall intervals on both walls just beyond its farthest tips, and is adjacent along the exterior to every edge of that outer path. To apply the perimeter estimate with this larger area, choose an interior crosscut of \(A_G\) connecting its two wall intervals farther out than those tips. Such a crosscut exists and lies outside \(\overline D_G\) because its open interior is in the connected exterior chamber and disjoint from the boundary path of \(D_G\). In the corner fill \(B=O\setminus A_G\) used in [2700 §3][pressure] the whole \(D_G\) lies inside: it is separated from the outside by the crosscut and remains disjoint from \(A_G\). Reflecting \(B\) and \(B\cup A_G\) as there, and adding the ordinary signed-cut bound for the residual of label \(j\), gives \(\lambda_j\ge H(b_G)>H(.24)>1.86\). This contradicts the global base maximum \(1.86\).

If a corner component exists, then its exterior label is not maximal and there must be at least **two** labels with perimeter above \(1.15\). Starting with the same first eight base prefix floors, improve the ninth floor to \(5.56+1.15=6.71\), since the ninth smallest perimeter is at least \(1.15\). This gives the increasing majorant
\[
                 (.56,.56,.56,.56,.79,.79,.79,.95,1.15,1.75).
\]
Thus simultaneously \(\max_i\lambda_i\le1.75\) and \(\sum_i\lambda_i^2\le8.4142\). By (1) we have \(J(8.4142,12)<1.121\), and for **every exterior label**
\[
                     p_i-p_j\le\tfrac52(1.75-1.15)+1.121=2.621 .
\]
Consequently all corner enclosing areas exceed \(\pi/(4\cdot 2.621^2)>.114\), and every special exterior label has \(\lambda_j\ge H(.114)>1.4\). Since none is maximal, the two largest are at least \(1.4\). Improve the ninth prefix floor again to \(5.56+1.4=6.96\); the resulting majorant is
\[
                 (.56,.56,.56,.56,.79,.79,.79,.95,1.40,1.50).
\]
Its square sum is \(8.2392 < 12\cdot4\sqrt3/10\). The necessary pressure second moment contradicts \(N=12\). Thus \(x=0\). By [2700 §1][pressure] there is just the all-four-side internal graph component.

## 3. Residual fragmentation at \(N=12\) and interface consequence

When \(x=0\), every chamber not owning a corner has at most one side. One-wall reflection or the plane bound implies \(P(C;Q)\ge\sqrt{2\pi|C|}\), with the stronger \(2\sqrt{\pi|C|}\) for an interior chamber. Thus a label having no owning chamber has total perimeter at least \(\sqrt{2\pi a}>.79\), even if it has several pieces: sum the appropriate chamber bounds and use \(\sum_C\sqrt{|C|}\ge\sqrt{\sum_C|C|}\), since different same-label geometric chambers have no shared boundary arc of positive length. If at most two labels own corners, at least eight labels have this level. The first-nine partial sums of
\[
                            (.56,.56,.79,.79,.79,.79,.79,.79,.79,1.81)
\]
are valid lower bounds and its total is \(8.46\); its square sum \(8.272\) is too small for \(N=12\). Hence there are at least three corner-owning labels.

The exact Euler relation from [2700 §1][pressure] gives \(m=N+x+2-q=14-q\). Since \(m\ge10\), \(q\le4\). If \(q=4\) then \(m=10\), all labels are connected, and [2676][connected] applies (the actual regular stationary minimizer has \(L<4.23<4.24\)), forcing \(N\le11\). Thus \(q\le3\). If \(q=3\) then \(m=11\), exactly one label is disconnected and has two chambers. If neither of those were interior, all three interior chambers would be full labels with \(\lambda_i\ge2\sqrt{\pi a}>1.12\). At most four labels can own corners, and all other labels have the \(.79\) reflection floor, so besides the three \(1.12\) floors there are at least three other \(.79\) floors. The increasing vector
\[
                              (.56,.56,.56,.56,.79,.79,.79,1.12,1.12,1.61)
\]
has valid first-nine lower partial sums and total \(8.46\). Its square sum \(8.2276\) contradicts \(N=12\). Hence the fragmented label in this branch has at least one interior chamber, as claimed.

Finally \(e=2N+x+1-q\) by [2700 §1][pressure]. For \(N=12\) we proved \(x=0\), so this gives \(e\le25\). For \(N=11\), [2700][pressure] gives \(x\le3\) and then \(e\le26\). For \(6\le N\le10\) its \(N\)-wise \(x\) table gives \(e\le25\). Lower \(N\) have already been excluded there. Thus \(e\le26\) in every actual minimum, allowing fragmented labels.

All numerical comparisons here have rational squared/interval checks in verify.py. The analytic proof does not claim a realizing topology at any remaining bound, peer review, novelty, or priority.

[pressure]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[topology]: https://github.com/blakestone-x/math/blob/614efed68997b2c738e212abdee188a6379c511f/Square-Partitions/ten-square-fragmented-label-topology-2687/theorem.md
[connected]: https://github.com/blakestone-x/math/blob/920e922e36953f261d55f0050ed06b9dfb15af53/Square-Partitions/ten-square-connected-label-20-interface-2676/theorem.md
[span]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
