# Effective nearest-pair dominance on the lower-cut selection band

This is an addendum to the [effective winding and phase-index proof](effective-lower-cut.md). At every $n\ge1121$, take any $H\in[s-2,s]$, $s=\sqrt{n/3}$, and use that proof's unique $I\in[24H/25,H]$ and $v=(n+1-I)/H$. On this entire band the sum of the positive remote pole magnitudes divided by the nearest positive pole magnitude is **less than $1/10$**. This includes the selected lower cut, without imposing either fractional-part selection condition. It does not quantify the full sign ladder from that band through $u=0$ or the positive-side tail.

## Tilt variance through the entire band

Choose any nearest integer $j_0$ to $I-1$, so $|d|=|j_0+1-I|\le1/2$, and $T=v/(1+e^v)$. The coefficient estimates in the winding proof extend unchanged up to $|d|=1/2$: in the central Eulerian comparison replace $7/20$ by $1/2$, which leaves the $10^{-4}$ bound; in the logarithmic corrections to the increments replace $4+7/20$ and $3+7/20$ by $9/2$ and $7/2$, respectively, which still preserve $3/500$ and $3/100$. The increment variables $m-1/2\pm d$ can now be zero, and the same non-strict reciprocal bounds apply.

Write $a_m=b_{j_0+m}T^{j_0+m}/(b_{j_0}T^{j_0})$ where the coefficient exists, and zero otherwise. The [rational replay](effective-cut-pole-overlap-verify.py) checks
$$
\sum_{m\ne0}(m^2-13/20)a_m <13/20.
$$
Here all summation factors are positive, so convexity in $d$ of the same majorants reduces to the endpoints $\pm1/2$. The four initial log increments now sum to at most $-15$ on either side (no extra radius tilt is used). The fourth increment is still at most $-7$; the continuation up to $n/2$ or down to zero follows by the same monotonicity of the exact comparison log-ratio. The second moment of these two far geometric tails, with $q=e^{-7}$, is bounded by
$$
2e^{-15}\left(\frac{16q}{1-q}+\frac{8q}{(1-q)^2}+
                    \frac{q(1+q)}{(1-q)^3}\right).
$$
The range $j>n/2$ has second moment at most $n^3e^{-18n}<10^{-7}$ by the factorial comparison in the winding proof. Together these tails cost less than $10^{-6}$ in the envelope, prior to central coefficient normalization. Dividing the displayed strict inequality by $\sum_m a_m$ gives $\mathbb E_T[(J-j_0)^2]<13/20$ for the actual positive tilt. Thus its variance is $V<13/20$ and its mean satisfies $\eta\le j_0+\sqrt{13/20}<s+1/2$.

## Consequences for the relative pole product

Write the roots of $\mathcal H_n$ as $-\alpha_i$ with $\alpha_i>0$ (the factorial Eulerian real-rootedness in [the pole argument](https://github.com/blakestone-x/math/blob/67666328eed1961f72931e4b22afc6e710ab423d/Eulerian-matrix-powers/negative-log-window.md)), and put $a=\alpha_i/T$ for a given factor. The mean and variance have the exact expressions
$$
\eta=\sum_i\frac1{1+a},\qquad V=\sum_i\frac{a}{(1+a)^2}.
$$
For a positive odd $b\ge3$ let $D=(b^2-1)\pi^2$ and $S_b^2=(v^2+b^2\pi^2)/(v^2+\pi^2)$. The ratio of the positive $b\pi$ pole's modulus to the positive $\pi$ pole's modulus is $S_b^{-2}$ times the product of
$$
h_b(a)=\frac1{S_b}\left(\frac{v^2(1-a)^2+b^2\pi^2}{v^2(1-a)^2+\pi^2}\right)^{1/2}.
$$
For $a\ge2$ there is no positive log contribution. For $a\le1/2$ the function $\log h_b(a)$ is at most $-\log(1-a)\le2a\le(9/2)a/(1+a)^2$. In the remaining interval $1/2\le a\le2$, the same variance weight is at least $2/9$, and the log cost is at most $\min(\log b,\tfrac12\log(1+v^2/\pi^2))$. This minimum is at least 1 because $b\ge3$ and $v>569/10$. Therefore the total positive contribution is at most $(117/40)\min(\log b,\tfrac12\log(1+v^2/\pi^2))$.

There are at least $n-1-5\eta>9n/10$ factors with $a\ge4$, since $s\ge19$ and $5s+7/2<3s^2/10$. For them
$$
h_b(a)^2=1-\frac{D}{v^2+b^2\pi^2}
          \left(1-\frac{v^2+\pi^2}{v^2(1-a)^2+\pi^2}\right).
$$
The bracket is at least $22/25$ using $a\ge4$ and $v>569/10$. These factors' negative log contributions sum to at most $-(99/250)nD/(v^2+b^2\pi^2)$. Also $v\le(3s^2+1)/(s-2)<2\sqrt n$, since $s\ge19$.

If $b\pi\le v/2$, then $v^2+b^2\pi^2\le5n$ and the log-product is bounded by
$$
-\frac{99}{1250}\pi^2(b^2-1)+\frac{117}{40}\log b
  <-\frac{31}{100}(b^2-1).
$$
This uses $\log b/(b^2-1)\le\log3/8<11/80$ and $\pi>3$. The sum of these relative magnitudes is less than $9/100$ by a geometric sum beginning at $b=3$ with ratio at most $e^{-16\cdot31/100}$.

If $b\pi>v/2$, the loss is at least $(99/250)n(1/4-\pi^2/v^2)/(5/4)>7n/100$. The positive cost is at most $(117/40)\log(1+v/\pi)\le (117/40)\log n < 2n/100$, using $v<2\sqrt n$ and the decreasing $\log n/n$ for $n\ge1121$. Thus the remainder is bounded by $e^{-n/20}\sum_b S_b^{-2}\le (2\sqrt n+1)e^{-n/20}<1/100$: the decreasing-integrand bound $\sum_{b\ge1}(v^2+\pi^2)/(v^2+b^2\pi^2)\le(v^2+\pi^2)/(2v)\le v+1$ suffices, even summing all positive integer $b$. The two estimates establish the strict $1/10$ claim. By conjugation the corresponding condition also holds for both members of each pole pair.

In particular there is no absolute-pole obstruction at the selected effective winding cut. The unresolved effective lower-side step is to connect this band to the central and positive-side sign samples uniformly at the finite baseline. The previously proved square-root two-pole window in [two-pole-barrier.md](https://github.com/blakestone-x/math/blob/67666328eed1961f72931e4b22afc6e710ab423d/Eulerian-matrix-powers/two-pole-barrier.md) applies asymptotically and does not give this finite-baseline connection.
