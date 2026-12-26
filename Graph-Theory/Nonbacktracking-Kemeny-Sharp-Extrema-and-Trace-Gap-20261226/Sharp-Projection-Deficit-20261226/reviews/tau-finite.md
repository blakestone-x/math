# A finite proof of the bridgeless tau bound

The theorem is due to Z. Çinkir, *The tau constant of a metrized graph and its behavior under graph operations*, [arXiv:0901.0407v3](https://arxiv.org/pdf/0901.0407), Lemma 2.4, equations (5)–(6), Theorem 5.7 and Corollary 5.8. The following gives a direct finite-dimensional proof, avoiding metric graph analysis.

Let \(G\) be connected and bridgeless, with positive edge resistances \(r_f\). Loops and parallel edges are allowed. Write \(R_s(x)\) for effective resistance from \(s\) to \(x\), \(p_f=R_u(v)/r_f\) for \(f=uv\), and \(q_f=1-p_f\). With \(\Delta_f H=H(u)-H(v)\), write
\(\mathcal E(H)=\sum_f(\Delta_f H)^2/r_f=\langle H,LH\rangle\).
Then
\[
 T=\mathcal E(R_s)+\frac13\sum_f r_f q_f^2
 \ \le\ \frac13\sum_f r_f .
\]
In Çinkir's notation \(T=4\tau\). In fact \(T\) is independent of \(s\) and its partial derivative in each edge length is at most \(1/3\).

**Proof.** For any \(s\),
\[
 (L R_s)_x=2(1-\mathbf1_{x=s})-\sum_{f\ni x}p_f .
\]
For \(x\ne s\) the voltage of a unit transfer from \(x\) to \(s\) has drop \((R_s(x)-R_s(y)+R_x(y))/2\) from \(x\) to \(y\) by polarization. Summing currents at \(x\) proves the identity. At \(x=s\) it follows directly. Pair \(L(R_s-R_t)=2(\delta_t-\delta_s)\) with \(R_s+R_t\) to see that \(\mathcal E(R_s)\) is independent of \(s\).

Fix a nonloop edge \(e=ab\), put \(r=r_e,R=R_a(b),p=R/r\), and choose \(s=a\). Let \(v\) be the voltage with \(Lv=\delta_b-\delta_a\), \(v_a=0\). Write \(h=v/R\) and \(g_x=R_a(x)-v_x\). Derivatives in \(r\) satisfy
\[
 R_a(x)'=v_x^2/r^2,\qquad
 p_f'=\frac{(\Delta_f v)^2}{r^2 r_f}
       -\mathbf1_{f=e}\frac p r.
\]
Indeed the grounded Laplacian with \(a\) removed has inverse \(G\), \(v=G\delta_b\) on the remaining vertices, and \(G'=G\delta_b\delta_b^TG/r^2\). The formulas follow by evaluating resistance quadratic forms.

The product rule gives
\[
 \begin{aligned}
 \mathcal E(R_a)'&=-p^2+\frac2{r^2}\langle R_a,L(v^2)\rangle\\
 &=3p^2-2p^2\sum_{f=xy}
      \frac{(\Delta_f h)^2}{r_f}\big(R_a(x)+R_a(y)\big),\\
 \left(\frac13\sum_f r_f q_f^2\right)'&=
 \frac{1-p^2}{3}-\frac{2p^2}{3}\sum_f q_f(\Delta_f h)^2 .
 \end{aligned}
\]
For the second line use \(L(v^2)_x=2v_x(Lv)_x-\sum_{f\ni x}(\Delta_f v)^2/r_f\) and \(v_b=R\). Also
\(\sum_{f=xy}(\Delta_f h)^2(v_x+v_y)/r_f
=R\langle h^2,Lh\rangle=1\).
Consequently
\[
 T'=\frac13+2p^2\left(\frac13-W\right),\qquad
 W=\sum_{f=xy}\frac{(\Delta_f h)^2}{r_f}
             \left(g_x+g_y+\frac{r_f q_f}{3}\right).
\]

Delete \(e\), writing tildes for quantities in the remaining connected graph and \(A=\widetilde R_a(b)\). The unit boundary voltage \(h\) is unchanged since \(e\) connects the two boundary vertices, and \(\widetilde Lh=(\delta_b-\delta_a)/A\). Sherman–Morrison, or the rank-one inverse formula, gives
\(G=\widetilde G-(A-R)hh^T\) because \(\widetilde G\delta_b=Ah\) and \(R=rA/(r+A)\). Thus
\[
 \begin{aligned}
 g_x&=\widetilde g_x+(A-R)h_x(1-h_x),\quad
      \widetilde g_x=\widetilde R_a(x)-Ah_x\ge0,\\
 q_f&=\widetilde q_f+(A-R)(\Delta_f h)^2/r_f,\qquad f\ne e .
 \end{aligned}
\]
Here \(\widetilde G(x,b)=\widetilde G(b,x)\le\widetilde G(x,x)\) follows by applying the maximum principle to the unit \(x\)-to-\(a\) transfer. Also \(\widetilde q_f\ge0\).

The term \(f=e\) in \(W\) equals \(q_e/3\). For the other terms drop the nonnegative tilde terms. Put \(\Phi(t)=t^2-2t^3/3\). The elementary identity
\[
 (u-v)^2\big[u(1-u)+v(1-v)+(u-v)^2/3\big]
 =(u-v)\big(\Phi(u)-\Phi(v)\big)
\]
yields
\[
 W\ge\frac{q_e}{3}+(A-R)\langle \Phi(h),\widetilde Lh\rangle
 =\frac{q_e}{3}+\frac{A-R}{3A}
 =\frac13 .
\]
This proves \(T'\le1/3\). A loop contributes \(r_e/3\) directly and does not change the other terms. Since \(T\) is homogeneous of degree one in the resistances,
\(T=\sum_f r_f\,\partial T/\partial r_f\le\sum_f r_f/3\), as claimed.
