# Rigidity of sufficiently high odd maximal-winding fence successors

**Theorem.** There is an absolute integer \(q_0\) such that if a strictly convex planar \(C^2\) arclength oval has a global proper fixed-length fence successor of globally exact odd least period \(q\ge q_0\) and winding \(p=(q-1)/2\), then the wall is a disk. There is no explicit cutoff here. For every such odd maximal-winding successor, including below the cutoff, each complementary turn is less than \(27/25\), and the curvature \(\kappa\) of the wall obeys
\[
               \frac{9}{8L}<\kappa\le \frac3L ,
\]
where \(L\) is the common fence length. No rotational or reflective symmetry is assumed. The statement neither establishes existence of a global successor for area optimizers nor decides other winding regimes or all small periods.

Use the arclength transfer of [4091](../odd-return-finite-contact-order-4091/theorem.md), which is valid at \(C^2\) even if curvature vanishes. Rescale lengths by \(L\), so in the proof \(L=1\). Complementary normal turns are \(\delta_i=\pi-u_i>0\), with sum \(\pi\) at maximal winding. Write \(x_i>0\) for orbit arclength rates and \(b_i\ge0\) for normal rates with respect to any increasing differentiable coordinate at the base. For the \(i\)-th chord, the transfer identities are
\[
 x_i=C_i b_i+D_i b_{i+1},\qquad
 x_{i+1}=D_i b_i+C_i b_{i+1}.
\]
Writing \(E_i=C_i-D_i\) and \(A_i=C_i+D_i\), their coefficient functions in the deficit variable are
\[
D(\delta)=\frac{\delta/\sin\delta-1}{\delta^2},\qquad
E(\delta)=\frac2{\delta^2}-\frac{\cot(\delta/2)}{\delta},\qquad
A(\delta)=\frac{\tan(\delta/2)}{\delta}.
\]
These follow by substituting \(u=\pi-\delta\) in 4091. At zero, \(D_0=E_0=1/6\), \(A_0=1/2\); the functions extend smoothly and evenly there.

## Uniform curvature, without a positivity assumption

Let \(s=\max_i\delta_i\) at any base. [4130](../maximal-winding-no-rotational-symmetry-4130/theorem.md) shows \(F(s)\le(\pi-s)^3/96\), where \(F(x)=2\sin(x/2)/x-\cos(x/2)\) is increasing for \(0<x<\pi\). With \(y=27/50\), alternating Taylor bounds give
\[
 F(27/25)\ \ge\ y^2/3-y^4/24\ >\ (361/175)^3/96
              \ >\ (\pi-27/25)^3/96,
\]
using \(\pi<22/7\). Therefore \(s<27/25\) at every mark.

