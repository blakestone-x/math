# Rare distances in full integer-lattice disks

Let \(G=(c+B_R)\cap\mathbb Z^2\), where \(B_R\) is the closed disk of radius \(R\) centered at zero, \(c\in\mathbb R^2\) is arbitrary, and \(N=|G|\). Let \(\mu(s)\) count unordered pairs of points of \(G\) at squared distance \(s\). For \(\lambda>0\) put \(R_N(\lambda)=\#\{s>0:0<\mu(s)\le\lambda N\}\).

Let \(r(s)\) be one fourth of the number of Gaussian integers of norm \(s\), let \(\mathcal S=\{s\ge1:r(s)>0\}\), and put \(a=2^{-5/3}\) and
\[
 C=\Gamma(a)^{-1}\prod_p(1-1/p)^a
                  \sum_{\substack{j\ge0\\p^j\in\mathcal S}}
                       \frac{r(p^j)^{-2/3}}{p^j}.
\]
The product is in increasing prime order. It converges to a positive finite value.

**Theorem.** As \(R\to\infty\), uniformly in \(c\) and with \(\lambda\) in any fixed compact subinterval of \((0,\infty)\),
\[
 R_N(\lambda)\sim \frac4\pi (3\pi\lambda/8)^{2/3}\,C\,
                      \frac{N}{(\log N)^{1-2^{-5/3}}}.
\]
For a uniformly sampled rare length, its pair multiplicity divided by \(N\) converges in distribution to the law on \([0,1]\) with cumulative distribution \(t^{2/3}\). In particular the number of unordered pairs of rare length is \((2/5+o(1))NR_N(1)\).

Compared with [the sharp rectangular-grid result](https://github.com/blakestone-x/math/blob/0bcc4fd636d871fffa41336044736c1a6a6a263f/Erdos-132-convex-lattice/rectangular-grid-rare-distance-asymptotic-2441/theorem.md) in bounded aspect ratio, the disk has asymptotically fewer rare lengths by a factor of order \((\log N)^{-(2^{-4/3}-2^{-5/3})}\). Neither extremality among planar sets nor a resolution of unrestricted Erdős #132 is claimed. The proof uses the moving-window method from the rectangular result with a different weight and needs no angular equidistribution. No priority claim is made.

## 1. The moving arithmetic window

Put \(X=4R^2\), \(L=\log X\), \(\theta=2/3\) and \(u_s=1-s/X\). For each fixed \(z>0\) we prove
\[
 \#\{1\le s\le X:s\in\mathcal S,\ u_s r(s)^\theta\le z\}
                       \sim z C X L^{a-1}.                    \tag{1}
\]
Gaussian integer factorization gives \(s\in\mathcal S\) exactly when inert primes have even exponents, and \(r(s)=\prod_{p\equiv1\bmod4}(v_p(s)+1)\) there. Define \(f_t(s)=r(s)^{-\theta(1+it)}\) on \(\mathcal S\) and zero outside. This is multiplicative and \(|f_t|\le1\). The fixed-modulus prime number theorem ([Koukoulopoulos, Theorem 1.1](https://arxiv.org/pdf/1203.0596#page=2)) gives, uniformly in real \(t\),
\[
 \sum_{p\le Y} f_t(p)\log p=\alpha_t Y+O(Y(\log Y)^{-7/4}),
 \qquad \alpha_t=2^{-1-\theta(1+it)},\quad |\alpha_t|=a.
\]
Indeed the split primes have a constant \(f_t(p)\) of modulus \(2^{-\theta}\), inert primes contribute zero, the prime 2 contributes a bounded term, and omitted prime powers contribute \(O(\sqrt Y\log^2 Y)\).

By [Granville–Koukoulopoulos, Theorem 1](https://arxiv.org/pdf/1710.01389#page=3) with \(k=1,A=7/4,J=1\), the sum \(A_t(Y)=\sum_{s\le Y}f_t(s)\) is
\[
 A_t(Y)=Y(\log Y)^{\alpha_t-1}
                  (c_0(t)+c_1(t)/\log Y)+O(Y(\log Y)^{-7/4}).
\]
The theorem's constants use the common divisor and prime-sum bounds. To bound both coefficients uniformly, evaluate the expansion at two fixed sufficiently large distinct \(Y\); the two normalized left sides and errors are uniformly bounded since \(|\alpha_t|=a\) and \(|A_t(Y)|\le Y\). At \(t=0\) the leading coefficient is \(C\) by the Euler product. Its logarithmic linear terms \((f_0(p)-a)/p\) sum to a finite real number by the displayed prime estimate and partial summation; the higher-order terms are absolutely summable and all local factors are positive. Thus \(A_0(X)\sim C X L^{a-1}\). For \(X/2\le Y\le X\), the expansion gives
\[
              A_t(Y)=\tfrac YX A_t(X)+O(XL^{a-2})             \tag{2}
\]
uniformly, since \(\log Y=L+O(1)\) and \(-7/4<a-2\). Applying the same theorem with weight \(r^{-4/3}\) gives a sum \(O(XL^{2^{-7/3}-1})=o(XL^{a-1})\). For any fixed bound on \(r\), the weights \(r^{-4/3}\) there have a positive lower bound, so the number of such \(s\) is negligible.

Let \(\phi\) be smooth on \([0,\infty)\) with compact support, and put \(\epsilon=L^{-4/5}\). Discarding \(u_s<\epsilon\) costs \(O_\phi(X\epsilon+1)=o(XL^{a-1})\); discarding \(u_s>1/2\) only loses bounded-\(r\) terms. For \(v>0\), Fourier inversion in \(\log v\) gives
\[
 \phi(v)=\frac1{2\pi}\int_{\mathbb R}\widehat\phi(t)v^{-1-it}\,dt,
 \qquad \widehat\phi(t)=\int_0^\infty \phi(w)w^{it}\,dw .
\]
The transform decays rapidly, since all derivatives of \(e^y\phi(e^y)\) are integrable. Partial summation with (2) on \(\epsilon\le u_s\le1/2\) replaces the sum of \(f_t(s)u_s^{-1-it}\) by \(A_t(X)\int_\epsilon^{1/2}u^{-1-it}\,du\), at cost \(O((1+|t|)XL^{a-2}/\epsilon)\), using the supremum and total variation. On integrating against the transform, this is \(o(XL^{a-1})\). Inversion makes the main term \(\sum_{s\in\mathcal S,s\le X}\int_\epsilon^{1/2}\phi(u r(s)^\theta)\,du\). Restore the lower interval at cost \(O_\phi(X\epsilon)\) and extend the upper endpoint to infinity at cost \(o(XL^{a-1})\), again by bounded \(r\). The full integral is \(r(s)^{-\theta}\int_0^\infty \phi\). Smooth upper and lower bounds on the indicator of \([0,z]\) prove (1). The possible endpoint \(u_s=0\) costs at most one term. Uniformity on a compact interval of \(z\)'s follows from monotonicity and a finite mesh.

## 2. Lattice overlap and the endpoint law

Disjoint unit squares centered at the lattice points show, uniformly in \(c\), that \(N=\pi R^2+O(R+1)\). For any integer vector \(v\) of squared length \(s\le4R^2\), the number of starts \(x,x+v\in G\) similarly equals the area of the common lens plus \(O(R+1)\), uniformly in \(v,c\). To justify the error, the symmetric difference between the lens and the union of the squares centered at retained lattice points lies within a fixed distance of the boundary. The boundary consists of two circular arcs with total length \(O(R)\); each is covered by \(O(R+1)\) disks of fixed radius by partitioning arc length. Degenerate point lenses also give the bound.

The common area, using \(u=1-s/(4R^2)\), is
\[
 2R^2(\arcsin\sqrt u-\sqrt{u(1-u)})
                    =\tfrac43 R^2 u^{3/2}(1+O(u)).
\]
It is comparable to \(R^2u^{3/2}\) on \(0\le u\le1\); for example the derivative of the bracket is \(\sqrt{u/(1-u)}\), which gives the expansion at zero, and the ratio extends continuously and positively at both endpoints. There are \(4r(s)\) oriented displacements. Summing and dividing by two gives
\[
 \frac{\mu(s)}{N}=\frac8{3\pi}r(s)u^{3/2}(1+O(u))
                                   +O(r(s)/R).
\]
Here the first multiplicative error describes the area term at small \(u\); use the preceding comparability on the whole interval. The last error is \(o(1)\) uniformly since \(r(s)\le \tau(s)\ll_\nu s^\nu\), say with \(\nu=1/8\). On \(u\ge L^{-4/5}\), every representable \(s\) is realized, because the area uniformly dominates the discrepancy even for one oriented vector. The omitted endpoint window has only \(O(XL^{-4/5}+1)=o(XL^{a-1})\) integers. At any fixed \(u\ge u_0>0\), a rare candidate has bounded \(r(s)\), and so does any candidate for (1) with bounded \(z\); hence both groups cost \(o(XL^{a-1})\). On the remaining \(u\le u_0\), comparing the formula with the threshold \(\lambda\), the window in (1) squeezes the count with \(z\) tending to \((3\pi\lambda/8)^{2/3}\) as \(u_0\downarrow0\), uniformly for the specified compact \(\lambda\) range. Since \(X\sim 4N/\pi\), this proves the formula.

Finally \(R_N(t)/R_N(1)\to t^{2/3}\) at each \(0<t\le1\), with the endpoints following by monotonicity. The mean of that law is \(2/5\); bounded convergence of the integrated tail gives the rare-pair asymptotic.

**Reproduction.** Run `python3 -IB verify.py` and compare the integer output with `replay.txt`. The checker compares small translated disks against direct enumeration, verifies total pair counts at all tested radii, and includes larger integer and rational-center cases. These checks do not establish the asymptotic.
