# Mixed classes and exact Euclidean lifts

This is an independent proof based on the fixed-plane theorem. Normalize the finitely many prescribed weights by geometric factors to have $m^{(i)}_0=1$, $r_{i,k}=m_k^{(i)}/m_{k-1}^{(i)}\ge1$. Write $R_k=\max_i r_{i,k}$. The normalization does not affect the finiteness of the series because there are finitely many classes. Let $h$ be their number.

If $\sum_{k\ge1}1/(kR_k)$ diverges then the class of ratios $R_k$ is quasianalytic and contains every prescribed class. The deletion theorem rules out reaching complex dimension three from any finite product of planes from these classes.

Suppose the series converges. We prove the stronger assertion that one absolute plane from each class suffices, each arbitrarily $C^2$ close to the Euclidean norm with positive principal curvatures. Both norm and dual norm lie in its prescribed class. The number of factors for dimension $n$ is at most exponential in $n$ with base independent of $n$.

## Fourier splitting

Use the nondecreasing ratios
\[
                 u_k=\min\{k^{1/3},R_{\lfloor\sqrt k\rfloor}\}.
\]
Their class is nonquasianalytic. Indeed
$\sum 1/(ku_k)\le\sum k^{-4/3}+\sum_j C/(jR_j)$ by splitting at successive squares. Choose a smooth even cutoff in this class equal to one on $[-1,1]$, supported on $[-2,2]$, by the construction in the fixed-plane proof. For $0<\rho<1/8$ define the even $2\pi$-periodic function, initially on $[-\pi,\pi]$,
\[
 b(s)=\chi(s/\rho)\left(\frac{1-s^2/2}{\sqrt{1-s^2}}-1\right)
\]
on the cutoff's support and zero elsewhere. Its Fourier series is real and even. Integration by parts and the derivative bounds of the class give, with $C\ge1$ depending on $\rho$,
\[
 |\widehat b(n)|\le C \exp(-W_u(n/C)),\qquad
 W_u(y)=\sup_{k\ge0}\log\frac{y^k}{k!\prod_{l=1}^k u_l}
       =\sum_{k\ge1}\log^+\frac{y}{ku_k},\qquad n\ge1.
\]
The equality follows since the successive ratios $ku_k$ are nondecreasing.

Assign each positive frequency $n$ and its negative to a class $i$ maximizing $r_{i,\lfloor\sqrt n\rfloor}$. Assign the constant arbitrarily. Let $b_i$ be the corresponding real subseries. For its assigned $n$, put $r=R_{\lfloor\sqrt n\rfloor}$. The associated function $W_i$ for this class satisfies for $B\ge1$
\[
 W_i(n/B)\le\sqrt n\log n+\sum_{k\ge1}\log^+\frac{n}{Bkr}
           \le \sqrt n\log n+\frac n{Br}.
\]
The last estimate integrates the decreasing summand on the positive half-line. On the other hand, taking the first $\lfloor n/(2Cu_n)\rfloor$ terms in $W_u(n/C)$ gives
\[
 W_u(n/C)\ge c_C n/u_n-O(1),\qquad
 n/u_n\ge \max(n^{2/3},n/r).
\]
Choosing $B$ sufficiently large in terms of $C$ therefore gives a bound for the assigned frequencies of the form
\[
 |\widehat b(n)|\le C' n^{-4}\exp(-W_i(n/B)).
\]
Consequently the sum over these frequencies of $n^{k+1}|\widehat b(n)|$ is at most $C'' B^k k!m_k^{(i)}$ for every $k\ge0$.

For $v=(v_1,v_2)$ real put $L(v)=\left(\begin{smallmatrix}v_1&v_2\\v_2&-v_1\end{smallmatrix}\right)$. The identity
\[
 \cos(n|v|)=\tfrac12\operatorname{tr}\exp(\mathrm i n L(v))
\]
gives a bound $n^k$ on its $k$th derivative evaluated on unit vectors. Indeed the differentiated exponential is the sum over the $k!$ orderings of integrals on the standard $k$-simplex of volume $1/k!$. Each integrand is a product of unitary matrices alternating with the $k$ direction matrices $\mathrm i n L(w)$ of norm $n$. This follows by iterating the integral derivative of the exponential, or by its absolutely convergent power series. Thus $b_i(|v|)$ and its first derivatives belong to the class of $m^{(i)}$, including at $v=0$. In conversion to the multi-index convention use $k!/\alpha!\le 2^k$.

This decomposition also controls smallness in the geometry. The bracket in $b$ vanishes to order four at zero, so $\|b\|_1\lesssim\rho^5$ and $\|b^{(4)}\|_1\lesssim\rho$. Hence
\[
 \sum_{n\in\mathbb Z}(1+n^2)|\widehat b(n)|
 \lesssim\sum_{|n|\le1/\rho}(1+n^2)\rho^5+
          \sum_{|n|>1/\rho}\rho/n^2\lesssim \rho^2.
\]
The same $C^2$ bound holds for every radial subseries on the plane by the matrix estimate. Constants here are independent of small $\rho$.

## Geometry

For class $i$ use the plane with ball
\[
       \frac{|u|^2}{(1+h b_i(|v|))^2}+|v|^2\le1 .
\]
For small $\rho$ the denominators are positive. The whole solid lies in $|u|\le2$, $|v|\le1$. The defining function on the convex box $|u|,|v|\le2$ is uniformly $C^2$ close to Euclidean squared length, and in particular has positive definite Hessian there. This proves convexity and positive curvature. The body is balanced and absolute. The ray and normal map arguments in the fixed-plane proof apply with the original class, since the defining function and its first derivatives are in it. They give the asserted closeness and primal and dual regularity.

Take the section of the product where all second coordinates are the same $v$ and project by $((u_i,v))\mapsto (h^{-1}\sum_i u_i,v)$. The permissible first coordinates at fixed $v$ are exactly a disk of radius
\[
 \sqrt{1-|v|^2}\,\left(1+\sum_i b_i(|v|)\right)
 =\sqrt{1-|v|^2}\,(1+b(|v|)).
\]
Thus the resulting absolute ball has the required parabolic cap on $|v|\le\rho$. Use the cap proposition. Each occurrence of the averaged plane in its linear system can be replaced independently by this product section and projection, so the factor count increases by only the fixed multiplier $h$.

## Example with two quasianalytic classes

Partition the positive integers into $[K_j,K_{j+1})$, $j\ge1$, with $K_1=1$. Start both ratio sequences at one. On the $j$th interval keep the smaller assigned class constant at $a_j$ and assign the other a new constant $a_{j+1}=2^j a_j$, where $a_1=1$, alternating which class is newly increased. Choose $K_{j+1}$ minimal so $\sum_{K_j\le k<K_{j+1}}1/k\ge a_j$. The sum on that interval is at most $a_j+1$. The resulting two sequences are nondecreasing. Each individual criterion diverges by its alternating smaller intervals. The maximum-ratio criterion converges by comparison with $\sum 2^{1-j}$.
