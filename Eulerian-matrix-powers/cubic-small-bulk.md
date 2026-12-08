# Moving small roots of the Eulerian cube, and a sharper unconditional bulk count

Write \(P_{n,r}(x)=\sum_k(A^r)(n,k)x^k\), \(E_n=P_{n,1}\), \(B_n(z)=\sum_i i!A(n,i)z^i\), \(H_n(w)=w^n B_n(1/w)\), and \(g(y)=\log m(y)\), \(m(y)=\int_0^1 y^t\,dt\). The real negative zeros of \(H_n\) are known from [the square-rate proof](square-rate.tex). No real-rootedness assumption is made on the factorial-weighted **square** rows.

**Cubic small-edge theorem.** Put
\[
 f_n(y)=\log(m(y)B_n(m(y))),\qquad J=\lfloor2\sqrt n/5\rfloor,
 \qquad r_{n,j}=e^{-f_n'(j)}.
\]
For sufficiently large \(n\), there are exactly \(j\) zeros of the cubic row \(P_{n,3}\) in \(|x|<r_{n,j}\) and none on its boundary, for every \(1\le j\le J\). These zeros are all simple nonpositive real, with one in every annulus of consecutive radii besides the zero at zero. If \(j\ge1\) and \(j=o(\sqrt n)\), its \(j\)-th smallest-modulus nonzero root is
\[
 x_{n,j}=-(1+o(1))\exp\big(f_n(j)-f_n(j+1)\big).
\]
Writing \(\Delta_j=g(j+1)-g(j)\), a more explicit logarithmic expansion is
\[
 -\log|x_{n,j}|=(n+1)\Delta_j
 -(1+o(1))\,n\log\!\left(\frac{\log n+g(j+1)}{\log n+g(j)}\right).
 \tag{1}
\]
All stated limits are uniform in the indicated moving ranks (equivalently they hold along every sequence of such ranks).

**Unconditional bulk theorem.** For every fixed \(r\), uniformly in each real \(u\)-interval \(I\), the number of simple negative roots of \(P_{n,r}\) for which \(u=-\log(-x)\in I\) is
\[
 n\int_I\frac{du}{u^2+\pi^2}+O_r\left(\frac{n}{(\log n)^{1/3}}\right).
 \tag{2}
\]
Thus the previous general [bulk error](bulk.tex) loses no \((\log\log n)^{1/3}\) factor. This does not assert full real-rootedness for the cube or higher powers.

## 1. Balanced deficits and a relative positive tilt

Fix a positive integer \(m_0\), write \(b_{n,k}^{(m_0)}=(A^{m_0})(n,k)\), and put
\[
 \mathcal H_{n,m_0}(t)=\sum_{j=0}^{n-1}b_{n,n-j}^{(m_0)}(n-j)!t^j,\qquad t>0.
\]
For every fixed \(C\), uniformly in \(0<t\le C\sqrt n\), the terms with \(j>K_{m_0}n/\log n\) carry at most \(e^{-c_{m_0}n}\) of the total weight for sufficiently large \(K_{m_0}\). Indeed a composition of \(j\) into \(m_0\) deficits has weight at most \(\prod_i(\ell_i+1)^n\), by the increasing-run injection, hence at most \((1+j/m_0)^{m_0n}\) by AM–GM. The number of compositions is at most \((n+1)^{m_0-1}\). For a lower reference take the single balanced chain \(\ell_i=l=\lfloor n/(8\log n)\rfloor\), \(j_0=m_0l\). The explicit Eulerian formula gives each factor at least \((l+1)^{n-(i-1)l}/2\) for large \(n\); the relative error is bounded by \((1+\exp(-(n-(i-1)l)/(l+1)))^{n+1}-1=o(1)\). When \(j\ge j_0\), the factorial ratio is at most \((2e/n)^{j-j_0}\), using the geometric mean of the largest factors of \((n-j_0)!\). Consequently the ratio of the \(j\)-th tilted term to the reference is at most
\[
 (n+1)^{m_0-1}2^{m_0}
 \left(\frac{1+j/m_0}{l+1}\right)^{m_0 n}
 (l+1)^{l\binom{m_0}{2}} (2et/n)^{j-j_0}.
\]
Set \(z=(j+m_0)\log n/n\). Since \(2et/n\le n^{-1/3}\) eventually, the logarithm is at most \(n(m_0\log(8z/m_0)-z/3+C_{m_0})+O_{m_0}(\log n)\), which is \(\le-2c_{m_0}n\) once \(z\) exceeds a suitable fixed constant. This proves the claim, including the tilted mean bound \(O_{m_0}(n/\log n)\).

## 2. Proof of the cubic small edge

For positive real \(y>1\), the Eulerian power-sum formula compares \(E_i(y)\) to \(i!m(y)^{i+1}\) with relative error \(O(\log y/\sqrt i)\): the sum–integral discrepancy is at most twice the maximum of the unimodal integrand \(u^i e^{-u\log y}\). At \(y=1\) equality holds. In \(P_{n,2}(k)=\sum_i A(n,i)E_i(k)\), tilt at \(1/m(k)\le1\). The preceding bound with \(m_0=1\) says \(i\ge n/2\) carries all but exponentially small weight in \(\sum_i A(n,i)i!m(k)^{i+1}\), uniformly in integer \(1\le k\le n\). In this range the relative approximation is \(1+O(\log n/\sqrt n)\); in the complementary range its upper bound is \(O(\log n+1)\). Consequently \(P_{n,2}(k)=(1+o(1))e^{f_n(k)}\) uniformly.

Let \(c_{n,k}=(A^3)(n,k)\). The explicit Eulerian formula in the final transition gives
\[
 0\le P_{n,2}(k)-c_{n,k}\le
 \sum_{h=1}^{k-1}\binom{n+1}{h}P_{n,2}(k-h).
\]
The lower bound follows from \(A(i,k)\le k^i\); the upper sums the absolute nonleading terms of the Eulerian formula with \(\binom{i+1}{h}\le\binom{n+1}{h}\). The formula also holds for \(k>i\), by finite differences. For \(k=1\) equality holds. If \(\mu,\sigma^2\) are the mean and variance of the exponent under the positive coefficient tilt of \(H_n\) at \(t=1/m(y)\), then
\[
 f_n'=(n+1-\mu)g',\qquad
 f_n''=(n+1-\mu)g''+\sigma^2(g')^2.
\]
Here \(\sigma^2\le\mu=O(n/\log n)\) by the positive-factor product for the real-rooted \(H_n\) and Section 1. As \(yg'(y)\in[1/2,1]\), \(-y^2 g''(y)\ge1/4\), and \(-y^2g''(y)\to1\) (as proved in [the moving small edge](moving-small-edge.md)), it follows uniformly for \(y\ge1\) that \(f_n'(y)\ge n/(4y)\) and \(-f_n''(y)\ge cn/y^2\) for an absolute \(c>0\). For large \(y\) the latter numerator divided by \(n\) tends uniformly to \(1\) as \(n,y\to\infty\). Since \(f_n(k)-f_n(k-h)\ge nh/(4k)\), the relative error sum is at most \(C[(1+e^{-n/(4k)})^{n+1}-1]=o(1)\) when \(k\le C_0\sqrt n\). We have proved
\[
 c_{n,k}\le(1+o(1))e^{f_n(k)}\ (k\le n),\qquad
 c_{n,k}=(1+o(1))e^{f_n(k)}\ (k\le C_0\sqrt n).
\]

The exact same monomial Rouché argument as in the square now applies with \(f_n\) in place of \((n+1)g\). Explicitly, for all large \(j\le J\), the curvature on \(1\le y\le5j/4\) is at least \(0.9n/(5j/4)^2\) in absolute value; the fixed initial interval uses the uniform \(cn/y^2\) bound. Thus at radius \(r_{n,j}\) the sum of competitor model terms within \(k\le5j/4\) is at most \(2\sum_{h\ge1}e^{-1.8h^2}<0.34\) times the \(j\)-th term; beyond \(5j/4\) the concave tangent gap is \(\Omega(n)\) uniformly. Bounded \(j\) are even easier by strict curvature. Rouché gives the exact disk counts, and consecutive annuli plus conjugation and positive coefficients give simplicity and negative signs. For \(j=o(\sqrt n)\), balance monomials \(j,j+1\) at radius \(e^{f_n(j)-f_n(j+1)}\); the quadratic secant gap of curvature \(\Omega(n/j^2)\) kills every other monomial locally around the rescaled point \(-1\), as in the square proof. Both geometric distances from neighboring dominance radii diverge, fixing the rank.

For (1), uniformly for \(1/n\le t\le1\), the \(H_n\) tilted mean is
\[
 \mu(t)=(1+o(1))n/\log(n/t).
 \tag{3}
\]
To see this put \(L=\log(n/t)\in[\log n,2\log n]\). By Section 1 we may truncate to \(j\le K n/\log n\). The envelope \(U_j=(n-j)!(j+1)^nt^j\) has log, up to a term independent of \(j\), \(n(\log z-z)+o(n)\) uniformly there, \(z=(j+1)L/n\): use \(\log((n-j)!/n!)=-j\log n+O(j^2/n+j/n)\). For any fixed \(\epsilon>0\), the smooth profile has a strict gap outside \(|z-1|<\epsilon\). Take a reference \(j\) with \(z=1-\eta+o(1)\) for sufficiently small fixed \(\eta>0\); its Eulerian coefficient is asymptotic to the power envelope since \(n/(j+1)\ge L/(1-\eta/2)\) eventually. This gives exponentially small normalized mass outside the indicated region, proving (3) by arbitrary \(\epsilon\). Integrate (3) in \(\log t\) from \(1/m(j+1)\) to \(1/m(j)\); using \(f_n=(n+1)g+\log H_n(1/m)\) yields (1). The second term diverges uniformly along moving \(j=o(\sqrt n)\), so the \(o(1)\) from the root's relative approximation is absorbed.

## 3. Proof of the sharpened bulk estimate

For \(r=1\), the ordinary Eulerian roots are real; the quantitative count in [the bulk proof](bulk.tex) with \(m_0=0\) below is read with a one-term amplitude. For \(r\ge2\), take \(m_0=r-1\) and \(d=\lceil K_{m_0}n/\log n\rceil\). Use the truncated amplitude
\(\mathcal H^{\le d}(w)=\sum_{j=0}^d b_{n,n-j}^{(m_0)}(n-j)!w^j\).
If \(p=u+i\pi,\ s=1+e^{-u},\ w=p/s,\ t=|w|\), normalize the Eulerian pole sum by \((s/|p|)^{n+1}\mathcal H_{n,m_0}(t)\). In this normalization the leading pair gives
\(2\operatorname{Re}(e^{-i(n+1)\arg p}\mathcal H^{\le d}(w)/\mathcal H_{n,m_0}(t))\).
The omitted tilted mass costs \(O((1+u^2)e^{-cn})\) even including all its poles, by the crude inverse-square pole sum (the exponent \(k+1\ge2\)). For the main indices \(k\ge n-d\), the other pole sum is \(O((1+u^2)e^{-c(n-d)/(1+u^2)})\), exactly as in the old bulk proof. Thus, on \(|u|\le U=(n/d)^{1/3}\), the net error is \(O(e^{-c'n/(1+u^2)})\).

The amplitude removal and phase count from the old bulk proof now apply with this smaller cutoff. To justify the variable denominator, Section 1 gives \(\mathcal H^{\le d}(t)/\mathcal H_{n,m_0}(t)=1+O(e^{-cn})\). Factor \(\mathcal H^{\le d}(w)/\mathcal H^{\le d}(t)\); each far zero \(z\), \(|z|>2(U+\pi+1)\), contributes \(|w-z|/|t-z|\ge1/3\). For every other zero it contributes at least \(|\operatorname{Im}w-\operatorname{Im}z|/[3(U+\pi+1)]\). The old proof's logarithmic sublevel deletion therefore gives total angular length \(O(dU^2/n)\) of discarded subarcs, with \(O((d+1)\log(U+2))\) remaining components. Explicitly on a dyadic \(u\)-block of scale \(h\), the integral cost per zero of the negative log distance in \(\operatorname{Im} w\) is \(O(h^2)\); divide by the allowed threshold of order \(n/(1+h^2)\) and multiply by the angular density \(O(1/h^2)\). The sum of phase variations from the at most \(d\) amplitude zeros is \(O(d)\), by the strict convexity of the curve \(w(u)\), as in that proof. The errors \(dU^2\), \(d\log(U+2)\), and the discarded Cauchy tail \(n/U\) are all \(O(n/U)\). Alternating signs on phase multiples of \(\pi\) therefore yield \(n\int_I du/(u^2+\pi^2)-O(n/U)\) distinct sign-changing roots in every interval \(I\). The global degree bound accounts for any nonsimple roots among them and the complementary intervals give matching upper counts, proving (2).

**Factorial-weighted square: a finite check, not a theorem.** The [integer sign checker](verify_factorial_weighted_square.py) certifies all 192 factorial-weighted square rows through degree 192. This does not prove real-rootedness of the general sequence, which is not used above. In particular the tempting operator shortcut is false: the transform \(U(t^k)=B_k(t)\) sends the real-rooted polynomial \(t(t+4)^2\) to \(t(25+24t+6t^2)\), whose quadratic discriminant is \(-24\). Thus real-rootedness of the unweighted inputs, even with all roots nonpositive and a factor at zero, is not enough to establish the prerequisite for a direct cubic two-pole analysis.
