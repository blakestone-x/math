# Splicing simple and repeated poles

## 1. Result

Use the [directional power problem](../2026-12-19-directional-maximum/README.md). Put $L=\log(1/\varepsilon)$ for absolute power loss $\varepsilon$, and let $d_k$ be the least determinant degree attainable with at most $k$ distinct poles in the lower half-plane. Pole multiplicities count fully in degree and once in the location budget. Let $c=3/\pi^2$.

**Proposed theorem.** For every $k/L\to\infty$,
$$
                 d_k=\max\{cL^2,\ 2cL^2-k\}+o(L^2).             \tag{1}
$$
The upper estimate holds simultaneously with peak proper delay $O(1/\sqrt\varepsilon)$, exact probe balances and equality at the reference heat. The ideal state and voltage stay fixed. Thus throughout the regime $L\ll k\ll L^2$ the sharp degree coefficient is twice the unrestricted one. For each additional location at the scale $L^2$ the leading degree drops one for one, until it reaches the unrestricted coefficient.

The lower estimates are $d\ge(c-o(1))L^2$ from the [degree theorem](../2026-12-19-directional-maximum/cost.md) and $d+k\ge(2c-o(1))L^2$ from the [semicircle bound](semicircle.md). Here we prove the upper estimate.

## 2. What one gate must do

Use the twelve single changes and the two-port product of Sections 4 and 5 of the degree theorem. Put $\xi$ equal to a sufficiently small fixed multiple of $\varepsilon$ and write
$$
 \ell=\log(1/\xi),\qquad a=\sqrt\xi,\qquad W=\ell^2,\qquad
 T=\log(W/a)=\ell/2+2\log\ell .
$$
Let $x$ denote distance **with sign** in energy from one movable change. A gate should interchange its two ports to the right and leave them in place to the left, up to phases. Its wrong probability $h(x)$ need only satisfy
$$
 h(x)\le C e^{-2u}(1+u)^{-2}+C\xi^2,\qquad
 u=\log(|x|/a),\qquad a\le |x|\le W/2 .                         \tag{2}
$$
Use the bound one elsewhere. On fixed neighborhoods this gives $\int h=O(a)$ and $\int |x|h=O(\xi)$. Away from the changing points the errors are $O(\xi)$ up to a region in the tails of negligible Fermi weight.

For clarity a real rational probability $q(x)$ between zero and one everywhere, with denominator $|\Delta(x)|^2=\Delta(x)\Delta^\#(x)$, where $\Delta$ has only lower roots and $\#$ denotes coefficient conjugation, gives a gate of determinant degree exactly $\deg\Delta$. Factor the nonnegative real polynomials $(1-q)|\Delta|^2$ and $q|\Delta|^2$ on the line as $|P|^2$ and $|Q|^2$, respectively. Conjugate-pair factorization and halving even real multiplicities suffice. Then
$$
        \frac1\Delta\begin{pmatrix}P&Q\\-Q^\#&P^\#\end{pmatrix}
$$
is unitary on the line, analytic and contractive above it, with determinant $\Delta^\#/\Delta$. There are no additional pole locations. A translation to the actual cut can be done **after** factorization, so the gate varies continuously with endpoint position. For a denominator root of width $\gamma$ and multiplicity $m$, its contribution to the trace bound on delay is at most $2m/\gamma$. It will suffice to have $\sum m/\gamma=O(1/a)$ per gate.

We construct a gate for any fixed $0\le\alpha<1$, with counts
$$
   d_{\rm gate}\le (2-\alpha)\frac{\ell^2}{4\pi^2}+o(\ell^2),
   \qquad k_{\rm gate}\le\alpha\frac{\ell^2}{4\pi^2}+o(\ell^2).    \tag{3}
$$
When $\alpha=0$ the second estimate will respect an arbitrarily specified budget growing faster than $\ell$. Split the logarithmic interval at $b=\sqrt\alpha\,\ell/2$ and write $R=a e^b$. The inner range uses a gate with simple poles, the outer range a gate with repeated poles. The latter must reach high accuracy immediately upon entering the outer range. A correction at the lower end of its interpolation interval handles this requirement.

