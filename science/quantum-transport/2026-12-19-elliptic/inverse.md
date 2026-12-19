# How close is the simple formula to the exact pole count?

Assume the [all-order power formula](optimum.md). The [calculator](budget.py) takes a rational relative loss $0<\varepsilon<1$ and returns the **least** scalar order $n\ge2$ with $R_n\ge1-\varepsilon$ and the minimum switch determinant degree $2n$. It uses Python integers and fractions.

## A continuous estimate within 0.08 scalar orders at every threshold

Write $X=\pi\sqrt{2n}$ and $U(X)=24(1+X)e^{-X}$. By the penultimate section of the power proof,
$$
 U(X)\exp(-50e^{-X})<1-R_n<U(X).
$$
The upper bound is strict since $1+10q<1+24q$ in that argument. Define $Y>0$ by $U(Y)=1-R_n$. Then $Y>X$. Since $-(\log U)'(x)=x/(1+x)\ge6/7$ for $x\ge X$,
$$
 Y-X<\frac{175}3 e^{-X}.
$$
Consequently
$$
 0<\frac{Y^2}{2\pi^2}-n
 <\frac{175}{6\pi^2}\left(2X e^{-X}+\frac{175}3 e^{-2X}\right)<0.08 .
$$
The last expression decreases for $X\ge2\pi$, so $3.14<\pi<22/7$ and $e^{-2\pi}<1/500$ suffice.

For any target solve $U(Y)=\varepsilon$ on $Y>0$, equivalently $Y=-1-W_{-1}(-\varepsilon/(24e))$ using the lower real Lambert branch. Put $a=Y^2/(2\pi^2)$. If $n$ is the first qualifying order, the bound at its threshold and monotonicity give
$$
 \max(2,\lceil a-0.08\rceil)\le n\le\max(2,\lceil a\rceil).
$$
The ceilings agree except when the estimate lies within 0.08 above an integer. This concerns the order of a switch in the small-deficit limit. The required precision of each individual resonance remains unrestricted.

## Verification of the adaptive calculator

The implementation skips Lambert inversion. Strict increase of $R_n$ and convergence to one permit doubling and binary search. Each comparison increases precision until rational intervals separate. Equality at a rational tolerance is impossible because $R_n/\pi$ is positive and [algebraic](../2026-12-19-cubic/identity.md), and $\pi$ is transcendental. This proves termination for each rational input given sufficient computational resources.

* At scale $S$ enclose $\pi$ by the alternating arctangent series in Machin's identity and $\sqrt{2n}$ by integer square root. Round outward in the product.
* For each endpoint $t/S$ of the product, evaluate the exponential at positive argument $t/(S2^k)\le1/2$. Round each Taylor term outwards. Stop at the first term whose upper endpoint is at most $1/S$. The omitted terms sum to at most $1/S$ since successive ratios are at most one half. Reciprocate and square $k$ times with outward rounding.
* For $q^j$ use successive multiplication with outward rounding until the scaled upper bound is at most one. At that exponent and beyond the series tails are bounded by $48 j^3 q^j$, by the coefficient bound in the power proof. The checker verifies $q\le1/500$ at working precision. Use monotonicity of $(H-1)/H$ and interval division for $XqH'/H^2$.

At fixed order the number of Taylor terms and retained exponents is at most logarithmic in $S$. Rounding errors vanish with increasing precision. The **places** parameter sets a working scale with guard digits. The returned rational endpoints certify their own width. When run without arguments the program checks agreement with all 19 [polynomial certificates](../2026-12-19-cubic/verification.md), compares with the nominal centers at finer precision, and tests each threshold and the order immediately below it. The centers alone are floating-point estimates. This comparison cannot replace the proof for unbounded orders.
