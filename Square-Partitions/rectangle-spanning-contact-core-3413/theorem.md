# Connected three-way interactions and the geometry of all residual mass

## Abstract

The three-label savings over fractional pair allocations force actual shared interfaces, not just proximity between ordinary cuts. A contact component of exceptional chambers must span the two long walls and contain large fractions of three distinct labels. For three equal exceptions there is exactly one spanning component. Under a sufficient width condition it contains at least one entire label; all remaining mass is in at most two standard wall caps elsewhere. Two residual caps would require a strictly negative pressure in the spanning component. The result does not determine the shape of that component or assert zero splitting.

## 1. Setting and statements

Use the height-one free-wall rectangle, labeled finite-perimeter partitions modulo null sets, and internal interface length counted once. As in [3407][I] prescribe \(r\) ordinary areas \(b_j\ge1\) and \(m\ge3\) exceptions of common area \(v\), with
\[
 r-1\ge\lceil m/3\rceil,\qquad .109\le v\le .151,\qquad
                         W=\sum_j b_j+mv .
\]
Use the notation
\[
 \begin{gathered}
 K=\sqrt{4\pi/3-\sqrt3},\qquad \alpha=\sqrt{2\pi},
 \quad P=K\sqrt v,\quad
 Y=2v+\pi/3+\sqrt3/2-1,\\
 \theta=\min(P,Y/2),\qquad \eta=\alpha\sqrt v/2,\qquad q=\lfloor m/3\rfloor .
 \end{gathered}
\]
In particular \(.51<P<.610,\ .799<\eta/\theta<1\).

Use the regular representative of a minimizer [2673][R]. Form a graph whose vertices are the connected open exceptional chambers, **not** the labels. Join two whenever they share a positive-length interface. A **component** below means a connected component of this graph. Its area of each label is the sum in its constituent chambers. Call it **spanning** if its closure reaches both long walls. A pure ordinary cut is a vertical section with equal full ordinary-color traces on the two sides and zero interface measure.

**Contact theorem.** Assume
\[
        b_j\ \ge\ \left(\frac{2+(2K-\alpha)m\sqrt v}{\alpha}\right)^2
                       \qquad\text{for every }j .                       \tag{1}
\]
Then every minimizer has a spanning component containing at least three distinct exceptional labels and more than \(90\%\) of some exceptional label. On \(.128\le v\le.142\), more than \(q/8\) distinct exceptional labels each have more than \(90\%\) in such a component, not necessarily the same one.

When \(m=3\), there is exactly one spanning component. It has more than \(90\%\) of one label and more than half of each other label. Here \(b_j\ge1.2\) suffices. All these conclusions still hold without (1) if the minimizer under consideration has a pure ordinary cut for every ordinary label.

**Residual theorem.** For \(m=3,\ r\ge3,\ b_j\ge3\), the unique spanning component contains at least one **entire** exceptional label. Every label that has any area outside it has all that remaining area in one circular cap at an ordinary cut outside the block of the spanning component. These caps use distinct cut/wall slots; two can be at opposite walls of the same cut. The spanning component is either between two distinct ordinary collars or at a short end which it touches. If two labels have residual caps, the unsplit exception has pressure \(p\) relative to the ordinary labels satisfying
\[
                                   vp<-.45 .                             \tag{2}
\]
The pressure convention is that the signed curvature with region \(i\) on the left is \(p_i-p_j\). The negative-pressure alternative is a necessary condition, not an assertion that the alternative occurs.

## 2. Charging whole contact components

By [3407, §4][I], (1) provides the required pure cuts. Choose one per ordinary color and order them. The \(r-1\) interior blocks have distinct trace colors and baseline one; the two end blocks have one trace color and baseline zero. No interface length is charged on the cuts. A component cannot cross a cut: an open exceptional chamber crossing it would meet it on a positive-length interval, and an exceptional contact across it would have to use positive interface length there. Tangency of a closure to a cut is harmless.

The regular representative consists of finitely many straight or circular arcs and full circles, with regular \(120^\circ\) triples of distinct labels, perpendicular wall tips and no corner contacts. Distinct components have disjoint closures: two exceptional chambers incident at a triple also share an arc, and at a wall tip the two sectors likewise share an arc. A component, with its internal seams included, is connected through open passages between its chambers.

Let \(\ell_C\) count all interfaces incident to component \(C\), counting internal seams once. These lengths are disjoint across components; only ordinary–ordinary interfaces are omitted. Write \(x_{iC}\) for the fraction of exceptional label \(i\) in \(C\), and \(T_C\) for the length of its projection on the height axis. Reaching a long wall entails a positive wall interval by regularity.

### Nonspanning components

