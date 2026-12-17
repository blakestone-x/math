# At most one residual cap: a stability obstruction for three-way rectangle interactions

## 1. The theorem

Use the free-wall rectangle \((0,W)\times(0,1)\) with \(r\ge3\) ordinary areas \(b_j\ge3\) and **three** exceptional areas all equal to \(v\), where
\[
                 .109\le v\le .151,\qquad W=\sum_j b_j+3v.
\]
Minimize internal interface length counted once over labeled finite-perimeter partitions modulo null sets, with no connectivity assumption. A contact component is a connected component of the graph of open exceptional chambers joined by positive-length shared arcs, as in [3413][C].

**Theorem.** In every minimizer at least **two entire exceptional labels** are in the unique contact component spanning the two long walls. If any exceptional mass is outside this component, it consists of a single circular cap of the third label at an ordinary cut elsewhere, of area less than \(v/2\).

The one-cap alternative is not excluded here, nor do we determine the shape of the spanning component. We rule out two caps by combining a second variation with a turn and perimeter estimate. In particular, we do not assume positivity of all pressures or connectedness of the individual exceptional labels.

## 2. Consequences of two residual caps

Suppose there are two residual caps. By [3413, §§3–6][C], the spanning component contains one full exceptional label \(N\) and fractions \(1-s^2,1-t^2\) of the other two labels \(A,B\). Their caps have areas \(vs^2,vt^2\), where
\[
                         0<s\le t<1/\sqrt2 .
\]
Use the isolated drawing of the spanning component in [3413, §4][C], with either \(n=2\) distinct ordinary collars or \(n=1\) ordinary collar opposite a physical free short end. Set
\[
 K=\sqrt{4\pi/3-\sqrt3},\quad \alpha=\sqrt{2\pi},\quad
 P=K\sqrt v,\qquad \rho=\alpha/(2K)>.799 .
\]
For its interface length \(\ell\), and pressures relative to the ordinary labels, we have by [3413, (7)–(9), §6][C]
\[
 \ell-(n-1)+P(s+t)<3P,\qquad
 p_A=\frac{K}{2s\sqrt v},\quad p_B=\frac{K}{2t\sqrt v},\quad
                                  vp_N<-.45.                            \tag{1}
\]
All ordinary pressures are zero. An arc with \(i\) on the left and \(j\) on the right has signed curvature \(p_i-p_j\). The network has finitely many circular or straight edges, with distinct labels at its regular \(120^\circ\) triples, single perpendicular wall contacts and no corner contacts [2673][G].

Write \(a_i\) for label \(i\)'s area in the isolated drawing. Locally the following quantity is minimized under **only** the constraint \(a_N=v\):
\[
           \ell + K\sqrt{v-a_A}+K\sqrt{v-a_B}.                           \tag{2}
\]
Indeed the spare-cut construction of [3413, §§4–5][C] attains this expression as excess plus the fixed baseline \(n-1\), and realizes nearby changes with the collars preserved. The caps accommodate both signs of small changes, and the ordinary areas are restored in pure strips. More explicitly, the isolated drawing can be trimmed to width \(<2.74\) with positive pure collars; each ordinary area is at least three, and every cap offset is \(<.25\) with depth \(<.44\). The comparison therefore has width slack. We use perturbations supported away from the artificial short sides.

## 3. Constant chamber potentials

Give each connected chamber \(i\) a real potential \(\phi_i\), allowed to differ between chambers of the same label. Give all ordinary chambers and all \(N\)-chambers potential zero. On the edge oriented with \(i\) left, \(j\) right, prescribe constant normal speed \(u=\phi_i-\phi_j\) along the outward normal from \(i\). Write \(\delta a_k\) for the total area derivative of label \(k\). We use any such choice satisfying \(\delta a_N=0\).

These are actual network variations. At a triple orient the three edges outwards from the vertex. Their clockwise normals sum to zero and the three requested speeds sum to zero, so a unique common vertex velocity realizes them. At a wall take the tip velocity along the wall. Interpolate the tangential speeds smoothly on each edge to realize these endpoint velocities; closed circles need no tangential speed. The edge parametrizations plus the parameter times these velocities keep their endpoints joined and the tips on the walls. For small parameters they remain embedded with their original incidence, by finite regularity, transversality and compactness off the vertices. Competitors need not retain the precise equilibrium angles. A smooth bump in an interior subarc incident to \(N\) corrects its area exactly by the implicit function theorem, with vanishing first-order correction. Such an arc exists since \(N\) and its complement both have positive area. The correction is supported off the collars.

