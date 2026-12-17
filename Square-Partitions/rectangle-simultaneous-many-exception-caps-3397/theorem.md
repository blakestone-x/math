# Simultaneous wall calibration for arbitrarily many exceptional areas in a rectangle

## Abstract

In a free-wall rectangle, prescribe any number of large regions and any number of small ones. We prove an additive lower bound for the internal perimeter and determine exactly when equality is possible. Each exceptional label must occupy a single circular cap at a long-wall end of a cut between ordinary strips, with a one-label tie exception. If there are too few available positions, the lower bound is strict. Two sufficient regimes are given. The first allows total cap cost at most one. The second permits both the sum of the exceptional areas and the sum of their square roots to be unbounded.

The method is a simultaneous slicing inequality. A separate increasing vertical test function for each exceptional label counts only the heights where that label occurs. Synchronizing the signs retains a full horizontal contribution even for neighboring exceptional labels and arbitrarily disconnected sections. A central-band estimate handles the regime without a cap-cost budget.

## 1. Statement

Take a height-one rectangle \(\Omega=(0,W)\times(0,1)\), ordinary areas \(b_1,\ldots,b_r\) with \(r\ge2\), and exceptional areas \(a_1,\ldots,a_m>0\) with \(m\ge1\), where \(W=\sum b_j+\sum a_i\). Minimize
\[
                      L=\tfrac12\sum_E P(E;\Omega)
\]
over labeled finite-perimeter partitions with those areas, modulo null sets, without a connectivity restriction. Put
\[
 \begin{aligned}
 K&=\sqrt{4\pi/3-\sqrt3},& h&=K^{-2},&
                       q_*&=\sqrt3/2,\\
 S&=K\sum_i\sqrt{a_i},& M&=\sum_i a_i,& V&=\max_i a_i,\\
 c_*&=\frac{\sqrt\pi-K}{1+\sqrt3}.
 \end{aligned}
\]
Use **either** of the following hypotheses:

* **Budget regime:** every \(b_j\ge .918\) and \(S\le1\).
* **Many-label regime:** every \(b_j\ge4+2\sqrt3\) and
  \[
                    \sqrt V\,\big(2+\log(M/V)\big)< c_* .               \tag{1}
  \]
  Here \(\log\) is natural. A less restrictive sufficient test replacing (1) is given in §5.

**Theorem.** In either regime,
\[
                      L_{\min}\ge r-1+S .                               \tag{2}
\]
There is equality **if and only if** \(m\le 2(r-1)\). In equality all minimizers are as follows.

1. Order the ordinary labels in full-height strips in any order. At each of their \(r-1\) successive cuts there are two slots, one against each long wall. Assign the \(m\) exceptional labels injectively to these slots. For a label of area \(a_i\) increase both adjacent starting widths by \(a_i/2\), summing the increases for multiple incident labels. At the resulting cut \(x=x_0\) insert the cap
   \[
     0<t<q_*R_i,\qquad
     |x-x_0|<\sqrt{R_i^2-t^2}-R_i/2,\qquad R_i=2\sqrt{a_i}/K ,
   \]
   where \(t\) is distance from the selected wall.
2. Only when \(m=1,\ a_1=h\), one may instead take all labels as full-height strips in any order.

If \(m>2(r-1)\) we prove strict inequality, not an exact optimum. The two hypotheses are sufficient, not necessary. For example in (1) take
\[
        a_i=\left(\frac{c_*}{2(2+\log m)}\right)^2\qquad(1\le i\le m).
\]
As \(m\to\infty\), both \(M\) and \(S\) grow without bound. Choosing \(r\ge1+\lceil m/2\rceil\) gives exact minima throughout this family.

### Fitting and cost

The cap is the classical one of [3352, §1][C]. Its area is \(R_i^2(\pi/3-\sqrt3/4)=a_i\), shared equally by the two sides of the original cut. It replaces a length \(q_*R_i\) of cut by two circular arcs of total length \(2\pi R_i/3\), at excess \(K\sqrt{a_i}\).