If \(C\) misses at least one long wall then
\[
 \ell_C\ \ge\ K\sum_i\sqrt{v x_{iC}}
                 +\begin{cases}
                      T_C &\text{in an interior block},\\
                      0 &\text{in an end block}.
                   \end{cases}                                         \tag{3}
\]
In an end block the inequality is strict for any such nonempty component.

Here is the one-sided calculation. Measure height \(t\) from a long wall opposite a missed wall. For a constituent chamber of area \(a\) and projection interval \((l,u)\) set
\[
       Q=\sqrt3/2,\qquad z(t)=Q(t-l)/(u-l),\qquad H=2\sqrt{1-z^2}-1
\]
on its closed projection interval. Use \(z=0,\ H=1\) for everything outside \(C\). The chamber test vanishes at a starting wall it touches and the far wall is missed. At each counted interface with normal from chamber \(i\) to neighbor \(j\),
\[
              1\ge \tfrac12(H_i+H_j)|\nu_x|+(z_i-z_j)\nu_t .
\]
Indeed if \(z_i\ge z_j\), the horizontal coefficient is nonnegative and at most \(\sqrt{1-z_i^2}\le\sqrt{1-(z_i-z_j)^2}\); the reverse case is symmetric. The flux integrates to \(\sum Qa/(u-l)\) by the divergence theorem; a short wall has zero vertical flux.

Projecting the first term counts horizontal jumps. Each maximal run of \(C\), subdivided into chamber intervals, contributes the sum of their \(H\)'s plus one when bounded on both sides by the exterior. If it starts or ends at a free short wall the extra one becomes \((1-H_{\rm tip})/2\), where the tip denotes the outermost interval there. This is positive almost everywhere on occupied sections of that kind. The ordinary cut traces prevent a run reaching both ends of the block. Thus each occupied height contributes at least one extra unit in an interior block, and a strictly positive extra term almost everywhere in an end block. Repeated intervals are harmless since \(H\ge0\). Finally each chamber contributes at least
\[
          (u-l)\frac{K^2}{4Q}+\frac{Qa}{u-l}\ge K\sqrt a
\]
using \(\int_0^Q(2\sqrt{1-z^2}-1)\,dz=K^2/4\). Summing and using the square-root inequality gives (3).

In an interior block with **no** spanning component, the sum of the \(T_C\)'s, plus ordinary–ordinary interface length there, is at least one. Indeed a horizontal section either encounters some component, or crosses between the two cut colors using only ordinary labels. This pays the baseline.

### Spanning components

In an interior block a spanning component separates the two collars after appending pure collars to the cut sides. To see this, connect interior points of its two long-wall intervals by a simple crosscut lying in the exceptional union with internal seams included. One obtains such a path by following a chamber path through interiors and regular shared edges, then deleting loops. It separates the two short sides by planar separation. Paint each complementary region by one ordinary color, choosing the collar colors on their own sides; the two collars are in different complementary regions. All original interfaces touching \(C\) remain and the others disappear. This is a finite regular network operation: equivalently remove the closed union of \(C\), color each connected open component of its complement constantly, and ignore null sets. Appending the collars beforehand, with their matching traces, has introduced no interface length.

At an end use just one collar and paint the whole complement its color. We now have a block with just this exceptional component and one or two ordinary colors, of length \(\ell_C\). Write \(d_C=1\) in an interior block and zero at an end. Then
\[
 f_C=\ell_C-d_C\ \ge\
 \begin{cases}
   \theta\sum_i\sqrt{x_{iC}} &\text{if at most two exceptional labels occur},\\
   \eta\sum_i\sqrt{x_{iC}} &\text{always}.
 \end{cases}                                                            \tag{4}
\]
These are exactly the two collared-block estimates of [3407, §§3–4][I] applied after the repainting; lengthen the collars as needed. For \(m=3\) the strengthened estimate [3407, §5, (13)–(14)][I] applies as well. No regularity of a *minimizer* of the repainted problem is needed. Also
\[
                              f_C\ge1                                  \tag{5}
\]
because almost every horizontal section meets the spanning component and has at least two boundary jumps in an interior block or one at an end.

Assign \(f_C=K\sum_i\sqrt{v x_{iC}}\) for each nonspanning component. From (3)–(5) and the baseline accounting we obtain
\[
                      L-(r-1)\ \ge\ \sum_C f_C.                          \tag{6}
\]
In particular an interior block containing at least one spanning component has **already** paid its baseline: a nonspanning component there contributes its extra \(T_C\) beyond (6).

## 3. Concentration and uniqueness

