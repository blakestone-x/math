# Common ledgers and small-core thresholds

Assume [the hypotheses](theorem.md) and suppose both $\mu(1),\mu(d)>n$. Use the notation of [2176](../large-odd-diameter-cycles-with-pendants-2176/theorem.md). A center $T_i$ on the core is loaded if its list from $T_{i-1}$ to $T_{i+1}$ contains at least one leaf; otherwise it is ordinary. Indices are cyclic in diameter traversal. Write $\theta_i$ for the full angle of this list, $g_i^-,g_i^+$ for the facing gaps from its two respective ends, and
$$
 F(u,v)=8D^2\sin(u/2)\sin(v/2)\cos((u+v)/2),\quad
 p=D^2-1,\quad \sigma=D-1,\quad \delta=1-d^2,\quad \rho=\delta/p .
$$

## 1. Full joins and first pairs

Every nonmate length on the core is at most one. The crossing, angle and scan arguments of [2095 §1](../simple-odd-diameter-cycle-structure-2095/theorem.md) use $h\ge7$ and give at least three lengths, $\sum_i\theta_i=\pi$, $0<\theta_i<\pi/3$, $D<5/4$, and core sides at most $d$. For an interface between $i$ and $i+1$ distinguish:

* The **full join** is the core leg $T_{i-1}T_{i+2}$ with squared loss $F(\theta_i,\theta_{i+1})$ from $D^2$. Count it as a cut if it is subunit. Write $k$ for the number of cuts.
* The **first pair** is on the two lists at facing gaps $g_i^+,g_{i+1}^-$. Its squared loss is $F(g_i^+,g_{i+1}^-)\ge p$. Put $e$ equal to the number of first pairs strictly below $d$. A cut does **not** necessarily make the first pair subunit.

Let $F(\theta_*,\theta_*)=p$, so $2\cos\theta_*-1=1/D$. At fixed sum the half-angle sine product is maximized at equality, so any tested pair of angles whose $F$ is at least $p$ sums to at least $2\theta_*$. Choose a loaded index numbered zero. Pair $g_0^+$ with $\theta_1$, $\theta_{h-1}$ with $g_0^-$, and the remaining full angles consecutively as $(\theta_2,\theta_3),\ldots,(\theta_{h-3},\theta_{h-2})$. The two outer tests dominate the actual first-gap tests and all others are full tests. These pairs use each unsplit angle once and $g_0^++g_0^-\le\theta_0$, even with several loaded lists. Thus
$$
 \theta_*\le\pi/(h+1),\qquad
 D\le(2\cos(\pi/(h+1))-1)^{-1}<
 \begin{cases}1.18& h=7,\\1.109& h=9.\end{cases}
$$

### What transfers through the value-two test

Apply the array, contraction, mixed-contact and exceptional-row arguments of [2176 §§2–4 through (5)](../large-odd-diameter-cycles-with-pendants-2176/active.md). We specify the scope checks:

* The arrays use only incident lists. For a leaf on list $i$ and the farther core possibility $T_{i+4}$, the local corner uses $T_{i+1},T_{i+2}$ and the order of rays from $T_{i+1}$ to $T_{i+2},T_{i+4}$ and the leaf, in that order up to reversal. Indeed with the traversal stepping by $(h+1)/2$ in polygon order, these core positions are $1,2$ measured from $T_i$ while the leaf is between polygon positions $(h-1)/2,(h+1)/2$. For the two-leaf corner the lists $i,i+3$ place their leaves on the same side of the diameter $T_{i+1}T_{i+2}$ by that order. With $h=7$ specifically, $i+4=i-3$ modulo seven: it is not a new independent index, but it is distinct from $i\pm2$ and is not a mate of $T_{i-1}$. Likewise the reflected configuration. No array duplication occurs: core legs are distinct at offsets $\pm3$, and for a given leaf the two incident lists and core targets at offsets $\pm2$ are distinct. The next-chord test of [2107 §2](../irregular-odd-diameter-cycle-contact-ledger-2107/theorem.md) expressly includes seven.
* The selected unit incidence gives $d>2-D$ exactly as in 2176 §2. The contraction and no-triple tests use $D<5/4$; hence also $D^2<1+d^2$. The reflected extra-contact exclusion uses $2\cos(\Theta/2)/D>1$ for every loaded angle $\Theta$, still strict. In particular the same-side common junction row and the simultaneous leaf and far core row on a single-leaf list spend the unused **opposite** second place, with no duplication between ends.
* All first and full spacings retain $2\sigma/\sqrt3<2D\sin(u/2)<1$. The endpoint projection and the comparison function $\Phi$ use just these bounds and the core geometry.

