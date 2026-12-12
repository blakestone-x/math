# An explicit hierarchy of saddle transitions

In the notation of [the main proof](theorem.md), write the convergent expansion
$$
U(y)=\log P(e^{-y^2})=-a y+B y^2+E y^3+\cdots .
$$
Set $t=k/n$ and let $y=y(t)$ be the unique germ with $y(0)=0$ satisfying
$$
2y+t U'(y)=0.
$$
It is analytic by the implicit function theorem and $y'(0)=a/2>0$. For small positive $t$ it is the positive saddle coordinate. Since $y^2/t$ has a removable value at zero, define the analytic function
$$
J(t)=y(t)^2/t+U(y(t)).
$$
Let $J_j=[t^j]J(t)$. For every fixed integer $R\ge1$, the uniform asymptotic from the main proof yields, whenever $1\le k=o(n^{(R+1)/(R+2)})$,
$$
[x^n]F(x)^k\sim 27^n Z^k\frac{ak}{2\sqrt\pi n^{3/2}}
   \exp\left(\sum_{j=1}^{R}J_j\frac{k^{j+1}}{n^j}\right).
$$
Indeed the exact saddle exponent is $kJ(k/n)$, its truncation costs $O(k^{R+2}/n^{R+1})=o(1)$, and the prefactor simplifies as in the main proof. All coefficients are obtained recursively from the local differential equation and the analytic implicit equation. This yields additional transition regimes without claiming validity of any fixed truncation beyond its stated range.

For example, write $P(1-u^2)=1-au+d u^2+e u^3+\cdots$. With $\theta=-(1-u^2)/(2u)\,\partial_u$, the constant and linear residuals of the differential equation are $14d/27-20/243$ and $593a/972+14e/9$. Thus $d=10/63$ and $e=-593a/1512$. Substituting $u=\sqrt{1-e^{-y^2}}=y-y^3/4+\cdots$ and taking the logarithm gives
$$
E=e+a/4+ad-a^3/3=25a/1512-a^3/3.
$$
Using $y=at/2-aBt^2/2+O(t^3)$ and completing the square yields
$$
J_1=-a^2/4,\qquad J_2=Ba^2/4,\qquad
J_3=-a^2B^2/4+Ea^3/8.
$$
Keeping all three terms covers $k=o(n^{4/5})$ and resolves the scale at which the exponent's $k^4/n^3$ correction first matters.

**Source and numerical cross-check.** The original recurrence, theta identity and conjectured corrections were verified directly against O'Brien, Theorems 4.6 and 6.1 and Conjecture 8.1. The independently evaluated coefficients of the theta series through degree 1,000 agree between direct lattice counting and a quadratic-character divisor sum; python3 alternate-theta.py reports this check and a numerical reconstruction of the enclosed constant. The exact certification of the quoted 70 digits is in the separate rational checker.