The preceding estimates replace the blocks of [3407][I] by components, declaring only **spanning** components with three or more labels to be crowded. For these use rate \(\eta\); for all the others use \(\theta\), since \(P\ge\theta\). For clarity, summing each label's charges in (6) gives at least \(\eta\); if no fraction exceeds \(.9\), it gives at least \(\eta(\sqrt{.9}+\sqrt{.1})>\theta\) by concavity. A fraction \(x>.9\) in a noncrowded component gives at least \(\theta\sqrt x+\eta\sqrt{1-x}\ge\theta\). Thus the number \(N\) of labels with more than \(90\%\) in one crowded component satisfies
\[
                   N(\theta-\eta)\ge m\theta-(L-(r-1)).
\]
Now [3407, (1), (7)–(8)][I] makes the right side positive, and greater than \(q(\theta-\eta)/8\) in the stated subinterval.

For \(m=3\), [3407, (1)][I] gives \(L-(r-1)<3\theta\le3P<1.830\). By (5)–(6) there is just one spanning component. Order its fractions \(x_1\ge x_2\ge x_3\), with \(x_1>.9\). All other components pay rate \(P\). Thus [3407, §5, (13)][I] in this component, designating the third label, gives
\[
            3>\sqrt{x_1}+\sqrt{1-x_1}+
               \sqrt{x_2}+\sqrt{1-x_2}+
               \lambda\sqrt{x_3}+\sqrt{1-x_3},
                     \qquad \lambda=3/8.
\]
The first two pairs cost at least one each. Hence \(x_3>(2\lambda/(1+\lambda^2))^2>.432\). Reapply the same estimate with \(\lambda=.420\) by [3407, (14)][I] to get \(x_3>1/2\). This proves the contact theorem.

## 4. Dilating the spanning component

Assume henceforth \(m=3,\ r\ge3,\ b_j\ge3\). For the spanning component write \(n=2\) in an interior block and \(n=1\) at an end. Use its isolated, repainted drawing of §2 with length \(\ell\). At an end it must touch the free short wall: otherwise two horizontal jumps at almost every height would force \(\ell\ge2\), impossible by (6). Put
\[
       r_i=1-x_i,\qquad R_0=\sum_{i=1}^3\sqrt{r_i},\qquad
       B=L-(r-1).
\]
From (3) and (6),
\[
           1+PR_0\le \ell-(n-1)+PR_0\le B<3P.                           \tag{7}
\]
In particular \(R_0<3-1/P<1.37\).

### Space for independent comparisons

Let \(\tau=(\tau_x,\tau_y)\) be the unit interface tangent in the isolated drawing. Horizontal jumps give \(\int|\tau_y|\ge n\). Thus
\[
  I=\int\tau_x^2\le\ell-n^2/\ell,\qquad
                   \int|\tau_x|\le\sqrt{\ell^2-n^2}.                    \tag{8}
\]
The first bound is Cauchy–Schwarz; the second follows by integrating the unit vectors \((|\tau_x|,|\tau_y|)\). The horizontal span of the component is at most
\[
                      3v+\int|\tau_x|<2.46.
\]
Indeed the connected component projects to an interval; almost every vertical line therein either lies entirely in the exceptional union, a set of abscissae of measure at most \(3v\), or crosses a counted edge. The numerical bound uses \(\ell<n-1+1.830\) in (8).

Trim the ordinary collars to leave arbitrarily small positive margins outside this span, keeping its actual free short end if \(n=1\). We can stretch this whole isolated drawing horizontally by any \(1\le z\le10/9\) and still take its width \(<2.74\). Its ordinary areas can be completed by full-height strips. More precisely, assign its ordinary colors to consecutive labels, or to an end label when \(n=1\). Reserve a different ordinary cut for at most two caps, possible since \(r\ge3\). A cap of area \(\le v\) has horizontal offset \(<.25\), depth \(<.44\) by [3352][S]. They fit on opposite walls. Every ordinary label still has more than \(3-2.74=.26\) of unused area even if incident to the isolated drawing. Fill its remainder by its own full-height strip, adding half the incident cap areas to the widths before carving. Gluing to the collars costs nothing. This gives the prescribed ordinary areas even if the repainting changed their former distribution. All other ordinary cuts are straight, apart from the cap insertions. There is positive width slack, so sufficiently small local variations are also allowed.

### At least one entire label

Suppose all \(r_i>0\). Choose \(z=1/x_1\), so \(1<z<10/9\), and dilate the isolated drawing as just described. All its exceptional amounts become \(vzx_i\le v\), one exactly \(v\). The at most two residual amounts \(v(1-zx_i)\) can now be realized by caps. The cost increase of the isolated drawing is at most \((z^2-1)I/2\), by the tangent stretch factor. The saving against the residual lower price \(PR_0\) in (7) is at least
\[
 \begin{aligned}
 P\sum_i(\sqrt{r_i}-\sqrt{1-zx_i})
   &\ge \frac{P(z-1)}2\sum_i\frac{x_i}{\sqrt{r_i}}\\
   &\ge \frac{P(z-1)}2\left(\frac9{R_0}-R_0\right).
 \end{aligned}
\]
Here we used concavity of the root and Cauchy–Schwarz. The saving is **strictly larger** than the cost increase:

