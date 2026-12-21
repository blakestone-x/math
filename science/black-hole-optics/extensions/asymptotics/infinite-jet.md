# Matching tails, arbitrarily high orders, and uniqueness from an interval at zero

The [finite-order counterexamples](jets.md) leave a distinction between agreeing through each prescribed finite order and a single pair agreeing through every order. The distinction is real. For exact data on an interval reaching zero, all-order agreement in the potentials suffices even when the ends never coincide exactly.

## Statement

Use the static spherical test-field hypotheses in [the common-end note](further.md), except that the two ends need not coincide. Each end separately has positive finite ADM mass and satisfies the radial energy hypotheses there. Use the same angular number and field for the two candidates. Align the origins of the tortoise coordinates, and write $q_1,q_2$ for the two resulting mode potentials. Assume for some $X\ge 1$ that

$$
 \int_X^\infty (1+x)^n |q_1(x)-q_2(x)|\,dx<\infty
 \qquad\text{for every integer }n\ge0 .
$$

If the two transmission probabilities agree for $0<k<\epsilon$, then $q_1=q_2$ on the entire line. If the tail difference instead has a finite exponential moment $\int_X^\infty e^{ax}|q_1-q_2|\,dx<\infty$ for some $a>0$, equality along any positive sequence converging to zero suffices.

Apply these statements separately to one Maxwell and one minimally coupled massless scalar mode, using the same relative translation in both comparisons. Then the full exterior metrics coincide. In particular, a common differentiable asymptotic expansion of the metric to every order in inverse areal radius suffices for the interval version, provided all differences and their first areal derivatives decay faster than every power. To see this, integrate the difference of $dx/dr$ from infinity, choosing the additive constant to cancel the limiting difference. The two radii at fixed $x$ then differ faster than every power. The formulas for the Maxwell and scalar potentials involve only first areal derivatives of the metric. For this geometric implication take ordinary differentiable asymptotic flatness with polynomial bounds through two derivatives, so evaluation at the slightly different radii preserves the rapid decay.

The proof below does not settle the case of arbitrary sequences for a merely rapidly decreasing difference.

## A relative transfer matrix