Here is the second variation in our sign convention, derived for these variations. Let \(T\) denote an oriented unit tangent, \(\nu\) its clockwise rotation, and \(\kappa=p_i-p_j\), so \(T'=-\kappa\nu\) for the arclength derivative. For velocity \(gT+u\nu\),
\[
           \dot T=(u'-\kappa g)\nu,\qquad
           \dot\kappa=-u''-\kappa^2 u+g\kappa'.
\]
Indeed the logarithmic length-element derivative is \(g'+\kappa u\); differentiating the tangent and its arclength derivative gives both identities.

The first variation of \(\ell-\sum_k p_k a_k\) with pressures held fixed has interior integrand \((\kappa-p_i+p_j)u\) and boundary terms minus the outgoing tangents dotted with the vertex velocities. It vanishes at equilibrium by the angles and wall conditions. In differentiating again, the interior integrand gives \(-\kappa^2 u^2\) since \(u\) and \(\kappa\) are constant on each edge. The acceleration terms cancel at triples and have zero contribution at the flat walls. At each triple we obtain \(\sum\kappa gu\) from its three outgoing edges; at a wall tip \(g=0\) and there is no contribution.

In particular, if only the chamber \(i\) has nonzero potential \(b\) at a triple with neighbors \(j,k\), the triple contribution is
\[
             -\frac{2p_i-p_j-p_k}{\sqrt3}\,b^2 .                         \tag{3}
\]
Indeed the triple velocity points along the exterior bisector for \(b>0\), with projection \(-b/\sqrt3\) on each of the two incident outgoing rays. If the potentials are \(b,d,0\) at \(i,j,k\), respectively, the contribution is
\[
 -\frac{1}{\sqrt3}\big[(2p_i-p_j-p_k)b^2+
        (2p_j-p_i-p_k)d^2+2(2p_k-p_i-p_j)bd\big].                       \tag{4}
\]
The mixed coefficient follows from (3) by setting \(b=d=1\), equivalent after a constant shift to \(0,0,-1\).

Denote the sum of all triple contributions by \(V\). Along the corrected variations, differentiating (2) twice now yields
\[
 0\le -\sum_{\rm edges}\kappa^2 u^2\,(\text{length})
      +V-\frac K4\left(
        \frac{(\delta a_A)^2}{(v-a_A)^{3/2}}+
        \frac{(\delta a_B)^2}{(v-a_B)^{3/2}}\right).                    \tag{5}
\]
The terms linear in the second derivatives of the two areas are included in the fixed-pressure calculation since the cap derivatives are \(-p_A,-p_B\); \(a_N\) is exactly fixed. This is why two spare cap prices give a different stability test from keeping three isolated volumes fixed.

## 4. Comparable positive pressures are impossible

Suppose \(p_A\le2p_B\). Assign a common potential \(b\ge0\) to all \(A\) chambers and \(d\le0\) to all \(B\) chambers. Choose them not both zero to satisfy
\[
                        b L_{NA}+d L_{NB}=0 ,
\]
where \(L_{ij}\) denotes total shared length. This is possible even if one or both lengths vanish, and gives \(\delta a_N=0\).

At triples with just one nonzero potential the contribution is nonpositive by (3), since \(p_B\le p_A\le2p_B\) and the remaining pressures besides \(p_A,p_B\) are nonpositive. At a triple with both, the third pressure is nonpositive. The two diagonal coefficients inside the bracket of (4) are nonnegative and the mixed term is nonnegative since \(bd\le0\). Thus \(V\le0\).

At least one of \(\delta a_A,\delta a_B\) is nonzero. Indeed
\[
              b\,\delta a_A+d\,\delta a_B
                =\sum_{\rm edges}(\phi_i-\phi_j)^2\,(\text{length})>0.
\]
The area derivatives are the signed normal fluxes, and strictness follows since the chamber adjacency graph of a partition of a connected rectangle is connected (otherwise a union of chambers would have zero relative perimeter). Some potential differs from the ordinary zero. The last term in (5) is therefore strictly negative, a contradiction.

## 5. Separated pressures are impossible

It remains that \(p_A>2p_B\), or \(t>2s\). First there is precisely **one** \(A\)-chamber in the isolated drawing. If there were two, assign potentials only to them, not both zero and chosen to make \(\delta a_N=0\) by one linear relation. No triple has two sectors of label \(A\). Equation (3) gives \(V\le0\), and every incident edge of a varied chamber has curvature magnitude at least \(p_A-p_B>0\). There is a strictly negative edge term in (5), even if the two area derivatives in its last term vanish. This is impossible.

Write \(a=v(1-s^2)\) for this single chamber's area and \(P_A\) for its relative perimeter in the isolated drawing. Traversed with this chamber on the left, **every** interior side has curvature \(>p_A/2\). Each triple contributes exterior turn \(\pi/3\), each wall tip and occupied rectangle corner \(\pi/2\). The chamber has no holes: distinct sectors at triples and ordinary wall contacts make its boundary cycles simple and disjoint, and an interior hole would require total turn \(-2\pi\), impossible with positive turns. Thus its boundary, including its wall segments, has total turn \(2\pi\).

* If the chamber meets no walls, \(P_A\ge2\sqrt{\pi a}\) by ordinary isoperimetry and \((p_A/2)P_A<2\pi\). Hence \((p_A/2)\sqrt a<\sqrt\pi\).
* If it meets one wall only, there are at least two tips. Reflection across that wall gives \(P_A\ge\sqrt{2\pi a}\) while \((p_A/2)P_A<\pi\).
* If it meets at least two walls, there are at least three tip or corner contributions: either there is an occupied corner in addition to at least two tips, or separate wall intervals require at least four tips. The chamber cannot occupy the entire rectangle boundary because of the ordinary collar. Thus \((p_A/2)P_A<\pi/2\). Also \(P_A\ge\sqrt{\pi a}\) by the strip estimate [3392, §4][D] after reflection across the free short end when there is one. The opposite collar makes the other end traces vanish, and \(2a<2/\pi\).

Consequently
\[
      \frac{K\sqrt{1-s^2}}{4s}=\frac{p_A}2\sqrt a
         <\begin{cases}
            \sqrt\pi &\text{no walls},\\
            \sqrt{\pi/2} &\text{at least one wall}.
          \end{cases}
\]
This forces \(s>.21\) in the first case and \(s>.29\) in the second.

Finally charge both short ends of the isolated drawing, extending the pure collars to width at least one. The resulting sum of individual perimeters is \(2\ell+2\). Each ordinary color pays at least two; each exceptional label of area \(x\) pays at least \(\alpha\sqrt x\) by [3392, §4][D]. A chamber meeting no walls pays the larger \(2\sqrt{\pi x}\) when it contains its entire isolated label, as here for \(A\) in the first case. With \(h=\sqrt2\) for that case and \(h=1\) otherwise, (1) gives
\[
             3>\rho\,[1+h\sqrt{1-s^2}+\sqrt{1-t^2}]+s+t .               \tag{6}
\]
Replace \(\rho\) by \(.799\) for a lower bound. The resulting expression increases in each coordinate on \(0<s<1/(2\sqrt2),\ 0<t<1/\sqrt2\), by differentiation. In the no-wall case its value at \((.21,.42)\) exceeds \(3.25\); in the wall case at \((.29,.58)\) it exceeds \(3.08\). Both contradict (6), since \(t>2s\). The decimal comparisons follow by squaring with \(1.567<K<1.568,\ 3.14159<\pi<3.14160\).

This exhausts the pressure cases and proves the theorem.

## Inputs and limits

The geometry, normalization and admissible reassembly are from [3413][C], regularity from [2673][G], and the end-charged strip inequality from [3392][D]. For the classical framework of second variations at triple junctions see also Hutchings, Morgan, Ritoré and Ros, [*Proof of the Double Bubble Conjecture*, §3](https://arxiv.org/pdf/math/0406017). The particular planar sign convention, wall conditions and cap compensation used here are derived in §3. This is an analytic argument, not a formal verification, an external review or a claim of priority.

[C]: https://github.com/blakestone-x/math/blob/7e490cacff0ed18ec43be2f817eb354527cc01df/Square-Partitions/rectangle-spanning-contact-core-3413/theorem.md
[G]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[D]: https://github.com/blakestone-x/math/blob/fe9a4a3133eae093e355e0a3b22d05b3a45517e2/Square-Partitions/rectangle-two-exceptions-phases-and-cutoff-3392/theorem.md