* If \(R_0\le1\), then \(I<1.42\) by (8), so \((z+1)I<3\), whereas \(P(9/R_0-R_0)\ge8P>4\).
* If \(1<R_0<1.37\), (7) gives \(\ell<n+.22\), whence \(I\le 2(\ell-n)<.44\). Thus \((z+1)I<1\), whereas \(P(9/R_0-R_0)>2\).

We would beat \(L\), a contradiction. Therefore \(x_1=1\).

## 5. Exact residual geometry

Use the same comparison now at \(z=1\), since there are at most two nonzero residuals. This achieves the lower expression in (7), so
\[
                 B=\ell-(n-1)+PR_0 .                                   \tag{9}
\]
All the price bounds leading to it must be exact. By (3) there is no additional exceptional component at a short end or in the block of the spanning component. There is no ordinary–ordinary interface in that block, since its entire contribution has already been paid by \(\ell\). Each nonzero residual of a given label must occur in just one component, by strictness of the root inequality when splitting.

In every other interior block merge ordinary colors into the two distinct cut colors and append large matching collars as in §2. Its excess is exactly the independent cap price of the amounts there. There are at most two, each \(<v/2\le.0755\) by §3. For one, [3352][S] gives only the cap; for two, [3392, §1][D] gives only independent caps, since both amounts are below the diagonal onset and the lower transition curve lies at or above that onset. The coarsening cannot have lost any length. Thus on each connected ordinary carrier of the resulting cap drawing the original ordinary indicators have zero relative variation and are constant almost everywhere, fixed by the collars. Removing the appended collars restores the same cap geometry. Empty interior blocks are likewise single straight cuts by the jump count at equality, and empty end blocks are pure. This proves the residual description in the original minimizer.

## 6. Pressure obstruction to two residuals

Suppose \(r_2,r_3>0\). In the isolated spanning drawing the ordinary areas are free locally by the width slack in §4. For variations supported off the collars and tangent to the physical walls we have
\[
                   \delta\ell=\sum_{i=1}^3 p_i\,\delta a_i ,
\]
where \(a_i=vx_i\) are its exceptional areas. Indeed this isolated drawing minimizes at its fixed exceptional amounts against local perturbations, by (9) and the same rebuilding. The exceptional area derivative has full rank: its interfaces give a connected color graph, and bump fields along a tree of that graph independently change the exceptional amounts after treating the ordinary colors as one background. All such bumps can be interior to the rectangle and away from the pure collar margins. The resulting area correction and multiplier argument is that of [2673, §§1–3][R]. It assigns pressure zero to each ordinary color. Testing regular arcs gives the stated curvature convention. Since the repainted drawing changed no edge incident to an exception, these are also valid pressures there in the original block.

Changing the second or third exceptional amount and compensating in its cap, with both signs possible, gives \(p_i=K/(2\sqrt{v r_i})\) for \(i=2,3\). This follows by differentiating the cap price; it also coincides with the curvature in the original residual caps. Testing horizontal dilation, tapered off in the collars and centered at the free short end when present, yields
\[
               I=\sum_i p_i a_i
                 =vp_1+\frac P2\sum_{i=2,3}\frac{x_i}{\sqrt{r_i}} .
\]
Indeed the tangential divergence is \(\tau_x^2\) on every counted edge and each exceptional area derivative is its area. Consequently by (7)–(8) and \(R_0=\sqrt{r_2}+\sqrt{r_3}\),
\[
 \begin{aligned}
 vp_1&\le 2(\ell-n)-\frac P2(4/R_0-R_0)\\
     &< P(6-3R_0/2-2/R_0)-2\\
     &\le P(6-2\sqrt3)-2<-.45 .
 \end{aligned}
\]
This proves (2). In particular, if all exceptional pressures are nonnegative relative to the ordinary labels, then at most one label can split off a residual cap. We do not assume that sign condition.

## Inputs and scope

The proof uses the finite regular network [2673][R], single and pair classifications [3352][S], [3392][D], and the explicit comparison and fractional estimates [3407][I]. It uses horizontal projection and flux directly in §2. The displayed numerical guards require only elementary arithmetic with \(3.14159<\pi<3.14160,\ 1.73205<\sqrt3<1.73206\), apart from the cited comparison bounds. No claim of formal verification, external review, priority or a complete three-exception classification is intended.

[I]: https://github.com/blakestone-x/math/blob/6fd94dcd40ece491489a6468cf389d6ff638b1c8/Square-Partitions/rectangle-three-way-interactions-3407/theorem.md
[R]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[S]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[D]: https://github.com/blakestone-x/math/blob/fe9a4a3133eae093e355e0a3b22d05b3a45517e2/Square-Partitions/rectangle-two-exceptions-phases-and-cutoff-3392/theorem.md
