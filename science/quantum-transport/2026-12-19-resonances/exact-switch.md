# The exact fixed-order switch coefficient

In the notation of *How many resonances does an efficient switch need?*, for every integer $d\ge4$ one has
$$
 \lim_{\delta\downarrow0}\frac{P_d(\delta)}{2K_*\delta^2}
 =R_{\lfloor d/2\rfloor}.
$$
The scaled upper bound in that paper applies unchanged. Here is a lower bound covering every scalar candidate, including asymmetric spectra.

Fix $n=\lfloor d/2\rfloor$ and write a reduced candidate as $W=N/D$ with $D>0$ on the line. Define $a^\#(z)=\overline{a(\bar z)}$ for a polynomial $a$. The nonnegative real polynomials $N,D-N,D$ all have degree at most $2n$. Factoring their real zeros with half multiplicity and choosing one root of each conjugate pair with multiplicity yields
$$
 N=aa^\#,\qquad D-N=bb^\#,\qquad D=\Delta\Delta^\#.
$$
Here the polynomial $\Delta(z)$ is chosen with all roots below the real axis and has degree at most $n$. The degrees of $a,b$ do not exceed $\deg\Delta$. In mode order $(H,B)\mid(C,A)$ use
$$
 T(z)=\frac1{\Delta(z)}
 \begin{pmatrix}a(z)&b(z)\\-b^\#(z)&a^\#(z)\end{pmatrix},
 \qquad S=\begin{pmatrix}0&T\\ T^t&0\end{pmatrix}.
$$
This is a symmetric switch with the required power transmissions $W$ on $HC,AB$ and $1-W$ on $HA,CB$. It is unitary on the line and analytic above. It is contractive there by the maximum principle for scalar matrix elements between unit vectors, since it also has a unitary limit at infinity. Its determinant is $(\Delta^\#/\Delta)^2$, of degree at most $2n$.

Write $\mu,\sigma$ for the mean and standard deviation under $W/\int W$. At maximizing bias use the argument
$$
 x=\mu+\frac{\sigma}{s}\left(\frac{E-U}{\lambda}-b_0\right),
 \qquad b_0=3/4,\quad 0<s<\sqrt3/4.
$$
The affine change has positive slope and preserves the pole count. In $y=(E-U)/\lambda$ the profile has mass $m_0=2\sqrt3 sR(W)$, mean $b_0$ and variance $s^2$. The exact probe contraction of the order paper depends only on the finite area and first absolute moment. It applies here without evenness. With probes displaced by $O(\lambda^2)$, the scaled occupation differences on the two active edges are bounded by a constant times $1+|y|$ and converge to $k y$ after division by $\lambda$, where $k=g w(v)$. The entropy factors there, after division by $g\lambda$ in logit units, converge to $y$ with the same linear bound. Complementary contacts contribute only $O(\lambda^4)$ entropy by smoothness near the leads and exponential Fermi tails. Dominated convergence using the finite second moment gives
$$
 \frac{I}{2k\lambda^2}\longrightarrow m_0b_0,\qquad
 \frac{D_{\rm hot}}{2k\lambda^3}\longrightarrow m_0(b_0^2+s^2),
 \qquad D_{\rm hot}=Q_{\rm hot}-UI.
$$
Since $b_0^2+s^2<b_0$, the targets are feasible for all sufficiently small deficits. Sending $s\uparrow\sqrt3/4$ and taking the supremum over $W$ proves the claim. A maximizing scalar rational function need not be assumed to exist.

The tight equivalence at fixed order uses the full symmetric switch class. Restricting to two commuting permutation matrices with real polynomial numerators would need a separate argument for realizing a general scalar profile.