## 3. A repeated set of widths

For $k/\ell\to\infty$ take a mesh size $\delta$ tending to zero with $\ell/\delta=o(k)$ and $1/\delta=o(\ell)$, for instance $\delta=\max(\sqrt{\ell/k},1/\sqrt\ell)$. We construct distinct widths $\gamma_j$ in $[R,W]$ with positive even multiplicities $m_j$ such that
$$
 N=\sum m_j=\frac{2}{\pi^2}(T^2-b^2)+o(\ell^2),\qquad
 \#\{j\}=O(1+\ell/\delta),\qquad
 \sum\frac{m_j}{\gamma_j}=O(1/a),
$$
$$
 A_0(t)=\prod_j\left(\frac{t^2-\gamma_j^2}{t^2+\gamma_j^2}\right)^{m_j}
     \le C e^{-v}(2+v)^{-6},\qquad
         v=\log(t/a),\quad R\le t\le W .                         \tag{4}
$$

Indeed $-\log A_0(ae^v)$ is the sum of the kernels $K(|v-v_j|)$ with multiplicity, where $v_j=\log(\gamma_j/a)$,
$$
 K(r)=\log\frac{1+e^{-2r}}{1-e^{-2r}},\qquad
 J_\delta=\int_{\mathbb R}K(|r|+\delta)\,dr\to\pi^2/4.
$$
The integral follows by expanding in odd exponentials. Use the density
$$
                   \rho(v)=\frac{v+20\log(2+v)}{J_\delta}
$$
on $[b,T]$. Partition it into intervals of length at most $\delta$ with $O(1+(T-b)/\delta)$ intervals. Assign the mass of each interval to its right endpoint, rounding **cumulative** masses down to even integers before taking successive differences. Discard zero weights.

Here is an error estimate uniform in the range length. For $v$ fixed put $P=2\log(2+v)$ and $H(r)=\min(K(|r|),P)$. Replacing $K$ by $H$ only decreases the sum. Rounding the cumulative masses costs at most $6P$, by summation by parts, since the cumulative discrepancy is less than two, the variation of $H$ is at most $2P$ and its maximum is $P$. The unrounded sum with $H$ bounds below the integral over $[b,T]$ of
$$
                    \rho(w)\min(K(|w-v|+\delta),P).
$$
Extend $\rho$ constantly beyond each end. Pad each endpoint by an even number of copies at least $\rho/2$ there, rounded up. This supplies the missing tails of the integral, since $K(r+t)\le e^{-2t}K(r)$ for $r,t\ge0$ by the exponential series. The full integral is bounded below by
$$
                  \rho(v)\big[J_\delta-O(e^{-P})\big]-O(1).
$$
In fact the extended density is uniformly Lipschitz and $K$ has finite first moment. The cap costs $O(e^{-P})$ in integral by $K(r)\le\log(C/r)$ for $0<r\le1$. Combining these estimates gives $-\log A_0(ae^v)\ge v+8\log(2+v)-O(1)$, which implies (4). The total count follows by integrating the density and adding $O(1+T)$ padding. Each unit interval in $v$ contains $O(1+v)$ multiplicity by cumulative rounding, including the endpoint padding. Summing the exponentially discounted counts proves the reciprocal width bound.

## 4. A bounded rational step on the outer range

Put $M=2\lfloor b/(2\log2)\rfloor$ and use the factors
$$
 A(x)=A_0(x)\left(\frac{x^2-R^2}{x^2+R^2/2}\right)^M,\qquad
 B(t)=A_0(t)\left(\frac{t^2-R^2/2}{t^2+R^2}\right)^M.
$$
Thus $B(t)=1/A(it)$ as a rational identity, including continuous extension at zeros of $B$. Both functions are nonnegative on the line. We have
$$
 \begin{aligned}
 A(x)&\le 2^M\quad\text{everywhere},\qquad A(x)\le A_0(x)
                           \quad(|x|\ge R),\\
 B(t)&\le 2^{-M}\quad(0\le t\le W),\qquad
 B(t)\le A_0(t)\quad(R\le t\le W).
 \end{aligned}                                                    \tag{5}