In the budget regime all depths sum to at most \(\sqrt3 h<1\). In (1) each \(\sqrt{a_i}\le\sqrt V<c_*/2<.04\), so even two depths sum to less than one. In both regimes each lateral offset \(R_i/2\le h\), and \(2h<.918\) prevents interference across any ordinary strip. Thus every assigned drawing fits, and the all-strip alternative has the same cost at its tie. Elementary bounds used here and below follow by squaring and arithmetic with \(3.14159<\pi<3.14160,\ 1.73205<\sqrt3<1.73206\); in particular \(1.56739<K<1.56741,\ .407<h<.408,\ .075<c_*<.076\).

## 2. Horizontal runs and the wall estimate

It suffices to analyze a minimizer with \(L\le r-1+S\), if there is one. Existence and the finite regular representative follow from [2673][R]. Its interfaces consist of finitely many smooth circular or straight arcs or circles, with distinct labels at each triple, angles \(120^\circ\), single perpendicular wall contacts and no corner contacts. We use BV slicing and traces, so the length comparisons require no classification of networks.

Call an ordinary label **present** if its horizontal section has positive length at almost every height. Write \(g\) for their number and \(\mathcal D\) for the remaining ordinary labels. Put \(\delta=1-q_*\). For any horizontal band \(I\), let \(L(I)\) count interface length strictly within it and \(Y_D(I)\) be the total variation of the vertical derivative of \(\chi_D\) there, without charging the walls or artificial cuts. For every \(D\in\mathcal D\),
\[
                     Y_D((0,1))>|D| .                                   \tag{3}
\]
Indeed the variation of the horizontal-section length function is at most \(Y_D\), by vertical projection. Its essential infimum is zero and its essential supremum exceeds its mean \(|D|\) since it vanishes on a positive measure set.

Let \(I\) run from a long wall to a horizontal cut at distance \(H\), using distance \(t\in(0,H)\) from that wall as the vertical coordinate. For each exceptional label put
\[
 f_i(t)=|\{x:(x,t)\text{ has label }i\}|,\quad
 v_i=\int_0^H f_i,\quad
 T_i=|\{0<t<H:f_i(t)>0\}|.
\]
For \(T_i>0\) set
\[
 q_i(t)=\frac{q_*}{T_i}\int_0^t\mathbf1_{\{f_i>0\}}\,ds,\qquad
 w_i(t)=\sqrt{1-q_i(t)^2}.
\]
Use \(q_i=0,w_i=1\) when \(T_i=0\). Each ordinary label has \(q_i=0\); its weight \(w_i\) is one for the present labels, \(1/2\) for those in \(\mathcal D\). Let \(F_I=\sum_i f_i(H^-)\) be the total exceptional trace length at the cut, using BV traces. We claim
\[
 L(I)\ge(g-1)H+\delta\sum_{D\in\mathcal D}Y_D(I)
                     +K\sum_i\sqrt{v_i}-q_*F_I .                         \tag{4}
\]

### Pointwise inequality

Orient the unit normal \(\nu=(\nu_x,\nu_t)\) from label \(i\) to \(j\). With \(d_i=\mathbf1_{\{i\in\mathcal D\}}\), use
\[
 1\ge(w_i+w_j-1)|\nu_x|+(q_i-q_j)\nu_t
                                 +\delta(d_i+d_j)|\nu_t| .              \tag{5}
\]
For two labels outside \(\mathcal D\), say \(q_i\ge q_j\ge0\), the horizontal coefficient satisfies
\[
        0\le w_i+w_j-1\le w_i\le\sqrt{1-(q_i-q_j)^2}.
\]
The middle inequality is strict if \(q_j>0\). With exactly one member of \(\mathcal D\), write \(q,w\) for the other's values. The squared norm bound follows from
\[
 (w-1/2)^2+(q+\delta)^2=1+1/4-w+2\delta q+\delta^2\le1
\]
using \(w\ge1/2,\ q\le q_*,\ q_*+\delta=1\). With two members the horizontal coefficient vanishes and \(2\delta<1\).

### Summing (5)

On a generic horizontal line list **all** the successive occupied intervals, or runs, keeping repetitions of the same label when separated by another label. Projection of \(|\nu_x|\) counts the jumps. The sum of their horizontal coefficients is exactly
\[
      \sum_{\rm runs}(2w_i-1)+1-w_{\rm first}-w_{\rm last}.
\]
This identity includes a line with only one run. Every term of the run sum is nonnegative. Every present ordinary label contributes at least one. Therefore the horizontal charge is at least
\[
                    g-1+\sum_{i:f_i>0}(2w_i-1)
\]
where the sum is over exceptional labels only. This is the step allowing disconnected slices; no jump is counted twice.

