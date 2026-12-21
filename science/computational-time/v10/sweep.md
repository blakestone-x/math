# A single nested sweep can encode the metric and potential

## 1. The experiment

Let $g=dr^2+h(r,y)$ be a smooth metric in labeled geodesic polar coordinates around a point in dimension $n\ge2$, and $V$ a smooth real potential. Work on $0<r<B$ before the cut locus, with compact closed balls at interior radii. The upper endpoint $B$ may be infinite. The angular labels and radial distance scale are fixed throughout the experiment. Write $\lambda(\rho)$ for the first Dirichlet eigenvalue of $-\Delta_g+V$ in $r<\rho(y)$. There is no symmetry assumption.

**Proposed theorem.** For any nonnegative integer $k$ and any desired positive tolerance, one can prescribe a single strictly nested family of smooth star-shaped domains
$$
                 \Omega_t=\{r<\rho_t(y)\},\qquad 0<t<B
$$
independently of $g,V$, such that the scalar function
$$
                         t\longmapsto\lambda(\rho_t)
$$
determines both $h$ and $V$ throughout $0<r<B$ in the given coordinates. The family can be arbitrarily close to the ball sweep $\rho_t=t$ in the uniform $C^k$ norm in the parameter and angular variables, and its radial velocity can be uniformly as close to one as desired wherever defined. Every individual boundary is smooth. The motion has $k$ continuous derivatives in $t$ with locally Lipschitz $k$-th derivative, even in each fixed finite angular smoothness norm.

This is an exact infinite-data statement. The prescribed motion deliberately contains a countable collection of jumps in its $(k+1)$-st derivative. The jump sizes tend to zero. The construction neither proves a smooth-in-parameter sweep theorem nor gives a noise tolerance. A round sweep by itself has radically less identifying power, as in the [two-curve analysis](../v9/balls.md). Here the extra information comes from the angular changes of the domains.

## 2. Encoding shape derivatives

Set $m=k+1$. Choose a countable real collection of smooth angular functions $\eta_l$ whose linear span is dense in $C^\infty$ in its usual topology. For example take the spherical harmonics of a fixed reference sphere. Smooth harmonic expansions converge with all derivatives by the rapid decay of spectral coefficients and Sobolev embedding. Choose distinct times $t_j$ and labels $l(j)$ so that the times assigned to each fixed label are dense in $(0,B)$. One can enumerate the pairs of a label and a rational open subinterval, choosing an unused time in that subinterval for each pair.

Define
$$
  P(x)=
  \begin{cases}
      0,&x\le0,\\
      (x/(1+x))^m,&x>0 ,
  \end{cases}
  \qquad
  b(t)=
  \begin{cases}
  t(B-t)/(B(1+B)),&B<\infty,\\
  t/(1+t),&B=\infty .
  \end{cases}
$$
Use positive coefficients $a_j$ decreasing fast enough that $\sum_j a_j\|\eta_{l(j)}\|_{C^s}<\infty$ for every fixed integer $s$. For instance use $\delta 2^{-j}/(1+\|\eta_{l(j)}\|_{C^j})$ with nested norms. Put
$$
         \rho_t(y)=t+b(t)\sum_j a_j P(t-t_j)\eta_{l(j)}(y).
$$
The derivatives of $P$ through order $m-1$ are continuous and bounded, with Lipschitz derivative of order $m-1$. Its derivative of order $m$ has bounded one-sided values, with jump $m!$ at zero. Absolute summability in every fixed angular norm gives the claimed regularity of $\rho$. By taking $\delta$ small the difference from $t$ meets the tolerance and is Lipschitz in $t$ with constant less than $1/2$ in the angular supremum norm. Therefore each ray is swept strictly increasingly. The endpoints are zero and $B$ since $b$ vanishes at the finite endpoints and is bounded. All radial graphs are in range, and their union as leaves covers the punctured coordinate ball.

The one-sided derivatives of order $m$ exist at each $t_j$, with difference
$$
         [\rho^{(m)}]_{t_j}=b(t_j)a_j m!\,\eta_{l(j)} .
$$
This formula holds despite dense switching. Take the difference quotient of the derivative of order $m-1$. Each other summand has equal one-sided limits at this time and the Lipschitz bounds give a summable majorant. Lower derivatives agree.

For a smooth scalar function $\mathcal F$ of the graph, the chain rule therefore gives
$$
     \left[\frac{d^m}{dt^m}\mathcal F(\rho_t)\right]_{t_j}
          =b(t_j)a_j m!\,D\mathcal F(\rho_{t_j})[\eta_{l(j)}].       \tag{1}
$$
One may work in the Banach space $C^1$ of graph displacements. The needed smoothness of $\lambda$ near any fixed leaf follows by the fixed-domain form and projection argument in [Section 2 of the local calculation](local.md). The same holds for any finite shape derivative applied to fixed directions. The coefficient on the right of (1) is known and nonzero.

First apply (1) to $\mathcal F=\lambda$. By continuity in $t$ and the density of times for each label, we have recovered $D\lambda(\rho_t)[\eta_l]$ for every $l$ and every $t$. These are now known scalar functions on the entire interval. Apply (1) again to each of them, then once more to the second shape derivatives. Continuity and angular density give the first three graph derivatives in all smooth directions at every leaf. The same induction would recover derivatives of every finite order. No assumption of analytic continuation of the unknown coefficients is used.

## 3. Removing the unknown angle of incidence

