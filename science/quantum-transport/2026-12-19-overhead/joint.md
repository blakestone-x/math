# A squared-logarithmic pole budget with inverse-square delay loss

This note strengthens [the alternating-channel construction](staggered.md). In the [standardized delay model](../2026-12-19-delay/README.md), there are causal rational switches at standardized peak delay at most $D$ such that, simultaneously,
$$
 \boxed{\quad d_{\rm det}=O(\log^2 D),\qquad
 \limsup_{D\to\infty} D^2(1-R)<2.2466.\quad}
$$
Here $d_{\rm det}$ counts determinant poles with multiplicities. The two exponents thus attain their separate optimal orders, using the existing fixed-order bound and the speed lower bound for delay. This argument supplies no small prefactor for pole count. In particular it does not assert that the optimal leading constants in the two budgets are simultaneously attainable.

The idea is to replace the quadratic sequence of half-widths by an even entire function growing like $j^2\exp(\gamma\sqrt j)$. Alternating signs suppress the truncation error exponentially in the square root of the number of poles. Control of the far tail on the energy line is essential since a uniform bound alone does not control the second moment.

## 1. A faster sequence with a uniform edge estimate

Take $0<\gamma\le10^{-3}$, write $c=\pi^2/4$ and put
$$
 H(w)=\tfrac12(\cosh w+\cos w),\qquad
 Y_\gamma(z)=c z^2 H(\gamma\sqrt z)
 = c z^2 \sum_{m\ge0}\frac{\gamma^{4m}z^{2m}}{(4m)!}.
$$
This is even and entire in $z$. Use $v_j=Y_\gamma(j)+d_j$ with exactly the 20 edits of the preceding construction. They remain positive and increasing since $Y_\gamma(t)-ct^2$ increases for positive $t$. Let $F_\gamma,E_\gamma,C_\gamma$ denote the corresponding functions and peak coefficient of that construction. We also allow $\gamma=0$ for comparison, in which case the formulas recover its edited instance. We claim
$$
 F_\gamma(q)=\pi/4+O(q^{-3})\qquad(q\to+\infty)
 \tag{1}
$$
uniformly for $0\le\gamma\le10^{-3}$.

First omit the 20 edits. For large $q$ let $L=\log q$ and take
$$
 f(z)=\pi/2-\arctan(Y_\gamma(z)/q).
$$
We verify this defines an analytic function in the closed strip $|\operatorname{Im}z|\le2L$, using the branch real at real arguments. If $|\operatorname{Re}z|\le L^2$, then $|Y_\gamma(z)|\le c|z|^2\exp(\gamma\sqrt{|z|})< q/2$ for all sufficiently large $q$, uniformly. Thus $f$ is bounded in this region.

If $x=\operatorname{Re}z\ge L^2$, put $w=\gamma\sqrt z=u+iv$ with $u\ge0$. Then $|v|\le\gamma |\operatorname{Im}z|/(2\sqrt x)\le10^{-3}$. We have $H(u)\ge\cosh u/4$ by considering $\cosh u\ge2$ and $\cosh u<2$ separately. Also $|H'(u+it)|\le2\cosh u$ for $|t|\le1$. Consequently $|H(w)/H(u)-1|\le8|v|$. As $|\arg z|\le2/L$, the number $Y_\gamma(z)$ lies in $|\arg Y_\gamma|<\pi/4$ for large $q$, with $|Y_\gamma(z)|\ge c_0 x^2$ for an absolute $c_0>0$. Evenness handles negative $x$. On this sector $|f(z)|\le K\min(1,q/x^2)$ by the reciprocal arctangent identity and boundedness on compact subsectors. The two regions both avoid the branch cuts at $\pm i[1,\infty)$ in the argument of arctangent. In particular the integral of $|f|$ on each horizontal boundary is $O(\sqrt q)$ uniformly.

Integrate $\pi f(z)/\sin(\pi z)$ on the strip rectangle with vertical sides at half-integers, and let those sides tend to infinity using the preceding decay. Residues at the integers give
$$
 \left|\sum_{j\in\mathbb Z}(-1)^j f(j)\right|
 \le K\sqrt q\,e^{-2\pi L}.
$$
The sum equals $\pi/2$ minus twice the unedited $F_\gamma(q)$. For the finite edits, the same cancellation $\sum_j(-1)^{j+1}d_j=0$ as in the preceding proof leaves $O(q^{-3})$ with uniform constant because all edited indices are bounded. This proves (1).

By the majorant $1/v_j\le K/j^2$ there is pointwise convergence of $F_\gamma$ and convergence of $C_\gamma$ to the original edited instance as $\gamma\downarrow0$. Estimate (1) gives $E_\gamma(q)\le K(1+q)^{-6}$. Dominated convergence therefore gives
$$
 \lim_{\gamma\downarrow0}6 C_\gamma^2\int_0^\infty q E_\gamma(q)\,dq
 = 6 C_0^2\int_0^\infty q E_0(q)\,dq<2.2466.
 \tag{2}
$$
Fix a sufficiently small positive $\gamma$ so the strict bound holds. Constants from here on may depend on it.

## 2. A finite taper

For $r\to\infty$ take
$$
 N=\left\lceil(2\log r/\gamma)^2\right\rceil,\qquad
 \delta=1/10,\qquad k=\left\lfloor\delta\sqrt N/2\right\rfloor.
