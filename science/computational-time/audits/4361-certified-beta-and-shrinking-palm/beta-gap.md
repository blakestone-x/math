# Certified phase-uniform derivative-martingale constant comparison

Use the derivative martingales \(\mathscr D_i\) and arithmetic phase functions \(\beta_i\) of 4331. The following strict bounds hold:
\[
 \beta_A(z)-\beta_B(z)>0.0295\quad\text{for every phase }z,\qquad
 0.0309<\bar\beta_A-\bar\beta_B<0.0340.
\]
The proof uses exact residual checks on a dyadic-chain finite recurrence, not simulation of huge unselected trees. Combined with 4343 the positive microscopic coefficient gap satisfies \(\bar\beta_A-\bar\beta_B+\lambda_A-\lambda_B>0.12040975\). It implies a positive isolated coefficient if one can further establish \(D_A/D_B<2^{0.12040975}\) (approximately 1.08704). Such a D-ratio upper bound is not established here; no full sign or selected-speed conclusion.

## 1. Dyadic-chain recurrence and explicit boundary control

Let \(s=2^{-n-z}\), with \(0\le z\le1\), and \(q_n=(1-\phi_i(s))/s\), \(\phi_i(s)=E e^{-s\mathscr D_i}\). The exact generating polynomial \(F_i(u,v)\) of family bright/dark counts gives
\[
 q_n=\frac{1-F_i(1-2s q_{n-1},\,1-sq_{n+1}/2)}{s}.
\tag{1}
\]
On the admissible input domain \(0\le 2s q_{n-1},sq_{n+1}/2\le1\), this map has partial derivatives between 0 and \(1/2\) in both q variables (critical means \(1/4,1\)). The additive union bound gives \(q_n\le(q_{n-1}+q_{n+1})/2\), hence convexity. By the proved 4331 expansion \(q_n=n+z+\beta_i(z)+O(n^2 2^{-n})\), its first differences tend to one, and are at most one.

For \(s\le1\), the upper-killed harmonic expectation at wall \(r=\lfloor\log_2(1/s)\rfloor\) and hit probability at most \(2^{-r}\) give \(1-\phi_i(s)\le sr+2^{-r}\le s(\log_2(1/s)+2)\); at \(s=1\) the last bound is immediate. Thus for n≥1 the two child success inputs of (1) are at most \(2s(n+2)\): the left input bound is \(p(2s)\le2s(n+z+1)\); the right is \(p(s/2)\le(s/2)(n+z+3)\). A family of at most eight children has union-probability loss at most 28 times the square of their maximum success probability. Accordingly
\[
0\le\Delta^2 q_n\le224\,2^{-n}(n+2)^2.
\]
Use \(R=42,\ B=26,\ M=B+R=68\). By summation,
\[
 \begin{aligned}
 0\le 1-(q_R-q_{R-1})&\le\delta
 =224\,2^{-R}[2(R+2)^2+4(R+2)+6],\\
 0\le q_R-R-z-\beta_i(z)&\le\eta
 =224\,2^{-R}[2(R+2)^2+12(R+2)+26].
 \end{aligned}
\tag{2}
\]
The opposite boundary \(q_{-B}\) belongs to \([0,2^{1-B}]\), because \(p(s)\le1\).

