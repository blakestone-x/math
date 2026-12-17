# Three-way interactions beat every fractional pair allocation in rectangle partitions

## Abstract

For a whole interval of equal exceptional areas, a stack of three cells beats not only separate optimal wall caps but the lower price obtained by allowing arbitrary splitting into one- and two-exception subproblems. The interval begins strictly before the known two-label transition. We give a certified competitor, not a conjectural classification of triple minimizers.

The obstruction also constrains every minimizer. With three exceptional labels and ordinary areas at least \(1.2\), any decomposition by pure ordinary cuts has a single block containing a strict majority of **each** exception and more than \(90\%\) of one. For arbitrarily many exceptional labels we prove a quantitative concentration result.

## 1. Setting and statements

In \(\Omega=(0,W)\times(0,1)\) prescribe \(r\) ordinary labels of areas \(b_j\ge1\) and \(m\ge3\) exceptional labels, all of area \(v\), where
\[
       .109\le v\le .151,\qquad r-1\ge\lceil m/3\rceil,\qquad
                       W=\sum_j b_j+mv.
\]
Minimize \(L=\tfrac12\sum_E P(E;\Omega)\) over labeled finite-perimeter partitions modulo null sets. Outside walls are free. Disconnected labels are permitted. Set
\[
 \begin{gathered}
 K=\sqrt{4\pi/3-\sqrt3},\qquad \alpha=\sqrt{2\pi},\qquad
 C=\pi/3+\sqrt3/2-1,\\
 P=K\sqrt v,\qquad Y=2v+C,\qquad
 \theta=\min\{P,Y/2\},\qquad \eta=\alpha\sqrt v/2,\qquad
 m=3q+s,\quad 0\le s\le2 .
 \end{gathered}
\]
Here \(q,s\) are integers. The exact single- and two-exception excess prices for sufficiently large ordinary areas are \(K\sqrt a\) and \(T(a,b)\) from [3352][S] and [3388][T] for \(0<a,b\le v\). In particular \(T(v,v)=2\theta\) by [3392][D]. The excess is the length over the ordinary baseline \(r-1\).

**Theorem 1 (failure of the pair price).** We have
\[
                   L_{\min}<r-1+m\theta-.000020q.                       \tag{1}
\]
In contrast, every fractional allocation of the exceptional amounts to subproblems involving at most two exceptional labels costs at least \(m\theta\) in excess. Here one can split each amount arbitrarily, using the exact single or two-exception price on each group, without even charging for any shortage of cuts. The price lower bound does not rely on discreteness or on matching whole labels.

For \(.109\le v<d_-\), where \(.14957118<d_-<.14957119\) is the pair transition of [3392][D], **every pair in isolation has only independent caps as minimizers**, with the same ordinary labels and areas. Yet already for \(m=3,\ r\ge3\), all three together beat those prices, even though there are enough slots for three separate caps. The interval of (1) also extends beyond that transition.

A **pure ordinary cut** is a vertical section inside the rectangle on which both one-sided BV traces are the same single ordinary color almost everywhere, and which carries zero interface measure. This definition does not depend on values assigned on a null set. A cut family is any finite set of such sections seeing every ordinary label at least once. There may be repeated colors at different sections. Its blocks are the open subrectangles between successive cuts, including the two end blocks. A block is **crowded** if at least three distinct exceptional labels have positive area in it.

**Theorem 2 (concentration).** For any minimizer and any cut family:

* Some exceptional label has more than \(90\%\) of its area in a single crowded block. If \(.128\le v\le .142\), **more than \(q/8\)** distinct exceptional labels have this property, possibly in different blocks.
* If \(m=3\), one common block contains more than \(90\%\) of one exceptional label and more than half of each of the other two. The common majority block is unique.

Cut families exist for every minimizer if, in addition to \(b_j\ge1\),
\[
                b_j\ \ge\
         \left(\frac{2+(2K-\alpha)m\sqrt v}{\alpha}\right)^2
                         \quad\text{for all }j .                        \tag{2}
\]
For \(m=3\), \(b_j\ge1.2\) suffices throughout. This is a concentration theorem between cuts, not a claim of mutual adjacency, connected exceptional labels, or a unique global minimizer.

## 2. An explicit stack and the whole-area counterexample

