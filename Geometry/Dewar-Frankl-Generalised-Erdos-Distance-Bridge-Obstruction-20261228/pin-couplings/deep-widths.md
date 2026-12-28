# Arbitrary changes of width at higher split prime powers

**28 December 2026 · Proposed proof for independent review**

[Width argument](widths.md) · [Exact checks](check_deep_widths.py) · [Output](deep-widths-results.txt)

## 1. Result and the two local estimates

Use the setup and notation of [Opposite line directions](widths.md) (W). In particular the initial residue $i$ at nonsplit prime powers fixes the number $m_p(i)$ of possible next symbols at each split level. Their identities may depend on the preceding split symbols. The argument below keeps all of W's squarefree cases and allows a larger class at the higher powers.

**Claim.** At each $p^k\Vert Q$ with $p\equiv1\bmod4$ and $k>1$, allow either of the following.

1. The largest width divided by the smallest is at most $p^{7/4}$.
2. For each initial residue $i$, both projected laws at every history above $i$ are uniform on their supports, and the two projected support sizes $m_{p,+}(i),m_{p,-}(i)$ depend only on $i$.

Under option 2 the joint widths can take any values from $1$ to $p^{2k}$ consistent with these conditions. There is no such projection assumption under option 1 or at a squarefree split level. The proposed conclusion is the same sharp pinned sum as W (1), namely
$$
          \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta} n^2/\sqrt{\log(2n)}
$$
for $Q\le m^{1-\epsilon}$ and $P$ of relative density at least $\delta$ among the allowed sites. This covers, for example, arbitrary switches among points, the two full axes, square balls, and rectangles of different depths at arbitrarily high powers, with the projected sizes specified initially. Translations can depend on all preceding symbols. The [common-origin axis argument](axis-switches.md) allows additional forms of dependence, including adaptive directions.

Here is the reason to use the projections. When the denominator of a rotation contains $p^r$, expansion on one side can only exploit the increase in width on that side. In the reverse comparison a large increase there forces a loss unless the rotation agrees with one through many digits. The usual determinant bound sees two copies of each such digit. On the specified side one can charge the digit only once.

At a fixed split prime, compare two initial residues with different widths. Call the smaller and larger sizes $m_s,m_l$ and put $t=\log_p(m_l/m_s)>0$. Use the following numbers $\alpha,\beta$, local to this prime and pair.

| Condition | $\alpha$ | $\beta$ |
| --- | --- | --- |
| $k=1$ | $\min(1,t)$ | $0$ |
| Option 1 | $t$ | $0$ |
| Option 2 | $\min(t,\max(0,h))$ | $\alpha$ |

Here $h$ is the larger of the two base-$p$ logarithms of projected width ratios, larger joint support over smaller joint support. Fix a choice of option if both hold. Write $q$ for the reduced denominator norm of $u$ and $D=q|1-u|^2$ as in W. With $r=v_p(q)$ and $j=v_p(D)/2$, put
$$
            A_r=p^{\min(r,\alpha)},\qquad
            B_j=p^{-\max(0,t-2j,\beta-j)}.                                \tag{1}
$$
Both $r,j$ are nonnegative integers and at most one is positive.

For the smaller width at the pin and larger at the output $y=x+u(z-x)$ use the factor $p^{-r}A_r$ in W §5. The substitution $x\mapsto y$ gives $p^{-r+t}$ before any improvement. There is also the bound one. When $k=1$ use the free-digit bound $p^{1-r}$. With option 2 at a change, project the same substitution on the expanding side as in [Paths §2](paths.md). The projected input is uniform on its support, and the output has at most the prescribed projected size. This gives $p^{-r+h}$.

In the reverse width order use $p^{-r}B_j$. At changes this is the ordinary substitution factor $p^{-r-t}$. At unchanged singularities $1-u$ has order $j$ on **each** side. The two-dimensional substitution gives $p^{2j-t}$. For option 2 use also the projected substitution on the side realizing $h$, with inverse absolute Jacobian $p^j$. This gives $p^{j-h}$, sufficient for (1) together with the trivial bound. At a nonsingular unchanged level the reverse factor is $p^{-t}$ as in W §5, including the recovery of the tested exclusion. An equal-width pair needs only $p^{-r}$ throughout. All factors here have the same normalization costs as W, except for singular unchanged tests where we may have discarded the test in using a substitution. We address that cost below.

## 2. Divisors with arbitrary multiplicities

W (2) extends to coprime split-supported integers $d,f$ with no squarefree requirement, asking for $d\mid q$ and $f^2\mid D$. Multiply the right side there by $d^{5\lambda/2}$, where $\lambda=1/\log(2U)$. Indeed peel off all the requested signed powers of $d$. The number of sign choices is still $2^{\omega(d)}$. On both split sides the congruences for $u$ hold through the requested powers of $f$, so the spacing bound is unchanged. The geometric series starting at $v_p(d)$ instead of one in the other estimate costs at most $C_3 p^{(-1+5\lambda)v_p(d)}$ per required prime. Taking the square root gives the stated factor.