The exact checker uses phase \(a=j/1024\), integer \(512\le j\le1024\), \(s=a2^{-n}\), \(z=-\log_2 a\). For each model and phase it constructs a trial normalized vector \(\widehat q\) at integers \(-B\le n\le R\), with denominator \(2^{64}\), lower boundary zero, upper adjacent difference exactly one, and checks every interior residual in (1) ≤\(\epsilon=10^{-9}\) by exact polynomial cross-products. In particular true/trial child success arguments are in \([0,1]\). It calculates trial vectors using floating-point operations only as a search method; no closeness or convergence of that search is assumed in the proof. Let \(E_k=2^{1-B}+\epsilon k(2M-k)+\delta k\) for \(k=n+B\). Since \(\widehat q\) has the residual and the exact slope boundary, \(e_k=|\widehat q_{k-B}-q_{k-B}|\) satisfies \(e_0\le2^{1-B}\), \(e_k\le(e_{k-1}+e_{k+1})/2+\epsilon\), \(e_M-e_{M-1}\le\delta\). The quadratic barrier \(E\) satisfies \(E_k=(E_{k-1}+E_{k+1})/2+\epsilon\) and \(E_M-E_{M-1}=\epsilon+\delta\). Maximum principle: a positive maximum of \(e-E\) cannot be at 0 or M; at an interior point it would force both neighbors to share the maximum, hence propagate to a boundary, contradiction. Therefore \(e_M\le E_M\). Combining (2), direct rational evaluation gives \(2(E_M+\eta)<0.00004\), bounding the difference-gap error uniformly.

The executable checker certifies all 513 grid phase trial gaps lie in \([0.032477000,\ 0.032477020]\). Exact BigInt bounds, rather than the printed floating summary, are what ensure this claim. Hence the true gap at each grid point lies in \((0.032437000,\ 0.032517020)\).

## 2. Rigorous interpolation and phase average

To extend the grid bounds, define \(q(x)=(1-\phi_i(2^{-x}))/2^{-x}\) for real x. Differentiation under expectation is valid at any positive argument (bounded derivative kernels). Put \(s=2^{-x}\) and \(t=s\mathscr D_i\). Then
\[
 q'(x)=(\ln2)E[1-(1+t)e^{-t}]/s,\qquad
 q(x+1)-q(x)=E[(1-e^{-t/2})^2]/s.
\]
The pointwise inequality \(1-(1+t)e^{-t}\le2(1-e^{-t/2})^2\) follows by differentiation: the difference between right and left is \(1-4e^{-t/2}+(3+t)e^{-t}\), zero at zero and derivative \(e^{-t}(2e^{t/2}-2-t)\ge0\). Thus \(0\le q'(x)\le2\ln2[q(x+1)-q(x)]\le2\ln2\) by the convex dyadic slope bound established above, valid on every phase. So \(q(x)-x\) is 1-Lipschitz, and its uniform limiting phase function \(\beta_i\) is 1-Lipschitz. The phase gap is 2-Lipschitz.

The phase grid successive difference is \(\log_2((j+1)/j)\le (1/512)/\ln2<3/1024\) using \(\ln2>2/3\). Nearest-point interpolation costs at most \(3/1024\), giving gap \(>0.0295\) everywhere by the grid bounds. For averaged interpolation let each grid interval have length d. If both endpoint values are ≥a (or ≤b), then along that interval the values are ≥a−2 min(x,d−x) (or ≤b+2 min(x,d−x)), so the integrated error is at most \(d^2/2\). Summing and using total phase length one, the averaged error is at most \(\max d/2<3/2048\). Thus the grid lower \(0.032437000-3/2048>0.0309\) and upper \(0.032517020+3/2048<0.0340\) prove the stated bounds.

## 3. Reproduction and limitations

Run `node check-beta-gap.js` (Node 20+ BigInt). The trial construction uses Gauss–Seidel for the first phase and tridiagonal Newton continuation for nearby rational phases. Each candidate is rounded to the dyadic grid and clipped to admissibility, and then only the exact integer residual and endpoint comparisons count. The error proof is analytic, not a floating tolerance estimate; a failed residual simply rejects the candidate. Exact replay passed 513 phase points for each of the two laws. The derivative-martingale expansion from 4331 and family polynomials 4311 are the analytical dependencies (arithmetic asymptotics context [Buraczewski–Iksanov–Mallein](https://arxiv.org/abs/2002.05215)). This does not claim external priority or solve the isolated coefficient sign without a new D bound.

An independent replay and cold reconstruction checked all 513 phase points, the exact residual polynomial, barrier/slopes and interpolation. The strict final bounds do not depend on strictness of the trial endpoint comparisons.