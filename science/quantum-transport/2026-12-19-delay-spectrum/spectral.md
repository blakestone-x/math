# Sum rules for the limiting edge poles

Use the [pole analysis](../2026-12-19-geometry/poles.md) and the [limiting proper delays](peaks.md). The positive sequence $Y_1<Y_2<\cdots$ consists of the heights of the scaled upper poles, with $\log(4Y_j)=\pi\sqrt{j-5/12}+O(j^{-3/2})$. The following results include all inverse odd moments, a product identity for each individual height and a two-index sum. All the sums and products below converge absolutely where the denominators are nonzero.

## 1. Two generating functions

Let $T,A$ be the analytic phases of (4) of the peak analysis. Integration of (3) there gives, near zero,
$$
 T(q)=2\sum_{j\ge1}\arctan(q/Y_j),\qquad
 A(q)=2\sum_{j\ge1}(-1)^{j+1}\arctan(q/Y_j).
 \tag{1}
$$
Indeed $T'=(H_-+H_+)/2$ and $A'=(H_--H_+)/2$ with both constants zero. Therefore for $k=0,1,\ldots$,
$$
 \boxed{\displaystyle
 \sum_{j\ge1}\frac{(1,(-1)^{j+1})}{Y_j^{2k+1}}
 =\frac{(-1)^k(2k+1)}2[q^{2k+1}]\,(T(q),A(q)).}
 \tag{2}
$$
Here $[q^r]$ means the Taylor coefficient. In particular
$$
 \begin{array}{c|cc}
 r & \sum_j Y_j^{-r}&\sum_j(-1)^{j+1}Y_j^{-r}\\ \hline
 1&1/2&1/\pi\\[2pt]
 3&3/\pi^2-1/4&1/(6\pi)\\[2pt]
 5&3/16-35/(18\pi^2)+5/(3\pi^4)
 &-113/(360\pi)+10/(3\pi^3).
 \end{array}
$$
All nonalternating moments are polynomials in $\pi^{-2}$ over the rationals, and the alternating moments are $\pi^{-1}$ times such polynomials. To compute these recursively set $p=2/\pi$ and use
$$
 \begin{aligned}
 A(q)+\sum_{k\ge1}\frac{\binom{2k}k}{4^k}q^{2k}
 \int_0^{A(q)}\cos^{2k}u\,du
 &=p\sum_{k\ge0}\left(\frac{(2k)!!}{(2k+1)!!}\right)^2 q^{2k+1},\\
 T(q)&=\arcsin(q\cos A(q)).
 \end{aligned}
$$
At each order the integral terms use only lower coefficients of $A$. The polynomial parities in $p$ follow directly. Since $\sum_j Y_j^{-1}=1/2$, all $Y_j>2$. More generally the moments determine the increasing sequence: the largest reciprocal is the limit of the $r$th root of the ordinary moment as odd $r$ grows, and after subtracting it one can repeat. This prescription may require high precision.

## 2. The individual heights solve an extremum problem

Introduce entire products
$$
 O(t)=\prod_{j\ \mathrm{odd}}(1+t/Y_j),\qquad
 E(t)=\prod_{j\ \mathrm{even}}(1+t/Y_j).
$$
Using $q=it$ in (1), the phase identity $\sin T(q)=q\cos A(q)$ becomes
$$
 [O(t)E(t)]^2-[O(-t)E(-t)]^2
 =t\left([O(-t)E(t)]^2+[O(t)E(-t)]^2\right).
 \tag{3}
$$
This follows near zero by exponentiating, then everywhere by analyticity. Rearranged,
$$
 O(t)^2\left[E(t)^2-t E(-t)^2\right]
 =O(-t)^2\left[E(-t)^2+t E(t)^2\right].
$$
For $t>0$ the second bracket is strictly positive. Hence
$$
 E(t)^2\ge t E(-t)^2,
$$
with equality exactly at the odd heights $Y_j$, and each contact is quadratic. Exchanging $O,E$ gives the opposite-parity statement. Thus
$$
 \boxed{\displaystyle
 \prod_{k\not\equiv j\ (2)}\left|\frac{Y_k+Y_j}{Y_k-Y_j}\right|=\sqrt{Y_j},
 \qquad
 \sum_{k\not\equiv j\ (2)}\frac{4Y_jY_k}{Y_k^2-Y_j^2}=1.}
 \tag{4}
$$
The second identity is the logarithmic derivative at the contact, multiplied by $Y_j$. The parity notation means $k$ and $j$ have opposite parity.

There is a direct uniqueness statement. For the complementary list, take the function of $u=\log t$
$$
 \sum_{k\not\equiv j\ (2)}\log\coth\!\left(\frac{|u-\log Y_k|}2\right)-u/2.
$$
It is nonnegative and strictly convex on every interval avoiding the listed singularities. This follows by differentiating the summands or by strict convexity of $\log\coth(v/2)$ for $v>0$. In the interval containing $\log Y_j$ its unique minimum is zero at that point. In particular, knowledge of either infinite parity list specifies the other by taking the minima in the interleaving gaps.

## 3. Every ordinary moment and a local product identity

Write $m_r=\sum_jY_j^{-r}$ and $a_r=\sum_j(-1)^{j+1}Y_j^{-r}$. The second identity of (4) closes the moment equations at **all positive integer orders**. For $r\ge1$,
$$
 \boxed{\displaystyle
 m_{2r}=\sum_{\ell=0}^{r-1}
 (m_{2\ell+1}+a_{2\ell+1})
 (m_{2r-2\ell-1}-a_{2r-2\ell-1}).}
 \tag{5}
