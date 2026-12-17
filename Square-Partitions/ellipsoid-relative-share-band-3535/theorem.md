# A strict relative-isoperimetric comparison for ellipsoids on a share band

17 December 2026. Author freeze v3.

Let \(B\) be the unit ball in \(\mathbb R^3\) and let \(O\) be any nonspherical ellipsoid of the same volume. Write \(I_\Omega(c)=\inf_{|E|=c|\Omega|}P(E;\Omega)\). For
\[
                9/160\le c\le 151/160
\]
one has \(I_O(c)<I_B(c)\) for **every** such ellipsoid. This explicit band covers 88.75 percent of the share interval. In every dimension at least two, there is likewise a nonzero interval about half for all ellipsoids. No full-share claim in higher dimensions is made.

In three dimensions diagonalize the ellipsoid, writing \(O=AB\) with positive diagonal matrix \(A\), determinant one and longest semiaxis \(a>1\) in direction \(x_1\). By complementation use \(c\le1/2\). Parametrize the smaller unit-ball orthogonal cap by \(z=\sin\beta\in(0,1]\), where the radius of its spherical interface is \(R=z/\sqrt{1-z^2}\), the pole is in direction \(x_1\), the axial level of its rim is \(x=\sqrt{1-z^2}\), and the normal angle (centered at the negative \(x_1\) direction) has cosine \(z\) at the rim. The endpoint \(z=1\) represents the equator. The cap is a union of the host-ball cap of height \(1-x\) and an interface-ball spherical cap of height \(R(1-z)\). Integrating circular cross-sections gives, respectively, their shares relative to \(|B|=4\pi/3\) as \((2-3x+x^3)/4\) and \(R^3(2-3z+z^3)/4\). Thus its total share and perimeter are
\[
 c(z)=\frac{2-\sqrt{1-z^2}(2+4z+3z^2)/(1+z)^2}{4},
 \qquad L(z)=2\pi R^2(1-z)=\frac{2\pi z^2}{1+z}.
\]
The limiting formulas at \(z=1\) give \(1/2\) and \(\pi\). By the classical sharp ball-cap classification \(I_B(c(z))=L(z)\). The cap share is strictly increasing (also by the nesting argument in [P]). For \(z_0=11/20\), \(c(z_0)<9/160\): the equivalent inequality \(\sqrt{279}\,4086>71\cdot961\) follows by squaring, with positive difference of squares \(2546123\).

First transport this cap to \(O\), preserving volume. Its relative perimeter is the integral of \(|A^{-T}\nu|\) over the round interface, with the same matrix \(A\). The cosine of the polar angle of an interface normal is uniform on \([z,1]\) under normalized interface area. Its mean squared total transverse component is therefore \(m=(2-z-z^2)/3\), and each transverse coordinate contributes \(m/2\). These formulas extend to the single equatorial normal at \(z=1\). The sum of the inverse squared transverse axes is at most \(a^{-2}+a^4\). More generally, if their logs are \(s_i\) and \(\log a=t\), the nonnegative deficits \(t-s_i\), \(i>1\), sum to \(dt\) in dimension \(d\). The function \(\sum_{i>1}\exp(-2s_i)=a^{-2}\sum_{i>1}\exp(2(t-s_i))\) is convex on this simplex, so its maximum is attained at a vertex (bound a convex combination by the corresponding combination of vertex values). The maximum is \((d-2)a^{-2}+a^{2(d-1)}\), with the oblate axes \(a,\ldots,a,a^{-(d-1)}\). By Cauchy–Schwarz the squared perimeter ratio in dimension three is therefore at most
\[
                 (1-m/2)a^{-2}+(m/2)a^4 .
\]
Set \(a_0=19/15\). For \(1<a\le a_0\) and \(z\ge z_0\) the bound is strictly below one: putting \(s=a^2>1\), the difference from one, multiplied by \(s\), factors as \((s-1)[(m/2)(s^2+s+1)-1]\). Here \(m\le459/1200\), and the numerator of \(2-(459/1200)(a_0^4+a_0^2+1)\) with denominator \(1200\cdot15^4\) is \(1163511>0\).