Fix one leaf and one angular chart. In this section write $b=Jd^2$ for the boundary density of [the local calculation](local.md), unrelated to the scalar envelope used above. Here $d=\partial_\nu u$ for the unit positive ground state and $J=\sqrt{\det h}$ evaluated at the graph. Put
$$
    w=d_y\rho,\quad \beta^2=(1+w^{\mathsf T}h^{-1}w)^{-1},\qquad
    M=\beta^2(h+ww^{\mathsf T})^{-1}.
$$
By (1) and (5) of that calculation the first shape derivative supplies $b$, and the leading high-frequency Hessian density for covector $\xi$ is
$$
                     C_1=2b\sqrt{\xi^{\mathsf T}M\xi}.
$$
Thus polarization determines $M$. We also know its first variation along any prescribed graph change $\psi$. Indeed the derivative of the integrated leading term is the limit of the third shape derivative with the two oscillatory arguments divided by their frequency, summing the cosine and sine cases. Section 3 of the local calculation proves the error estimate after this parameter derivative. Localize with smooth squares to recover the pointwise derivative of $C_1$, and differentiate the first variation to get that of $b$. These limits fix the coordinate chart and $\psi$ throughout.

Recovering $h$ from $M$ needs some care. With $z=\beta^2$ one has $w^{\mathsf T}Mw=z(1-z)$, which by itself can give two different inclinations. When $w=0$ we have $h=M^{-1}$. Otherwise choose a smooth $\psi$ with value zero at the point and differential $w$ there. Such a function can be a cutoff linear coordinate function. Along $\rho+\epsilon\psi$ the ambient angular metric is unchanged **at the point**, since its radius and angular coordinates there are fixed. The new slope is $(1+\epsilon)w$. Hold the two outside copies of $w$ fixed in the following contraction. With $q=w^{\mathsf T}h^{-1}w$ the rank-one inverse formula gives
$$
       w^{\mathsf T}M_{\rho+\epsilon\psi}w
              =\frac{q}{(1+(1+\epsilon)^2q)^2}.
$$
Consequently
$$
       z=1+\frac{w^{\mathsf T}D M_\rho[\psi]w}{4w^{\mathsf T}M_\rho w},
       \qquad
       h=z M^{-1}-ww^{\mathsf T}.                                 \tag{2}
$$
This determines the correct branch with no prior bound on the distortion of the unknown metric. When $q<1$ is known in advance, the larger root of $z(1-z)=w^{\mathsf T}Mw$ suffices without the third variation.

Since every point of the punctured coordinate ball belongs to a known leaf, (2) recovers the entire angular metric. This is recovery in the original smooth polar coordinates, independent of the finite smoothness of the parameterization by $t$. The metric derivatives in a normal collar of each leaf are now known, as are its unit normal, $\beta$, $J$ and the boundary derivative $d=-\sqrt{b/J}$.

## 4. Recovering the potential

Use the coefficient of inverse frequency in the shape Hessian as in (7) of [the local calculation](local.md). All geometric quantities and the boundary amplitude are known. Subtracting the explicitly computed contribution with zero local zeroth-order coefficient determines $V-\lambda(\rho_t)$ on the leaf. The scalar trace already gives the absolute $\lambda(\rho_t)$. Hence $V$ is known throughout the punctured coordinate ball. Smoothness gives its value at the center. This completes the proof.

The construction involves three distinct exact limits. The first extracts derivative jumps from the scalar trace. The second uses density in time and in the angular variables. The third sends angular probe frequency to infinity for each fixed angular amplitude. There is no uniform lower bound on the switch sizes in (1). Consequently a finite list of eigenvalues or a finite-precision recording cannot be substituted for this idealized trace by this proof.

## 5. Finite diagnostics

[The check program](sweep_check.py) verifies 320 polynomial jump identities in rational arithmetic and 120 exact matrix inversions in angular dimensions one through five. These cover zero slope and both sides of the incidence ambiguity. The scalar jets exercise the chain rule in (1), without testing the passage to dense times.

It also tests the coefficient signs in the [local expansion](local.md) on a disk with nonconstant potential. On the unit Euclidean disk with $V=r^2$, the positive Dirichlet ground state is proportional to $(1-r^2)e^{-r^2/2}$ with eigenvalue $6$, by substitution. Use the pair $\cos(l y),\sin(l y)$ in the angular coordinate. For $l\ge2$ the regular radial solution for the shape derivative is proportional to
$$
       r^l e^{-r^2/2}M(l/2-1,l+1,r^2),
$$
as follows by substitution into the radial equation, with $M(a,b,z)$ the series solution of $zM''+(b-z)M'-aM=0$ and $M(0)=1$ in its final argument. The angular integral of each test vanishes, so the forcing in the derivative equation is zero. Accordingly the diagonal sum divided by $2\pi b$ with boundary density $b=Jd^2$ is
$$
         2l-1+4 M'(l/2-1,l+1,1)/M(l/2-1,l+1,1).
$$
The first terms predicted by the collar recursion are $2l+1-5/l+4/l^2$. To see the coefficients directly, the logarithmic derivative $\chi=r u_l'/u_l$ of the radial solution satisfies $r\chi'=l^2+r^2 C-\chi^2$ with $C=r^2-6$. Matching the formal expansion starting with $l$ gives $r^2 C/2$ and $-r(r^2 C)'/4$ for its first two inverse powers, and the response is $2\chi(1)+1$. At $l=10^6$ the computed coefficient after removal of all terms through $1/l$ and multiplication by $l^2$ is $3.99999175$. These are diagnostics of local identities, not a simulation of infinitely many switches.
