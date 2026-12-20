# Exact-five rigidity for a global proper fixed-length fence successor

**Theorem.** Let a strictly convex planar oval be \(C^2\) in positively oriented unit-speed arclength, allowing curvature zeros. Suppose it admits a continuous degree-one global proper fixed-length chord successor in the setting of batches 4072/4091. If \(f^5\) is the identity as a map of the oval, the wall is a disk. Equivalently, for an assumed exact fifth iterate, both possible lift windings \(p=1,2\) are rigid. The winding-two result is already established in [4112](https://github.com/blakestone-x/math/blob/c47dfdb009aafe1d605350b2f49577d721d66928/Square-Partitions/corrected-exact-five-fence-rigidity-4112/theorem.md); the new winding-one proof below uses the rank census, not the faulty physical-rotation index from 3966. This does not assume that the successor's fences are globally minimizing, prove that global successors exist, or settle the all-share shortest-fence conjecture.

## A forced palindrome in winding one

For a noncircular wall the corrected arclength version of the [rank census 3964](../period-five-rank-monodromy-3964/theorem.md) (see 4112 for regularity) forces the ten-cycle of strict rank words. Its transition \(12304\to03214\) fixes index 4 at rank 4. That index is the singleton edge of the palindrome at the associated repeat event. Rebase the event to the palindromic turn word \(r,s,t,s,r\) with \(t\) the singleton; therefore \(t>s\). The elementary palindromic closure from 3792/4106 reads
\[
 (A(r)-A(s))\sin r=(A(t)-A(s))\sin(t/2),\qquad
 t=2\pi-2r-2s,\quad A(u)=\frac{\cot(u/2)}{\pi-u}.
\]
All turns are in \((0,\pi)\), and \(A\) strictly decreases, so \(r>s\) too. Thus \(0<s<U=2\pi/5\). The complete normalized fifth-power sign certificate below excludes exactly this high-singleton palindrome type on a globally exact successor. This avoids having to cover the complementary type \(s>U\).

## Entire closure and its real branch

Let \(H(z)=\operatorname{sinc}(z)=\sin(z)/z\), \(B(z)=(1-\cos z)/z\), with their entire extensions at zero. The scalar closure simplifies to the entire function
\[
 F(r,s)=B(\pi-r)-\frac12 H(r+s-\pi/2)+H((\pi-s)/2)\cos(r+s/2),
\]
by adding the two terms multiplied by \(A(s)\) and using \(\sin(t/2)=\sin(r+s)\). Explicitly the \(A(s)\) product is \(2\cos(s/2)\cos(r+s/2)/(\pi-s)\), while \(A(t)\sin(t/2)=\cos(t/2)/(\pi-t)=\tfrac12 H(r+s-\pi/2)\).

The checker proves \(F_r<0\) everywhere in the physical triangle \(0\le r\le\pi,\ 0\le s\le1.26,\ \pi/2\le r+s\le\pi\), so any physical closure in question uses the same unique root. For each \(0\le s\le1.26\) this root satisfies
\[
 1.71-0.37s < r(s) < 1.74-0.37s,\quad
 -0.95<F_r(r(s),s)<-0.65,\quad |F_s(r(s),s)|<0.38.
\]
These decimal constants denote exact rationals. For uniqueness the checker covers the triangle by \(1/24\)-squares and uses \(F_r<-1/12\) at their selected centers; the change on each square is at most \(1/12\). For existence it verifies opposite signs on the bounding lines by interval evaluation at the centers of subintervals of length \(1/512\) in \(s\), with a derivative bound 4 on each line (indeed \(|F_r|\le1.75,\ |F_s|\le1\) on the real plane). To certify the two gradient bounds on the branch strip it checks centers at \(s=(2j+1)/256\), \(r=1.725-0.37s\), and allows error \(0.041>2(0.015+1.37/256)\) in either derivative. These use the next paragraph's uniform second derivative bound.

Since \(B(z)=\int_0^1\sin(vz)\,dv,\ H(z)=\int_0^1\cos(vz)\,dv\), all three complex Hessian entries of \(F\) have absolute value less than 2 whenever \(|\Im r|+|\Im s|\le0.14\). For example the \(rr\) entry is bounded by \((1/3+1/6+1)e^{0.14}<2\), while the \(rs\) and \(ss\) entries have smaller constants \(1/6+1/4+1/2\) and \(1/6+1/12+1/4+1/4\), respectively. In these bounds the powers of \(v\) integrate directly and each trigonometric factor is bounded by the exponential of the absolute imaginary part of its argument.

## The trace derivative and its regularization

Use the transfer matrices \(T_u\) of 4091/4106 with \(L=1\). At the palindromic mark use the initial middle state \(a_2=a_3=(\sin t,A(t)\sin t)\), the positive eigenvector of \(T_t\), positively rescaled from \((1,A(t))\). Put \(R=T_r,\ S=T_s,\ T=T_t\), \(a_1=Sa_2,\ a_0=Ra_1\), and let \(b_i\) be their first coordinates. The rates of the five turns are \((\delta,\epsilon,0,-\epsilon,-\delta)\), where \(\delta=b_1-b_0\), \(\epsilon=\sin t-b_1\). Thus the rescaled trace derivative from 4106 is
\[
 J_*(r,s)=2\{\delta\,\operatorname{tr}(STS T_r'R)+
                          \epsilon\,\operatorname{tr}(T T_s'S)\}.
\]
\(T_r'\) and \(T_s'\) denote the respective derivatives with respect to turn. At a genuine globally exact marked orbit, \(a_i\) are a common positive multiple of the actual differentiated states. To see this, the transfer product has determinant \(-1\) and fixes the actual nonzero state, hence its \(+1\) eigenspace is one-dimensional, and itself has positive arclength components; at the middle edge the \(+1\) eigenvector is uniquely proportional to \((1,A(t))\). True exactness makes the positive transfer eigenvalue identically 1 along the oval, so its trace is identically zero. Differentiating in arclength implies \(J_*=0\). This reasoning needs no derivative of the wall curvature.

To evaluate transfers without artificial poles at \(s=0\), write \(w=\pi-u\) and
\[
 a(w)=\frac{1-\cos w}{w^2},\quad d(w)=\frac{w-\sin w}{w^3},\quad
 \beta(w)=\frac{2(\cos(w/2)-H(w/2))}{w^2},\quad
 z(w)=a(w)/d(w),\quad b(w)=\beta(w)/H(w/2).
\]
The original transfer is
\[
 T_u=\begin{pmatrix}1-z&H(w)/d\\ zb&z-1\end{pmatrix}.
\]
This follows by substituting \(w\) and reducing \(2A-A^2/D\), where \(D=((\pi-u)/\sin(u)-1)/(\pi-u)^2\) is the positive transfer coefficient, not a geometric rotation. The upper-right result uses \(D\sin u=w\,d(w)\). The middle state uses \(\sin t=\sin w_t,\ A(t)\sin t=w_t\,a(w_t)\). All apparent poles at \(u=0\) have canceled; the certificate uses positive \(w\) bounded away from 0 in its real evaluations.

Finally set \(G(s)=-J_*(r(s),s)/(U-s)^5\). The dihedral factorization in [4106, near-equal-five](../odd-fence-return-type-and-multiplicity-4106/near-equal-five.md) proves that the trace derivative on the closed palindromic branch vanishes to order at least five at the equal word, without a numerical cancellation check. Multiplication by \(\sin t\) and analytic reparameterization by \(s\) preserve this lower-order vanishing. Thus \(G\) is analytic across \(s=U\).

## Cauchy bounds with elementary slack

For each real \(s_0\in[0,1.26]\), the analytic branch extends to \(|s-s_0|\le0.02\) with \(|r-r(s_0)|\le0.02\). Indeed for \(\lambda=F_r(r(s_0),s_0)\), the map \(r\mapsto r-F(r,s)/\lambda\) has derivative norm at most \(0.08/0.65\) on this disk. Its displacement at the center is at most \(0.02(0.38+0.04)/0.65\). Their sum after multiplying the derivative norm by the \(r\)-radius is less than \(0.02\), so complex contraction gives the holomorphic fixed point in the interior. At the equal word the checker also verifies \(F_r(U,U)<-0.78\), \(|F_s(U,U)|<0.33\); the same calculation with \(r\)-radius \(0.08\) and \(s\)-radius \(0.06\) works since \(0.08(0.28/0.78)+0.06(0.33+0.12)/0.78<0.08\). The fixed point is holomorphic by locally uniform convergence or the implicit function theorem, agrees with the simple real branch, and is holomorphic on a neighborhood of each closed disk by the strict bounds.

On either type of complex disk each \(w\) argument in the matrices satisfies \(0\le\Re w\le3.2,\ |\Im w|\le0.3\); use the real branch bracket and \(t=2\pi-2r-2s\). Integral representations give denominator and derivative bounds directly:
\[
 a(w)=\int_0^1(1-v)\cos(vw)\,dv,\quad
 d(w)=\tfrac12\int_0^1(1-v)^2\cos(vw)\,dv,\quad
 \beta(w)=-\tfrac12\int_0^1v^2 H(vw/2)\,dv.
\]
On the real segment \(d\ge1/6-(3.2)^2/120\), \(H(w/2)\ge1-(3.2)^2/24\), by \(\cos x\ge1-x^2/2\). Imaginary displacement weakens these by at most \(0.3(1.36)/24\) and \(0.3(1.17)/4\), using \(e^{0.3}<1.36,\ e^{0.15}<1.17\). Thus \(|d|>0.06,\ |H(w/2)|>0.48\). Further integral bounds give
\[
 |a|\le1.36/2,\ |a'|\le1.36/6,\quad |d'|\le1.36/24,\quad
 |H(w)|\le1.36,\quad |H'(w)|\le1.36/2,\quad
 |\beta|\le1.17/6,\quad |\beta'|\le1.17/32.
\]
These additionally give \(|(H(w/2))'|\le1.17/4\), where the prime differentiates in \(w\). In the matrix maximum row-sum norm, substitution gives \(\|T_u\|_\infty<40,\ \|T_u'\|_\infty<100\). The middle seed norm is below 3, so \(|\delta|<5000,\ |\epsilon|<123\). Bounding the trace by twice its matrix norm in the displayed formula gives \(|J_*|<10^{16}\).

If \(|s_0-U|\ge0.04\), then \(|U-s|\ge0.02\) on the ordinary disk; if \(|s_0-U|<0.04\), that disk is inside the large equal-turn disk, and the maximum modulus bound for the removable quotient applies using its boundary radius \(0.06\). In either case \(|G|<10^{26}\) on every ordinary disk. Consequently on the real interval
\[
 \frac{|G^{(N)}(s)|}{N!}\le 10^{26}(0.02)^{-N}.
\]

## Exact positivity certificate

The checker partitions \([0,1.26]\) into 252 tiles of half-width \(h=1/400\). On each it evaluates \(G\) at its 56 exact Chebyshev nodes \(s_j=s_{\rm center}+h\cos((2j+1)\pi/(2N))\), \(N=56,\ 0\le j<N\). Roots are enclosed by verified sign bracketing followed by interval Newton; the floating seed only chooses a candidate bracket, and both bracket signs and the interval refinements are checked with outward-directed BigInt intervals. The derivative interval for Newton is its center interval widened by twice the current root interval width, using the Hessian bound. All trigonometry and derivative quotients in the certified computations use rational interval arithmetic with common denominator \(2^{220}\), Machin's identity for pi, and Taylor remainder bounds. Stable power series are used for the entire functions around zero.

Discrete cosine orthogonality gives the Chebyshev coefficients \(a_0,\dots,a_{N-1}\) of the interpolating polynomial, with \(a_0\) the sample average and \(a_k\) for \(k>0\) the average times 2 of samples multiplied by the matching cosines. Thus the polynomial is bounded below by \(a_0-\sum_{k\ge1}|a_k|\) everywhere on the tile. Since the interpolation error at a real point is bounded by \(\max |G^{(N)}|/N!\) times the product of distances to all the nodes, it is at most \(10^{26} (2h/0.02)^N=10^{26}4^{-56}\). Exact interval checks establish a strictly positive lower bound after subtracting this error on every tile. The full replay certifies a lower bound strictly above 18/1000 in every tile (the smallest lower endpoint is about 0.0182632). It uses 14,112 fixed Chebyshev nodes plus the branch guards. Several analysts independently reconstructed the analytic steps and replayed exact representative tiles, including the endpoint and near-equality tiles. [Replay the certificate](check.cjs) with `node check.cjs`.

At the required mark \(s<U\), positivity gives \(J_*(r(s),s)<0\), contradicting the zero derivative from exactness. This completes winding one and, with the corrected 4112 winding-two proof (not the invalid 3966 index argument), exact-five rigidity at \(C^2\) arclength regularity. The general odd finite-or-exact theorem 4091 then also implies that a nonround oval under the same successor assumptions has only finitely many five-returns. No statement excludes isolated unequal five-returns or addresses whether all-share maximizers produce a global successor. The optional independent \(k=7\) folded support exclusion is not needed for this proof.

Background: the [half-area problem](https://arxiv.org/abs/1011.6248) was solved by Esposito, Ferone, Kawohl, Nitsch and Trombetti. [Bogosel–Oudet, Longest minimal length partitions](https://ems.press/content/serial-article-files/36673) formulates the general fixed-volume fraction problem, and [Wang–Wang](https://arxiv.org/abs/2104.04954) proves certain geometric cases for symmetric domains and perturbations. Their results are not the present conditional successor statement. Targeted primary-source search on 2026-12-20 did not find a proof of this exact winding-one successor rigidity, but no priority claim is made. The old erroneous 3966 argument is superseded, not resurrected.
