# Independent review of the derivative and Fourier restrictions, 26 December 2026

I checked the 251-line [derivatives.tex](derivatives.tex) draft against the scale and perturbation estimates in [allorders.tex](allorders.tex), [analytic.tex](analytic.tex), and the large-mean theorem of [outgoing.tex](outgoing.tex). I found no substantive gap in either theorem. The conclusion is an upper bound of Gevrey order four, exclusion of every order below three, and exclusion of order three for all but countably many means with the stated additional assumptions. The proof does not determine membership for orders strictly between three and four.

## The complex disk and fixed-order derivative estimates

At $p=p_n(f)$ with $f$ in a compact subinterval of $(0,\infty)$ the incoming displacement is $O(n^{-2})$ and the corresponding outgoing displacement is $O(n^{-2})$, locally uniformly in $f$. Choose the constant defining the two end segments small enough to leave a margin in the shrinking balls of the first-variation estimate. A complex displacement of size $\epsilon n^{-3}$ then fits in the same balls. The finitely many initial steps remain holomorphic on fixed neighborhoods because the first argument at which the multiplier is evaluated satisfies $s_1(p_c)>d$, including when $s_0=d$. On the real reference orbit the scaled derivative products have bounded absolute row-sum norm. Integrating on complex line segments up to a first exit yields the same estimate on complex perturbations, since the absolute row sums change by at most the norm of the matrix difference. This gives $O(\epsilon n^{-2},\epsilon n^{-3})$ at generation $r$.

In the middle norm the derivative matrix is
$$
 \begin{pmatrix}
 1&1/n\\
 n h w'(x+h)&w(x+h)+h w'(x+h)
 \end{pmatrix}.
$$
Throughout the indicated unit balls $|x|=O(n^{-1})$ and $|h|=O(n^{-2})$. Both absolute row sums are at most $1+C/n$ by $w(0)=1$ and bounded local derivatives. The product over at most $n$ steps is bounded independently of $\epsilon$. The norm changes by at most a constant on switching at the far end to the outgoing norm because $r\asymp n$.

For the outgoing segment put $(X,Y)=\alpha(x,h)$ and use the norm $\max(j^2|\Delta X|, j^3|\Delta Y|/2)$. At step $j$ towards $j-1$ the first absolute row sum is
$$
 R_j=((j-1)/j)^2(1+2/j)=1+O(j^{-2}).
$$
The second is bounded by
$$
 ((j-1)/j)^3 |W(X+Y)| + R_j (j-1)|Y W'(X+Y)|/2 .
$$
On the complex unit ball the bounds for the real state in the draft still hold after adding errors $O(j^{-2},j^{-3})$. Hence the two terms above are respectively $1-1/j$ and $1/j$, up to $O(\log(j+1)/j^2+j/n^2)$. In particular the leading cancellation holds with absolute values on the complex ball. The total error in the row-sum bounds is summable uniformly through $r$ because $r^2/n^2=O(1)$. Up to a first exit all error amplifications are bounded independently of $\epsilon$, excluding an exit for small enough $\epsilon$. The last finite number of steps have fixed compact analytic neighborhoods.

At the terminal states the holomorphic free energy is available under the logarithmic moment assumption alone. The proof uses a small complex disk about a positive common limit of the scaled coordinates. For fixed real $m$ the multiplier in that disk differs from one by at most $\mathbb E\min(2,Cm^{-j}Z)$ at late steps, which is summable. Compactness of the terminal real states permits a uniform radius and bound by a finite subcover, choosing the initial disks with a margin. The restart identity on real points then gives the asserted bounded extension of $m^n F$ on $|q-p|<\epsilon n^{-3}$.

For the Cauchy estimate the maximum of $n^{3k}m^{-n}$ over positive real $n$ is $(3k/(e\log m))^{3k}$ for $k>0$. The elementary inequality $k!\ge(k/e)^k$ gives the order-four bound after the Cauchy factor $k!$. The fixed-order estimates tend to zero faster than any power of $p-p_c$. Extension by zero is therefore smooth and all derivatives vanish at the transition. If a Gevrey estimate of order $1<s<3$ held, Taylor's remainder with $k=\lfloor c(p-p_c)^{-1/(s-1)}\rfloor$ would be at most $A(A c^{s-1})^k$, using $k!\le k^k$. Taking $c$ small contradicts the strictly positive periodic leading coefficient because $1/(s-1)>1/2$. An order-one bound would imply every larger order bound as well.

