# Second correction to colored-tree rigidity

Use $r=e^{-1}$. In the notation and sampling model of [the main proof](theorem.md), as both $n,k$ tend to infinity,
$$
\log(B(n,k)/A(n,k))
=-\frac{n r^2}{k}-\frac{n r^4}{k^2}-\frac{r^2}{k}
 +O\left(\frac{n}{k^3}+\frac1{k^2}+\frac1{nk}+\frac1{n^2}\right).
$$
In particular, when $n=k$, the first relative correction to the limit $e^{-r^2}$ is $-(r^2+r^4)/k$.

Color the root as in the main note. Let a sign $s=+1$ designate all trees and $s=-1$ rigid trees. The unmarked rooted multiset transform uses $F(z^m)/m$ at index $m$; the rigid transform uses $(-1)^{m-1}F(z^m)/m$, since it chooses a set of distinct rigid branches. Both transforms count $k$ one-vertex and $k^2$ two-vertex rooted types. The analytic perturbation of $Y=x\exp(Y+H_s)$ therefore has the expansion
$$
H_s(x)=\frac{s x^2}{2k}+
 \frac{x^3/3+s x^4/2}{k^2}+O(k^{-3})
$$
on a fixed neighborhood of $x=r$, uniformly with derivatives on a smaller neighborhood. This follows by retaining the two terms at multiset index two, the first at index three, and bounding the tail as in the main note. Let $\rho_s\exp H_s(\rho_s)=r$ and $\ell_s=\log(\rho_s/r)$. Substitute $\ell_s=-H_s(re^{\ell_s})$ and first use $\ell_s=-s r^2/(2k)+O(k^{-2})$. Substitution back gives
$$
\ell_s=-\frac{s r^2}{2k}
 +\frac{r^4/2-r^3/3-s r^4/2}{k^2}+O(k^{-3}),
$$
so $\ell_+-\ell_-=-r^2/k-r^4/k^2+O(k^{-3})$. The log ratio of the two leading transfer prefactors is $-r^2/k+O(k^{-2})$ by $1+\rho_s H_s'(\rho_s)=1+s r^2/k+O(k^{-2})$.

For the ratio's error, use the same common-domain square-root transfer as in the main proof but retain the singular term of degree $3/2$ and discard the analytic terms up to degree two. The remainder is $O(|1-v|^{5/2})$ uniformly, so the transfer relative error after the $1/n$ correction is $O(n^{-2})$. The coefficient of the $1/n$ correction, divided by the leading prefactor, is an analytic expression in $g_s'(1)$ and $g_s''(1)$, where $g_s$ is the normalized inner map in the main proof, plus the universal next term in the coefficient of $(1-v)^{1/2}$. Both maps differ from the identity, with their derivatives, by $O(k^{-1})$. The two $1/n$ coefficients thus differ by only $O(k^{-1})$. Combining the exponent, prefactor, and relative correction proves the displayed expansion.
