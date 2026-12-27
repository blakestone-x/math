# Four pieces when the ends may change

**27 December 2026 · Proposed proof.** The [six-piece result](README.md) fixes the end materials. Drop that restriction and keep the same inventory of homogeneous pieces of equal optical length. Then four is the smallest number of pieces at which a rearrangement invisible to the summed measurement can change the peak. The largest possible peak ratio at four pieces has **sharp supremum $5/4$**. There is no fixed upper bound on material contrast in this supremum.

## 1. Classification

Write $Y(s)$ for the summed common-temperature admittance and $t=\tanh(\tau\sqrt{s})$ as in the main note. By the high-frequency limit of $Y(s)/\sqrt{s}$ the sum of the two end labels is determined. This follows either from the reflection recursion in the [binary note](binary.md) or from the transfer matrices at $t=1$. Through length three this determines the order up to reversal when the inventory is fixed. For length four equal unordered end pairs again give only identical or reversed solutions by the four-piece computation in the main note.

If end pairs are different, they are disjoint as multisets because their sums agree. Divide all labels by the common end sum. Scaling all labels together changes the common time and temperature scales equally for both profiles and leaves ratios invariant. The first word and the two possibilities for the second, up to reversal, are

$$
 P=(a,b,1-b,1-a),\quad Q=(b,a,1-a,1-b),\quad Q'=(b,1-a,a,1-b).
$$

Here $0<a,b<1$. Write $D=a(1-a)+b(1-b)$ and $d=b-a$. Direct multiplication gives for both $P,Q$
$$
 Y(s)/\sqrt{s}=t\frac{2D+d^2 t^2}{D+(D+d^2)t^2}.
$$

For the other ordering, put $L_W$ equal to the transfer polynomial of the main note, $B_W=(L_W)_{12}$, $C_W=\operatorname{tr}L_W-2(1-t^2)^2$. The coefficient of $t^5$ in $C_PB_{Q'}-C_{Q'}B_P$ is

$$
 \frac{(2a-1)(2b-1)D}{(a b(1-a)(1-b))^2}.
$$

It is nonzero unless $a=1/2$ or $b=1/2$. In those cases $Q'$ equals $Q$ or its reversal. This completes the classification. It also exhibits continuous ambiguity if inventory is allowed to vary, since the response at fixed normalization depends only on $d^2/D$.

## 2. Sharp peak ratio

By exchanging the two words and reversing both if necessary, assume $a\le b$ and $x=a+b\le1$. Indeed simultaneous reversal complements both parameters. Use the steady variables from Section 4 of the main note, with temperature divided by $\tau^2$. In $P$ the maximizing point is in the second piece at local coordinate $a(2-a-b)/D$, and in $Q$ in the third at $ad/D$. The first is at most one since $D-a(2-a-b)=d(1-b)$, and the second because $D\ge a(1-a)\ge ad$. Denote the scaled peaks by $V_P,V_Q$. Substitution gives
$$
 V_Q=2+\frac{d^2\big(a(2-a)+2b(1-b)\big)}{2D^2},\qquad
 V_P-V_Q=\frac{d^2(1-d)(1-x)}{2D^2}.
$$

Now $D=(2x-x^2-d^2)/2\ge d(1-d)$ since $d\le x\le1$. Thus $0\le V_P-V_Q\le1/2$ and $V_Q\ge2$. With $a=r^2$, $b=r$ and $r\downarrow0$, the difference tends to $1/2$ and $V_Q\to2$. This proves sharpness. The high ratios require large contrast and vanishingly thin pieces. A separate steady left-current reading distinguishes the two words whenever $d>0$, since the two current shares differ by $d/2$ in magnitude.

For a moderate example, multiply the labels with $a=1/6$, $b=1/2$ by six, giving $(1,3,3,5)$ and $(3,1,5,3)$. These have peak ratio $233/225$, approximately a 3.56% gain at material contrast 25. The individual end conductivities now differ between samples. The six-piece construction achieves a larger gain at the same contrast while fixing the ends.

Run **python3 -B four.py** with SymPy to check the transfer identities, the location and value formulas and the limiting ratio. The [log](four.txt) includes finite examples. The argument is confined to the specific rearrangement problem in the main note. It gives no extremum for arbitrary layer counts or arbitrary thicknesses.

## 3. Exact optimum under a contrast cap

Suppose the ratio of largest to smallest conductivity is at most $R^2$ with $R>1$. In the orientation above the smallest and largest labels are $a$ and $1-a$, hence $a\ge1/(1+R)$. At any fixed $0<d<1$ the excess ratio

$$
 \frac{V_P}{V_Q}-1=\frac{d^2(1-d)(1-2a-d)}
 {4D^2+d^2(a(2-a)+2b(1-b))}
$$

decreases strictly with $a$ on $2a+d\le1$. The numerator decreases, $D$ has derivative $2-2(a+b)\ge0$, and the remaining bracket has derivative $4-2a-4b>0$. Thus the optimum saturates the contrast cap.

Set $a=1/(1+R)$, $H=1-2a$, $d=Hz/(1+z)$, $b=a+d$, and let

$$
 T(z)=(1+z)^4\{4D^2+d^2(a(2-a)+2b(1-b))\}=\sum_{i=0}^4 c_i z^i.
$$

All coefficients are positive since $(1+z)^2 b(1-b)=(a+(1-a)z)(1-a+az)$. The excess is $H^3 z^2(1+gz)/T(z)$ with $g=2a$. Its derivative for $z>0$ has the sign of

$$
 2c_0+(c_1+3gc_0)z+2gc_1 z^2+(gc_2-c_3)z^3-2c_4 z^4-gc_4 z^5 .
$$

This polynomial has exactly one positive root by its signs at zero and infinity and Descartes' rule. That root gives the unique maximum in the oriented parametrization. For conductivity contrast 25 this puts $0.53471<b<0.53472$, with optimal gain between 3.60% and 3.61%. The [script](four.py) certifies this bracket with rational arithmetic. At this same contrast, the six-piece gain exceeds three times the four-piece optimum.