$$
For $0\le t\le R$ the absolute value of the added ratio in $B$ is at most $1/2$. For $t\ge R$ through $W$, (4) gives $A_0(t)\le e^{-b}\le2^{-M}$ for sufficiently large $b$. In the case $b=0$ use $A_0\le1$ directly. The construction will use only $b=0$ or $b\to\infty$.

Consider the odd function
$$
 H_0(x)=\frac{2x}{\pi}\int_0^W
       \frac{1-A(x)B(t)}{x^2+t^2}
       \frac{dt}{\sqrt{1-t^2/W^2}} .                              \tag{6}
$$
This is rational. Write $A(x)=N_0(x^2)/D_0(x^2)$ with
$$
 D_0(y)=(y+R^2/2)^M\prod_j(y+\gamma_j^2)^{m_j}
$$
and $N_0$ the corresponding numerator of equal degree. The polynomial $D_0(y)-B(t)N_0(y)$ vanishes at $y=-t^2$, since $N_0(-t^2)\ne0$. Divide by $y+t^2$ before integrating. Its quotient coefficients are continuous on $[0,W]$. This defines $H_0$ also at zero, with denominator $D_0(x^2)$ and numerator of strictly smaller degree.

Replacing the numerator $1-A(x)B(t)$ in (6) by one gives, for $x>0$,
$$
 g(x)=\frac W{\sqrt{x^2+W^2}}
$$
by $t=W\sin\theta$ and then $s=\tan\theta$. By (5) we have $0\le H_0(x)\le g(x)$ for every $x>0$. Restricting the integration range removes the effect of large $t$ where the rational product ceases to be small. The resulting factor $g$ will be compensated below.

For $R\le x\le W/2$ put $u=\log(x/a)$. We claim
$$
           0\le g(x)-H_0(x)\le C e^{-2u}(2+u)^{-6}.               \tag{7}
$$
After factoring out $A(x)$ it suffices by (4) to bound the integral
$$
              \int_0^W\frac{x B(t)}{x^2+t^2}
                       \frac{dt}{\sqrt{1-t^2/W^2}}\le C e^{-u}.
$$
On $[0,R]$ use $R\le1$ and $2^{-M}\le 4e^{-b}$, giving $O((R/x)e^{-b})=O(e^{-u})$. This is where the extra shifted factors are used. On $[R,W/2]$ put $v=\log(t/a)$. The kernel including $dt$ is bounded by $C e^{-|u-v|}dv$, so (4) gives at most
$$
       C\int_b^{T} e^{-|u-v|-v}(2+v)^{-6}\,dv=O(e^{-u}).
$$
On $[W/2,W]$, $B(t)\le C e^{-T}$ by (4), and the integral of the remaining kernel is bounded since $g\le1$. This proves (7).

For $y=x^2/(x^2+W^2)$ and $n=\lceil4\ell\rceil$, let
$$
 H(x)=H_0(x)\sum_{j=0}^n \frac{\binom{2j}{j}}{4^j}y^j,\qquad
                         q_r(x)=\frac{1+H(x)}2 .
$$
The full series is $(1-y)^{-1/2}=1/g(x)$ and has positive coefficients at most one. Hence $0\le H(x)\le1$ on $x>0$, so by oddness $q_r$ is a valid probability on the entire real line. On $|x|\le W/2$ the omitted tail is $O(5^{-n})=O(\xi^2)$. Together with (7) this proves (2) for $R\le |x|\le W/2$.

The degree used by this probability in the gate of Section 2 is at most
$$
                   N+M+n=\frac{2}{\pi^2}(T^2-b^2)+o(\ell^2).
$$
The last two terms use at most two additional locations. Their contributions to the reciprocal width sum are $O(M/R+n/W)=O(1/a)$ because $b e^{-b}$ is bounded.

## 5. Joining the profiles