Here we construct the drawing proving the upper bound (1), independently of the fractional argument. All decimal inputs are exact terminating rationals, all angles in radians. Use horizontal coordinate \(x\) and height \(y\) from the bottom wall. Write
\[
 \begin{gathered}
 v_0=.109,\quad t=.31064,\quad d=1-2t,\qquad A=.587,\quad B=.460,\\
 F(u)=\frac{u-\sin u\cos u}{\sin^2 u},\qquad
 G(u)=\frac{u}{\sin u},\qquad J(u)=\tfrac12 F(u)\sin u,\\
 w=3v_0-2t^2F(A)-\tfrac12d^2 F(B),\quad
 e=wt+t^2F(A)-v_0,\quad h=\frac{3e}{2w}.
 \end{gathered}                                                         \tag{3}
\]
Start with the vertical column \(|x|<w/2\). Replace its two sides by the graphs
\[
 |x|=\frac w2+
 \begin{cases}
     \sqrt{R^2-y^2}-R\cos A,&0\le y\le t,\\
     \sqrt{S^2-(y-1/2)^2}-S\cos B,&t\le y\le1-t,\\
     \sqrt{R^2-(1-y)^2}-R\cos A,&1-t\le y\le1 ,
 \end{cases}
 \quad R=\frac{t}{\sin A},\quad S=\frac{d}{2\sin B}.
\]
Use the two internal separators, on \(-w/2\le x\le w/2\),
\[
             y=t-h(1-4x^2/w^2),\qquad y=1-t+h(1-4x^2/w^2).             \tag{4}
\]
They join the corresponding ends of the circular arcs. We have \(.225193<w<.225194\), \(.003604<h<.003605<t<1/2\); the sides are outside the column except at the joints and the separators lie inside, disjoint. Thus the drawing is embedded.

Before bowing the separators, the bottom and top cells each have area \(wt+t^2F(A)\), the middle \(wd+d^2F(B)/2\), by circular segments. The total is \(3v_0\). Each parabola transfers precisely \(2wh/3=e\) from the corresponding wall cell to the middle. All three areas are therefore exactly \(v_0\).

Now stretch just the drawing horizontally by \(z=v/v_0\in[1,151/109]\); all three areas become exactly \(v\). Replacing a straight unit cut by this stack has excess at most
\[
 \begin{aligned}
  U(z)&=zD+E+\tfrac12(z^2-1)X-1,\\
  D&=2w+12e^2/w^3,\qquad E=4tG(A)+2dG(B),\\
  X&=4tJ(A)+2dJ(B).
 \end{aligned}                                                         \tag{5}
\]
Indeed \(\sqrt{1+u^2}\le1+u^2/2\) on (4) gives unstretched total length at most \(2w+16h^2/(3w)=D\), stretched by at most the factor \(z\). The outer arcs have total unstretched length \(E\), and the integral of \(\tau_x^2\) along them, for unit tangent \(\tau\), is \(X\): on a circular piece from angle zero to \(u\), the integral is radius times \((u-\sin u\cos u)/2\). The stretch factor is \(\sqrt{1+(z^2-1)\tau_x^2}\le1+(z^2-1)\tau_x^2/2\), proving (5).

### Strict price comparison

We claim, throughout the interval,
\[
                5\theta-U(z)-2P>.000020.                                \tag{6}
\]
To test the first branch \(3P-U\), this difference is concave in \(z\) so use just the endpoints:
\[
 \begin{array}{c|cc}
 v& U(z)< &3P>\\\hline
 .109&1.552417&1.552437\\
 .151&1.815340&1.827200
 \end{array}
\]
For the other branch \(5Y/2-U-2P\), the derivative in \(z\) equals
\[
                 5v_0-D-zX-P/z<0
\]
since \(D>.450,\ P>.51,\ z<1.4\). The value at \(v=.151\) is \(>.004\). This proves (6). For later use,
\[
            3P-U(z)>(P-\eta)/8
                       \quad\text{on }[.128,.142].                     \tag{7}
\]
Equivalently \(23P+\eta-8U>0\), again concave in \(z\), positive at both endpoints. Here \(\theta=P\). Section 6 gives reproducible exact checks.

### Assembly and the isolated-pair contrast