On this range the following bounds hold:
\[
 0\le 1-D_0/D(\delta)\le 3\delta^2/25,\qquad
 0\le E(\delta)-E_0\le\delta^2/340.
\]
For the first, the sine upper Taylor bound gives \(\sin\delta/\delta\le1/(1+\delta^2/6)\): multiply \(1-\delta^2/6+\delta^4/120\) by \(1+\delta^2/6\) and use \(\delta^2<14\). This yields \(D\ge D_0\). For the other direction the lower sine Taylor bound is \(1-a\delta^2\), with \(a=1/6-\delta^2/120+\delta^4/5040\). Thus \(1-D_0/D\le1+\delta^2/6-1/(6a)\le\delta^2(7/60+\delta^2/840)\le3\delta^2/25\), using \(1/(1-z)\ge1+z\) with \(z=\delta^2/20-\delta^4/840\). For the second bound the usual [cotangent partial fraction expansion](https://dlmf.nist.gov/4.22) gives \(E=\sum_{j\ge1}(\pi^2j^2-\delta^2/4)^{-1}\). Subtract the value at zero, use \(\sum j^{-4}=\pi^4/90\) and \(\delta^2/(4\pi^2)<.04\).

Put \(w_i=D_i(b_i+b_{i+1})\), \(W=\max w_i\), \(M=\max b_i\), \(S_D=\sum(1-D_0/D_i)\) and \(S_E=\sum(E_i-E_0)\). The normal turns at an orbit of a strictly convex \(C^2\) oval are allowed to have zero rates, but not all its rates are zero: otherwise the displayed transfer would give all arclength rates zero. Then \(M>0\), \(W\ge D_0M\). Comparing the two expressions for \(x_i\) gives \(w_i-w_{i-1}=(E_{i-1}-E_i)b_i\). Thus the total cyclic positive variation of the \(w_i\)'s is at most \(M S_E\). The odd alternating sum of the \(w_{i+j}\)'s lies between \(W-2M S_E\) and \(W+M S_E\): it is \(w_i\) plus a sum of disjoint signed successive differences, and \(W-M S_E\le w_i\le W\). Replacing each \(w_{i+j}\) by \(D_0 w_{i+j}/D_{i+j}\) incurs error at most \(W S_D\); the alternating identity for this new sum is exactly \(2D_0 b_i\). In particular
\[
 2D_0 b_i\ \ge\ W(1-S_D-2 S_E/D_0),\qquad
 S_D+2 S_E/D_0\ \le\ (3/25+12/340)(27\pi/25)<.53 .
\]
Here \(\sum\delta_i^2<(27/25)\pi\). This proves \(b_i>M/5>0\). Moreover \(x_i=w_i+E_i b_i\), so \(x_i/b_i<100/141+7/40<8/9\), while \(x_i/b_i\ge C_i\ge1/3\). Scaling back proves the stated curvature bounds. In particular the wall curvature exceeds even the maximum curvature \((27/25)/L\) of its successor fence arcs.

## High periods concentrate near equal turns

Use the canonical mean normal angle \(\tau=q^{-1}\sum_i\theta(f^i s)\) as in [4122](../odd-successor-persistent-ties-4122/theorem.md). The positivity just proved makes this a \(C^1\) increasing coordinate. The successor is \(\tau\mapsto\tau+U\), with \(U=\pi-\pi/q\); let \(b(\tau)=d\theta/d\tau\), \(b_i=b(\tau+iU)\), so \(q^{-1}\sum b_i=1\). Let \(\Delta=\max_\tau\delta(\tau)\). Combining the upper and lower alternating-sum bounds above, using \(D_i\le(5/4)D_0\), \(W/D_0\le(5/2)M\), and \(M<5\), gives
\[
 \max b_i-\min b_i
 \le 9M S_E+(W/D_0)S_D
 \le (9/25)M\sum_i\delta_i^2 < 6\Delta .
\]
Consequently \(|\delta'(\tau)|=|b(\tau)-b(\tau+U)|\le6\Delta\). The positive periodic function \(\delta\) has integral \(2\pi^2/q\), since its \(q\) shifts sum to \(\pi\). Around a maximum the triangular bound \(\delta(\tau)\ge\Delta(1-6|\tau-\tau_0|)\) for \(|\tau-\tau_0|\le1/6\) has integral \(\Delta/6\). Thus \(\Delta\le12\pi^2/q\). It follows also that \(b=1+O(1/q)\) and the curvature radius is \(1/2+O(1/q)\) uniformly in the length-one scaling. This alone does not use the fixed-\(q\) local theorem of [4102](../near-disk-odd-rational-fence-rigidity-4102/theorem.md), whose neighborhood may depend on \(q\).

## The limiting first harmonic is eliminated by closure

Assume for contradiction there are nonround examples for unbounded odd \(q\). All limits below are along a sequence of such examples. Set \(d=\pi/q\), \(\epsilon=2d\), \(v=\delta-d\), \(\eta=\|v\|_\infty\), \(V_q=v/\eta\), \(a_q=(b-1)/\eta\). Here \(\eta>0\): constant normal turn \(U\) makes \(X(\theta)-A n(\theta)\) invariant under the shift \(U\) by the chord law; its derivative is parallel to both shifted tangents, so it is constant and the wall is a circle. Also \(\eta=O(d)\). Repeat the flux estimate using baselines \(D(d),E(d)\) and sums of absolute deviations. The same proof of the alternating-sum bounds applies with \(S_D=\sum|1-D(d)/D_i|\), \(S_E=\sum|E_i-E(d)|\). Since \(D',E'=O(\delta)\) at zero and \(q\Delta=O(1)\), these sums are \(O(\eta)\) uniformly. Since the orbit average of \(b_i\) is one, \(a_q\) is uniformly bounded. The identity \(\delta'=b-b(\cdot+U)\) makes \(V_q\) uniformly Lipschitz. Pass to a subsequence with \(V_q\to V\) uniformly, \(a_q\rightharpoonup^* a\) and \(\eta/d\to \gamma\) finite. In particular \(\|V\|_\infty=1\).

Let \(S_q\) denote shift by \(U\). From \(2U=2\pi-\epsilon\) and the definition of the turn, the exact identity is
\[
        v+S_qv=\int_{\tau-\epsilon}^{\tau}(b(s)-1)\,ds .
\]
So \(V_q+S_q V_q=O(\epsilon)\) and \(V(\tau+\pi)=-V(\tau)\). Also \(V'=a-a(\cdot+\pi)\) in distributions, by passing to the limit in \(V_q'=a_q-S_q a_q\).

The transfer at a shared endpoint gives
\[
 D_{i+1}(b_{i+2}-b_i)
 =(D_i-D_{i+1})b_i+(C_i-C_{i+1})b_{i+1}.
\]
The right side is \(A_i-A_{i+1}+O(d\eta^2)\) because each coefficient difference is \(O(d\eta)\) and \(b_i=1+O(\eta)\). The exact two-shift relation gives \(\delta_i+\delta_{i+1}=\epsilon(1+O(\eta))\) and \(\delta_i-\delta_{i+1}=\eta(2V_q+O(\epsilon))\) at the base. Expanding \(A(\delta)=1/2+\delta^2/24+O(\delta^4)\), with differentiated remainder \(O(\delta^3)\), and dividing by \(\epsilon\eta D_{i+1}\) yields uniformly
\[
      \frac{a_q(\tau-\epsilon)-a_q(\tau)}{\epsilon}
                      =\frac12 V_q(\tau)+o(1).
\]
The left side tends distributionally to \(-a'\) by testing against smooth periodic functions. Hence \(V''=-V\), using the half-turn sign.

Finally the chord-closure identity from 4130 is \(\sum_i(-1)^i F(\delta_i)n(M_i)=0\), with \(\beta_i=\theta_i-i\pi\), \(M_i=(\beta_i+\beta_{i+1})/2\). Up to an overall normal rotation, \(\theta(\tau)=\tau+O(\eta)\) uniformly, since \(b-1=O(\eta)\). Thus \((-1)^i n(M_i)=n(\tau+iU-d/2)+O(\eta)\). For the regular reference angles, \(\sum_i n(\tau+iU-d/2)=0\) exactly (all \(q\) equally spaced angles). Subtract the constant \(F(d)\) on this regular reference sum. The error from replacing normals is \(O(qd^2\eta)\), since \(F(\delta_i)=O(d^2)\). In \(F(\delta_i)-F(d)\) the Taylor expansion \(F(\delta)=\delta^2/12+O(\delta^4)\) contributes remainder \(O(d^3\eta)\) per index. Dividing the resulting closure by \(qd\eta\) gives
\[
 \frac1q\sum_i
   \left[\frac{V_q(\tau+iU)}6+
            \frac{\eta}{12d}V_q(\tau+iU)^2\right]
                 n(\tau+iU-d/2)=o(1).
\]
The uniform grid and uniform convergence make this a Riemann sum. The \(V^2\) term integrates to zero against \(n\), by half-turn evenness. Hence the first harmonic of \(V\) vanishes. Together with \(V''=-V\), this gives \(V=0\), contradicting \(\|V\|_\infty=1\). This proves the nonexplicit absolute high-period cutoff.

The local transfer, curvature estimates, weak-limit argument, and projection of chord closure were independently reconstructed internally. The proof concerns exact maximal winding, not all fixed-length fence successors or the separate area-bisection theorem. [Wang–Wang](https://arxiv.org/abs/2104.04954) and [Bogosel–Oudet](https://arxiv.org/abs/2102.02891) address related area-profile questions; no priority or external review is claimed.