For $B$ real and sufficiently large, $n=\lfloor\log_m(1/F)\rfloor$ differs from $B$ by a bounded amount, so the disk in the original argument contains the image of a fixed small complex disk about $B$ under $q=p_c+C^2/B^2$. Multiplication by $m^{B-n}$ stays bounded there. Cauchy gives bounded derivatives of all fixed orders for the normalized quantity on the real ray. For a remainder through order $L=N+k(N+1)$ the $k$th forward difference divided by step to power $k$ is $O(B^{-L-1+k(N+1)})=O(B^{-N-1})$. The error in replacing that difference by the $k$th derivative is at most a constant times $B^{-N-1}$ by the bounded derivative of order $k+1$. Dropping the finitely many extra bounded periodic terms is justified even after differentiation. In ordinary derivatives the leading operator has the sign stated, and differentiating any of the $B^3$ factors loses at least one power of $B$.

## Gevrey order three forces a common frequency bound

The constants can be chosen independently of the harmonic, derivative order of the test, expansion depth, and large integer $n$. Indeed for $|y|\le2$ and $\eta\le1/4$,
$$
 |(1+\eta y)^{-2}-1|
 \le\frac{|\eta y|(2+|\eta y|)}{(1-|\eta y|)^2}
 \le 20\eta .
$$
One may therefore take $C_6=20C^2$. Choose $\eta>0$ with $A C_6\eta m^2<e^{-2}$. Taylor's theorem for $F$ itself is used only on real arguments, since the assumed Gevrey estimate need not hold on complex neighborhoods. Its degree-$(n-1)$ Taylor polynomial at $p_c+C^2/n^2$, composed with the rational change of argument, is holomorphic for $|y|\le2$. The absolute value of each term of degree $k<n$ in the original Taylor polynomial on this disk is at most
$$
 A(A C_6\eta)^k(k!/n^k)^2\le A(A C_6\eta)^k .
$$
Thus the composition is uniformly bounded without any complex Taylor remainder assertion for $F$. On the real interval the remainder after normalization is at most $A(m^2 A C_6\eta)^n$. Multiplication of the composition by $m^{n(1+\eta y)}$ costs at most $m^{2n}$ on the complex disk. Taylor truncation in $y$ at $\lfloor C_4n\rfloor$, for example with $C_4>(2\log m+2)/\log 2$, has error $O(e^{-2n})$ on $[-1,1]$ by Cauchy. This proves the required uniform polynomial approximation.

The approximating polynomials are bounded on the full real interval by the leading expansion. Their individual Chebyshev coefficients are bounded independently of $n$ and degree by the cosine integral. For fixed $k$ beyond the proposed cutoff the normalized derivative of each oscillatory phase in the test integral is bounded away from zero by
$$
 2\pi |k|\eta-\frac{2}{\sqrt3}C_4>1
$$
on $|y|\le1/2$. All higher normalized derivatives are bounded there uniformly over $j\le C_4 n$. Repeated integration by parts has no boundary terms because the test is compactly supported inside that interval. Taking $L+1$ steps per term leaves $O(n^{-L})$ after summing $O(n)$ terms, for every fixed $L$. The approximation error is exponentially small and does not need to be differentiated.

