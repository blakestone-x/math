# One-sided mass sensitivity and tighter topology bounds for ten-square minima (2716)

The square is the open unit square \(Q\). Count total internal interface length \(L\) once, with no wall length. There are ten labels of area \(a=1/10\); the competitors are all labeled BV partitions. A **chamber** is one geometric connected component of the regular representative, not an entire possibly fragmented label. Retain the notation of [2700][old]: \(N\) interior triples, \(q\) chambers touching no wall, \(x\) corner components (equivalently, chambers contacting two adjacent sides without owning that corner), and \(m,W,e\) geometric chambers, wall tips and internal interfaces.

**Theorem.** Every equal-area global minimizer satisfies
\[
                    m\le15,\qquad W\le19,\qquad e\le25.
\]
The triples \((N,x,q)=(10,4,0)\) and \((11,3,0)\) are impossible. These are bounds with fragmentation permitted; they do not identify the minimizing topology or its perimeter.

A separate quantitative ingredient is the **one-sided** mass comparison. Let \(I(A)\) be the infimum of \(L\) at ten positive masses \(A=(A_i)\) summing to one, and \(d(A,a)=\frac12\sum_i|A_i-a|\). Then
\[
          I(A)+14.6\,d(A,a)\ \ge\ I(a,\ldots,a)
          \qquad(d(A,a)\le.0018).                                      \tag{1}
\]
This is neither a claim of a two-point Lipschitz bound with arbitrary endpoints in the enlarged tube nor a claim that every minimizer in that tube has \(L\le4.24\).

## 1. An unequal-mass bound at the perimeter cap

Use regularity, existence, continuity of \(I\), first-order volume corrections, and the pressure sign \(dL=\sum_i p_i\,dA_i\) from [2673][reg]. For a fixed-mass minimizer with \(d(A,a)\le.0018\) and \(L\le4.24\), put \(a_- =.0982,\ a_+=.1018\). Every mass is in \([a_-,a_+]\), and every chamber has area at most \(a_+\). The relative perimeter \(\lambda_i\) of label \(i\) satisfies \(\lambda_i\ge\sqrt{\pi A_i}>.555\) by [2599 v3][cut], and \(\sum_i\lambda_i=2L\le8.48\).

Apply the prefix calculation of [2708][mass] Sections 1–2 with the larger mass bounds. Specifically, at wall price \(t\in\{0,3/5\}\) its clipped-disk constants are
\[
 C_t=2\sqrt{\pi/2+\arcsin t+t\sqrt{1-t^2}},\quad
 B_t=2\sqrt{\pi/4+\arcsin t+t\sqrt{1-t^2}+t^2},\quad D_t=C_t-B_t .
\]
Its nested two-adjacent-wall charge applies unchanged: it needs \(B_t/(1+\sqrt2)\ge D_t,\ t\le1/\sqrt2\), and the common chamber area cap \(a_+\). The opposite-wall case in [2708][mass] explicitly uses slicing, not the equal-area exclusion: it gives a charged cost at least \(1.2>C_{3/5}\sqrt{a_+}\) for \(t=3/5\), and relative perimeter at least \(1-u\ge1-a_+>C_0\sqrt{a_+}\) for \(t=0\) when the chamber has area \(u\). Both strict comparisons hold for this larger \(a_+\) in the checker. As in that proof, the sum of the \(s\) smallest \(\lambda_i\) is at least the maximum of the individual floor \(s\cdot.555\) and the two prefix floors
\[
               C_t\frac{sa-.0018}{\sqrt{a_+}}-4D_t\sqrt{a_+}-4t.          \tag{2}
\]
Here \(sa-.0018\) uses the *total* deficit bound, not \(s\) times the pointwise tolerance. The cumulative perimeter formula (2) after enlarging the cap is the only alteration of the geometric prefix argument.

With the rational estimates \(C_0>2.506,\ C_{3/5}>3.282,\ D_0<.735,\ D_{3/5}<.271,\ \sqrt{a_+}<.3191\), checked lower prefixes for \(s=0,\ldots,9\) are
\[
                 0,\ .555,\ 1.110,\ 1.665,\ 2.220,\ 2.974,\
                    3.759,\ 4.545,\ 5.463,\ 6.492 .
\]
Raise the largest \(\lambda_i\) alone to make total \(8.48\) if needed. The increasing vector with these partial sums,
\[
               (.555,.555,.555,.555,.754,.785,.786,.918,1.029,1.988),
\]
majorizes the resulting vector. In particular \(\lambda_{\max}\le1.988\) and \(\sum_i\lambda_i^2\le8.888346\). The unequal-area form of [2671][grad], completed as in [2708][mass], gives
\[
 \begin{split}
p_i-p_j
&\le\tfrac14\left(\frac{\lambda_i}{A_i}-\frac{\lambda_j}{A_j}\right)
   +\sqrt{\left(\frac1{A_i}+\frac1{A_j}\right)\sum_\ell
          \frac{\lambda_\ell^2}{16 A_\ell}}\\
&\le\tfrac14\left(\frac{1.988}{.0982}-\frac{.555}{.1018}\right)
  +\sqrt{\frac{2}{.0982}\frac{8.888346}{16\cdot.0982}} < 14.6 .            \tag{3}
 \end{split}
\]
The checker includes exact rational strict comparisons. Inequality (3) needs neither equal masses nor connected labels, but it is proved here at \(L\le4.24\) only.

