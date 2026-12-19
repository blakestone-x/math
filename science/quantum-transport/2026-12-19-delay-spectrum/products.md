# Exact finite-order delay identities

Use the [canonical switch](../2026-12-19-delay/delay.md) at order $n\ge2$ and write
$$
 D=P^2+Q^2=\Delta\Delta^\#,\quad B=x^2-1,\quad
 \lambda=e^{i(n-1)\pi/2},\quad
 e^{it}=\lambda\Delta^\#/\Delta,\quad
 e^{i\gamma}=\frac{P+iQ}{P-iQ}.
$$
Take continuous phases with $t(1)=0$ and $0<\gamma(1)<\pi/2$ by the [strict disk result](../2026-12-19-geometry/disk.md). The [height identity](../2026-12-19-elliptic/height.md) is $\kappa\sin t=B\sin\gamma$. Put $u_\pm=A_\pm=(P\pm iQ)/\Delta$. Their scalar all-pass delays $d_\pm=-i u_\pm'/u_\pm=(t'\pm\gamma')/2$ are the four canonical proper delays, each listed twice. The eigenchannel signs of the transmission block itself can include an immaterial constant minus sign.

## Uniqueness of the minimal peak

One can strengthen the trace comparison in section 2 of the canonical switch paper. Any nonconstant diagonal inner factor in the implementation **strictly increases the largest proper delay at every finite energy**. In particular equality of the largest delay at a single point or of its global peak forces constant phase factors. To see this, write $S=D_0 S_0 D_0$ as in that proof. Then
$$
 D_0\mathcal Q_S D_0^\dagger
 =\mathcal Q_{S_0}+S_0^\dagger\mathcal Q_{D_0} S_0+\mathcal Q_{D_0}.
 \tag{1}
$$
In each affected block, either unit vector $(1,\pm1)/\sqrt2$ sees exactly half the block's additional trace since the canonical block preserves those directions up to phase. That additional trace is strictly positive at all finite energies for a nonconstant factor. Either block of the canonical delay has the same largest eigenvalue, and the variational principle therefore increases it strictly. A positive canonical peak is attained at a finite energy since the rational delays decay at infinity.

This argument also works if reciprocity is imposed only on probabilities. Factor the two off-diagonal blocks independently to write $S=L_0 S_0 R_0$ with diagonal all-pass matrices. In (1) replace the conjugating matrix by $R_0$ and the two added delays by $\mathcal Q_{L_0}$ inside the middle term and $\mathcal Q_{R_0}$ at the end. Both corrections remain positive semidefinite. A nonconstant phase factor affects at least one block, which suffices for strictness.

## Product and integral formulas

For every $n\ge2$ the following identities hold on the real line, using removable limits at $\pm1$,
$$
 \boxed{\displaystyle (x^2-1)d_+(x)d_-(x)=x\frac{D'(x)}{D(x)}-2n.}
 \tag{2}
$$
Moreover for the $n$ upper roots $z_j$ of $\Delta^\#$, counting both sides of the imaginary axis,
$$
 \begin{aligned}
 \sum_{j=1}^n\frac1{1-z_j^2}&=n,\\
 \int_{\mathbb R} d_+d_-\,dx
 &=\pi t'(1)=\frac{2\pi}{\kappa}\sin\gamma(1),\\
 \int_{\mathbb R}(1-x^2)d_+d_-\,dx&=2\pi\sum_{j=1}^n\operatorname{Im} z_j .
 \end{aligned}
 \tag{3}
$$
In particular the product density has a finite positive mass and its normalized variance is strictly below one. Since $d_+d_-=\sqrt{\det\mathcal Q_{S_0}}$, the second line also gives a sharp lower bound on $\int\sqrt{\det\mathcal Q_S}$ for the whole class by (1).

To see this, all upper roots are simple by the [pole index](../2026-12-19-geometry/pole-map.md), and each belongs to exactly one scalar channel, since $P,Q$ have no common zeros. The spectral identity reads
$$
 \kappa\left(\lambda u_+^2 u_-^2-\lambda^{-1}\right)
 =B(u_+^2-u_-^2).
$$
At any upper zero $z_j$ of one channel the other channel $u$ is finite and nonzero. Differentiating the identity there gives $2u'/u=-B'/B$. Thus the nonvanishing channel has delay $i z_j/(z_j^2-1)$ at this complex argument. The other channel's delay has residue $-i$. Their product has residue $z_j/(z_j^2-1)$. The residues at lower poles follow by conjugation. This also rules out either channel being constant.

Both sides of (2) are rational, have the same simple-pole residues and vanish at infinity, proving (2). At $x=1$ this gives $D'(1)/D(1)=2n$. Reflection symmetry $z_j\mapsto-\bar z_j$ and $D=\Delta\Delta^\#$ then give the first line of (3), since
$$
 \sum_j\frac1{1-z_j^2}
 =\operatorname{Re}\sum_j\frac1{1-z_j}.
$$
Closing the contour above gives the remaining two lines. Indeed $\sum_j z_j/(z_j^2-1)=-i t'(1)/2$, $\sum_j z_j=i\sum_j\operatorname{Im}z_j$ and $d_+d_-=O(x^{-4})$. At the endpoint $\kappa t'(1)=2\sin\gamma(1)$ by the phase identity. In comparison $\int\operatorname{tr}\mathcal Q_{S_0}=4\pi n$ by the winding of $T$.

Two further special values follow without summing the poles. At the origin $d_+(0)d_-(0)=2n$ by (2). If $n$ is even, $\gamma'(0)=0$ by parity. If $n$ is odd, $P(0)=0$ and $\sin t(0)=0$, so $|\gamma'(0)|=\kappa t'(0)$ by differentiating the phase identity. The unordered pair of delays at zero is therefore
$$
 \begin{cases}
 \sqrt{2n},\ \sqrt{2n},& n\text{ even},\\
 \sqrt{2n}\sqrt{(1+\kappa)/(1-\kappa)},\,
 \sqrt{2n}\sqrt{(1-\kappa)/(1+\kappa)},& n\text{ odd}.
 \end{cases}
$$
At the edge the [power residue formula](../2026-12-19-elliptic/alternative.md) gives $\gamma'(1)=-4R_n/(\pi\kappa)$ exactly. Thus
$$
 \kappa d_\pm(1)=\sin\gamma(1)\mp2R_n/\pi.
$$
The true maxima occur slightly inward at high orders, as quantified in the [peak analysis](peaks.md).
