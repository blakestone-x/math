# A smooth family witnessing failure in complex dimension three

Independent statement-stage proof. There is a complex three-dimensional Banach space \(X\) whose modulus of convexity obeys \(\delta_X(\epsilon)\ge c\epsilon^6\), \(0\le\epsilon\le2\), and which is not linearly isometric to a subquotient of complex \(C(K)\) for any countable compact Hausdorff \(K\).

Choose \(\lambda\in\mathbb C\) with \(\lambda^2=-10+6i=:b\). Put
\[
 P(r)=1+\frac{2i}{b}\big(\cosh(\lambda r)-1\big).
\]
For real \(r\) the function is even, and
\[
 P(r)=1+ir^2+\frac{ib}{12}r^4+\frac{ib^2}{360}r^6+O(r^8),
 \qquad |P(r)|^2=1-r^6+O(r^8).
\]
Indeed the coefficient of \(r^4\) in the squared modulus is \(1-\Im b/6=0\), and that of \(r^6\) is \(\Re b/6-\Im(b^2)/180=-1\). Thus on a sufficiently short interval \([-\eta,\eta]\), \(|P(r)|\ge1/2\), \(1-|P(r)|\asymp |r|^6\) and \(\Im(P(r)/|P(r)|)\ge r^2/2\).

Use on \(\mathbb C^3\) the vectors and linear forms, for \(s,t\in I=[0,\eta]\),
\[
 x_t=(1,e^{\lambda t},e^{-\lambda t}),\qquad
 \xi_s(y)=(1-2i/b)y_1+(i/b)e^{-\lambda s}y_2
                   +(i/b)e^{\lambda s}y_3 .
\]
Then \(\xi_s x_t=P(t-s)\). Set \(R_s y=y-\xi_s(y)x_s\), so \(\|R_s x_t\|_2\le M|t-s|\) uniformly by differentiation. For small \(\alpha>0\) define
\[
 N(y)=\max_{s\in I} N_s(y),\qquad
 N_s(y)^6=|\xi_s y|^6+\alpha\|R_s y\|_2^6 .
\]
Each \(N_s\) is a norm by the injective linear map into the sixth-power sum of \(\mathbb C\) and a Hilbert space. These norms are uniformly equivalent by compactness. For small enough \(\alpha\), \(N(x_t)=1\) for every \(t\), with norm-one functional \(\xi_t\). On Hilbert space,
\[
 \|(y+z)/2\|^6+\|(y-z)/2\|^6
 \le ((\|y\|^2+\|z\|^2)/2)^3\le(\|y\|^6+\|z\|^6)/2.
\]
Apply this to each summand and choose \(s\) maximizing \(N_s((y+z)/2)\). With \(c_1>0\) such that \(N_s\ge c_1 N\),
\[
 N((y+z)/2)^6+c_1^6N((y-z)/2)^6\le(N(y)^6+N(z)^6)/2.
\]
The claimed modulus follows from \(1-a\ge(1-a^6)/6\) on \(0\le a\le1\).

Assume a metric quotient \(Q:E\to X\) from a closed subspace of \(C(K)\) over a countable compactum. Extend each \(\xi_s Q\) to an atomic complex measure \(\mu_s\) of total variation one. For each \(t\), choose lifts of \(x_t\) of norm at most \(1+1/n\). A pointwise convergent subsequence gives \(a_t\in\ell_\infty(K)\) of norm at most one. Absolute summability gives simultaneously \(\sum_j\mu_s(j)a_t(j)=P(t-s)\) for every \(s\). At \(s=t\), equality implies \(\mu_s(j)=|\mu_s(j)|\overline{a_s(j)}\) with \(|a_s(j)|=1\) wherever \(\mu_s(j)\ne0\).

By countability, some fixed \(j\) and \(\rho>0\) have \(|\mu_s(j)|\ge\rho\) on an uncountable \(S\subset I\). For \(s,t\in S\), put \(r=t-s\) and \(\zeta=P(r)/|P(r)|\). Taking real parts after rotation by \(\bar\zeta\), every term in the deficit \(1-|P(r)|\) is nonnegative. Thus
\[
 \frac{\rho}{2}|\overline{a_s(j)}a_t(j)-\zeta|^2
 \le 1-|P(r)|\le C|r|^6 .
\]
The reversed pair has the same \(\zeta\) by evenness. Its coordinate product is the complex conjugate. Hence \(|\Im\zeta|\le\sqrt{2C/\rho}\,|r|^3\), contradicting the quadratic lower bound for arbitrarily close distinct points in \(S\).

A polynomial variant in dimension five uses \(P(r)=1+ir^2-(1/2+i)r^4\), with \(|P(r)|^2=1-2r^6+(5/4)r^8\), and \(x_t=(1,t,t^2,t^3,t^4)\).