For convenience here are the resulting counts. Let $\ell_i$ count leaves at index $i$, $E_i=2\ell_i$ minus the number of active $d$ seconds on the two ends of its list, and $W_i=E_i$ minus the extras spent there. All $W_i\ge0$; put $W=\sum W_i$. On the closed unit-disk arc $C_i$ centered at $T_i$ let $v_i$ be retained mixed $d$-contacts minus the number of singles on the open arc. There is at most one retained contact per flank. Put
$$
 \mathcal R=\{i:v_i=2\},\quad r=|\mathcal R|,\quad
 L=\sum_i(1-v_i)_+,\qquad q=\mu(1)-n\ge1 .
$$
The two-rank ledger of 2176 (4), dropping only nonnegative unsupported-site charges, gives
$$
                     r\ge L+e+W+q+1\ge L+e+W+2 .           \tag{1}
$$
At any member of $\mathcal R$ both neighbors and the center are ordinary, both full joins are unit, and the two selected opposite junctions pay. The same angles occur at all such indices:
$$
  (\theta_{i-1},\theta_i,\theta_{i+1})=(\lambda,\tau,\lambda),
       \qquad F(\lambda,\tau)=p,\quad d=\Phi(\lambda,\lambda).
                                                               \tag{2}
$$
Here $\Phi(A,B)^2=1+w(A)^2-2w(A)\cos(A/2+\psi_B)$ with
$$
 w(A)=D\cos(A/2)-\sqrt{1-D^2\sin^2(A/2)},\quad
 \cos\psi_B=(D^2+1-4D^2\sin^2(B/2))/(2D).
$$
Both arguments increase the length strictly as in 2107 §3.

## 2. Full core blocks and seven-cycle words

There is a cut since a loaded list makes both incident full joins subunit. There is a full unit join by (1)–(2). Thus **the strictly convex polygon of core vertices alone has own second length one**. Its diameter graph is its simple cycle, so [2112](../odd-diameter-cycle-missing-join-parity-2112/theorem.md) applies to that polygon alone, not to the diameter graph with leaves. In particular $k\ge3$; if $k=3$ each block between successive cuts has odd length and alternates high, low, high, ending high, including high singletons. Here high and low are strictly above and below $\theta_*$, since the alternate angles satisfy $F(A,B)=p$ with $A>B$. Neither the third rank nor richness is transferred to that polygon.

Every loaded index is a singleton block. A block of length $b$ has at most $(b-2)_+$ interior positions for $\mathcal R$. In the equal case $\lambda=\tau=\theta_*$ every block with a value two is constant at $\theta_*$ by strict increase of $F$; hence $k=3$ is impossible in that case.

**Seven-cycle word lemma.** For $h=7$, necessarily $r=2$ and $W=L=e=0,\ q=1$. If $k=3$ the possible length multisets are $(5,1,1)$ and $(3,3,1)$. In the first the two low positions must be the value-two centers: the middle high cannot join either adjacent low in $\mathcal R$, by (2). In the second both middle lows are needed. Thus $\lambda>\tau$ in both words. If $k\ge4$, fitting two interior positions into seven vertices forces $(4,1,1,1)$, with the two interiors adjacent, so $\lambda=\tau$. This list follows by summing the positive interior capacities, using the odd lengths at $k=3$; the stated equalities follow from (1).

## 3. The loaded-angle bound at these sizes

We need (6) of 2176 without its nine spare angles. For any loaded angle $\Theta=2x$,
$$
                                \rho>\sin x .               \tag{3}
$$
For $h=9$, at least three distinct ordinary indices have angle $\lambda$: the union of the left and right neighbors of $\mathcal R$ has size at least $r+1$ since a proper nonempty subset cannot be invariant under the two-step shift on an odd cycle. After these and the loaded index at least five angles remain, each exceeding $\sigma$ by the spacing bound since $D<1.109$ here.

