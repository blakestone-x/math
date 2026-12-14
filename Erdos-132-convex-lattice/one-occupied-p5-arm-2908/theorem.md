# One cut arm at a retained five-vertex path (2908)

On 21 distinct planar sites call a positive length *rare* if at most 21 unordered pairs realize it. Normalize the two largest realized distances to $D>1$ and one. An active site is a diameter endpoint. A diameter-isolate is a **pin** if it has no unit partner, and a unit pair of diameter-isolates is a **cut**. A component jump of the original cyclic diameter word is occupied if a cut joins its two gaps [1960][cuts]. When retaining a component omit only true leaves strictly intermediate in the original diameter fans. Never update the lengths or incidence data after retaining.

**Theorem.** Suppose exactly two diameter components contain edges, exactly one jump is occupied, and the sole nonstar becomes a path on exactly five vertices upon retention. If there are at least two pins, two distinct distances are rare.

This includes a star with more than one edge as the other component and both sides of the selected-span comparison $x^2=D(D-1)$, including equality. The [earlier narrow-span analysis][small] used the other, vacant jump. Here just one contact from the occupied jump, with no condition on which endpoint it uses, suffices. No conclusion is drawn for no cuts or for other retained orders.

## 1. Two selectors and a genuine arm

Suppose the theorem fails. Use [2897, §§2–3 and its table of necessary rows][lists]. The original diameter graph is a forest; write $P_0,\ldots,P_4$ for the retained nonstar path, called home. Let $b=0$ for an exterior edge and $b=1$ for a multiedge exterior star; $u$ counts all omitted leaves and $i$ the pins. The only rows are
$$
 (b,u,i)=(0,0,2),(0,0,3),(1,0,2),(0,1,2).
$$
The ten distinct original distances begin with $m=\lambda_1<\lambda_2$ and end with $1<D$. With $w=\sqrt{D^2-1/4}-\sqrt3/2$, the necessary inequalities of [2897][lists] and [2863, §1][half] include
$$
 16/15<D<1.114,\qquad 1/13<m<w<.130,\qquad
 \lambda_2^2\le(2+\sqrt3)m^2<\tfrac{37321}{10000}m^2.
$$

A selected pivot has a diameter-isolate unit from two of its diameter mates. These are its original extreme mates. Their common span $x$ and the distance of that inward isolate from the pivot satisfy
$$
 w<x<2-D,\qquad
 \text{distance}=m=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
$$
The selected isolates are distinct, and none is a cut endpoint, by [2797][mixed] for the original two-component forest. Indeed a cut endpoint is farther than $w$ from **every** active: if not, its isolate unit partner would have to be a diameter mate of the active.

Write $s_H$ for the number selected among $P_1,P_2,P_3$ and $s$ for the total. The suppressed vertices are true leaves, so $s\le s_H+b$. In [2897, (2)][lists], let $K$ count missing arms at the occupied jump, $L_0$ missing switches, $g$ cut components, $J$ ordinary doubles and $M$ missing crossed legs at the vacant jump. There are $1+b$ multiedge components. Since the unit count $N$ exceeds 21,
$$
 1\le N-21=s+(J-M)-b-u-i-K-L_0-(g-1).
$$
Using $J-M\le1$ and $g\ge1$ from that same ledger gives
$$
                  K+L_0\le s_H-u-i\le1-u .                  \tag{1}
$$
In particular $s_H\ge2$.

Recall the four arm slots of [1960][cuts]. At an occupied jump each of the two gaps has a first and last cut endpoint; they may coincide. The first has a slot to the starting active vertex of the other gap, the last to the ending active vertex of the other gap. Exactly two slots face home, one for each end of its facing original diameter. By (1) at least one is realized. Below we show that the facing diameter is either $P_0P_1$ or $P_3P_4$ even with an omission. Therefore for some
$$
       j\in\{0,1,3,4\}\quad\text{there is a cut endpoint }T
            \quad\text{with }P_jT=1.                         \tag{2}