## 2. Move from the putative cheaper masses toward equal masses

Write \(e_A=d(A,a)\). If (1) failed, \(I(A)+14.6e_A<I(a,\ldots,a)<4.23\), using the exact rational competitor of [2543][comp]. Set \(f(t)=I((1-t)A+t(a,\ldots,a))\). The mass segment stays in the tube. Wherever \(t<1\) and \(f(t)\le4.24\), use a minimizer at this fixed mass and the full-rank volume-fixing flows of [2673][reg]. Choose an invertible subfamily of the flows and apply the inverse function theorem to obtain exactly the new mass vector, with first-order length change \(\sum_i p_i(a-A_i)\). Since the sum of positive entries of \(a-A\) equals \(e_A\), (3) bounds the upper right Dini derivative of \(f\) by \(14.6e_A\) there.

A continuous scalar function with upper right Dini derivative at most \(M\) on \([u,v)\) satisfies \(f(v)-f(u)\le M(v-u)\). For example, subtract \((M+\epsilon)t\); an increase from \(u\) to \(v\) would give a minimum before \(v\) and nonnegative upper right derivative there, contradiction. Let \(\epsilon\) decrease to zero. If \(f\) first reached \(4.24\) along our segment, this argument up to that time would bound the reached value by \(I(A)+14.6e_A<I(a,\ldots,a)<4.23\). So no first reach exists, and the same integration at \(t=1\) contradicts the assumed failure of (1). This direction of the mass path is essential: no estimate of the form \(14.6\cdot .0018<.01\) is used.

## 3. A wall-run floor at \(N=10,11\)

Take an equal-area global minimizer with \(N=10\) or \(11\). A chamber that contacts exactly one side has exactly one wall run by [2700][old], Section 1; its boundary is Jordan by [2681][holes]. Let its area be \(u>0\), internal perimeter \(P\), and number of interior triple corners \(n\ge0\). Its wall run has two perpendicular tips, and each triple corner contributes the exterior turn \(+\pi/3\) for its counterclockwise boundary. Thus its open internal arc chain between the two tips has \(n+1\) interfaces and signed curvature integral \(\pi(3-n)/3\). The pressure jump controls the absolute curvature on every interface; (3) is not used for this step. The equal-mass cap in [2700][old] gives pressure oscillation less than \(7.79\) at both these values of \(N\).

Let \(j\) be the number of distinct neighboring labels across the interfaces, so \(1\le j\le\min(9,n+1)\). If \(n=3\), one reflection in the single wall and plane isoperimetry give \(P\ge\sqrt{2\pi u}\), so \(P/j\ge \sqrt{2\pi u}/4>14.6u\) whenever \(u\le.0018\). If \(n\ne3\), then \(|3-n|/\min(9,n+1)\ge1/5\) (verify \(0\le n\le8\), and the ratio is increasing from \(n=9\) onwards). Consequently
\[
                   \frac{P}{j}\ \ge\ \frac{\pi}{15\cdot7.79}
                                \ >\ 14.6\cdot.0018 .
\]
Both strict rational comparisons are in the checker.

If \(u\le.0018\), relabel the entire chamber to a label sharing maximum interface length with it. At least \(P/j\) internal length is removed, with no creation of new internal interfaces, and the mass shift has \(d(A,a)=u\). The original label remains positive since \(u<a\). The new partition would have length plus mass penalty \(14.6u\) strictly below equal-area \(I\), contradicting (1). Hence every one-wall chamber at \(N=10,11\) has area \(u>.0018\). No conclusion about all fragments, especially those with two adjacent wall contacts, is being substituted for this one-wall statement.

## 4. Improved exact corner debit when \(q=0\)

