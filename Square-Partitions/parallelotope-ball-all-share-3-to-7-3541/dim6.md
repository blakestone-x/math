# The equal-volume ball has strictly higher relative profile than every six-dimensional parallelotope

17 December 2026. For a full-dimensional parallelotope \(Q\subset\mathbb R^6\) and an equal-volume ball \(B\), every \(0<c<1\) satisfies
\[
 I_Q(c)/I_B(c)<9999/10000.
\]
Here \(I\) is the relative perimeter at share \(c\). This is not a classification of minimizers.

Normalize volume to one and use complements to take \(c\le1/2\). Use the convex-profile concavity and orthogonal ball-cap inputs of the companion dimensions-three-to-five proof (Ritoré–Vernadakis, arXiv:1302.4588, Corollary 4.2 and Lemma 4.9; classical Burago–Maz'ya/Bokowski–Sperner ball theorem). If \(L\) denotes the longest edge, the same vertex orthant tiling and central projection give \(I_Q(c)\le\min((K_6c)^{5/6},1/L)\), where \(K_j=j(j\omega_j/2^j)^{1/(j-1)}\) and \(\omega_j\) is unit ball volume. Indeed one signed vertex cone has area at most \(j\omega_j/2^j\); the small round cone cut and concavity of \(I^{j/(j-1)}\) extend its upper bound to all shares. Projection perpendicular to a longest edge gives a base of volume \(1/L\) by constant-length fibers, and the central section perpendicular to that edge bisects by symmetry and is contained in the projected base, hence has area at most \(1/L\).

More generally project orthogonally to the complement of the span of any \(6-j\) edge vectors. The base is a \(j\)-parallelotope \(Q'\), and the fiber is a translate of the fixed parallelotope spanned by the deleted vectors, of volume \(D\le L^{6-j}\) by Hadamard, so \(|Q'|=1/D\). In orthogonal coordinates the full body is the image of its product base and fiber by the shear \((y,w)\mapsto(y,w+Ay+b)\), for an affine fiber shift. Its determinant is one and its cofactor fixes transverse normals \((\nu,0)\). Thus the fiber-saturated lift of a finite-perimeter cut in \(Q'\) has relative perimeter exactly \(D\) times the base perimeter and preserves its share (relative interior excludes the fiber end faces). Applying the corner bound to the normalized base gives
\[
 I_Q(c)\le D^{1/j}(K_j c)^{(j-1)/j}
 \le L^{(6-j)/j}(K_jc)^{(j-1)/j}.
\]
We use \(K_6^5=(243/2)\pi^3,\ K_4^3=8\pi^2,\ K_3^2=9\pi/2\).

For a rational parameter \(0<q<1\) put \(x=(1-q^2)/(1+q^2),z=2q/(1+q^2),R=z/x,t=\arctan(x/z)\). The orthogonal spherical cap in the unit-radius six-ball is the intersection with the ball of radius \(R\) whose center is at distance \(1/x\) on its axis. Its two spherical-tip heights are \(1-x\) and \(R(1-z)\). Put \(S_m(a)=\int_0^a\sin^m u\,du\). Spherical-section integration gives its volume share \(c(q)\) and its perimeter \(\ell(q)\) after normalizing the host volume to one:
\[
 c(q)=\frac{16}{5\pi}[S_6(\pi/2-t)+R^6 S_6(t)],
 \qquad
 \ell(q)^6=\frac{2^{23}}{3\pi^3}R^{30}S_4(t)^6 .
\]
The volume factor is \(\omega_5/\omega_6=16/(5\pi)\); the unit-radius perimeter is \(5\omega_5R^5 S_4(t)\). The ball theorem identifies \(\ell(q)=I_B(c(q))\). These shares increase with \(q\), as the exterior cutting balls are nested: their center distance from the origin as a function of \(R\) is \(\sqrt{1+R^2}\), with derivative less than one.

Write \(L_0=23/20,\ u=9999/10000\). Here is the exact rational table; \(C_i,E_i\) bound the share above and the perimeter below, respectively.
\[
\begin{array}{c|r|r|r}
i&10000q_i&10^6 C_i&10^6E_i\\\hline
1&6250&155536&846786\\
2&6420&169359&889724\\
3&6530&178540&916794\\
4&6640&187895&943242\\
5&6740&196540&966708\\
6&6820&203547&985062\\
7&6890&209739&1000803\\
8&6341&162878&869928
\end{array}
\]
Let \(\pi_- =3141592653589/10^{12}\), \(\pi_+=3141592653590/10^{12}\). Let \(A_j(v)=\sum_{i=0}^j(-1)^i v^{2i+1}/(2i+1)\). To replay the rational certificate, check the following inequalities by clearing positive denominators. First \(\pi_-<16 A_{11}(1/5)-4A_4(1/239)\) and \(16 A_{12}(1/5)-4A_5(1/239)<\pi_+\); Machin's identity and the alternating series provide the bracket. For each \(q_i\), use \(t_-=A_{19}(x/z),t_+=A_{20}(x/z)\). Evaluate each occurrence of \(S_m\) using the affine recurrence \(S_0(a)=a,\ S_m(a)=((m-1)S_{m-2}(a)-\sin^{m-1}(a)\cos(a))/m\), keeping \((\sin a,\cos a)=(z,x)\) for the host angle and \((x,z)\) for the cutting angle. The share upper bound uses \(\pi_-\) in the denominator and angles \(\pi_+/2-t_-\) and \(t_+\); it is less than \(C_i\). For the perimeter sixth-power lower bound use \(\pi_+\) in the denominator and \(t_-\) as the angle: \(S_4(t_-)\) evaluated with the fixed sine and cosine data is positive and the resulting sixth-power lower bound exceeds \(E_i^6\). The factors are kept fixed in the recurrence because the affine expressions agree with the true integral at the true angle, and are increasing in that angle variable.

The remaining exact comparisons are
\[
\begin{split}
(243/2)\pi_+^3 C_1^5 &< (uE_1)^6,\\
8 L_0^2\pi_+^2 C_i^3 &< (uE_{i-1})^4\quad(i=2,3,4),\\
(9/2)L_0^3\pi_+ C_i^2 &< (uE_{i-1})^3\quad(i=5,6,7),\\
1&<uE_7,\qquad
(243/2)\pi_+^3 C_8^5<L_0^{-6},\qquad
L_0^{-1}<uE_8 .
\end{split}
\]
All checks were executed with exact integer fractions.

If \(L\le L_0\), compare the native corner bound to the ball concavity chord up to \(c(q_1)\), giving \(I_Q/I_B<u\) by the first comparison. On each following interval between consecutive anchors use monotonicity of the ball from the left anchor and the power-law projection bound at the right anchor, with \(j=4\) for \(i=2,3,4\) and \(j=3\) for \(i=5,6,7\). After the last such anchor use \(I_Q\le1\) and \(I_B>E_7\). If \(L\ge L_0\), the native corner/median envelope crosses at \(c_*=(1/L_0)^{6/5}/K_6\), which is below one-half because \(K_6>2\). The next-to-last rational comparison ensures \(c(q_8)<C_8<c_*\). The concavity chord of the ball to \(c_*\) handles all smaller shares and ball monotonicity handles the larger ones, with ratio at most \((1/L_0)/I_B(c(q_8))<u\). Complements finish.

No matching six-dimensional parallelotope result was identified in a targeted literature search. The broader arbitrary-convex-host problem is discussed in Bogosel–Oudet, *Longest minimal length partitions* (arXiv:2102.02891); no priority claim is made.