If $b=0$, simply take $q=q_r$ and use no other factor. Otherwise assume $b\ge\log^2\ell$. Use a simple-pole step $q_s$ from Section 5 of [the degree theorem](../2026-12-19-directional-maximum/cost.md) with endpoint scale $a$ and outer radius $2R$. More explicitly its logarithmic interval is $[0,b+\log2]$, with density $(2v+2\log(1+v))/\pi^2$. Use quantiles $\alpha_j=a e^{v_j}$ of the integrated density at positive integers on this interval and the prescribed endpoint padding at $2R$. Set
$$
 q_s(x)=\frac{U(x)^2}{U(x)^2+V(x)^2},\qquad
         U(x)=\prod_j(x+\alpha_j),\quad V(x)=\prod_j(x-\alpha_j).
$$
The cited kernel and phase estimates apply to this interval because they use the ratio of the two scales. Thus (2) holds for $a\le|x|\le2R$. The degree and location count are each $b^2/\pi^2+O(\ell\log\ell)$, and the reciprocal width sum is $O(1/a)$.

With the same $n$ as in Section 4 define
$$
             M_0(x)=\frac1{1+(x/(\sqrt2 R))^{2n}},\qquad
             q(x)=M_0(x)q_s(x)+(1-M_0(x))q_r(x).
$$
This convex combination is a rational probability. On $|x|\le R$ the coefficient of $q_r$ is at most $2^{-n}$, and on $|x|\ge2R$ the coefficient of $q_s$ is at most $2^{-n}$. These are $O(\xi^2)$. Between the two radii both estimates apply. Consequently (2) holds on its entire range.

Use the product of the three denominators in Section 2, absorbing all scalar factors into $\Delta$. The mask adds $n$ lower poles with heights $\sqrt2 R\sin((2j+1)\pi/(2n))$, $0\le j<n$. The sum of their reciprocals is $O(n\log(n+1)/R)=O(1/a)$ since $b\ge\log^2\ell$. Thus the gate has the required delay bound and uses degree at most
$$
                   \frac{2T^2-b^2}{\pi^2}+o(\ell^2).
$$
This proves (3) and its uniform version for any $b$ between $\log^2\ell$ and $\ell/2$. In particular the case $b=\ell/2$ is allowed. In that case the repeated part covers only the additional logarithmic range up to $T$.

## 6. Meeting the integer budget and all five moments

Use a common $b$ for all twelve gates. Their total location count is at most
$$
              12 b^2/\pi^2+O(\ell\log\ell+\ell/\delta)
$$
when $b>0$, and $O(1+\ell/\delta)=o(k)$ when $b=0$. Fix a sufficiently large constant $C_0$ and reserve
$$
                        J=C_0(\ell\log\ell+\ell/\delta)=o(\ell^2).
$$
For $k\le 2J$ choose $b=0$. Otherwise take
$$
                b=\min\{\ell/2,\ \pi\sqrt{(k-J)/12}\}.
$$
Then $b\ge\log^2\ell$ for large $\ell$. The reserve ensures the actual count is at most $k$ and
$$
               12 b^2/\pi^2=\min(k,c\ell^2)+o(\ell^2).
$$
The degree bound summed over all gates now gives (1) from above, since $T=\ell/2+O(\log\ell)$ and $\ell=L+O(1)$.

Finally start from the far-left permutation and premultiply by each gate in turn on the two rows that exchange assignments at its change. At fixed $\xi$ all factors are translated continuously with the cuts. The probability error estimate (2) is the sole gate accuracy hypothesis of the [twelve-rotation argument](../2026-12-19-directional-maximum/cost.md), Sections 4 and 5. In a fixed small collar keep the changing gate exact and replace all others by phased permutations. The squared amplitude of every wrong entry outside that block is $O(\xi)$, and on the block the row and column sums give a mixture of the adjacent assignments up to $O(\xi)$. Its wrong weight is at most twice the gate error plus $O(\xi)$. Exponential Fermi tails handle the region where $|x|>W/2$ for any gate. The five price coordinates of the ideal design therefore restore all four probe moments and heat by shifts of order $a$ using the same Brouwer argument. The loss is $O(\xi)$ with constants independent of $b$ and the mesh, so a fixed small multiplier in $\xi$ suffices. Summing the trace bounds gives peak delay $O(1/a)$ at the same time.

This is an AI-assisted research proposal for independent review.