Conversely insert the finite real asymptotic expansion through any order $N$ into the integral. For each coefficient index the Fourier series is absolutely summable, already by smoothness. A harmonic $k'\ne k$ has linear frequency $2\pi(k'-k)n\eta$ in $y$. Integrating by parts $N+1$ times gives a factor $O((n|k'-k|)^{-N-1})$ on each of these harmonics, with a common bound on the derivatives of the smooth amplitude at fixed $N$. Absolute summability permits the sum and leaves the claimed error. The remaining terms are exactly the coefficients at $k$ times strictly positive test integrals and $n^{-j}$. Successive comparison to the faster-than-polynomial upper bound forces every such coefficient to vanish. The same cutoff applies for every $j$ because the degree and $\eta$ were chosen before $N$. This part of the argument uses neither a convergent asymptotic series nor any estimate uniform in its order.

## Generic obstruction and dependence on the offspring mean

For fixed admissible $d,Z$ and $z_*>0$, write $t_0=t(\lambda)$ and $\ell=t(e\lambda)-t_0$. The derivative of $t(\lambda e^y)$ is $\lambda e^y t'(\lambda e^y)$. Its ratio between any two points of a fixed compact interval tends uniformly to one by the flattening theorem. Integrating over intervals containing $0,1$ and $y$ gives the locally uniform convergence of the scaled time change to the identity. For fixed $y>0$ the corresponding energy ratio tends to a finite positive value. A time increase of at least one would force an energy ratio at least $m$, since the time is strictly increasing and a shift by one multiplies the energy by $m$. Thus $\limsup\ell\le 1/y$ for every such $y$, proving $\ell\to0$. Inverse changes converge locally uniformly by monotonicity and local uniform convergence of the forward changes. This proves the ratio formula with its error inside the parentheses. In particular the possible case $\ell\log m\to\infty$ does not require any estimate on an exponentially growing error for negative $y$.

If a degree bound $J$ held along an unbounded sequence of means, multiplication by $e^{2\pi iJ\ell y}$ removes negative Fourier powers. The resulting quantity is an ordinary polynomial of degree at most $2J$ in $z=(e^{2\pi i\ell y}-1)/(2\pi i\ell)$, with no prior bound on its coefficients needed. The Vandermonde matrices at $2J+1$ fixed distinct positive $y$ converge to an invertible matrix because $z\to y$. Thus the coefficients converge along a subsequence with $\ell\log m\to a\in[0,\infty]$. If $a=\infty$ all the chosen values tend to zero, contradicting the value one at $z=0$. If $a<\infty$ the limiting polynomial agrees on all of $\mathbb R$ with $e^{(1-a)y}Q(r_d(d+e^y))/L(0)$. For $a<1$ it grows exponentially, for $a>1$ it decays exponentially but is not zero, and for $a=1$ it has a finite limit at positive infinity despite being strictly increasing. Each case contradicts polynomiality. This establishes unbounded required frequency as the mean increases.

The additional exponential moment allows $Q$ to be holomorphic in a disk about zero. This matters when the mean is complex, since then the phase of $m^{-j}$ need not stay inside the right half-plane. In the analytic normalization the negative-time construction has holomorphic dependence on the mean near every $m_*>1$ and on the time near each real compact interval. For the forward iteration the scaled first coordinate is $B_j+(A_j-B_j)/m$, and the scaled second changes by $O(q^j)$ uniformly with $q<1$ and $|m|^{-1}\le q$. Their difference contracts up to that summable error. By taking the late starting index and shrinking the parameter neighborhoods, both coordinates stay uniformly away from zero in the complex disk. This verifies joint analyticity of the limiting energy as used here. A finite cover of $0\le t\le1$ supplies a common mean neighborhood for integration of each coefficient. The branches agree on overlaps by equality on real parameters. Thus the complex-valued Fourier coefficients are real analytic in $m$ on $(1,\infty)$.

Changing the normalized time translates the argument of the periodic outgoing energy and multiplies its values by a positive constant. The incoming parameter also contributes only a translation, reflection and positive scale. These changes preserve containment of the support in $[-J,J]$. For each fixed $J$ at least one coefficient outside this interval is nonzero somewhere by the large-mean contradiction. Its zero set has no interior accumulation, using a nontrivial real or imaginary component. The union over integers $J$ is countable and contains every mean with finite support, independent of the choice of interior starting input. Countability here does not imply that this union has no accumulation point.

## Editorial precision

* The late-segment state expansion containing $1/j$ is for $1\le j\le r$. The text says $j\le r$ and uses the estimate only for sufficiently large $j$.
* The heading “The number of harmonics cannot stay bounded” is stronger than the large-mean interpolation argument alone. That step rules out confinement of all frequencies to a fixed interval, and does not require an estimate on the number of frequencies. “The Fourier support cannot stay in a fixed interval” would state its exact scope.
* The Gevrey theorem and bandwidth theorem as written do not assert that order four is optimal. The generic obstruction excludes order three, including every lower order, while leaving the intervening orders undecided.