Let $U_i(x,k)$ be the two-by-two fundamental matrix for the Cauchy vector $(f,f')^{\mathsf T}$ under $-f''+q_i f=k^2 f$, equal to the identity at $X$. Its determinant is one. It is even and entire in $k$ for each finite $x$. On a fixed bounded set of complex frequencies there are constants $C,p$ with

$$
 \|U_i(x,k)\|+\|U_i(x,k)^{-1}\|
 \le C(1+x)^p e^{|\operatorname{Im} k|(x-X)},\qquad x\ge X.
$$

Indeed, the free sine kernel has modulus bounded by $(x-t)e^{|\operatorname{Im} k|(x-t)}$. Divide the integral equation for each solution by $(1+x)e^{|\operatorname{Im} k|(x-X)}$ and apply Gronwall with weight $(1+t)|q_i(t)|$. Its integral to $x$ is $O(\log(2+x))$ by the centrifugal tail and integrable matter remainder established in the common-end note. Differentiating the integral in $x$ bounds the derivative with a polynomial loss at most. The inverse matrix estimate follows by determinant one. On the real axis, Cauchy estimates on disks of radius $1/(1+x)$ give polynomial bounds on each fixed frequency derivative.

Consequently

$$
 C(k)=\lim_{x\to\infty} U_1(x,k)^{-1}U_2(x,k)
 = I+\int_X^\infty U_1(t,k)^{-1}
 \begin{pmatrix}0&0\\q_2(t)-q_1(t)&0\end{pmatrix}
 U_2(t,k)\,dt
$$

is real, even and smooth for real $k$ near zero, with determinant one. When the difference has an exponential moment it is holomorphic in a neighborhood of zero.

Write $v_{\pm,i}(k)$ for the Cauchy vectors of the two Jost solutions at $X$, normalized by $f_{\pm,i}\sim e^{\pm ikx}$ at their respective infinities. For real $k\ne0$,

$$
 C(k)v_{+,2}(k)=v_{+,1}(k).
$$

For such a fixed $k$ the matrices and inverses are bounded as $x\to\infty$, by the same integral estimate using $1/|k|$ in place of $x-t$ and $q_i\in L^1$. The two propagated right vectors differ by $o(1)$ there. This proves the identity.

A useful threshold fact is that $(-ik)^\ell v_{+,i}(k)$ extends continuously to zero from the closed upper half-plane with a real nonzero limit. The last reduced tail in the common-end note has an absolute first moment, so its right Volterra kernel and derivative at $X$ are dominated uniformly for $\operatorname{Im}k\ge0$ near zero. Each inverse Darboux operation on the Cauchy vector, after multiplying by $-ik$, is a matrix polynomial in $k^2$ with nonzero action on the preceding zero vector as shown by the zero-solution asymptotics in that note. This proves the fact. Denote the limits by $g_i$. In particular $C(0)g_2=g_1$. Absence of a globally bounded zero solution implies $\det(v_{-,i}(0),g_i)\ne0$.

## What the transmission probabilities recover at threshold

In the first equation keep the left vector $p_1=v_{-,1}$, and in the second use the transported vector $p_2=Cv_{-,2}$. Both are now paired with the same right vector $v_{+,1}$. Their currents and Wronskians are preserved by the real matrix of determinant one. Move $X$ to the right if necessary so that the first component of each $p_i(0)$ is nonzero. Indeed the transported zero vector is independent of $g_1$ and therefore has a growing component for the first equation. Changing $X$ propagates that vector by the first fundamental matrix, directly from the definition of the relative transfer.

With $s=k^2$, put $B_i=|(p_i)_1|^2$ and $d_i=\operatorname{Re}((p_i)_2/(p_i)_1)$. These are smooth even functions of real $k$ with Taylor expansions to every finite order in $s$. The actual imaginary part of the ratio is $-k/B_i$. Write $u+iv$ for the logarithmic derivative of $v_{+,1}$, which has the nonzero real logarithmic term established in the common-end note. Equal transmission gives, on the prescribed frequency set,

$$
 H_1=H_2,\qquad H_i=B_i[(u-d_i)^2+v^2]+s/B_i.
$$

Every Taylor coefficient at zero of $B_1-B_2$ and $d_1-d_2$ vanishes. Otherwise there is a first differing order $s^N$. Regard $H_i$ as a function of $k$ and independent variables $U,V$ replacing $u,v^2$. Divide $H_1-H_2$ by $k^{2N}$. The quotient is smooth and even, by finite-order Taylor division. Its $U$ derivative at $(0,u(0),0)$ is nonzero by the two algebraic cases in the common-end proof. The smooth implicit function theorem yields $u=G(k,v^2)$ along the sequence near zero, with $G$ smooth and even in $k$. Taylor expansion through order $2\ell+2$ and $v^2=O(k^{4\ell+2})$ contradict the nonzero $k^{2\ell+2}\log(k_*/k)$ term. This uses no analyticity of the relative transfer.

For exponentially decreasing differences the functions are analytic. Their matching Taylor coefficients imply equality on an interval about zero and hence equality of the transmission probabilities throughout that interval. We can now use an interval in both cases.

Let $R_{R,i}$ and $R_{L,i}$ denote the complex reflection amplitudes for incidence from the right and left respectively, and let $T_i$ be transmission. Right reflection is

$$
 R_{R,i}=-\frac{\det(p_i,\overline{v_{+,1}})}{\det(p_i,v_{+,1})}.
$$

Dividing $p_i$ by its first component leaves only the ratio $d_i-ik/B_i$, whose two values differ by a function flat at zero. The scaled right vectors are bounded and the scaled denominators stay away from zero by nonresonance. Consequently $R_{R,1}-R_{R,2}=O(k^n)$ for every $n$ as $k\downarrow0$.

## From infinite-order contact to full scattering data

A flat difference need not vanish on an interval. The next argument uses equality of the transmission **probabilities throughout an interval reaching zero**.

On the real axis, unitarity gives

$$
 H_i^*(k)=\frac{R_{L,i}(k)}{T_i(k)^2}
          =-\frac{\overline{R_{R,i}(k)}}{|T_i(k)|^2}.
$$

Here the star is a label. To avoid any appeal to analyticity of the right reflection coefficient, observe that $H_i^*$ extends holomorphically to a strip $0<\operatorname{Im}k<\eta$. In fact

$$
 H_i^*(k)=-
 \frac{\det(v_{-,i}(-k),v_{+,i}(k))\,
       \det(v_{-,i}(k),v_{+,i}(k))}{(2ik)^2}.
$$

The left vectors are analytic on a symmetric strip by exponential horizon decay, and the right vectors are holomorphic in the upper half-plane and continuous to the nonzero real axis. By the scaled threshold fact above, $k^{2\ell+2}H_i^*(k)$ has a finite nonzero limit at zero from the closed upper half-plane.

Thus $H_1^*/H_2^*$ is holomorphic on a small upper half-disk and continuous and nonvanishing on its closure. On the real diameter its modulus is one by equal transmission probabilities and unitarity, including the negative half by conjugation and the origin by continuity. On the positive half it is $1+O(k^n)$ for every $n$, by the right-reflection estimate and $|R_{R,i}|\to1$. Schwarz reflection by the reciprocal conjugate extends this quotient across the diameter, including zero. Its Taylor series is identically one. The identity theorem now gives $H_1^*=H_2^*$ throughout the upper strip, hence on the whole nonzero real axis.

Since $|H_i^*|=|R_{L,i}|/(1-|R_{L,i}|^2)$ and the scalar function on the right is strictly increasing, the transmission probabilities agree globally. The full complex transmission amplitudes agree too. To see this directly, set $a_i=1/T_i=\det(v_{-,i},v_{+,i})/(2ik)$. They have no zeros in the upper half-plane because both real operators are nonnegative by the scalar factorization and positivity of the Maxwell potential. The quotients $a_1/a_2$ and $a_2/a_1$ have finite nonzero limits at zero by the scaled threshold fact. They have unit modulus on the real axis and tend uniformly to one at large $|k|$ in the closed upper half-plane. The last assertion follows from the normalized Jost Volterra equations with the kernel bounded by $1/|k|$, and the bounded derivative corrections at $X$. The maximum principle applied to both quotients gives constant unit modulus, hence the quotient equals one. The identity for $H_i^*$ recovers identical $R_L$.

## Recovering the potential with only a left first moment

For completeness, the following Hardy-space step avoids assuming a first moment of the original centrifugal tail at infinity. At any fixed $x$ set $m_{\pm,i}=e^{\mp ikx}f_{\pm,i}(x,k)$. Both $m_{-,i}-1$ and $T_i m_{+,i}-1$ belong to the Hardy space $H^2$ of the upper half-plane. Indeed they are holomorphic there and continuous and bounded on compact subsets of its closure, including zero. For the second function this follows since $T_i=O(|k|^{\ell+1})$ and $m_{+,i}=O(|k|^{-\ell})$ near zero. The estimates extend to any fixed $x$ by finite-interval propagation. At large frequency the two functions are uniformly $O(1/|k|)$, so their squared norms on horizontal lines are bounded.

For real $k\ne0$ the scattering identity is

$$
 T_i m_{+,i}-1=\overline{m_{-,i}}-1+
                R_L(k)e^{-2ikx}m_{-,i}.
$$

Put $d=m_{-,1}-m_{-,2}$. Subtract the identities and project in $L^2(\mathbb R)$ onto the lower Hardy space, the orthogonal complement of the upper Hardy space. Since $\overline d$ belongs to the lower space, this gives

$$
 \|\overline d\|_2\le\|R_Ld\|_2<\|d\|_2
$$

unless $d=0$, because $|R_L|<1$ almost everywhere. The left Jost solutions agree at each fixed $x$, hence at every nonzero real frequency by continuity. Their nonzero conserved current prevents a zero at any real $x$ at such a frequency. The differential equation identifies the potentials.

Finally the Maxwell comparison gives the common $J$, and scalar comparison gives the common $R''/R$. Two solutions $R$ bounded and positive at the horizon are proportional there and on the full line, since their Wronskian tends to zero at the horizon. The normalization $R(x)/x\to1$ at the other end fixes the factor. This proves the metric assertion.