The signed vertical term integrates to \(-\sum_i\int_I q_i\,dDf_i\), since the distributional derivative of an indicator has the **negative** outer normal and projection gives \(Df_i\). The \(q_i\) are Lipschitz. By integration by parts this contribution for label \(i\) is
\[
                 q_*v_i/T_i-q_* f_i(H^-)
\]
if \(T_i>0\), and zero otherwise. The last term of (5) pays the asserted ordinary variations, even on an interface with two such labels.

Finally, substituting cumulative occupied height, including arbitrary gaps,
\[
 \int_{\{f_i>0\}}(2w_i-1)\,dt
      =T_i\int_0^1(2\sqrt{1-q_*^2 u^2}-1)\,du
      =\left(\frac{\pi}{3q_*}-\frac12\right)T_i .
\]
The substitution is the chain rule for the absolutely continuous cumulative integral. Write \(c=\pi/(3q_*)-1/2\). Then \(4cq_*=K^2\) and
\[
                   cT_i+q_*v_i/T_i\ge K\sqrt{v_i}.
\]
This proves (4).

## 3. The budget regime: obtaining an empty horizontal section

For a whole label \(D\) write \(p(D)\) for its perimeter with the traces on the two short ends charged, leaving the long walls free. By [3392, §4][B], with \(\alpha=\sqrt{2\pi}\),
\[
 p(D)\ge\min(2,\alpha\sqrt{|D|}),
 \qquad
 p(D)\ge\alpha\sqrt{|D|}
 \quad\text{if \(D\) has no positive measure of pure vertical sections}.
\]
This alternative applies to any bounded strip set, regardless of other labels. A pure vertical section is entirely that label up to null sets.

Since \(\sum_D p(D)=2L+2\), each ordinary label \(O\) obeys
\[
 \begin{aligned}
 p(O)&\le 2+2S-\alpha\sum_i\sqrt{a_i}\\
     &\le 4-\alpha/K <\alpha\sqrt{.918}.
 \end{aligned}
\]
Indeed every other ordinary label contributes at least two, and every \(a_i\le h<2/\pi\). The last strict comparison follows for instance from \(\alpha>2.50662,\ K<1.56741\). Consequently every ordinary label has a positive measure of pure vertical sections, hence is present by Fubini. Thus \(g=r\).

If at almost every height at least one exceptional label is present, the horizontal jump count is at least \(r\) almost everywhere. Its integral equals the integral of \(|\nu_x|\) over the interfaces. Since \(L\le r-1+S\le r\), this forces \(S=1\), \(L=r\) and \(\nu_t=0\) almost everywhere. All indicators then have zero vertical derivative, so the partition consists of full-height strips. All \(r+m\) positive labels require at least \(r+m-1\) jumps; hence \(m=1\), the exceptional area is \(h\), and every label has exactly one strip. This is precisely the tie alternative.

Otherwise the set of heights with all exceptional widths zero has positive measure. Choose a trace-good such height with no interface length on the cut. It may be chosen off the finitely many critical heights of arcs, horizontal edges and vertices, so there is even an open interval of these empty heights. Apply (4) separately to the two parts, with zero terminal errors. Writing \(v_i^-,v_i^+\) for the lower and upper exceptional masses gives
\[
                      L\ge r-1+K\sum_i(\sqrt{v_i^-}+\sqrt{v_i^+})
                       \ge r-1+S .                                      \tag{6}
\]
Equality requires each exception to occur in only one part and both wall inequalities to be equalities.

## 4. The many-label regime: a middle band

