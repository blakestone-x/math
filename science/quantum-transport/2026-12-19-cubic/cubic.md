# The sharp cubic filter, including asymmetric profiles

**Proposed theorem.** With the scalar mass-to-spread convention of the [fixed-order switch result](../2026-12-19-resonances/exact-switch.md),

$$
 R_3=\frac{\pi}{2\sqrt3}=0.906899682\ldots
$$

Every maximizer is a translate and positive horizontal rescaling of

$$
 W(y)=\frac{4}{(y^3-y)^2+4}.
$$

In particular the sharp reciprocal switch power coefficient at determinant budget six or seven is $\pi K_*/\sqrt3$. This solves an optimization over real rational probabilities of degrees at most six with no symmetry assumed. The limiting efficiency is Carnot and the power itself vanishes.

## One upper pole of a polynomial ratio

By the [structure theorem](structure.md), at a maximum $W=A^2/(A^2+B^2)$ where $B$ is monic cubic, $A$ is real of degree at most one, and the pair is coprime. Write $C=B+iA$. It has no real root and the sum of the imaginary parts of its roots is zero. Conjugate its coefficients if necessary, so it has exactly one root in the upper half-plane. Real translation and positive dilation of the argument, followed by monic normalization, put this root at $i$. Thus

$$
 C(y)=(y-i)U(y),\qquad
 U(y)=y^2+cy+d+i(y+a+c),\qquad
 A(y)=ay-d .
$$

Both roots of $U$ lie below the axis. In particular

$$
 k=-d-ac-a^2>0.
$$

Indeed the argument of each monic linear factor of $U$ on the real axis decreases from $\pi$ to zero. The product passes through the negative real axis at $y=-a-c$, where its value is $-k$.

## Three moments by a single residue

Let $m_j=\int y^j W(y)\,dy/\pi$, $u=k+a^2$, $v=2c+a$, $L=2-d$, $D=L^2+v^2$. Then

$$
 m_0=\frac{2(d^2+2k+a^2)}{D},\qquad
 m_1=a+\frac{2(dv-aL)}D,\qquad m_2=u-m_0.
$$

For a direct derivation, $W=\mathrm{Re}(iA/C)$ on the real line. Close $y^j A/C$ on a large upper semicircle. The sole residue is $i^j A(i)/U(i)$, where $U(i)=-L+iv$. At infinity $A/C=a/y^2+u/y^3+O(y^{-4})$. The $1/y$ term of $y^j A/C$ adds respectively $0,a,u$ to $m_j$ after the arc is subtracted and the real part taken. For $j=2$ the constant term contributes only an imaginary quantity after multiplication by $i$. Thus the other contribution is $-2\mathrm{Re}(i^j A(i)/U(i))$.

Put $t=a^2$, $r=d^2+t>0$. Expansion gives

$$
 m_0m_2-m_1^2=\frac{r(t+2k)}D,\qquad
 \frac{12R^2}{\pi^2}=\frac{m_0^4}{m_0m_2-m_1^2}
 =\frac{16(r+2k)^4}{D^3 r(t+2k)}. \tag{1}
$$

## A sharp bound with a strict cost for asymmetry

If $t=0$ then $d=-k$ and $D=(k+2)^2+4c^2$. The right side of (1) is at most $8k/(k+2)^2\le1$. Equality requires $c=0$ and $k=2$, giving the displayed filter.

If $t>0$ then

$$
 D=r+4+4k+\frac{4(d+k)^2}{t}
   =\frac{(r+2k)^2}{r}+\frac{4(r+dk)^2}{tr}.
$$

Write $x=r/(2k)$, $b=t/(2k)$, $z=\sqrt{k/2}$ and $w=-d/\sqrt{2k}$, so $w^2=x-b$. Define

$$
 Z=\frac{x/z-w}{(x+1)\sqrt b},\qquad
 s=\sqrt{\frac b{1+b}} .
$$

The last expression for $D$ is $(r+2k)^2(1+Z^2)/r$. Taking the square root of (1) gives

$$
 \frac{\sqrt{12}R}{\pi}=\frac{2x}{z(x+1)\sqrt{1+b}}\,(1+Z^2)^{-3/2}.
$$

Since $x+1=w^2+b+1\ge 2w\sqrt{1+b}$, the prefactor satisfies

$$
 \frac{2w}{(x+1)\sqrt{1+b}}+2sZ
 \ \le\ 1-s^2+2sZ=1+Z^2-(s-Z)^2
 \ <\ (1+Z^2)^{3/2}.
$$

For the last strict inequality, if $Z=0$ use $s>0$. This excludes every case with nonconstant $A$. The equality filter has $m_0=1$, $m_1=0$, $m_2=1$, completing the proof.
