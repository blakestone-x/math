# One fixed energy can miss a real potential almost completely

## 1. The missing side of the two-energy result

Fix **any** real energy $E$, a dimension $d\ge2$ and $m>0$. In a sufficiently small ball $B_R$ we construct real radial $C^m$ potentials $q_N$ supported in $B_{R/2}$ with
$$
 \begin{aligned}
          \|q_N\|_{C^m}&\le C,\qquad
          c N^{-m}\le\|q_N\|_\infty\le C N^{-m},\\
  (\Lambda_{q_N}(E)-\Lambda_0(E))Y_\ell&=0
                       \quad(0\le \ell<N),
 \end{aligned}  \tag{1}
$$
for every spherical harmonic of the indicated degree. The constants depend on the fixed parameters. Any positive regularity budget is permitted, reducing $c$ if necessary. The energy is below the first Dirichlet value on the small ball. For every fixed $s\ge0$ the full difference has norm $H^{-s}\to H^s$ at most $C_s e^{-c_s N}$.

**Proposed consequence.** In any smooth bounded domain at any one free nonresonant energy, real potentials can have size $\epsilon$ and produce a change from **zero** of at most $\exp(-c\epsilon^{-1/m})$, even in the strong norms above. The support may be confined to any preassigned open interior ball. The conclusion also holds for smooth potentials with a uniform $C^m$ bound if the exact cancellations in (1) are relaxed to exponentially small errors. By the [two-energy result](zero.md), keeping the second potential fixed at zero makes this exponential invisibility impossible on any nondegenerate energy interval in a free spectral gap for sufficiently small real potentials. A different potential is designed for each single energy.

