# A signed two-end estimate for four cells between two caps

This note treats the last topology in [the main proof, §4](theorem.md). The enclosing span may have a highly nonhorizontal boundary. We prove the estimate on the actual lift of the four-cell block $G$, allowing all signed increments and backtracking. Its area is $V$. The length $L'$ includes both caps, the two legs and the entire central arc, counted once.

## 1. Coordinates and balance laws

Use a lift in the covering strip and orient the central arc from the bottom cap to the top. Write $P=(z,y_0)$ for its bottom endpoint, $Q=(l,y_1)$ for the first marked point, the one with a left leg. Write $P'$ for the top endpoint and $Q'$ for the last marked point with a right leg. For the **top** end use coordinates $(1-x,-y)$ and reverse the order along the central arc. The same definitions then apply there, with primed letters. In particular the physical horizontal coordinate of $Q'$ is $1-l'$.

At one end write $B_L$ for the cap arm from the left wall to $P$, $B_R$ for the other arm from the right wall to $P$. Write $C$ for the central part from $P$ to $Q$, $J$ for the leg from $Q$ to the left wall, and let $U$ be the narrow cell of area $v$ on this end. Use local coordinates, so the top end after rotation has the same description. Define
$$
c_L=\int_{B_L}x\,dy,\qquad c_R=\int_{B_R}(1-x)\,dy,\qquad h=\int_Cdy .
$$
Let $Y$ be the signed physical vertical increment from $P$ to $P'$. Then
$$
V=Y+c_L+c_R+c'_L+c'_R,\qquad
v=c_L+\int_C x\,dy+\int_J x\,dy. \tag{2.1}
$$
Indeed the narrow cell's oriented boundary is $B_L,C,J$ and its free wall interval. For the full area integral $\int x\,dy$, the lower cap traversed left to right contributes $c_L+c_R+y_{\rm right,bottom}-y_0$. The right wall contributes $y_{\rm right,top}-y_{\rm right,bottom}$. The top cap traversed right to left contributes $c'_L+c'_R+y(P')-y_{\rm right,top}$, using the rotated coordinates. These identities hold as signed integrals regardless of monotonicity.

Set $\alpha=\sqrt3/2$, $\beta=1/2$. The middle central part from $Q$ to $Q'$ has length at least
$$
\beta(1-l-l')+\alpha(Y-h-h')
$$
by dot product with the unit vector $(\beta,\alpha)$. Hence, writing $\ell$ for length,
$$
L'\ge \beta+\alpha V+R+R',\qquad
R=\ell(B_R)-\alpha c_R+P(U)-\alpha c_L-\beta l-\alpha h ,
\tag{2.2}
$$
where $P(U)=\ell(B_L)+\ell(C)+\ell(J)$ omits the wall.

## 2. A pressure chosen from the actual width

Write $B\in(0,1]$ for the maximum $x$ reached on $B_L,C,J$ at this end. Thus $0<z,l\le B$ but $B$ need not equal either one. For $0\le\lambda\le1.3$ with $\lambda B\le.13$, put
$$
I_t(u)=\int_0^u\sqrt{1-t^2s^2}\,ds,\qquad
K_\lambda(u)=\int_0^u\sqrt{1-(\alpha+\lambda s)^2}\,ds .
$$
Use each only on its real domain. The elementary directed path bound
$$
d\ell-p(x)\,dy\ge\sqrt{1-p(x)^2}\,|dx|,\qquad |p(x)|\le1,
$$
holds by the unit-vector inequality. On $B_R$ use inward distance from the right and $p=\alpha(1-x)$, obtaining $\ell(B_R)-\alpha c_R\ge I_\alpha(1-z)$.

Subtract $\lambda v$ in the narrow cell using (2.1). The coefficients of $dy$ subtracted along $B_L,C,J$ are respectively
$$
(\alpha+\lambda)x,\qquad \alpha+\lambda x,\qquad \lambda x .
$$
All lie between zero and $\alpha+.13<1$. On these three paths the vertical test leaves at least the common horizontal density $K_\lambda'(x)|dx|$, since $x\le1$. The concatenation starts and ends at zero in $x$ and reaches $B$, so this common part pays at least $2K_\lambda(B)$. The additional nonnegative densities on the arm and leg pay at least $I_{\alpha+\lambda}(z)-K_\lambda(z)$ and $I_\lambda(l)-K_\lambda(l)$, respectively. Moreover
$$
I_\lambda(l)-K_\lambda(l)\ge\beta l ,
$$
because $\sqrt{1-r^2}-\sqrt{1-(\alpha+r)^2}$ increases for $0\le r\le.13$ and starts at $1-\beta=\beta$. Thus
$$
R\ge\lambda v+I_\alpha(1-z)+I_{\alpha+\lambda}(z)+2K_\lambda(B)-K_\lambda(z).
\tag{2.3}
$$
This estimate accounts for the actual width even if a cap arm or leg, rather than the central part, attains the maximum.

## 3. The scalar bound

With $a=.57$, replace $v$ by $a$ in the right side of (2.3). We show that a permitted $\lambda$ gives at least $1.27$ for every $0\le z\le B\le1$ with $B>0$.

* If $B\le.1$, take $\lambda=1.3$. The lower bound $1.3a+I_\alpha(.9)>1.27$ suffices.
* If $B\ge.65$, take $\lambda=0$. The expression is $I_\alpha(1-z)+I_\alpha(z)+B-z/2$. This is nonincreasing in $z$ as $I_\alpha'$ ranges from $1/2$ to one. Its value at $z=B$ is nondecreasing in $B$ by the same bounds. Hence $I_\alpha(.35)+I_\alpha(.65)+.325>1.27$ suffices.
* For $.1\le B\le.65$, take $p=.13$, $\lambda=p/B$ and $t=z/B$. With $f(w)=\sqrt{1-w^2}$ the expression becomes
$$
\frac{pa}{B}+\int_0^{1-Bt} f(\alpha s)\,ds
+B\int_0^t f((\alpha B+p)s)\,ds
+B\left(\int_0^1+\int_t^1\right) f(\alpha+p s)\,ds . \tag{2.4}
$$
The last notation means the sum of the two indicated integrals. Every term has nonnegative integrand decreasing in its argument.

For clarity, the exact box verification in [caps.py](caps.py) does the following. Replace $\alpha$ in the integrands by $.86603>\alpha$. Divide the $(B,t)$ rectangle into squares of side $1/300$. Write $B_-,B_+,t_-,t_+$ for the lower and upper endpoints. In the first term use $B_+$. In the second take upper limit $1-B_+t_+$. In the third take prefactor $B_-$, upper limit $t_-$, and frequency $.86603B_++p$. In the last take prefactor $B_-$ and use $t_+$ for the lower limit of the second integral. These are simultaneous lower bounds without assuming independence of the actual variables.

After linear substitution each integral of $f$ on an interval in $[0,1]$ is bounded below by summing over the contained grid intervals of length $1/100000$, using their right endpoints. The values of $f$ and the four contributions in (2.4) are rounded down to multiples of $10^{-9}$ by integer arithmetic; no rounded result is used as an upper bound. Across all 49,500 boxes the smallest resulting lower bound is $1.271452149$. The same right sums verify the two endpoint guards.

Returning to the actual $v$ costs at most $1.3(a-v)_+$. The two narrow cells are distinct, thus $R+R'\ge2(1.27)-1.3\delta$ for the sum of positive area losses in the main proof. Since $V\ge4a-\delta$, (2.2) gives the required estimate.
