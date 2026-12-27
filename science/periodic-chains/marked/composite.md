# Composite periods with Fourier zeros

**Supplementary proof draft.** This last extension is less thoroughly audited than the main argument. It uses the untagged, three-stiffness sweep of [Section 7](README.md). The computer-assisted all-word result through 24 in [gap.md](gap.md) is independent.

Use the signed transforms $V_j=(f_j,g_j)$ of Section 7. Assume rational entries and $\operatorname{Im}(g_1\bar f_1)\ne0$. For even $n\ge4$ let $p$ be the least odd prime not dividing $n$. The spectrum as a function of the parameters determines the word up to translation and reversal if
$$
 V_j\ne(0,0)\qquad (2\le j<p).
$$
For powers of two the additional condition is unnecessary. The noncollinearity condition remains. For odd $n$ see Claim 4 in the main argument.

## Mixed data of order three

For even $n$ write $\rho=e^{\pi i/n}$. Section 7 supplies every real triple product with zero or one $g$ on a directed triangle. We claim the same with two or three. We keep integer edge differences throughout, since $g_{j+n}=-g_j$.

Repeat the induction of Section 3 on the triangle $(0,a,j)$ for the coefficient of $\mu^2$. Denote by $Q_i$ the difference for two profiles of the real triple product with $f$ on the $i$th edge and $g$ on the other two. After discarding diagonal and pair terms already known, the residue equation is
$$
 \sum_i Q_i (V+\lambda H_i)\prod_{\ell\ne i} S_\ell=0 .
$$
Here $V$ without a subscript is the scalar from Section 2. For $2a\ne j$ divide by $\prod_\ell S_\ell$ at both specializations. Write $U=-\pi j/(2n)$ and $W=\pi(2a-j)/(2n)$. The three angles of the modes at the positive sign are $2U,2W,-2U$. The $S$ factors are four times the products of the half-angle sines, or four times the products of the cosines at the other sign. The two rows for the coefficient of $V$ are therefore proportional to
$$
 (\sin U,-\sin U,-\sin W),\qquad
 (\cos U,\cos U,\cos W).
$$
The row for $\lambda$ is proportional to $(\cos(U-W),\cos(U+W),\cos 2U)$, since $H_{rs}/S_{rs}=2\cos(\pi(r-s)/n)$. The first two rows are independent in their first two entries. Combining them with multipliers $\sin W,\cos W$ matches the third row there, but ends in $\cos 2W\ne\cos 2U$ since $|W|<|U|<\pi/2$. Hence all differences vanish.

For $2a=j$ choose $t_a=-1$. Then $S_1=S_2\ne0$, $S_3\ne0$, $Q_1=Q_2$ and $H_1=H_2\ne H_3$. The two coefficients again suffice. For $\mu^3$ a single specialization with all $S_i\ne0$ suffices. The terms for smaller triangles vanish identically as functions of the phase after each induction step. Cases of a zero difference follow from the first two orders. This proves the mixed claim.

## Recovering phases

Reflect the comparison word to align $g_1/f_1$ using the known real part and modulus. Since that ratio is nonreal, the two real projections with initial factors $f_1$ and $g_1$ give each complex number $f_1 V_j^{(s)}\overline{V_{j+1}^{(t)}}$ for either component at either index. Write $r=f'_1/f_1$ for the unit-modulus ratio between profiles. Inductively $V'_j=r^jV_j$ through $p$, using any nonzero component at each preceding step. The prime $p$ is at most $n-1$ because $n-1$ has an odd prime factor. By rationality $f_p$ is the nonzero cyclotomic conjugate $\sigma_p f_1$. Therefore $\sigma_p r=r^p$. Iterating this finite-order automorphism makes $r$ a root of unity. Since $r\in\mathbb Q(\zeta_n)$ and $n$ is even, its order divides $n$ by the cyclotomic degree comparison in Section 4.

Shift to align the first mode. Conjugacy, using odd unit lifts modulo $2n$, aligns both components and supplies noncollinearity at every unit frequency. Real projections at a unit frequency $a$ determine the components at $a+b$ whenever $V_b$ is already known and nonzero. Every even frequency is a sum of two units. Choose $a$ odd and avoid zero and the target modulo each odd prime divisor, then use the Chinese remainder theorem. Every odd frequency is a unit plus a residue of greatest common divisor two with $n$. For this, also require the difference to be 2 modulo 4 when $4\mid n$. At every residue of greatest common divisor two, nonvanishing follows from $V_2\ne0$ by conjugacy up to the known signs. This recovers all remaining modes.

## Powers of two with $V_2=0$

Now $p=3$. At $w=-e^{-3\pi i/n}$, the cosine values satisfy $c_0=c_3$ and $c_1=c_2$, with the two values distinct and neither shared elsewhere. In $R_4$, multiply by $\prod_{r=0}^3 L_{rr}$ before taking $x=c_0,y=c_1$ at this phase. Only the minor on these four rows survives. Its two chords vanish because $V_2=0$. The only unknown contributions are the two orientations of the four-cycle, since every triangle uses a chord.

The pure mass coefficient gives $\operatorname{Re}(\bar f_1^3 f_3)$. In the linear-$\mu$ coefficient divide by the product of the four $V+\lambda H_e$ and separate the distinct poles in $V$. In the first three positions the unknown real part is the same $\operatorname{Re}(\bar g_1\bar f_1^2 f_3)$, weighted by $S_e$. The closing edge has a second unknown. All four $S_e$ are positive since the four mode angles are in $(0,2\pi)$. The middle and closing values satisfy $H_{12}\ne H_{30}$ because their difference is $4(\cos(\pi/n)-\cos(3\pi/n))(1+\cos(\pi/n)+\cos(3\pi/n))>0$. Thus the pole of the middle edge recovers the first unknown with a nonzero weight. These two projections determine $\bar f_1^3 f_3$ and yield $\sigma_3 r=r^3$. The previous alignment recovers all units and all even frequencies. For powers of two all odd frequencies are already units.

## Scope check

At length 18, support.py verifies the sufficient conditions by integer reduction modulo the cyclotomic polynomial $\Phi_{36}(x)=x^{12}-x^6+1$. Of 7,685 unmarked classes, 4,857 satisfy the older noncollinearity plus full support condition. The new sufficient condition covers 6,283, including both words in four of the six challenge pairs. The count tests the hypotheses only. The general all-period unmarked question remains open in this work.

