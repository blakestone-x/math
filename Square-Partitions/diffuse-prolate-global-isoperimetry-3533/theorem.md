# The ball strictly maximizes the diffuse relative profile over prolate spheroids for small diffuseness

17 December 2026. Author freeze v1.

Let \(d\ge2\), \(W(s)=s^2(1-s)^2\), and define the real scalar free-wall model
\[
 J_\epsilon(\Omega,c)=
 \min_{\substack{u\in H^1(\Omega;\mathbb R)\\\int_\Omega u=c|\Omega|}}
 \int_\Omega(\epsilon|\nabla u|^2+\epsilon^{-1}W(u)).
\]
Let \(B=B^d\) be the unit ball, \(A_t=\operatorname{diag}(e^t,e^{-t/(d-1)},\ldots,e^{-t/(d-1)})\), and \(\Omega_t=A_tB\). For every nonempty compact \(K\subset(0,1)\) there exists \(\epsilon_*>0\), depending only on \(d,K\), such that
\[
 J_\epsilon(\Omega_t,c)<J_\epsilon(B,c)
 \quad(0<\epsilon<\epsilon_*,\ c\in K,\ t>0).
\]
Thus the comparison is global in eccentricity, for the exact fixed positive diffuse parameter. In \(d=2\) it covers every noncircular equal-area ellipse. The endpoint shares are excluded and there is no assertion about general convex bodies or non-prolate higher-dimensional ellipsoids.

## 1. Near the ball: rotate an actual diffuse optimum

Use [S], §2: for \(c_j\to c\in(0,1)\), \(\epsilon_j\to0\), any sequence of exact ball minimizers has a subsequence converging in \(L^1\) to a sharp ball minimizer and its energy tends to \(\gamma I_B(c)\), where \(\gamma=2\int_0^1\sqrt W=1/3\). On such a sequence the bulk stress for a smooth ambient velocity converges to \(\gamma\) times the sharp tangential divergence integral. This includes velocities nonzero at the wall and does not require a choice of diffuse symmetry. In particular the ball diffuse minimizer energies are bounded uniformly for all \(c\in K\) and sufficiently small \(\epsilon\); otherwise a convergent subsequence of shares contradicts [S].

Rotate a sharp cap so its axis is the \(x\)-axis; at larger-than-half share rotate the complementary smaller cap to this position. With \(X=(x,-y/(d-1))\), the sharp stress of this aligned cap is strictly negative. In the notation of [P], at \(t=0\) an orthogonal cap smaller than a half has spherical interface radius \(R=\tan\beta\) and interface normals spanning the polar cap of half-angle \(h=\pi/2-\beta\) about the negative \(x\)-axis. Since
\(\operatorname{div}_\tau X=-\cos^2\theta+\sin^2\theta/(d-1)\) at polar angle \(\theta\), its shape stress is
\[
 -|\mathbb S^{d-2}|R^{d-1}\frac{\sin^{d-1}h\cos h}{d-1}
    =-\frac{|\mathbb S^{d-2}|}{d-1}\sin^d\beta .
\]
The first identity follows by integrating the derivative of
\(\sin^{d-1}\theta\cos\theta/(d-1)\) over \([0,h]\). For a half-ball the equatorial disk gives \(-|B^{d-1}|\), exactly the limit with \(\beta=\pi/2\); complements leave tangential divergence unchanged. The aligned sharp stress magnitude is continuous and positive on \(K\), by the continuous strictly increasing cap-volume parametrization in [P] and its half-volume limit.

It follows that there is \(\eta>0\) and, for each small \(\epsilon\) and \(c\in K\), an exact ball minimizer \(u\) with \(A_X^\epsilon(u)\le-\eta\). If this were false, take a sequence of failing parameters with \(c_j\to c\in K\), choose any exact minimizers and pass to a sharp cap limit. Rotate all members by one fixed rotation carrying that limiting cap's axis to the \(x\)-axis. Rotation preserves global minimality and the exact mass. Their convergent stresses would be uniformly below \(-\eta\) for \(\eta\) smaller than the minimum aligned sharp magnitude times \(\gamma\), contradicting failure.