Use \(q\) stacks on distinct cuts and if \(s>0\) another cut for \(s\) independent caps. There are enough cuts. Start with any ordering of the ordinary strips, adding half the area inserted at each incident cut to the adjoining strip width. Symmetry makes these exactly the areas removed. Every stretched stack has half-width at most
\[
            z\big[w/2+\max(t\tan(A/2),(d/2)\tan(B/2))\big]<.30 .
\]
An independent cap [3352, §1][S] has half-width \(\sqrt v/K<.25\), depth \(\sqrt{3v}/K<.44\), area \(v\) and excess \(P\). For \(s=2\) use opposite walls. Widths at least one therefore suffice for all the insertions. This proves
\[
           L_{\min}-(r-1)\ \le\ qU+sP
             \ \le\ m\theta-q(5\theta-U-2P),                            \tag{8}
\]
using \(s\le2q,\ P\ge\theta\). It gives (1) by (6).

By [3392, §§1–2][D], with ordinary areas at least one and \(v<d_-\) in our range, the exact pair excess is \(2P\) with only independent caps. In particular at \(m=3,\ v=.109,\ r\ge3\) all three isolated pairs have that property while the stack beats the independent three-cap excess by more than \(.000020\). This witness needs no assumption (2) and no conjecture about the optimal three-cell drawing.

## 3. The fractional lower bound

For \(0<a,b\le v\) the two-label price satisfies
\[
                   T(a,b)\ \ge\
                \theta\big(\sqrt{a/v}+\sqrt{b/v}\big).                  \tag{9}
\]
Here are details of the comparison. At fixed \(\sqrt a+\sqrt b\), moving the coordinates toward equal square roots cannot increase \(T\). The independent branch is constant in this range. On an active paired branch, for \(a<b\), its derivatives satisfy \(\sqrt a\,T_a<\sqrt b\,T_b\) by [3392, §3, (2)][D], using branch derivatives at ties. Thus increasing \(\sqrt a\) and decreasing \(\sqrt b\) by the same amount decreases that branch. The envelope is locally a minimum of smooth continuing branches by [3388, §2][T], so along the path it is locally Lipschitz with nonpositive derivative almost everywhere; hence it is nonincreasing.

Set \(u=((\sqrt a+\sqrt b)/2)^2\le v\). On the diagonal up to \(v\), the phase theorem of [3392][D] gives
\[
 \frac{T(u,u)}{2\sqrt u}=\min\left\{K,\sqrt u+\frac C{2\sqrt u}\right\}.
\]
Below the pair onset the second entry is at least \(K\), whether or not that chart is available. This minimum is nonincreasing since \(v<C/2\). Hence \(T(a,b)\ge T(u,u)\ge2\sqrt u\,\theta/\sqrt v\), proving (9).

The same per-share bound \(\theta\sqrt{a/v}\) holds for a singleton by \(K\sqrt a\ge\theta\sqrt{a/v}\). For any splitting into groups of size one or two let \(x_{ij}\) denote label \(i\)'s mass fraction assigned to group \(j\). The sum of the group prices is at least
\[
                \theta\sum_{i,j}\sqrt{x_{ij}}
                      \ \ge\ \theta\sum_{i,j}x_{ij}=m\theta ,
\]
including for countably many groups. This proves the fractional assertion of Theorem 1.

## 4. Pure cuts and a lower bound for every block

For a label \(E\) write \(p(E)\) for its perimeter relative to the infinite strip after extension by zero at the short ends. By [3392, §4][D],
\[
 p(E)\ge\min\{2,\alpha\sqrt{|E|}\},\qquad
 p(E)\ge\alpha\sqrt{|E|}\quad
 \text{unless a positive measure of vertical sections are pure }E.    \tag{10}
\]
The perimeter sum over all labels is \(2L+2\). Every ordinary label contributes at least two, each exceptional one at least \(\alpha\sqrt v\). By (1), \(\theta\le P\), for every ordinary label \(O_j\) of a minimizer,
\[
                p(O_j)<2+(2K-\alpha)m\sqrt v.
\]
Under (2), (10) forces a positive-measure set of pure sections of each ordinary label. Almost every such section has equal traces on the two sides agreeing with its sliced values, and zero interface measure, by BV slicing (there are at most countably many charged sections). Thus cut families exist. The right side of (2) for \(m=3,\ v=.151\) is \(<1.189\).

Fix any cut family, whether or not (2) was used. Give each block baseline one if bounded by two cuts of distinct colors and zero otherwise. The sum of baselines is at least \(r-1\): the sequence of colors contains all \(r\) ordinary labels and each change introduces at most one new color. The sum of the original interior block lengths equals \(L\) since the cuts are uncharged.