For \(a>a_0\) use instead a planar section perpendicular to \(x_1\). The unit-ball planar lid at \(x_1=u\in[0,1)\) has share \((2-3u+u^3)/4\), and its section has perimeter \(\pi(1-u^2)/a\) after transport (the product of the two transverse stretches is \(1/a\)). Put \(q=1-u^2\). Equating shares with \(c(z)\) and squaring nonnegative expressions gives
\[
 3q^2+q^3=4-(1-z^2)(2+4z+3z^2)^2/(1+z)^4 .
\]
We claim \(q\le B_z:=2a_0 z^2/(1+z)\). Indeed, multiply
\(3B_z^2+B_z^3-4+(1-z^2)(2+4z+3z^2)^2/(1+z)^4\)
by \(3375(1+z)^4\). The result is
\[
 z^3(-27000-12645z+48960z^2+89477z^3+54872z^4).
\]
At \(z=z_0\) the bracket times \(20^4\) is \(122162692>0\). The bracket is increasing for \(z\ge z_0\), since \(-12645+2\cdot48960z\) is already positive at \(z_0\) and the remaining derivative terms are positive. Strict monotonicity of \(3q^2+q^3\) on nonnegative arguments proves the claimed inequality. Hence this competitor has relative perimeter at most \(\pi B_z/a<L(z)\) when \(a>a_0\), completing the explicit band.

**All dimensions, around half.** Fix \(d\ge2\), fix any \(a_0>1\), and align a sharp orthogonal ball cap with the longest ellipsoid axis. Let \(m\) be its mean squared transverse normal component, which goes to zero as the cap approaches a hemisphere; each transverse coordinate contributes \(w=m/(d-1)\). The convex simplex bound above gives squared perimeter ratio at most \((1-w)/a^2+w a^{2(d-1)}\). With \(s=a^2\), the difference from one multiplied by \(s\) equals \((s-1)[w(1+s+\cdots+s^{d-1})-1]\). Hence it is strictly negative for \(1<a\le a_0\) and all shares sufficiently near half, uniformly in \(a\), because \(w\to0\). For \(a>a_0\), a planar slice perpendicular to the longest axis at the required share has area at most \(|B^{d-1}|/a_0\); the sharp ball profile tends continuously to \(|B^{d-1}|\) as the share tends to half. This proves the stated nonzero interval and also covers exactly half. The all-convex near-half result in the plane and the all-share prolate result [P] are distinct; this argument is restricted to ellipsoids.

**What fails at small shares.** For the oblate ellipsoid \(O_a=\operatorname{diag}(a,a,a^{-2})B\), in this two-competitor method the equatorially aligned ball-cap transport itself need not be short enough at the chord threshold. Indeed \(c(z)\sim z^3/2\) and \(L(z)\sim2\pi z^2\) as \(z\downarrow0\), whereas the planar cap equation gives \(q\asymp\sqrt c\). Thus the chord first reaches \(L(z)\) at \(a_*(z)=\pi q/L(z)\asymp z^{-1/2}\). The transported spherical interface satisfies a lower bound of \(a^2\) times its original integral of \(|\nu_3|\). After normalization by \(L(z)\) this integral tends to a positive constant: the relative normal area converges to the uniform distribution on a hemisphere with equatorial axis. Therefore at, for example, \(a=a_*(z)/2\), for sufficiently small \(z\) the chord costs \(2L(z)\), while even the actual length of the equatorially aligned transported cap (not just its Jensen upper bound) exceeds \(L(z)\). This is an obstruction only to the two selected competitors; the true oblate profile in the remaining share range is not bounded from below by this argument.

- Classical ball cap classification: Burago and Zalgaller, *Geometric Inequalities*, Springer (1988), Theorem 9.26, [monograph](https://doi.org/10.1007/978-3-662-07441-1), credits Burago and Maz'ya.
- [P] *The ball strictly beats every nonround prolate spheroid at every volume share*, [immutable batch 3532](https://github.com/blakestone-x/math/blob/79887f74ef96b61bef033e811df54ccf8b267a00/Square-Partitions/prolate-all-share-relative-isoperimetry-3532/theorem.md), SHA-256 be1404b60bf790293e6221de3db2783665e917bfcf0f65e587cf55ffd0f24552.
- [BO] Bogoşel–Oudet, *Longest minimal length partitions*, Interfaces Free Bound. 24 (2022), 95–135, [journal PDF](https://ems.press/content/serial-article-files/36673?nt=1). The unrestricted convex-domain comparison is not claimed here.