Expand $A_{v_p(q)}$ as $1+\sum_{r\ge1}(A_r-A_{r-1})1_{p^r\mid q}$, and $B_{v_p(D)/2}$ as $B_0+\sum_{j\ge1}(B_j-B_{j-1})1_{p^{2j}\mid D}$. These coefficients are nonnegative. The first expansion is used only on levels where the output is wider, and the other only on levels where the pin is wider. Thus $d,f$ are coprime. In a nonzero term $v_p(d)-1<\alpha\le t$ for each $p\mid d$. Since $p\le2U$ there, the extra factor $d^{5\lambda/2}$ is at most
$$
                       e^{5\omega(d)/2} N_{il}^{5\lambda/2},
$$
where $i,l$ here denote the pin and **output** selectors, and $N_{il}$ is W's symmetric product of width ratios. Absorb the first factor into the constant per distinct prime of $d$.

For a single prime the factors replacing those in W (5) are therefore
$$
 \begin{aligned}
  F_s &=1+C_2\sum_{r\ge1}(A_r-A_{r-1})p^{-(1-s)r},\\
  G_s &=B_0+\sum_{j\ge1}(B_j-B_{j-1})p^{-sj}.
 \end{aligned}                                                            \tag{2}
$$
For the first term in W (5) use $F_{1/2}$ on increases and $G_1$ on decreases. For the second use $F_0$ on increases and $G_{1/2}$ on decreases. The same $C_2$ suffices both ways, independently of $U$.

## 3. Local power savings

For any list of the primes and their parameters we have, with $T=\prod p^t$ on that list,
$$
       \prod F_{1/2}G_1\ll T^{-1/8},\qquad
       \prod F_0\ll T^{1/256},\qquad \prod G_{1/2}\ll T^{-1/8}.              \tag{3}
$$
For $t\le1/4$ the $F$ factors are bounded by their counterparts in W (6) at width ratio $p^t$ and the $G$ factors equal those in W. This handles arbitrarily small positive $t$.

For $t>1/4$, the sums have at most $\lceil t\rceil$ nonzero increments each. For all three cases in §1,
$$
         F_{1/2}\ll(1+t)p^{\alpha/2},\qquad F_0\ll1+t,\qquad
         G_{1/2}\ll(1+t)p^{-t/4}.
$$
Indeed $\min(r,\alpha)-r/2\le\alpha/2$ and $j/2+\max(0,t-2j)\ge t/4$. Under option 2, $j+\max(0,t-2j,\alpha-j)\ge\max(t/2,\alpha)$, so
$$
              F_{1/2}G_1\ll(1+t)^2p^{\alpha/2-\max(t/2,\alpha)}
                          \le (1+t)^2 O(p^{-t/4}).
$$
In the squarefree case and under option 1, $B_j=1$ for $j\ge1$. For $1/4<t\le1$ this gives $F_{1/2}G_1\ll p^{-t/2}$. For $1<t\le2$ with $k=1$ it gives $O(p^{-1/2})$. In option 1 with $1<t\le7/4$ use the actual two increments to get
$$
           F_{1/2}G_1\ll (p^{1/2}+p^{t-1})p^{-1}\ll p^{-t/7}.
$$
For large enough primes the fixed constants and the polynomial factors in $1+t$ are absorbed by the slack in the exponents of (3), uniformly for $t>1/4$. For each smaller prime the excess is bounded independently of $t$ by the same slack. This proves (3).

## 4. Transfer and limitations

Let $K$ be the product of the bounds of §1, including $p^{-r}$ outside $Q$. The argument of W §3 with (3) in place of W (6) gives an orientation depending only on the two initial residues in which
$$
           \sum_u C_0^{\omega(q)}q^{2\lambda}K
                   \ll (\log(2U))^{O(1)} N_{il}^{-1/256+5\lambda/2}
                   \ll (\log(2U))^{O(1)} N_{il}^{-1/512}
$$
for sufficiently large $U$. We may multiply $K$ by the normalization for every singular tested prime at cost at most $\prod_{p\mid D}(1-1/p)^{-1}\le(1+\log D)^{O(1)}$ by the reciprocal prime estimate. Since $D\le4q$, this is at most $(\log(2U))^{O(1)}q^\lambda$. Thus the comparison sum with all normalizations still admits the factor $q^\lambda$.

Apply W §§4–7 with $1/512$ as the exponent in the direction estimate, so the endpoint ordering in W §6 uses $1/1024$. The large-variation contribution per dyadic interval is now $O(U^{-1/102400+o(1)})$. For small variation, use the original two-dimensional substitution at all changes, keeping just the input test at unchanged levels. This uses only the product of the actual increase ratios and needs no cap on them. The large-prime argument in W §6 is then unchanged. In the close case W (11) still follows from the ordinary substitution and the input tests, and even one factor $q^\lambda$ suffices since $9/20-9/50>1/10$. This proves the stated extension under the same inputs as W.

With only the two-dimensional estimates, at $t=2$ and $k\ge2$ the increase through $r=2$ can give order $p$ in $F_{1/2}$ and the decrease at $j=1$ can leave order $1/p$ in $G_1$. Their product need not be small by those estimates. Option 2 rules out paying both worst costs for the same pair of profiles. The argument still does not settle unrestricted higher powers or arbitrary correlated restrictions. The [finite checks](check_deep_widths.py) test (1)–(3) and this limitation. The estimates require independent review.