Under transport of this \(u\) to \(\Omega_t\), the potential term and integral constraint are unchanged since the determinant is one. The exact gradient factors are \(e^{-2t}\) in the long direction and \(e^{2t/(d-1)}\) transversely. Accordingly the transported energy is
\[
 J_\epsilon(B,c)+tA_X^\epsilon(u)+
 O_d(t^2)\epsilon\int_B|\nabla u|^2,\qquad 0\le t\le1.
\]
The uniform energy bound and linear negative term give a \(t_0>0\) independent of small \(\epsilon,c\) with a deficit at least \(\eta t/2\) for all \(0<t\le t_0\).

## 2. Large eccentricity: an exact logistic competitor

Let \(q(s)=(1+e^{-s})^{-1}\). For every \(\epsilon>0,t\ge0,0<c<1\), the trial \(u(x,y)=q((x-\ell)/\epsilon)\) attains the required mean for some \(\ell\in\mathbb R\). Indeed its mean is continuous strictly decreasing in \(\ell\), approaching one and zero respectively. The slice area of \(\Omega_t\) at any \(x\) is at most \(|B^{d-1}|e^{-t}\), and \(q'=\sqrt{W(q)}\). Integrating in \(x\) and extending the nonnegative one-dimensional profile energy to the line yields
\[
 J_\epsilon(\Omega_t,c)\le |B^{d-1}|e^{-t}
       \int_{\mathbb R}2 W(q(s))\,ds=\gamma |B^{d-1}|e^{-t}.
\]
The ball energies are bounded uniformly away from zero for \(c\in K\) and small \(\epsilon\), by the same moving-share compactness in [S] and positivity of \(I_B(c)\) throughout \((0,1)\). Thus taking a fixed \(T>t_0\) sufficiently large proves the strict comparison for every \(t\ge T\).

## 3. Intermediate eccentricity: compactness at fixed positive aspect

If the claim fails for arbitrarily small \(\epsilon\) on this remaining interval, take \(\epsilon_j\to0\), \(t_j\in[t_0,T]\), \(c_j\in K\) with \(J_{\epsilon_j}(\Omega_{t_j},c_j)\ge J_{\epsilon_j}(B,c_j)\). Extract \(t_j\to t\in[t_0,T]\) and \(c_j\to c\in K\). The fixed smooth domain \(\Omega_t\) has a mass-exact recovery sequence at shares \(c_j\) and limiting energy \(\gamma I_{\Omega_t}(c)\): apply [S], §2, to a sharp optimum at \(c\), with its compactly supported interior volume correction for changing shares. Transport the trials to \(\Omega_{t_j}\) by \(A_{t_j}A_t^{-1}\); determinant one preserves the masses exactly, and the gradient norm changes by at most a factor \(1+o(1)\) because these maps tend to the identity. Consequently
\[
 \limsup_j J_{\epsilon_j}(\Omega_{t_j},c_j)\le\gamma I_{\Omega_t}(c)
 <\gamma I_B(c)=\lim_jJ_{\epsilon_j}(B,c_j)
\]
by [P] and [S], a contradiction. This gives a common \(\epsilon_*\) for all three ranges. The argument compares values of exact minimizers without commuting a shape derivative with the sharp-interface limit.

- [S] *An exact diffuse disk cusp and the selected sharp limit of shape derivatives*, [immutable batch 3530](https://github.com/blakestone-x/math/blob/d8527eced01925543af948ccd612c32ec5d709db/Square-Partitions/diffuse-disk-cusp-selected-stress-3530/theorem.md), §2, SHA-256 147f18553b8fdbdffadc927ce3f8c567f38a9a07ee28d29ed8c8dba5441433cc.
- [P] *The ball strictly beats every nonround prolate spheroid at every volume share*, [immutable batch 3532](https://github.com/blakestone-x/math/blob/79887f74ef96b61bef033e811df54ccf8b267a00/Square-Partitions/prolate-all-share-relative-isoperimetry-3532/theorem.md), SHA-256 be1404b60bf790293e6221de3db2783665e917bfcf0f65e587cf55ffd0f24552.