There are four corner-owning chambers and \(x\) further special chambers as in [2700][old], Section 1. At \(q=0\), the other \(m-4-x=N-2\) chambers contact one wall each. Put
\[
   \tau=.0018,\quad C=\sqrt{2\pi a},\quad
   B=\frac{C\sqrt\tau}{\sqrt a+\sqrt\tau},\quad D=C-B .
\]
Concavity in \(u\) gives the secant estimate
\[
\sqrt{2\pi u}\ \ge\ B+D u/a\quad(\tau\le u\le a)
\]
by matching the values at \(\tau,a\). Thus at \(N=10,11,\ q=0\) the sum of the ordinary chamber perimeters is at least \((N-2)B + D U/a\), where \(U\) is their total area.

Use the existing corner bounds (6), (9) and (10) of [2700][old]. At a corner with owner area \(v\le a\) and \(s\) outer special chambers of areas \(u_1,\ldots,u_s\le a\), define
\[
 R_s=\sqrt{\pi\max(v,g_N/9)}
     -\frac D a (v+\textstyle\sum_j u_j)
     +\sqrt\pi\sum_{j=1}^s
         \left(\sqrt{d+\sum_{i<j}u_i}+\sqrt{d+\sum_{i\le j}u_i}\right).
\]
When \(s=0\) the sum is zero. For \(s>0\), the two relaxed cases from [2700][old] are \(b_N\le v\le a,\ d=v\), and \(0\le v\le a,\ d=\max(v,5b_N/3)\). Use its exact floors \((g_{10},b_{10})=(.01294,.01547)\) and \((g_{11},b_{11})=(.01749,.02275)\). Therefore
\[
                     2L\ \ge\ 10D+(N-2)B+\sum_{\text{corners}} R_s.       \tag{4}
\]
There is no restriction in (4) that any original label be connected. We do not use the optional full-chamber count filter of [2700][old]; dropping it just enlarges the relaxed box.

On each \(v\)-interval between the displayed kinks and allowed endpoints, \(R_s\) is concave jointly in the area variables, as a sum of square roots of affine nonnegative expressions minus a linear term. Testing its box vertices hence suffices for a lower bound. With \(u_j\in\{0,a\}\), moving zero entries before full entries can only decrease the nested-root sum, leaving the linear part unchanged. The exact checker uses these ordered vertices and the unordered compositions of \(x\) into four counts, with each positive root rounded down and \(D\) in the negative term rounded up. Rounded-down values from (4) for the two needed rows are
\[
\begin{array}{c|c|c|c|c}
 N & x & q & \text{corner count patterns} & \text{lower bound on }2L\\ \hline
 10&4&0&5&8.68387\\
 11&3&0&3&8.58781
\end{array}
\]
Both contradict \(2L<8.46\). This is a perimeter lower bound for actual minimizers, not a claim that all relaxed area vertices are geometrically realizable.

## 5. Counts, including every \(q>0\) row

Use \(m=N+x+2-q,\ W=N+2x+2-2q,\ e=2N+x+1-q\), with \(m\ge10\), from [2700][old]. Its possible \(x\)-values for \(N=6,\ldots,11\) are \(2\)–\(5\), \(1\)–\(5\), \(0\)–\(4\), \(0\)–\(4\), \(0\)–\(4\), \(0\)–\(3\), respectively. Use \(x=0\) when \(N=12\) by [2707][twelve], and remove the two excluded cases just proved. The separate componentwise maxima for the count relaxation are:
\[
\begin{array}{c|c|c}
   N & (m,W,e)\text{ upper bounds at }q=0
     & (m,W,e)\text{ upper bounds at }q\ge1\\ \hline
   6 &(13,18,18)&(12,16,17)\\
   7 &(14,19,20)&(13,17,19)\\
   8 &(14,18,21)&(13,16,20)\\
   9 &(15,19,23)&(14,17,22)\\
  10 &(15,18,24)&(15,18,24)\\
  11 &(15,17,25)&(15,17,25)\\
  12 &(14,14,25)&(13,12,24)
\end{array}
\]
These table entries are counts allowed by necessary combinatorial tests, not constructed examples. No square-optimality or unique-minimizer statement follows.

Replay the rational comparisons with \(\texttt{python3 -IB verify.py}\) in the packet directory. The checker uses only standard-library rational/integer arithmetic.

[reg]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[grad]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[comp]: https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md
[old]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[twelve]: https://github.com/blakestone-x/math/blob/4ebc152903282f7fc76f7615b86e28004d8cb59b/Square-Partitions/ten-square-n12-no-corner-components-2707/theorem.md
[mass]: https://github.com/blakestone-x/math/blob/fb4f52214f0788adbebec1c0d6297ba30e7271a5/Square-Partitions/ten-square-near-mass-penalty-fragment-floor-2708/theorem.md