$$
Indeed multiply that identity by $Y_j^{-2r}$ and pair each odd index $i$ with each even index $k$. Their combined term is
$$
 4\frac{Y_k^{2r}-Y_i^{2r}}
 {Y_i^{2r-1}Y_k^{2r-1}(Y_k^2-Y_i^2)}
 =4\sum_{\ell=0}^{r-1}Y_i^{-(2\ell+1)}Y_k^{-(2r-2\ell-1)}.
$$
The double series before pairing are absolutely convergent. By the height asymptotic the adjacent logarithmic gaps are asymptotic to $\pi/(2\sqrt j)$. For $i<k$ large this gives $1-Y_i^2/Y_k^2\ge c/\sqrt k$, and the same estimate holds after adjusting $c$ for finitely many small indices. Thus $Y_k/(Y_k^2-Y_i^2)\le C\sqrt k/Y_k$, summable even after summing $i<k$. This justifies the reordering.

In particular
$$
 m_2=\frac14-\frac1{\pi^2},\qquad
 m_4=-\frac14+\frac8{3\pi^2}.
$$
Every ordinary moment is a rational polynomial in $\pi^{-2}$. The compact generating formula near zero is
$$
 \sum_{r\ge1}m_r u^r
 =\frac u2 T'(iu)+\frac{u^2}4\left[T'(iu)^2-A'(iu)^2\right].
$$
The even part also gives an identity for the two scaled delay profiles from the peak analysis,
$$
 \boxed{\displaystyle H_+(q)H_-(q)=4\sum_j\frac1{q^2+Y_j^2}.}
 \tag{6}
$$
Indeed set $u=-iq$ and use $H_\pm=T'\mp A'$ near zero. The identity extends along the whole real line by the locally convergent meromorphic sums in those profiles.

Integrating (6) or pairing the second equation of (4) with weights $1/Y_j$ gives
$$
 \int_{\mathbb R} H_+(q)H_-(q)\,dq=2\pi,\qquad
 \sum_{i\ \mathrm{odd},\ k\ \mathrm{even}}\frac1{Y_i+Y_k}=\frac18.
$$
For the integral, the cross-term integral of $ab/[(q^2+a^2)(q^2+b^2)]$ is $\pi/(a+b)$ for $a,b>0$. This agrees with the scaled limit of the exact finite-order delay product, counting the two edges with $dx=\kappa\,dq/2$ at each edge.

## 4. Enclosing individual heights with integers

The odd moment theorem gives rational certificates for the universal constants without quadrature or the solution of a transcendental equation. For either parity list, let $v_j=1/Y_j$ and $S_r$ be its sum of $r$th powers at odd $r$. Initially $S_r=(m_r\pm a_r)/2$. If $v$ is the largest remaining reciprocal in this list, then for $r\ge3$ odd,
$$
 \frac{S_r}{S_{r-2}}\le v^2,\qquad
 v\le \frac{S_r}{b^{r-1}}\quad(0<b\le v).
$$
The first bound is a weighted average and the second follows from $v^r\le S_r$. Use lower bounds on $v$ from the first to provide $b$ for the second. After enclosing $v$, subtract its odd powers by interval arithmetic to bound the next list of moments. All heights are positive and the reciprocal sequences strictly decrease within each parity.

The [integer checker](height_check.py) uses fixed-point intervals at scale $10^{320}$. It bounds $\pi$ by the alternating series in Machin's identity and computes the needed coefficients through degree 141 from the recursion in section 1. Specifically, factor out $q$ from $A$ and write $A=q\,a(q^2)$ and $b(q^2)=\cos A$. It maintains the power tables of $a,b$ by convolution. To compute the coefficient of $q^{2j+1}$ in the integral terms one uses
$$
 [v^{2l+1}]\int_0^v\cos^{2k}u\,du=
 \frac{(-1)^l}{4^k(2l+1)!}
 \sum_{i=0}^{2k}\binom{2k}i(2k-2i)^{2l}.
$$
This is the exponential expansion of the power of the cosine. In particular these calculations require only rational operations. The upper and lower endpoints use ceilings and floors at every step and the lower square root uses integer square root.

The [resulting intervals](height_check.txt) include
$$
 \begin{aligned}
 0<&Y_1-2.654040330448116464298254095935173521<10^{-36},\\
 0<&Y_2-13.003538867316087594824478430397132584<10^{-36}.
 \end{aligned}
$$
The first four heights are enclosed with absolute width $10^{-36}$. These claims use the analytic moment theorem. They certify the numerical evaluation, independently of the previous direct quadratures.

## 5. Reproduction

Run beside the other papers in this release, using Python 3.11 or later.

~~~sh
python3 -B height_check.py
python3 -B moments.py
python3 -B spectral_check.py
python3 -B delay_check.py
~~~

Only the first script is an integer interval certificate and uses just the standard library. The [polynomial table](moments.txt) uses SymPy. The [limiting diagnostics](spectral_check.txt) require SymPy, SciPy and NumPy, solving 480 height equations by quadrature after $u=e^{-v}$. They compare inverse moments, complementary products, derivatives and the delay product. The [finite diagnostics](delay_check.txt) use the cubic coefficient centers and geometric pole seeds with mpmath, SciPy and NumPy. An optional argument to `delay_check.py` selects the common parent directory of the cubic and geometry releases. It tests the finite identities and local peak formulas without certifying a global numerical maximum. The local peak comparisons concern the canonical channels near the positive edge. No floating diagnostic enters the proofs.