For a block, merge its ordinary labels into the one or two cut colors, keeping each cut color unchanged. Append matching homogeneous collars of width \(167\) at the cut sides. The merging cannot increase length; the collars add none by equality of traces. This works also for an end block, or when both cuts have the same color. These are the collar operations of [3359, §1][B]; we do **not** need the full saturation hypothesis there. Let \(f\) be the original block length minus its baseline. Write \(x_i\) for the fraction of exceptional label \(i\) in this block.

* If at most two \(x_i\) are positive, then \(f\ge\theta\sum_i\sqrt{x_i}\). Indeed, for two ordinary colors use [3388][T] or [3352][S], then (9). For only one ordinary color append a new ordinary strip of width \(167\) at a collared side, at cost exactly one, and subtract that cost from the two-ordinary bound. If there are no exceptional amounts, the baseline one for two colors follows just by counting jumps between the collars.
* For every block, \(f\ge\eta\sum_i\sqrt{x_i}\). Apply (10) in the padded block: each of the one or two ordinary labels pays at least two, and the amounts \(vx_i\le.151\) each pay at least \(\alpha\sqrt{vx_i}\). Subtract the two units of charged short ends and divide by two.

Thus with \(x_{ij}\) denoting the mass fractions in the blocks, we have
\[
 L-(r-1)\ge\sum_i c_i,\qquad
 c_i=\theta\sum_{j:\,\mathrm{not\ crowded}}\sqrt{x_{ij}}
                  +\eta\sum_{j:\,\mathrm{crowded}}\sqrt{x_{ij}}.        \tag{11}
\]

### Concentration for general \(m\)

We have \(.799<\eta/\theta<1\): use \(\theta\le P\), and for the upper inequality \(P>\eta,\ Y(.109)>2\eta(.151)\). In particular \(c_i\ge\eta\). If every fraction of label \(i\) is at most \(.9\), then
\[
            c_i\ \ge\ \eta(\sqrt{.9}+\sqrt{.1})>\theta.
\]
This uses concavity: among fractions in \([0,.9]\) adding to one the smallest root sum occurs at \((.9,.1,0,\ldots)\), by transferring mass from a smaller to a larger fraction until one hits an endpoint. If a fraction \(x>.9\) is in a noncrowded block, \(c_i\ge\theta\sqrt{x}+\eta\sqrt{1-x}\ge\theta\), by concavity and the two endpoints. Thus \(c_i<\theta\) requires a crowded block with \(x_{ij}>.9\).

Let \(N\) be the number of labels with such a crowded block. By (8) and (11),
\[
                N\ \ge\
             q\,\frac{5\theta-U-2P}{\theta-\eta} .                      \tag{12}
\]
This is positive throughout by (6), and exceeds \(q/8\) on \([.128,.142]\) by (7). This proves the first concentration assertion.

## 5. A common majority block for three exceptions

