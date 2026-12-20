# A second power in place of the logarithm

Use the notation and determinant argument of [logarithmic companions](cauchy.md). The same extended Chebyshev and quadrature conclusions hold for
$$
        (r+p_j)^{-\alpha-k},\qquad
        r^\beta(r+p_j)^{-\alpha-k},\qquad 0\le k<h_j,
$$
when $\alpha>0$ and $0<|\beta|<\min(1,\alpha)$. It is enough to consider $\beta>0$, since multiplication of the whole family by a positive power of $r$ interchanges the two cases. The proof replaces the principal-value identity by a beta-integral transform.

## 1. Two positive series

Let $c=1/[\Gamma(\beta)\Gamma(1-\beta)]$. Push the positive measure
$$
     c\,a^{\beta-1}(1-a)^{-\beta} b^{\alpha-\beta-1}(1-b)^{\beta-1}\,da\,db,
              \qquad 0<a,b<1,
$$
forward under $t=a/b$ and call its density with respect to $dt/t$ the function $H(t)$. Substitution gives
$$
 H(t)=
 \begin{cases}
 c t^\beta\displaystyle\int_0^1 b^{\alpha-1}(1-tb)^{-\beta}(1-b)^{\beta-1}\,db,
       &0<t<1,\\
 c t^{\beta-\alpha}\displaystyle\int_0^1 a^{\alpha-1}(1-a)^{-\beta}(1-a/t)^{\beta-1}\,da,
       &t>1.
 \end{cases}
$$
Expanding the binomial factors gives convergent series
$$
 H(t)=\sum_{k\ge0} A_k t^{\beta+k}\quad(t<1),\qquad
 H(t)=\sum_{k\ge0} B_k t^{\beta-\alpha-k}\quad(t>1),
$$
where $A_k=c(\beta)_k\mathrm B(\alpha+k,\beta)/k!$ and $B_k=c(1-\beta)_k\mathrm B(\alpha+k,1-\beta)/k!$. Here $(a)_k$ is the rising factorial and $\mathrm B$ the beta function. All coefficients are strictly positive and $O(1/(k+1))$ by the standard gamma ratio estimate. Consequently $H$ has at most logarithmic growth at 1 and its derivatives of order $l\ge1$ there are $O(|t-1|^{-l})$ from either side.

## 2. Transform of the power companion

For $r,z>0$,
$$
 z^{-\beta}r^\beta(z+r)^{-\alpha}
       =\int_0^\infty H(t)\frac{d}{dt}[t^\alpha(zt+r)^{-\alpha}]\,dt.   \tag{1}
$$
By scaling it suffices to set $z=1$. Take Mellin transforms in $r$ with $0<\operatorname{Re}s<\alpha-\beta$. The right side becomes
$$
 \alpha\mathrm B(s+1,\alpha-s)\int_0^\infty H(t)t^s\,\frac{dt}{t}
     =\alpha\mathrm B(s+1,\alpha-s)c\,
        \mathrm B(s+\beta,1-\beta)\mathrm B(\alpha-s-\beta,\beta)
     =\mathrm B(s+\beta,\alpha-s-\beta).
$$
This is the Mellin transform of the left side. All integrals are absolutely convergent in the given strip, by the same computation with $\operatorname{Re}s$. Fourier uniqueness after the logarithmic change of variable and continuity give (1).

For an arbitrary evaluation and derivative functional $\mathcal L$ at fixed positive $r$ nodes let $R(x)=\mathcal L_r[(x+r)^{-\alpha}]$ and $L(z)=\mathcal L_r[r^\beta(z+r)^{-\alpha}]$. By (1),
$$
             z^{-\beta}L(z)=z^{-\alpha}\int_0^\infty H(x/z)G'(x)\,dx,
                   \qquad G(x)=x^\alpha R(x).                     \tag{2}
$$
The substitutions and $r$ derivatives are justified by the bounds of Section 1. In particular $G'=O(x^{\alpha-1})$ near zero and $O(x^{-2})$ near infinity.

At any common zero $p$ of $L,R$ of order at least $h$, one obtains for $0\le l<h$
$$
           \int_0^\infty R(x)\partial_z^l K(x,p)\,dx=0,
          \qquad K(x,z)=-x^\alpha z^{-\alpha-1} H'(x/z).          \tag{3}
$$
To justify this, truncate the integral in (2) at $x=z(1\pm\epsilon)$. After setting $t=x/z$, the removed contribution tends to zero together with any fixed number of $z$ derivatives locally, since $H(t)$ is locally integrable. Differentiate the truncation at fixed $x$ instead. At $z=p$, the boundary terms tend to zero since $G'=O(|x-p|^{h-1})$ and at most $l-1$ derivatives have been taken on a boundary integrand, giving $O(\epsilon^{h-l}(1+|\log\epsilon|))$. Now integrate by parts in $x$. The boundary terms vanish by the same bound, using $G=O(|x-p|^h)$, and by the power estimates at zero and infinity. The integrals in (3) are absolutely convergent since the local singularity after multiplication by $R$ is at worst $O(|x-p|^{h-l-1})$.

## 3. The minor signs

For $x<z$, $K(x,z)$ is a negative sum of terms $x^{U+k}z^{-1-U-k}$ with strictly positive coefficients, where $U=\alpha+\beta-1$. For $x>z$, it is a positive sum of terms $x^{V-k}z^{-1-V+k}$ with strictly positive coefficients, where $V=\beta-1$. This follows by differentiating the two series of Section 1 and using $\beta<\alpha$.

Because $U>V$, the argument in [Section 1 of the logarithmic theorem](cauchy.md) gives the very same Cauchy minor signs. For completeness, when the $x$ list splits into $a$ points below the $z$ list and $b$ above it, the $x$ coefficient sign is $(-1)^{a+b(b-1)/2}$, and the $z$ evaluation sign is $(-1)^{a(a-1)/2}$ by separation of the two exponent ranges. The negative transpose has the same series structure with $U,V$ replaced by $-1-V,-1-U$, respectively. Thus this also handles the opposite split. All alternating cases follow from the identical Desnanot–Jacobi induction.

Confluent columns at $p_j$ of multiplicities $h_j$ therefore have the same weak signs as in the logarithmic theorem. Strictness when all $x$ arguments exceed all $p_j$ follows from the second series alone. In finite truncations every Cauchy–Binet term has the same sign, also for the repeated columns, since powers with strictly increasing exponents have strictly positive confluent evaluation determinants on increasing positive arguments. At least one term persists, and convergence of the differentiated series preserves strictness.

Finally, (3) is precisely the integral orthogonality needed in [Section 3 of the logarithmic theorem](cauchy.md). The remaining determinant integration and positive quadrature arguments there apply verbatim. This proves the claim.
