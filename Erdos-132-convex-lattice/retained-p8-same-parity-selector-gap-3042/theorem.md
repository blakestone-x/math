# Three same-parity selections on a diameter path cannot have two short gaps (3042)

Let a finite planar set have largest two lengths \(D>1\) and one, and put
\[
       \sigma=D-1,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
Suppose eight sites induce the diameter path \(P_0,\ldots,P_7\). At pivots \(j=1,3,5\) let there be three distinct additional sites \(Y_j\) at unit distance from both \(P_{j-1},P_{j+1}\), with no diameter incident to any \(Y_j\) among these eleven sites.

**Local theorem.** If \(D\ge16/15\), then
\[
                   \max(|Y_1Y_3|, |Y_3Y_5|)>w .                       \tag{1}
\]
The same conclusion holds with \(1,3,5\) replaced by \(2,4,6\). In particular one of the two gaps is longer than every displacement \(|P_jY_j|\) in the triple. Neither equality of those displacements nor any active unit marks, global minimum, pin count, cut count, population or palette bound is a premise.

**Order-22 consequence.** In a planar set of 22 distinct sites whose diameter graph apart from isolates is one tree with retained path on eight vertices, suppose a same-parity triple as above is selected by actual diameter-isolates and both successive gaps equal the original minimum \(m\le w/\sqrt2\). Then there are two distinct rare lengths, where rare means occurring on at most 22 unordered pairs. In particular this excludes the short \(8+6\) inactive-component template with those two seam contacts. It does not by itself prove that a template must have such contacts, nor classify other component arrangements.

## 1. Angles on the measured path

Work first on the eleven named sites. Their largest two lengths are still \(D\) and one: the listed diameter and unit pairs remain, and restricting cannot create an intervening length. Their diameter graph is the bare path plus three isolates. We use no inherited pair counts.

By the original path order [2265, §1][2265], after reflection the alternating directed diameters
\[
                 E_k=(-1)^k(P_{k+1}-P_k),\qquad k=0,\ldots,6,
\]
turn forward in a half-period. Let \(t_j\) be the positive angle from \(E_{j-1}\) to \(E_j\), \(1\le j\le6\), and \(z_j=|P_{j-1}P_{j+1}|=2D\sin(t_j/2)<1\). Here the strict span bound is the geometric part of [2265] before its separate minimum hypothesis. In particular \(0<t_j<\pi/3\).

Use \(\psi=\arccos(1/D)\), \(\tau=\arccos((D+1)/(2D))\). As in [2849, §1][2849],
\[
      \sum_j t_j+2\psi\le\pi,\qquad z_j z_{j+1}\ge D\sigma,
               \qquad t_j+t_{j+1}\ge2\tau .                        \tag{2}
\]
Indeed \(E_6-E_0\) is a signed sum of the two within-row closing chords, both at most one. Thus \(2D\sin(\sum_jt_j/2)\le2\). On three successive edges the outer diameters cross; Ptolemy gives \(D^2\le z_jz_{j+1}+D\) since the end chord is not a diameter. Equivalently \(\sin(t_j/2)\sin(t_{j+1}/2)\ge\sin^2(\tau/2)\); concavity of log sine gives the sum bound.

Pairing the six turns disjointly yields \(6\tau+2\psi\le\pi\). The rational tests in §4 give
\[
               16/15\le D<1.143,\qquad \psi>.355,\qquad w<.162 .
\]
Also \(w^2+\sqrt3w=D^2-1=\sigma^2+2\sigma\), so \(w<2\sigma/\sqrt3\) by substitution.

## 2. Compare two rays from the shared support

For each selected pivot \(j\), \(Y_j\) lies on the bisector of its two mate rays and the displacement is
\[
       q_j=|P_jY_j|=\sqrt{D^2-z_j^2/4}-\sqrt{1-z_j^2/4}<w .
\]
The sum of the two radicals exceeds one and is ruled out by the no-diameter condition at \(Y_j\). The difference increases with the span and equals \(w\) at span one.

At either mate \(T=P_{j-1}\) or \(P_{j+1}\), let \(\theta_j\) be the unsigned angle between \(P_j-T\) and \(Y_j-T\). It is acute by the cosine rule. The sine rule in \(TP_jY_j\) gives
\[
          \sin\theta_j=q_j\sin(t_j/2)=q_j z_j/(2D)<w/(2D).
\]
Thus \(\cos(\theta_j/2)\ge\cos\theta_j>c:=.98\). In unit-vector coordinates the angular change costs
\[
 \left|\frac{P_j-T}{D}-(Y_j-T)\right|
       =2\sin(\theta_j/2)<\frac{w z_j}{2Dc}.                        \tag{3}
\]
No assumption about a signed cancellation of the two shifts is needed.

Suppose both gaps in (1) are at most \(w\). Apply (3) twice at the common unit support \(P_2\), then twice at \(P_4\). The triangle inequality gives
\[
       z_2<w\left(D+\frac{z_1+z_3}{2c}\right),\qquad
       z_4<w\left(D+\frac{z_3+z_5}{2c}\right).
\]
If \(L\) bounds the two sums \(z_1+z_3,z_3+z_5\) from above, the adjacent products (2) force, for \(j=1,3,5\),
\[
          z_j>\frac{\sqrt3 D}{2(D+L/(2c))},\qquad
          t_j\ge z_j/D>\frac{\sqrt3}{2(D+L/(2c))}.                 \tag{4}
\]
Initially \(L=2\) works, so \(z_1,z_3,z_5>.44\) and \(t_1,t_3,t_5>.40\).

## 3. The closing chord improves the bound that produced it

For odd \(j=1,3,5\) the successive even-row chords are exactly
\[
        P_{j+1}-P_{j-1}=E_{j-1}-E_j .
\]
Thus each points along the bisector bearing of \(E_{j-1},E_j\) **minus** \(\pi/2\). The two positive gaps between these three chord directions are \(t_1/2+t_2+t_3/2\) and \(t_3/2+t_4+t_5/2\), each greater than \(.40\). Their total is
\[
           \Omega=t_1/2+t_2+t_3+t_4+t_5/2
                   <\pi-2(.355)-.40-1/15.
\]
Here \(t_6\ge z_6/D>\sigma\ge1/15\), by \(z_5z_6\ge D\sigma\) and \(z_5<1\). In particular \(\Omega/2<.984\). Relative to the bisector of the extreme chord directions the middle chord deviates by less than \(.984-.40=.584\).

Project all three chords onto that bisector. Since \(P_0P_6\) is not a diameter, we obtain
\[
              1\ \ge\ |P_0P_6|\ >\ .55(z_1+z_5)+.83 z_3 .           \tag{5}
\]
Subtracting the unused end term and the excess middle coefficient, each of \(z_1+z_3,z_3+z_5\) is below \((1-.83\cdot.44)/.55<1.16\). Now **reuse (4)** with \(L=1.16\). This gives all three odd spans greater than \(.55\), so (5) requires
\[
                  |P_0P_6|>.55(2\cdot.55+.83)=2123/2000>1.
\]
This contradiction proves (1). Reversing the path by \(P'_j=P_{7-j}\) sends the even selections to the odd triple in reverse order, interchanges the tested gaps, and uses \(P_7P_1\) as the closing chord. It preserves every metric hypothesis.

## 4. Application and exact margins

For the order-22 consequence suppose failure. The original tree makes the diameter rare, so every nondiameter length occurs at least 23 times. Seven or more diameter pairs exclude eleven lengths because \(7+10\cdot23>231\). The actual selected seams therefore satisfy \(q_j>1/13\) by [2946, §5][2946] on the **original** set, not on the eleven measured sites. Since \(q_j<w\), [2946, §2][2946] gives \(D>1.0673>16/15\). The retained path is induced and the chosen isolates have their actual two extreme unit supports, so (1) applies. Both gaps equal to \(m\le w/\sqrt2\) are impossible. No rarity or rank multiplicity is transferred from a smaller set.

Run `sha256sum -c 3042.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The checker uses the degree-six lower cosine polynomial on \([0,1]\) and \(\pi<22/7\). For (4) the span bound increases with \(D\) and the angle bound decreases with \(D\); use their respective lower and upper diameter endpoints with \(1.732<\sqrt3\). All decimal constants are exact rationals. There is no numerical search.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