$$
Use the same two all-pass channels and angles $\phi_r,\psi_r$ as in the preceding proof, with the new $v_j$ and with $F$ replaced by $F_\gamma$. For the centers take $a_j=A(j)$ where $A(s)$ is one up to $N$, zero from $2N$ on, and on $[N,2N]$ equals
$$
 A(s)=\frac{\int_{(s-N)/N}^1 t^k(1-t)^k\,dt}{\int_0^1 t^k(1-t)^k\,dt}.
$$
This extension is $C^k$. The determinant count is $4(2N-1)=O_\gamma(\log^2 r)$. We prove
$$
 \sup_{x\in\mathbb R}|\phi_r(x)-\psi_r(x)|=O(r^{-50}).
 \tag{3}
$$

As before, set $g(s)=0$ for $s\le N$, and for $s>N$ put
$$
 g(s)=-r\int_{A(s)\le |u|\le1}
 \frac{Y_\gamma(s)}{Y_\gamma(s)^2+r^2(x-u)^2}\,du.
$$
The signed sum of $g(j)$ is $\psi_r-\phi_r$ once $N>20$. On each of the two pieces $N<s<2N$ and $s>2N$, take the analytic extension of that piece to the complex disk $|z-s|\le\delta\sqrt s$. The following bounds justify this extension even if the disk extends beyond the piece.

* $Y_\gamma(z)$ lies in the sector $|\arg Y_\gamma|<\pi/4$ and $|Y_\gamma(z)|\ge c_1 s^2 e^{\gamma\sqrt s}$ with a fixed $c_1>0$. In fact $|\sqrt z-\sqrt s|\le\delta$ using the principal root. Apply the estimate for $H$ from Section 1 and $\operatorname{Re}(\gamma\sqrt z)\ge\gamma\sqrt s-\gamma\delta$. The argument of $z^2$ tends uniformly to zero.
* The polynomial extending the middle piece of $A$ is bounded in absolute value by a constant independent of $r,s$. In the variable $t=(z-N)/N$ the distance to its real center in $[0,1]$ is at most $\rho=\delta\sqrt{2/N}$. On this disk $|t(1-t)|\le 1/4+2\rho$. The normalizing reciprocal is $(2k+1)\binom{2k}{k}\le(2k+1)4^k$. Therefore the derivative in $t$ is bounded by $(2k+1)e^{8k\rho}$. Multiply by $\rho$ and use $k\rho=O(1)$ to bound the change from the real center. The other piece of $A$ extends as the constant zero.
* For the two integrals defining $g$, connect the complex endpoints by straight segments. On each segment $u$ is bounded. Since $|Y_\gamma(z)|\ge c_1 s^2r^2$, the real parts of $Y_\gamma(z)\pm ir(x-u)$ are at least $c_2|Y_\gamma(z)|$ for all real $x$ and large $r$, with $c_2>0$. The two factors never vanish. The resulting integrals depend analytically on $z$ and have absolute value, including the prefactor, at most $K r s^{-2}e^{-\gamma\sqrt s}$.

Cauchy's estimate gives
$$
 |g^{(k)}(s)|\le
 K r s^{-2}e^{-\gamma\sqrt s}\frac{k!}{(\delta\sqrt s)^k}.
$$
By $C^k$ matching the same bound applies at the joints by one-sided limits. The alternating difference estimate from the preceding proof, now of order $k$, gives
$$
 |\psi_r-\phi_r|\le 2^{-k}\int_{\mathbb R}|g^{(k)}(s)|\,ds
 \le K r\left(\frac{k}{2\delta\sqrt N}\right)^k
 \le K r\,4^{-k}.
$$
Since $k\ge100\log r-1$, this implies (3).

## 3. The energy tail and delay

For $j<2N$ the half-widths $b_j=v_j/r$ satisfy $b_j\le r^2$ for all large $r$. Indeed $Y_\gamma(2N)\le c(2N)^2e^{\gamma\sqrt{2N}}=r^{2\sqrt2+o(1)}$. For $|x|\ge X=r^{10}$ the integral over each center pair in $\phi_r$ has absolute value at most $K b_j/x^2$. Thus
$$
 \int_{|x|\ge X}(1+x^2) W_r(x)\,dx\le K N^2 r^4/X=o(r^{-2}).
$$
The corresponding hard-window error amplitude squared $E_\gamma(r|\,|x|-1|)$ has negligible weighted integral here by (1). On $|x|\le X$, (3) costs at most $O(r^{-50} X^{3/2})=o(r^{-1})$ in the weighted amplitude norm for weight $1+x^2$. The other edge again contributes at most $O(r^{-3}(1+|x|)^{-3})$ to the amplitude. The same norm comparison and tangent estimate as in Section 4 of the preceding proof therefore give
$$
 1-R(W_r)\le\frac{6+o(1)}{r^2}\int_0^\infty qE_\gamma(q)\,dq
$$
and the standardization factor tends to one.

At $x\ge0$, terms centered at $+1$ with $j\le N$ contribute at most $r C_\gamma$ per channel. Those centered at $-1$ cost at most one per term by $2b/(1+b^2)\le1$. All $j>N$ have $v_j/r\ge r$ eventually, so cost at most $2/r$ each. Reflection handles $x<0$. The standardized peak is at most $r(C_\gamma+o(1))$. For fixed $\eta>0$ sufficiently small, (2) gives $6 C_\gamma^2\int qE_\gamma/(1-\eta)^2<2.2466$. Choose $r=(1-\eta)D/C_\gamma$. This proves the simultaneous claim.

The small positive $\gamma$ and slack $\eta$ here are chosen by continuity. The coefficient of $\log^2 D$ and the onset of the asymptotic regime have not been optimized or certified for a finite design.