$$
No pair of arms is assumed to belong to the same cut.

## 2. Three home geometries

In the oriented diameter list the home edges form a consecutive block. A run of one kind of single step is a diameter fan; successive runs alternate kinds. Its full positive turn goes from its first to its last spoke, and any intermediate spoke is an omitted leaf. Thus the three full turns at $P_1,P_2,P_3$ refer to the retained path; its oriented diameters turn in the same sense and the path traversal uses alternating signs. These are the coordinatewise cell order and strict hull order in [1960, §1][cuts]. Every mate span in a home fan is $<2-D$: its endpoints and an exterior diameter form a strict convex quadrilateral with these as opposite sides, since both spokes cross the exterior diameter. Both diagonals have length at most one. Hence all full turns are below $\pi/3$.

The two switches occur between successive runs. A realized switch means the end chord of those **three consecutive raw diameter cells** has length one. If $z,\eta$ are their two bordering positive turns, put $p=D^2-1$. Expanding the alternating sum of the three oriented diameter vectors gives
$$
             p=8D^2\sin(z/2)\sin(\eta/2)\cos((z+\eta)/2).    \tag{3}
$$
The right side is strictly increasing in either variable: the derivative in $z$ has sign $\cos(z+\eta/2)>0$. When a run is split these turns use the bordering subangles, not necessarily its full angle.

Set $\alpha=2\arcsin(x/(2D))$. Each selected full turn is $\alpha$. The following cases exhaust (1).

* **Terminals.** No omission, precisely $P_1,P_3$ selected at home. Both switches are realized. The full turns are $\alpha,v,\alpha$ with $v$ determined by (3) at $(\alpha,v)$. Write $L=P_1P_3=2D\sin(v/2)$. Ptolemy on the first three-edge path, whose outside diameters cross and whose end chord is at most one, yields $xL\ge D(D-1)$. No comparison between $x$ and $L$ is imposed.
* **Adjacent.** No omission and an adjacent pair selected. If exactly two, reverse the path if necessary so they are $P_1,P_2$. Both switches are realized by (1), so strict monotonicity in (3) forces the last full turn equal to $\alpha$ too. If all three are selected, all turns are already equal and at least one switch is realized. In both cases $v=\alpha$, $L=x$, and (3) gives $p=2x^2-x^4/D^2$, hence $x^2=D(D-1)$ (the other root exceeds one). We use only the inward isolates of $P_1,P_2$.
* **Split.** The one omission can occur only at home by the table. All three home pivots are selected and both switches realized. A split at the first or last pivot would put a proper subangle of $\alpha$ against $\alpha$ in one switch, but $\alpha$ against $\alpha$ in the other. This violates (3). Therefore only the middle fan can split, and its two subangles are each $\alpha/2$ by (3) and strict monotonicity. The full $v=\alpha$, $L=x$, but (3) now uses $(\alpha,\alpha/2)$, not $(\alpha,\alpha)$. The extra actual spoke is retained in the test.

In all cases the first and last raw diameters are the two terminal path edges, as required for (2).

## 3. Coordinates and exact test

Use the symmetric frame of [2858, §2][small]. Put
$$
 a=x/(2D),\quad c=\sqrt{1-a^2},\qquad
 b'=L/(2D),\quad d=\sqrt{1-b'^2},\qquad
 s_0=ad+cb',\quad c_0=cd-ab'.
$$
The four retained bearings can be taken as $-\alpha-v/2,-v/2,v/2,\alpha+v/2$. Centering at $P_2=(0,0)$ yields
$$
 \begin{array}{ll}
 P_0=(xs_0,xc_0), & P_4=(xs_0,-xc_0),\\
 P_1=(Dd,-L/2), & P_3=(Dd,L/2),\\
 Y_1=P_1+m(-c_0,s_0), & Y_3=P_3+m(-c_0,-s_0),\\
 Y_2=(m,0).&
 \end{array}