Assume \(m=3\). We need a strengthened block estimate when a designated exceptional share \(x\) is removed and the other two shares are \(y,z'\), any of them possibly zero. We claim that
\[
              f/\theta\ \ge\ \sqrt y+\sqrt{z'}+\lambda\sqrt x,
                            \qquad \lambda=3/8.                          \tag{13}
\]
When \(x>.432\) and both other shares are positive, we can replace \(\lambda\) by \(.420\).

To prove this, start in the merged, collared block of §4, **before** adding any extra ordinary label. Write \(k=3\) if there is one ordinary color, \(k=4\) if there are two. For \(x>0\) the relative perimeter of the designated label in the block is at least
\[
                       H_k\sqrt{vx},\qquad H_3=\sqrt\pi,\quad H_4=\alpha.
\]
In a block with two ordinary colors, collars keep this label off both short ends, so (10) applies directly. With one ordinary color, reflect the block across the short end opposite a collar. The relative perimeter doubles since the traces agree, both exterior short ends now have collars, and \(2vx\le.302<2/\pi\). Apply (10) again. This also works if both original ends had collars.

Recolor the designated label into any one of the other colors present. The length saving is the shared interface length. Summing the savings over those choices gives the designated relative perimeter, since almost every interface point separates exactly two labels. There are at most \(k\) choices. In every recolored partition the remaining excess is at least \(\theta(\sqrt y+\sqrt{z'})\): use the one- or two-exception price at the **original** remaining masses, by monotonicity when a recipient is exceptional. The affected mass can be as high as \(2v\); here monotonicity is that of the full price [3388, §2][T], not (9) beyond its range. For a singleton the price stays \(K\sqrt a\) up to \(2v<K^{-2}\). An extra ordinary strip, if needed to apply a price, is appended only after the recoloring. Averaging the inequalities proves (13), since
\[
         \frac{H_k\sqrt{vx}}{k\theta}\ge\frac{H_k}{kK}\sqrt x
                              >\frac38\sqrt x .
\]
For \(x=0\) use the pair estimate directly.

If both other shares are positive, there are exactly \(k\) choices, two of which merge into another exceptional label. In each of those two cases the price increases by at least \(vx/2\). Indeed, in a pair with both masses in \((0,2v]\), each coordinate derivative of every active branch is at least \(1/2\). For the independent branch this follows from \(K/(2\sqrt a)>1/2\). For the paired branch, the larger-area derivative in [3388, §2, (2)][T] is \(\sin(\pi/6+\delta)/y_{\rm chart}\ge1/2\), since \(0\le\delta\le\pi/6\) and \(y_{\rm chart}\le1\); the smaller-area derivative is at least as large. Local Lipschitz continuity and the continuing-branch statement there permit integration across all ties. Thus the averaged coefficient of \(\sqrt x\) is at least
\[
                  \frac{H_k+\sqrt{vx}}{kK}>.420
                        \qquad(x>.432,\ v\ge.109).                      \tag{14}
\]

By §4 there is a crowded block with fractions \(x_1\ge x_2\ge x_3>0\) and \(x_1>.9\), relabeling if necessary. Apply (13) there with \(x_3\) designated. In **all other** blocks designate the first label instead. Sum and use \(\sum\sqrt u\ge\sqrt{\sum u}\) on the other blocks for each label. The result, with (1), is
\[
 \begin{aligned}
 3>\frac{L_{\min}-(r-1)}{\theta}
 \ \ge\ &\sqrt{x_1}+\lambda\sqrt{1-x_1}\\
        &+\sqrt{x_2}+\sqrt{1-x_2}\\
        &+\lambda\sqrt{x_3}+\sqrt{1-x_3}.
 \end{aligned}
\]
The first line on the right is at least one by concavity on \([.9,1]\); the second is at least one as well. Hence \(\lambda\sqrt{x_3}+\sqrt{1-x_3}<1\), implying
\[
                 x_3>\left(\frac{2\lambda}{1+\lambda^2}\right)^2>.432 .
\]
Use (14) now **only** in the selected block. We get the same strict inequality with \(.420\) in the last line, forcing \(x_3>1/2\) since \(.420>\sqrt2-1\). All three majorities are in this same block. Two disjoint blocks cannot both contain a majority of any fixed label. This proves Theorem 2.

## 6. Exact checks, inputs and limitations

Run [check.mjs](check.mjs) with Node. It uses outward-rounded rational intervals in units \(10^{-20}\), integer square-root enclosures, and alternating series for sine, cosine and arctangent with argument below one. The bounds are the partial sums through indices 15 and 14 starting at zero, and \(\pi\) uses \(16\arctan(1/5)-4\arctan(1/239)\). In addition to (3)–(7) and the cutoff and concentration estimates, the following enclosures allow a direct independent check:
\[
 \begin{aligned}
 .450695&<D<.450696,&2.101721&<E<2.101722,\\
 .194226&<X<.194227,&.000541&<e<.000542 .
 \end{aligned}
\]
The narrow gap at \(.109\) uses the full enclosures, not rounded plots. The comparison for an interval is by concavity and monotonicity, not sampling.

The competitor is not claimed stationary. We do not determine the three-label optimum, classify all its minimizers, prove zero splitting, or locate the first loss of independence. The price inputs are [3352][S], [3388][T], [3392][D]; the block construction uses the cutting direction of [3359][B] with separate existence bounds here. The proof uses standard BV slicing, traces and gluing. No external review, formal verification or historical priority is asserted.

[S]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[T]: https://github.com/blakestone-x/math/blob/9f109d4ccca648c8322b1ff8096c75bed8c8e0df/Square-Partitions/rectangle-two-arbitrary-exceptional-areas-3388/theorem.md
[D]: https://github.com/blakestone-x/math/blob/fe9a4a3133eae093e355e0a3b22d05b3a45517e2/Square-Partitions/rectangle-two-exceptions-phases-and-cutoff-3392/theorem.md
[B]: https://github.com/blakestone-x/math/blob/267cc2873fadae9c7ca17f0ab6aa72467a9057fd/Square-Partitions/rectangle-annexed-block-profiles-3359/theorem.md
