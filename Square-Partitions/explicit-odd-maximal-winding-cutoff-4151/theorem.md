# Explicit cutoff for exact odd maximal-winding fence rigidity

**Strongest form.** The rigidity conclusion holds for every odd \(q\ge411\). Sections 1–4 give the first explicit bound; the final section sharpens the constants.

**Theorem.** Let a strictly convex planar \(C^2\) arclength oval have a global proper fixed-length fence successor of globally exact odd least period \(q\ge1001\), with winding \(p=(q-1)/2\). Then the oval bounds a disk. No symmetry or initial curvature positivity is assumed. Periods below this bound and other winding regimes are not decided here.

The theorem makes the cutoff of [batch 4143](https://github.com/blakestone-x/math/blob/6ae7c478ceddacefa1aa4ca43bdca1383008a578/Square-Partitions/high-odd-maximal-winding-rigidity-4143/theorem.md) explicit. We use its established curvature positivity, canonical coordinate, flux bounds and transfer, and its cited chord-closure identity from the file [4130](https://github.com/blakestone-x/math/blob/6ae7c478ceddacefa1aa4ca43bdca1383008a578/Square-Partitions/maximal-winding-no-rotational-symmetry-4130/theorem.md), at the same pinned tree. Related primary literature checked includes [Wang–Wang](https://arxiv.org/abs/2104.04954), [Bogosel–Oudet](https://arxiv.org/abs/2102.02891), and [Esposito–Ferone–Kawohl–Nitsch–Trombetti](https://cvgmt.sns.it/document/487/); their partition/area-bisection statements do not supply this exact-successor cutoff.

### 1. Transfer and norms

Rescale to fence length one. Let \(\tau\) be the canonical mean normal-angle coordinate on the wall and \(\theta(\tau)\) the increasing real lift of the normal angle, so \(\theta(\tau+2\pi)=\theta(\tau)+2\pi\). The successor is the shift \(S f(\tau)=f(\tau+U)\), \(U=\pi-d,\ d=\pi/q\). Write \(\epsilon=2d\), \(b=\theta'\), and
\[
 \delta=\pi-(\theta(\tau+U)-\theta(\tau)),\quad
 \Delta=\|\delta\|_\infty,\quad
 \eta=\|\delta-d\|_\infty.
\]
Batch 4143 proves \(b>0\), \(\delta>0\), \(\sum_{i=0}^{q-1}\delta(\tau+iU)=\pi\), \(\sum_{i=0}^{q-1} b(\tau+iU)=q\), \(\Delta\le12\pi^2/q<.12\) and \(\max_i b_i-\min_i b_i<6\Delta\) (subscripts mean shift by \(iU\)). The same proof handles constant turn \(\eta=0\): the chord law makes \(X(\theta)-A\,n(\theta)\) invariant under shift by \(U\), with \(A\) constant; its derivative is parallel to two nonparallel shifted tangents and hence vanishes. We can therefore assume \(\eta>0\), and set \(V=(\delta-d)/\eta,\ a=(b-1)/\eta\). The mean \(\delta\) over one circle is \(d\).

Use the even functions
\[
 D(x)=\frac{x/\sin x-1}{x^2},\quad
 E(x)=\frac2{x^2}-\frac{\cot(x/2)}x,\quad
 A(x)=E(x)+2D(x)=\frac{\tan(x/2)}x,\quad
 C(x)=E(x)+D(x),\quad
 F(x)=\frac{2\sin(x/2)}x-\cos(x/2).
\]
They are holomorphic on a neighborhood of the closed complex unit disk after removing singularities at zero. There \(|D|\le1/4,\ |A|\le1,\ |E|\le3/2,\ |F|\le4\): by the maximum principle it suffices to check \(|z|=1\), where \(|\sin z/z-1|\le\sinh(1)-1<1/5\), \(|\cos(z/2)-1|\le\cosh(1/2)-1<.13\), and \(|\sin(z/2)|\le\sinh(1/2)<.53\). The coefficients through degree four are
\[
\begin{array}{c|ccc}
 & [x^0]&[x^2]&[x^4]\\ \hline
 D&1/6&7/360&31/15120\\
 E&1/6&1/360&1/15120\\
 A&1/2&1/24&1/240\\
 F&0&1/12&-1/480
\end{array}
\]
by the sine/cosine series (for \(E\) one may also subtract \(2D\) from \(A\)). On \(0\le x\le .12\) the derivative tails above order four are at most \(13x^5\) for \(D,E,A\), and \(26x^5\) for \(F\), by Cauchy (even coefficients bounded by 2 or 4): for the former, \(4\sum_{k\ge3}k x^{2k-1}=4x^5[3/(1-x^2)+x^2/(1-x^2)^2]<13x^5\). Thus \(|D'|\le .042x,\ |E'|\le .009x,\ |C'|\le .051x\). In particular \(|D(x)-1/6|\le .021x^2\) and \(D(x)\ge1/6\) by 4143.

Here is the baseline version of the flux bound to keep the constants explicit. Set \(D_*=D(d)\), \(E_*=E(d)\), \(w_i=D_i(b_i+b_{i+1})\), \(W_f=\max_i w_i\), \(M=\max_i b_i\), \(S_D=\sum_i|1-D_*/D_i|\), \(S_E=\sum_i|E_i-E_*|\). Transfer gives \(w_i-w_{i-1}=(E_{i-1}-E_i)b_i\). Its positive cyclic variation is half its total variation, at most \(M S_E\). The odd alternating sum of \(w_{i+j}\) is \(w_i\) plus disjoint signed adjacent differences, so lies in \([W_f-2MS_E,W_f+MS_E]\). Replacing \(w_{i+j}\) by \(D_*w_{i+j}/D_{i+j}\) introduces error at most \(W_f S_D\); the resulting alternating sum equals \(2D_* b_i\). Hence
\[
 \max b_i-\min b_i\le9MS_E+(W_f/D_*)S_D .
\]
The global preliminary bound gives \(M<1.72\), and \(W_f/D_*\le 2M(1+6\cdot.021\cdot.12^2)<3.45\). Also \(\sum_i\max(\delta_i,d)\le2\pi\); the derivative bounds and mean value imply \(S_D\le6\cdot.042\cdot2\pi\eta<1.59\eta\), \(S_E\le.009\cdot2\pi\eta<.057\eta\). Thus \(\|a\|_\infty\le7\), since the oscillation is less than \((9\cdot1.72\cdot.057+3.45\cdot1.59)\eta<7\eta\) and the orbit mean is one.

Exactly \(V'=a-Sa\), so \(\|V'\|_\infty\le14\). Also, because \(2U=2\pi-\epsilon\), on the real angle lift
\[
 \delta+S\delta=\epsilon+\int_{\tau-\epsilon}^{\tau}(b(s)-1)\,ds,
 \qquad \|V+SV\|_\infty\le 14d.
\]
Since \(\eta\le\Delta\le.12\), this first implies \(\Delta\le3.68d,\ \eta\le2.68d\); inserting the improved \(\eta\) in the same inequality gives \(\Delta\le2.12d,\ \eta\le1.12d\) for \(q\ge1001\), using \(d<.003143\). Thus \(\Delta<.007\). A shift by \(U\) differs from a half-turn by \(d\), so \(\|V+V(\cdot+\pi)\|_\infty\le28d\).

### 2. Quantitative harmonic equation

The shared-endpoint transfer from 4143 is
\[
 D_1(b_2-b_0)=(D_0-D_1)b_0+(C_0-C_1)b_1,
\]
where indices here mean evaluation at the indicated shift (in particular \(D_0=D(\delta(\tau))\)). After dividing by \(\epsilon\eta\), its right side is
\[
 \frac{A(\delta)-A(S\delta)}{\epsilon\eta}+\text{error}.
\]
Using \(|\delta-S\delta|\le2\eta\) and \(|b_i-1|\le7\eta\), the weighted \(D,C\) error is at most \((.042+.051)\cdot7\Delta\eta/d<1.55d\). The quadratic term of \(A\), after division, is \((\delta+S\delta)(\delta-S\delta)/(24\epsilon\eta)\). It differs from \(V/12\) by at most \((14\eta+14d(1+7\eta))/24<1.26d\) because \(|(\delta+S\delta)/\epsilon-1|\le7\eta\), \(|(\delta-S\delta)/\eta-2V|\le14d\). The residual of \(A\) after the quadratic has derivative at most \(.02x^3\) on \(x\le.007\) by the quartic coefficient and tail above; its normalized difference costs at most \(.02\Delta^3/d<.20d^2\). Dividing by \(D_1\ge1/6\) changes the leading \(V/12\) to \(V/2\) with error at most \(3\cdot.021\Delta^2\). Combining gives
\[
 \left\|\frac{a(\cdot-\epsilon)-a}{\epsilon}-\frac V2\right\|_\infty
 \le6(1.55d+1.26d+.20d^2)+3\cdot.021\Delta^2<18d.
\]
Let \(W(\tau)\) and \(J(\tau)\) be the backward \(\epsilon\)-interval averages of \(V\) and \(a\), respectively. Then \(\|W-V\|_\infty\le14d\), \(W'=J-SJ\), and \(J'=(a(\tau)-a(\tau-\epsilon))/\epsilon\). These identities use continuous \(a\), so \(W\) is \(C^2\) without requiring a derivative of \(b\). In particular
\[
 \|W''+W\|_\infty \le 36d+\tfrac12\|V+SV\|_\infty+\|W-V\|_\infty\le57d.
\]

### 3. Bounding the resonant harmonic by chord closure

Identify the unit normal \(n(\theta)\) with the complex number \(e^{i\theta}\). At each base the projected chord-closure identity from 4130 is \(\sum_i(-1)^i F(\delta_i)n(M_i)=0\), where with \(\theta_i=\theta(\tau+iU)\) on the lift, \(\beta_i=\theta_i-i\pi\) and \(M_i=(\beta_i+\beta_{i+1})/2=\theta_i-i\pi-\delta_i/2\). Thus the signed normal is exactly \(n(\theta_i-\delta_i/2)\). Integrating and using shift invariance on the circle gives
\[
 \big\langle F(\delta)n(\theta-\delta/2)\big\rangle=0,
\]
where angle brackets denote normalized circle integration. Rotate the coordinate so \(\theta(0)=0\). Then \(|\theta(\tau)-\tau|\le2\pi\cdot7\eta\) on \([0,2\pi]\), so the normals differ from \(n(\tau-d/2)\) by at most \(45\eta\). By the coefficients and Cauchy tails \(|F(x)|\le .1 x^2\) on \(0\le x\le .007\), hence \(\langle |F(\delta)|\rangle\le .1\Delta d\). Replacing the normals therefore costs at most \(4.5\eta\Delta d\), or \(9.54d\) after division by \(d\eta\). Subtract \(F(d)\) against the exact zero mean of the regular normal, and use the quadratic expansion. The residual of \(F\) after the quadratic has derivative at most \(.01x^3\) on \(x\le.007\), so the additional cost after dividing is at most \(.01\Delta^3/d<.1d^2\). We obtain
\[
 \left|\left\langle
       \left(\frac V6+\frac{\eta}{12d}V^2\right)e^{i\tau}
       \right\rangle\right|\le9.54d+.1d^2.
\]
Because \(V\) is real and \(\|V\|_\infty=1\), the half-turn estimate gives \(\|V^2-V^2(\cdot+\pi)\|_\infty\le56d\). The magnitude of the first Fourier coefficient of \(V^2\) is at most half this norm, hence at most \(28d\). Therefore
\[
 |\widehat V(1)|\le 6\big[9.54d+.1d^2+(1.12/12)\,28d\big]<73d.
\]

### 4. Contradiction

Let \(f=W''+W\). For Fourier modes \(k\ne\pm1\), \(\widehat W(k)=\widehat f(k)/(1-k^2)\). As \(\sum_{k\ne\pm1}|1-k^2|^{-1}=5/2\), the off-resonant Fourier series converges absolutely and bounds the sup norm of the off-resonant part of \(W\) by \(\frac52\|f\|_\infty\). The average defining \(W\) does not increase any Fourier coefficient in absolute value. Reality gives equal absolute coefficients at \(1,-1\), so
\[
 1=\|V\|_\infty\le14d+2(73d)+(5/2)(57d)=302.5d<1
\]
for every \(q\ge1001\). This excludes \(\eta>0\) and proves the theorem. All numerical bounds here are elementary strict rational comparisons using \(\pi<22/7\); no numerical sampling or asymptotic weak limit is required.

### Sharper cutoff: every odd \(q\ge411\)

Use the preceding proof with the following substituted bounds. No new hypothesis is needed.

First, excepting the earlier proof's preliminary \(.12\) bound (which was only used for numerical estimates), 4143 gives \(M\le1+6\Delta\) before any coefficient estimates. Since \(\delta+S\delta=\int_{\tau-\epsilon}^{\tau}b(s)\,ds\) and \(\delta>0\), globally \(\Delta\le2d(1+6\Delta)\). Thus \(\Delta\le2d/(1-12d)<.017\) for \(q\ge411\). Using the other 4143 oscillation estimate, \(\max_i b_i-\min_i b_i\le .36 M\sum_i \delta_i^2\), gives \(M\le1/(1-.36\pi\Delta)<1.020\). Also \(W_f/D_*\le2M(1+6\cdot.021\Delta^2)<2.041\). On \(0\le x\le.017\) the same quartics and Cauchy tails sharpen the derivatives to \(|D'|\le.039x,\ |E'|\le.0056x,\ |C'|\le.0446x\). Thus \(S_D<1.471\eta,\ S_E<.0352\eta\), and the baseline flux bound implies \(\|a\|_\infty\le3.4\), since \(9\cdot1.020\cdot.0352+2.041\cdot1.471<3.4\). Consequently \(\|V'\|_\infty\le6.8,\ \|V+SV\|_\infty\le6.8d,\ \|V+V(\cdot+\pi)\|_\infty\le13.6d\). The exact identity gives \(\Delta\le2d(1+3.4\eta)\). Since \(\eta\le\max(d,\Delta-d)\), either \(\eta\le d\) or \(\eta\le d+6.8d\eta\), in both cases \(\eta\le d/(1-6.8d)<1.055d,\ \Delta\le2.055d<.01572\).

In the shared-endpoint transfer, the normalized quadratic error is at most \((6.8\eta+6.8d(1+3.4\eta))/24<.591d\); the weighted \(D,C\) error is at most \((.039+.0446)\cdot3.4\Delta\eta/d<.617d\). The derivative of the residual of \(A\) after its quadratic is at most \(.02x^3\) on \(x\le .01572\), using the quartic coefficient and \(13x^5\) tail, so its error is \(<.174d^2\). After division by \(D_1\) the total error from \(V/2\) is at most \(6(.591d+.617d+.174d^2)+3\cdot.021\Delta^2<7.3d\). The average satisfies \(\|W-V\|_\infty\le6.8d\) and \(\|W''+W\|_\infty\le(14.6+3.4+6.8)d=24.8d\).

For chord closure replace normals at cost at most \(22\eta\) pointwise, since \(2\pi\cdot3.4+.5<22\). Use the exact \(F(x)\le x^2/12\) from 4130, so the normalized error is at most \(22\Delta/12<3.768d\). On \(x<.01572\), the derivative of the residual of \(F\) after its quadratic is at most \(.015x^3\) from its quartic coefficient and \(26x^5\) tail; thus normalized error \(<.131d^2\). Half-turn comparison bounds the first Fourier coefficient of \(V^2\) by \(13.6d\). We obtain \(|\widehat V(1)|\le6[3.768d+.131d^2+(1.055/12)13.6d]<30d\). Finally the identical Fourier estimate gives
\[
 1=\|V\|_\infty\le 6.8d+60d+(5/2)24.8d=128.8d<1
\]
for every \(q\ge411\). This proves the stronger cutoff.