$$
Here $Y_j$ is used only for the selected pivots just specified: it is on the inward angle bisector at distance $m$. In the split case add the original middle leaf $(D,0)$. By (2), $T=P_j+(\xi,\pm\sqrt{1-\xi^2})$ for $-1\le\xi\le1$. All four indices and both signs are tested in each case.

For terminals and split use (3) at $(\alpha,\eta)$ where $\eta=v$ and $\eta=\alpha/2$, respectively. Since $0<\eta+\alpha/2<\pi/2$,
$$
 V=\sin(\eta+\alpha/2)=a+\frac{p}{2Dx},\quad W=\sqrt{1-V^2},
 \qquad \sin\eta=Vc-Wa,\quad\cos\eta=Wc+Va .
$$
For split require $\sin\eta=a$. For terminals recover $\sin(v/2)$ by intersecting the two enclosures given by
$$
                 \sqrt{(1-\cos\eta)/2},\qquad
                 \sin\eta/\sqrt{2(1+\cos\eta)} .
$$
Clip $L$ to $[D(D-1)/x,2-D]$. In adjacent mode $x$ is derived from $D$ alone. All other cases allow the full original interval $1/13\le x\le 2-D$.

The [verifier](verify.js) encloses squared labels $m^2,D^2,1,x^2,L^2$ and the squared distances of all displayed home pairs, including all chosen inward isolates and any split leaf. The only home pairs skipped are known original diameters, already counted. Every other pair is clipped to $[m^2,1]$: additional diameters among the home actives would create cycles. Add all distances from $T$ except the known unit contact, using $[w^2,1]$ to actives and $[m^2,1]$ to isolates. These are weak closed relaxations, including every true value.

An empty necessary interval rejects. In any list of squared-label intervals, sort by right endpoint and greedily retain an interval when its left endpoint strictly exceeds the right endpoint last retained. These pairwise disjoint intervals require different original labels. Reject at eleven. Also reject if at least nine are retained when restricting first to intervals certainly above $(37321/10000)m^2$: the two different smallest labels are then additional. No comparison is justified by a narrow width alone.

Start with the closed box
$$
 [16/15,1.114]\times[3/40,14/15]\times[-1,1]
$$
in $D,x,\xi$; the middle coordinate is unused in adjacent mode. Use fixed-point endpoints at denominator $2^{24}$, with outward floors and ceilings. Products use exact safe integers or arbitrary-precision integers; division corrects the tentative floor by product comparisons, and square roots check integer squares. A negative lower endpoint of a radicand is relaxed to zero. Bounds on $m$ and on $V$ are necessary closed intervals as above. The eight bits of each box track the possible roles and signs in (2). Rejecting one role does not reject another. Until none remains, bisect an active coordinate into two closed children covering the parent and pass all surviving bits to both. An unresolved depth or precision stop is a hard error, never a rejection.

The [complete replay](replay.txt) gives:

| form | boxes | maximum depth | unresolved |
|---|---:|---:|---:|
| adjacent | 1,479 | 15 | 0 |
| split | 1,899 | 17 | 0 |
| terminals | 311,883 | 36 | 0 |

Thus even the single arm (2) cannot coexist with the required original ranks. This proves the stated result. See [sources and controls](sources.md) for exact inputs and reproduction.

[cuts]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[lists]: https://github.com/blakestone-x/math/blob/6e96fa5e687f76463a7d6c3a63ad413f2e9c1d42/Erdos-132-convex-lattice/matched-boundary-true-cut-budget-2897/theorem.md
[small]: https://github.com/blakestone-x/math/blob/5bcf0c033999f3d74821b9d2e77a3e5ba0df7348/Erdos-132-convex-lattice/p5-two-pins-one-occupied-small-span-2858/theorem.md
[half]: https://github.com/blakestone-x/math/blob/07a09927aad7a5bcc902eaeb1e730b0014990811/Erdos-132-convex-lattice/weighted-true-cut-half-2863/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