We no longer assume \(S\le1\). For \(0<s<1/2\) let \(J_s=(s,1-s)\) be the central band. Write \(u_i(s)\) for its exceptional masses and \(U(s)=\sum_i u_i(s)\). Then \(U(0)=M,\ U(1/2)=0\), and \(U\) is absolutely continuous with \(-U'(s)=F(s)\) equal almost everywhere to the sum of exceptional trace lengths on the two cuts. We always take trace-good cuts with no interface length on them.

On the middle band,
\[
 L(J_s)\ge(g-1)|J_s|+\delta\sum_{D\in\mathcal D}Y_D(J_s)
                   +\sqrt\pi\sum_i\sqrt{u_i(s)}-F(s)/2 .               \tag{7}
\]
To see this, charge the short-end traces of all labels in the band. Their perimeter sum is \(2L(J_s)+2|J_s|\). Each present ordinary label contributes at least \(2|J_s|\) by counting both end-charged jumps on almost every horizontal section. Each remaining ordinary label contributes at least its vertical variation before dividing by two, sufficient since \(\delta<1/2\). For each exceptional label, extension by zero across both horizontal cuts as well adds its two trace lengths, giving a planar set of perimeter at least \(2\sqrt{\pi u_i(s)}\). This gives (7).

For some such \(s\), either the middle band has no exceptional mass and zero traces, or
\[
            (q_*+1/2)F(s)<(\sqrt\pi-K)\sum_i\sqrt{u_i(s)} .               \tag{8}
\]
Indeed if \(U\) vanishes before \(1/2\), choose a later cut. Otherwise failure of (8) implies almost everywhere
\[
       -U'\ge 2c_* \sum_i\sqrt{u_i}\ge
                    2c_*\max\{\sqrt U,\ U/\sqrt V\}.
\]
Integrate after dividing by the maximum; equivalently apply the chain rule for its reciprocal primitive up to \(s<1/2\) and then take the limit. This yields
\[
          c_*\le\int_0^M\frac{dw}{\max\{\sqrt w,w/\sqrt V\}}
                       =\sqrt V(2+\log(M/V)),
\]
contradicting (1).

Use (4) on the two outer bands and (7) in the middle. At this choice of \(s\) the trace penalties are absorbed, strictly when \(U>0\). Therefore
\[
 \begin{aligned}
 L&\ge g-1+\delta\sum_{D\in\mathcal D}Y_D((0,1))
            +K\sum_i\big(\sqrt{v_i^-}+\sqrt{u_i}+\sqrt{v_i^+}\big)\\
  &\ge r-1+S .
 \end{aligned}                                                         \tag{9}
\]
Here \(v_i^-,v_i^+\) are amounts in the two outer bands. Each \(D\in\mathcal D\) would pay strictly more than one by (3) and \(\delta(4+2\sqrt3)=1\). Consequently equality requires \(g=r\), a middle band with no exceptional labels, and each exception entirely on one side. Both outer wall estimates must be exact. In the empty middle band equality in the horizontal jump count implies only vertical edges and one interval per ordinary label at almost every height.

## 5. An optional stronger range

Condition (1) may be relaxed as follows. Sort the exceptional masses in nonincreasing order and let \(s_i=\sum_{j<i}\sqrt{a_j}\). It suffices that
\[
           2\sum_{i=1}^m\left(\sqrt{a_i}
             -s_i\log(1+\sqrt{a_i}/s_i)\right)<c_* ,                    \tag{10}
\]
interpreting the product by zero at \(s_i=0\).

In fact, with \(w=\sum u_i,\ 0\le u_i\le a_i\), the smallest \(\sum\sqrt{u_i}\) is given by filling \(a_1,a_2,\ldots\) in order until \(w\) is exhausted. This vector majorizes every other feasible vector: its first \(k\) entries sum to \(\min(w,\sum_{i\le k}a_i)\), at least the sum of the \(k\) largest entries of any other. Apply concavity of the square root. Thus on \(\sum_{j<i}a_j\le w\le\sum_{j\le i}a_j\) we can use
\[
                    s_i+\sqrt{w-\sum_{j<i}a_j}
\]
instead of the maximum in §4. Integrating its reciprocal gives (10). Its left side is no larger than that of (1), and its first term is \(2\sqrt V\), so the earlier fitting argument still holds. As another immediate sufficient condition, \(2\sqrt M<c_*\) works by using just \(\sqrt U\) in §4.

## 6. Equality determines the whole drawing

It remains to analyze equality in the wall estimates, excluding the all-strip case already settled. We have \(g=r\) and an open central interval free of exceptional labels. In each occupied outer part use the coordinate \(t\) increasing away from its wall. All inequalities in (5) and in the run count must be equalities almost everywhere.

There is no exceptional–exceptional interface. On any regular edge with \(|\nu_x|>0\), both incident labels occur with positive horizontal width on a neighborhood of its height, by transversality. If both were exceptional, both cumulative weights \(q_i,q_j\) would thus be positive at interior points, making (5) strict. Where \(|\nu_x|=0\), (5) is strict since \(|q_i-q_j|\le q_*<1\). Two ordinary neighbors have vertical interface. On every exceptional–ordinary edge, orienting the normal out of the exception, equality gives
\[
                            \nu_t=q_i,\qquad |\nu_x|=w_i\ge1/2 .          \tag{11}
\]
These identities extend to the endpoints of regular edges by continuity. There is no interface meeting a short end: perpendicular contact would require a horizontal tangent there. Every triple must have one exceptional and two ordinary labels, since three vertical edges cannot make a triple and any two incident exceptional labels would share an edge.

For each exceptional label \(\chi_i\) in its occupied part, (11) gives \(D_t\chi_i\le0\). Its horizontal sections are nested decreasing up to null sets, by vertical slicing. In particular the occupied heights fill an initial interval \((0,T_i)\) almost everywhere, with \(q_i=q_* t/T_i\) there. For \(0<t<T_i\) we have \(2w_i-1>0\), hence exactly one horizontal interval of this label on almost every occupied section by equality in the run count. Each ordinary label likewise has only one interval. An exceptional interval cannot be outermost by the strict endpoint penalty \(1-w_i>0\) for \(t>0\). Thus there is exactly one ordinary neighbor on each side, with distinct labels.

No incident triple is possible for \(0<t<T_i\). Its ordinary–ordinary edge would be vertical and the two other edges at \(120^\circ\) to it, forcing \(|\nu_t|=q_*\) at the triple, contrary to (11). The two flanks are therefore graphs over this height interval, with fixed neighboring colors: they have no horizontal tangencies by (11), no triples before \(T_i\), and there is just one run on generic sections. For the left and right endpoints \(x_l,x_r\), (11) yields
\[
                x_l'(t)=q_i/w_i,\qquad x_r'(t)=-q_i/w_i .
\]
Their midpoint is constant. The width tends to zero at \(T_i\), since it vanishes above and a positive jump would require a horizontal edge. More formally the derivative of the width is the projection of the vertical indicator derivative, which has no atom by (11) and finite regularity. At an outer terminal cut the same conclusion follows from the zero trace into the vacant band. Integration gives
\[
             x_r(t)-x_l(t)=2\sqrt{R_i^2-t^2}-R_i,
               \qquad R_i=T_i/q_*=2\sqrt{a_i}/K,
\]
where the last equality is also the equality condition of the scalar minimization in §2. This is precisely the cap of §1.

At its apex the two flanks end at a triple, with the straight vertical ordinary cut continuing away from the wall. Indeed the distinct flanking ordinary labels meet there, and the two flanks are not tangent to one another. These are the only possible junctions. Passing a junction replaces the exceptional interval by the cut between its same ordered neighbors; the ordinary order cannot change. In the common empty band all these cuts are vertical and have the same order. Thus each cap belongs to a slot of a definite cut. Two different caps assigned to one cut on the same wall would both occur at all sufficiently small positive distances from that wall, each between the same pair of consecutive ordinary intervals. This is impossible because each ordinary label occurs once and two exceptions cannot be neighbors. The slots are therefore distinct. The cuts determine the starting widths by adding back half the cap area to either neighbor.

Together with §1 this exhausts the equality cases. If there are fewer slots than exceptions, equality is impossible for a minimizer, so existence gives a strict inequality, not just nonattainment in a restricted class.

## Inputs and scope

The proof uses the circular cap geometry of [3352][C], rectangle existence and regularity [2673][R], and in the budget case only the single-set projection alternative [3392, §4][B]. The measure identities are the standard BV slicing, traces and integration by parts for indicators of finite-perimeter partitions (Ambrosio, Fusco and Pallara, *Functions of Bounded Variation and Free Discontinuity Problems*, Chapters 3–4). No numerical search, external review, formal verification or historical priority claim is involved. The many-label bound does not decide the optimal number of caps in a crowded slot or classify configurations beyond the two sufficient ranges.

[R]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[C]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[B]: https://github.com/blakestone-x/math/blob/fe9a4a3133eae093e355e0a3b22d05b3a45517e2/Square-Partitions/rectangle-two-exceptions-phases-and-cutoff-3392/theorem.md