**Method and precedents.** We prescribe a finite list of zero Laplace moments in [Simon's $A$-amplitude](https://arxiv.org/abs/math/9906118). The connection to radial boundary data is established in [stable factorization via the Born approximation](https://arxiv.org/abs/2402.06321). For the nonzero energy case see also [Macià, Meroño and Sánchez-Mendoza](https://arxiv.org/abs/2501.05889). Our task is to obtain the uniform regularity at the center, the size and the exact cancellations simultaneously. At zero energy Sections 2 and 3 suffice. At nonzero energy we first remove finitely many slow terms of the reference potential by first-order Darboux transformations and restore them after prescribing the moments. We include the argument since decay in a logarithmic radial variable alone need not give smoothness at the origin. Priority has not been established.

## 2. Realizing a small amplitude with fast decay

Set $t=-\log(r/R)$ and $\alpha=(d-2)/2$. For the radial coefficient of degree $\ell$ write $u(r)=e^{\alpha t} y(t)$. Then
$$
 y''=(\kappa^2+Q)y,\qquad
 Q(t)=R^2 e^{-2t}(q(Re^{-t})-E),\qquad
 \kappa=\ell+\alpha .
$$
Use the solution asymptotic to a nonzero multiple of $e^{-\kappa t}$ at infinity, bounded for $\kappa=0$. Its logarithmic derivative at zero, denoted by $m_Q(\kappa)$, gives the outward eigenvalue $-(\alpha+m_Q(\kappa))/R$. This selects the regular radial solution. In the applications below its logarithmic derivative at large $t$ is $-\kappa+O(e^{-2t})$, giving finite energy also in the case $\kappa=0$.

Let $F$ be a small real amplitude on the half-line. In variables $t,x\ge0$ solve
$$
 A(t,x)=F(t+x)+\int_0^t (A(s,\cdot)*A(s,\cdot))(x+t-s)\,ds,       \tag{2}
$$
where $(f*g)(u)=\int_0^u f(v)g(u-v)\,dv$. Put $\mathcal T F(t)=A(t,0)$. For $\nu>0$, integer $K\ge1$ and $N\ge1$, use the supremum norm of derivatives of order $i\le K$ multiplied by
$$
               N^{-i} W(t+x),\qquad W(z)=(1+z)^2 e^{\nu z};
$$
take the maximum over all derivatives, with the one-variable version for $F$. The following estimates have constants depending on $K,\nu$, independent of $N$.

The bilinear integral in (2) has norm at most $C$ times the product of the norms. Indeed
$$
 \int_0^u \frac{dv}{W(s+v)W(s+u-v)}
                 \le C e^{-\nu s}/W(s+u).
$$
Split at $u/2$ and use the larger argument to absorb $(1+s+u)^2$. Derivatives in $x$ apply to the convolution and its endpoint terms. Differentiation in $t$ does the same and adds terms at $s=t$. Each endpoint term is either a convolution or a product evaluated at arguments $0,u$ in the second variable, with total derivative order at most that taken. The same weight bound holds for those products. Inside the time integral $s+u=t+x$ and the exponential is integrable in $s$. This proves the estimate, also at order zero alone.

Thus contraction in a small ball gives $\mathcal T F=F+\mathcal R F$, with $\mathcal R$ Lipschitz of constant $C\eta$ on a ball of small radius $\eta$. This also holds in the weighted order-zero norm. Given any sufficiently small reference $Q_*$ in the norm with $N=1$, a second contraction $F=Q_*-\mathcal R F$ gives $F_*$ with $\mathcal T F_*=Q_*$. We may shrink the radii to ensure $C\eta<1/4$. The construction is causal. If two initial data agree up to $x=a$, their solutions agree for $t+x\le a$, by (2) or Picard iteration.

Differentiating (2) gives $A_t=A_x+A*A$. For every $\kappa\ge0$, put $P(t)=\int_0^\infty A(t,x)e^{-2\kappa x}dx$. Then $P'=-\mathcal T F+2\kappa P+P^2$. Thus $-\kappa-P$ is the logarithmic derivative of the regular half-line solution by the Riccati equation and exponential decay. In particular
$$
        m_{\mathcal T F}(\kappa)
                 =-\kappa-\int_0^\infty F(x)e^{-2\kappa x}dx .       \tag{3}
$$
This proof directly handles the endpoint $\kappa=0$.

## 3. Prescribing the missing modes

Choose an integer $K>m$ and an integer $L$ large enough that $\nu=2L+1>K+2$. Use the preceding construction for a small reference $Q_*$ at this weight. Fix $a=1$ and $\Delta=1/(N+1)$. Define real coefficients $c_j$ by taking the coefficients of the polynomial
$$
             \prod_{\ell=0}^{N-1}(z-e^{-2(\ell+\alpha)\Delta})
$$
and dividing by the largest absolute coefficient. For a smooth nonnegative bump $\psi$ of height one supported strictly in $(0,1)$, set
$$
        F_N(x)=F_*(x)+b N^{-m}\sum_{j=0}^N
                  c_j\psi((x-a-j\Delta)/\Delta) .                   \tag{4}
$$
The bumps are disjoint. All the scaled norms of the perturbation used in Section 2 are at most $C b N^{-m}$, and the supremum is exactly $b N^{-m}$. In its Laplace transform each shift contributes the corresponding power of $e^{-2\kappa\Delta}$, so (3) gives exact equality for the first $N$ parameters. The transformed potentials $Q_N^*=\mathcal T F_N$ coincide with $Q_*$ on $[0,1]$. They differ by at most $C b N^{-m}$ in the weighted scaled norm, and by at least $c b N^{-m}$ somewhere on $[1,2]$. Indeed use a point where the weighted absolute value of the bump sum is maximal and the order-zero Lipschitz bound for $\mathcal R$. Constants can be fixed by taking $b$ sufficiently small.

For $E=0$ take $Q_*=0$. Returning to physical coordinates costs two powers of inverse radius and at most one more per derivative. The weight $\nu>K+2$ absorbs all of them. The resulting perturbation has physical derivatives of order $i\le K$ bounded by $C b N^{i-m}$, vanishing at the center. Interpolation gives the claimed $C^m$ bound. The support and size follow from the agreement and separation intervals. This proves (1) for $E=0$.

## 4. Removing the reference tail for arbitrary energy

The actual reference potential on the half-line is $V_0(t)=-R^2E z$ with $z=e^{-2t}$. It decays too slowly for the preceding weight. We turn it into a reference that starts at $z^{L+1}$ by $L$ explicit transformations. We may choose $R$ small once, independently of $N$.

For $j=1,\ldots,L$ let $f$ solve $f''=(j^2+V_{j-1})f$ with $f=e^{-jt}(1+O(z^j))$. Write $D=f'/f$ and put
$$
                     V_j=V_{j-1}-2D'.
$$
Inductively $V_{j-1}$ is analytic in $z$ near $[0,1]$, small and starts at degree $j$. To see existence, write $f=e^{-jt}\sum_{n\ge0}a_n z^n$ with $a_0=1$. For $n>0$ the recurrence is
$$
      4n(n+j)a_n=[z^n]\left(V_{j-1}\sum_{i\ge0}a_i z^i\right).
$$
In the norm of absolutely summable coefficients weighted by $2^n$ this is a contraction for small $V_{j-1}$. The recurrence also bounds the first two $t$ derivatives of the series factor in that norm. The factor stays close to one. If the coefficient of $z^j$ in $V_{j-1}$ is $v$, that of $D$ is $-v/(4j)$. Hence $2D'$ cancels precisely the leading term. This proves the induction, with smallness preserved through finitely many steps by decreasing $R$. Thus $Q_*=V_L$ is as small as required in Section 2. The spare decay $2(L+1)>\nu$ absorbs the polynomial weight and analyticity bounds every fixed derivative.

Now use (4) at this reference. We will undo the transformations in reverse order. At step $j$ write $V$ for the current potential, either the reference $V_j$ or its perturbed version. Solve
$$
      B'=V+j^2-B^2,\qquad B(0)=-D(0),\qquad
      \widehat V=V-2B',                                          \tag{5}
$$
using the **same** initial value from the reference in both cases. On the reference this gives $B=-D$ exactly and $\widehat V=V_{j-1}$ by $D'+D^2=j^2+V_{j-1}$. The estimates in Section 5 show $B$ stays close to $j$.

For any regular solution $y$ at parameter $\kappa$, $\widehat y=y'-By$ satisfies $\widehat y''=(\kappa^2+\widehat V)\widehat y$ by differentiation. The leading multiplier at infinity is $-\kappa-j\ne0$. At the left endpoint the log derivative transforms by
$$
             \widehat m=-B(0)+\frac{\kappa^2-j^2}{m_V(\kappa)-B(0)}. \tag{6}
$$
The denominators stay away from zero. Initially $m_V=-\kappa+O(\eta)$ by (3). If $B(0)=j+O(\eta)$, (6) keeps the deviation from $-\kappa$ at most $C_j\eta$ uniformly for $\kappa\ge0$, by subtracting the formula at $m_V=-\kappa,B(0)=j$. Take the initial smallness sufficient for the finite list. At $\kappa=j$ the numerator vanishes and the transformation is still valid. Thus agreement of the first $N$ log derivatives survives every step. Support in $t\ge1$ of each difference also survives by ODE uniqueness.

## 5. Regularity and amplitude after undoing the transformations

We give details to exclude both a loss of smoothness at the origin and a loss of separation. At step $j$ the input has an expansion
$$
         V=\sum_{n=j+1}^L v_n z^n + V_{\rm rem},\qquad
         |\partial_t^i V_{\rm rem}|\le C_i N^i e^{-\nu t},\quad 0\le i\le K .
$$
The coefficients and weighted bounds are small. For differences between perturbation and reference all bounds carry a factor $O(b N^{-m})$ in place of the smallness constant. This holds at $j=L$ by construction. Write $B=j+\beta$. Then
$$
                  \beta'+2j\beta=V-\beta^2 .
$$
The integral equation with kernel $e^{-2j(t-s)}$ for $0\le s\le t$ is a contraction on a small ball in $\sup e^{2jt}|\beta(t)|$. Indeed the forcing decays at a strictly faster rate than $2j$ and the square is $O(e^{-4jt})$. It gives the same weighted difference estimate. The equation gives derivative bounds through order $K+1$, with $\partial_t^i\beta$ costing at most $N^{\max(i-1,0)}$, by induction and the product rule.

The leading coefficient of $\beta$ at $z^j$ is
$$
           \beta(0)+\int_0^\infty e^{2js}(V-\beta^2)(s)\,ds .
$$
It is small, with the same Lipschitz bound for differences. Subtract it times $z^j$ to leave the negative tail integral multiplied by $e^{-2jt}$. This improves the exponent to $\min(2j+2,\nu)$. Repeat by substituting the known expansion in $V-\beta^2$. Each term $c z^n$ with $n>j$ gives coefficient $c/(2j-2n)$ and each remainder of exponent $\sigma>2j$ retains that exponent under the tail integral. Every additional known term improves the remainder through the next even exponent or $\nu$, since the error in squaring gains at least $2j$. The same estimates follow for differences by subtracting the products. Differentiating the remainder equation gives the derivative estimates through order $K+1$ at the final rate $\nu$, using the bounds for $V$ through order $K$. There is no resonant forcing at exponent $2j$. Consequently (5) has the asserted expansion starting at $z^j$, proving the induction.

After the last step the physical difference is the half-line difference divided by $R^2 z$. The polynomial part is a smooth polynomial in $r^2$. The remainder again has enough decay for all physical derivatives through order $K$, with order $i$ bounded by $C b N^{i-m}$. This proves the upper bounds including Hölder regularity. For separation observe that (5) is reversible on $[0,2]$ with a uniformly Lipschitz inverse in sup norm. In fact $B'=B^2-j^2-\widehat V$ with the same known initial value. Gronwall controls the difference of $B$ there, and $V=\widehat V+2B'$ then gives the input difference bound. Iterating back to the separation on $[1,2]$ proves the lower bound on physical amplitude.

## 6. From vanishing entries to the full claim

By radial symmetry the small-ball response is diagonal on spherical harmonics. For $\ell\ge N$ the free solution of degree $\ell$ and unit boundary norm has interior norm at most $C 2^{-\ell}$ on $B_{R/2}$ by the radial series in the [rotation argument](rotation.md). The perturbed one has the same bound by a uniformly bounded Dirichlet resolvent correction. Green's identity gives a difference at most $C4^{-\ell}$ there, proving the exponential bound in all stated norms by (1).

Inside a larger domain use the same small ball. Pair solutions of the two global problems with arbitrary unit $H^{-s}$ smooth traces. Their traces on the small sphere are bounded in $L^2$ by the interior free estimates and the uniform perturbed Dirichlet resolvent applied to supported forcing, as in Section 4 of the [two-energy proof](zero.md). Their global pairing equals the small sphere response difference tested on those traces by Green's identity. This proves the claim without a global symmetry assumption. To obtain smooth examples mollify each compactly supported potential in physical coordinates with sup error below $e^{-C N}$ for a chosen large $C$. The supports remain in a common interior ball, the $C^m$ bounds persist, and the response changes by at most a constant times the sup error by the same interior solution estimates. Taking $N$ comparable to $\epsilon^{-1/m}$ gives the stated instability in separation units.

## 7. Numerical tests and a failed cutoff

[The first program](radial_check.py) uses the same translated-bump construction with fixed test spacings for $N=2,3$ at zero energy in three dimensions. It solves (2) and then separately integrates the radial equation. At the finest resolution the nominally invisible eigenvalue changes were below $5.2\times10^{-12}$. Dropping the convolution in (2) left a constant-mode error above $2.4\times10^{-7}$ in magnitude.

[The second program](darboux_check.py) starts with the unit-ball free reference at $E=0.8$ and removes three terms, inverts (2) for the small reference by fixed point iteration, adds the two-zero amplitude and reverses the three transformations. The sampled peak potential was about $0.324$. The first attempt stopped the logarithmic coordinate at $t=6$. That truncation omitted the restored $e^{-2t}$ tail and left an apparent constant-mode signal of roughly $6\times10^{-10}$. The program retains that adverse comparison. Continuing (5) and the forward calculation to $t=10$ and integrating on the uniform grid gave first-two-mode residuals below $2.2\times10^{-12}$ at the finest spacing. The third mode changed by $1.54\times10^{-8}$. For this same potential at $E=1.8$ the constant mode changed by $1.42\times10^{-9}$. The residuals are not monotone under refinement. These are floating-point checks without validated error enclosures.