For $h=7$ and $\lambda>\tau$, in the two possible words we may set aside three distinct ordinary $\lambda$ indices and the specified loaded singleton. The other angles are two $\tau$ and a high angle (in the two triples the fourth $\lambda$ is high). The high angle exceeds $\theta_*\ge\sqrt{\sigma/D}>2.16\sigma$, by $2D(1-\cos\theta_*)=\sigma$ and $D\sigma<1.18(.18)$. Here $\tau>2\sigma/(\sqrt3D)$ by the spacing bound; we do not need $\tau>\sigma$ at size seven. Thus in either size the spare angles sum to more than $(4/(\sqrt3D)+2.16)\sigma$. Consequently
$$
  3\lambda/2<\pi/2-x-(2/(\sqrt3D)+1.08)\sigma,\qquad
  \psi_\lambda-\lambda<\sigma/(\sqrt3 D).
$$
For the latter sharpen the estimate of 2176 §4 using $2D\sin(\lambda/2)<1$ and $\sqrt{1-D^2\sin^2(\lambda/2)}>\sqrt3/2$. Since $1/(\sqrt3D)+1.08>1.5$, the sum of the two left sides is less than $\pi/2-x-1.5\sigma$. Also $x+1.5\sigma<.72$, since $x<\arcsin(1/(2D))\le\pi/6-\sigma/(2D)$. Integrating cosine gives
$$
 \cos(\lambda/2+\psi_\lambda)>\sin(x+1.5\sigma)>
                    \sin x+1.125\sigma
$$
using $\cos(.72)>.75$. As $1.125>1/\sqrt3+1/2$ and $w(\lambda)<2\sigma/\sqrt3$, substituting this bound in
$$
 \rho=\frac{2\cos(\lambda/2+\psi_\lambda)-w(\lambda)}
 {D\cos(\lambda/2)+\sqrt{1-D^2\sin^2(\lambda/2)}}
$$
proves (3). For $h=7$ in the equal case use instead the identity $\rho=1-2w(\theta_*)\cos(\theta_*/2)/D$ from (2), which gives $\rho>1-4(.18)/\sqrt3>1/2$.

As in 2176, a selected junction at a loaded index would give $\rho<2(1-\cos x)<\sin x$ from any of its leaves. Thus none is selected.

### Far targets

If a retained far core contact occurs beyond a first leaf of angular gap $2y$ in this loaded list, (7) of 2176 gives
$$
 \sin x<\rho\le
 \frac{4\sin x\sin y}{\cos(x+y)+\sqrt{D^{-2}-\sin^2(x+y)}}< d^2/D .
                                                               \tag{4}
$$
The threshold $y>.312$ survives. If $y\le.312$, put $x_0=\arcsin(1/(2\cdot1.18))\in(.437,.438)$. For $x\le x_0$, $x+y<.75$ so the denominator is greater than $.731+\sqrt{.718-.682^2}>1.23>4\sin y$. For $x\ge x_0$ replace $D^{-2}$ by its lower bound $4\sin^2x$ from the core spacing. The resulting denominator is increasing in $x$ from its value at $x_0$: its derivative is
$$
 -\sin(x+y)+\frac{4\sin(2x)-\sin(2x+2y)}
                       {2\sqrt{4\sin^2 x-\sin^2(x+y)}}>0 .
$$
Indeed the radical is positive since $y<x$, is at most one, $\sin(2x)>.76$ and $\sin(x+y)<.75$. This proves the threshold. Both ends cannot meet it since $4(.312)>\pi/3$. The bound excluding a same-end active second in 2176 §4 uses only this threshold and $x\le\pi/6$, so is unchanged.

We have proved the required consequence: **a loaded index with $W_i=0$ has one leaf, no extras or far substitutions, and two unit first pairs and two active seconds of length $d$**. Equivalently both first pairs are unit and each of their corresponding second entries obtained by advancing this list is $d$. The two facing gaps $B_1,B_2$ from its neighboring lists therefore satisfy $F(\Theta,B_1)=F(\Theta,B_2)=p+\delta$, so they agree, say at $B$. Then the two gaps of this loaded list are equal, say $A$, by the two first-pair equations. Therefore
$$
  F(A,B)=p,\qquad
  \rho=R(A,B):=1-4\sin^2(A/2)
       -\frac{2\sin(A/2)\sin(B/2)}{\cos((A+B)/2)}.            \tag{5}
$$
The expression is $(F(2A,B)-F(A,B))/p$ by sine subtraction.
