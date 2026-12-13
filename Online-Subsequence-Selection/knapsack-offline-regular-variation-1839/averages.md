# A mean over horizons that survives singular and spiky lower tails

Use the setting of [Theorem A](theorem.md): iid positive sizes, capacity one, unit rewards, $F(tx)/F(t)\to x^d$ at zero with $d>0$, and the fluid value $H_n$ with any boundary atom split in expectation. Write $\gamma=1/(d+1)$, $c=(d+1)/(d+2)$ and $\Delta_n=H_n-\mathbb E P_n$.

**Theorem B.** For every $0\le a<b<\infty$,
$$
        \lim_{N\to\infty}\frac1N\sum_{aN<n\le bN}\Delta_n
                =(b-a)\left(\frac12+\frac1{2(d+2)}\right).             \tag{1}
$$
In particular the Cesàro mean always converges. For the fractional deficit $H_n-\mathbb E P_{f,n}$ omit the first $1/2$. No ordinary pointwise convergence is assumed or implied.

**Proof.** First assume $a>0$. In (4) of Theorem A use $z=t/s_N$, where $s_N=y(1/N)$. For $aN<n\le bN$ all central price sets in that coordinate are contained in a common compact interval $I\subset(0,\infty)$ by (5)–(6) and the uniform ratio limits there. Enlarge $I$ if necessary to contain $[a^\gamma,b^\gamma]$ in its interior. Put
$$
        r=r_N(t)=1/m(s_N/t),\qquad \frac{r_N(t)}N\longrightarrow t^{1/\gamma}
$$
uniformly on $I$. Then $\mu_n(t/s_N)=n/r$. By the theorem the fractional deficit averaged with denominator $N$ equals
$$
 \int_I\frac1{N s_N}
    \sum_{\substack{aN<n\le bN\\1/2\le n/r\le2}}
           \Psi_{A_n}(n/r-1)\,dt +o(1).                                 \tag{2}
$$
Here $\Psi_h(x)=\mathbb E(hZ-|x|)_+$. The additive errors of Theorem A tend to zero on the full sequence, so are uniformly small on the indicated range.

At fixed $t$, use the grid
$$
 x_n=(n-r)/(r\sqrt{s_N}),\qquad \delta_N=1/(r\sqrt{s_N}),\qquad
 u_n=A_n/\sqrt{s_N}.
$$
The integrand of (2) is
$$
                \frac rN\ \delta_N\sum_n\Psi_{u_n}(x_n)                 \tag{3}
$$
with the same restrictions on $n$. The mesh tends to zero uniformly since $r\asymp N$ and $N s_N\to\infty$. The $u_n$ are bounded above and below by positive constants on the block. All summands are dominated by $C e^{-c' x_n^2}$, so the mesh-weighted sum is bounded uniformly, with uniformly vanishing tails as the grid is truncated at $|x_n|\le M$ and $M\to\infty$. This follows by comparison with the two decreasing tails, for any grid offset.

If $a<t^{1/\gamma}<b$, all grid points with $|x_n|\le M$ satisfy the restrictions for every large $N$, and uniformly there
$$
                  u_n\to\sqrt{c/t}
$$
by $A_n^2\sim c s_n$ and $s_n/s_N\sim(n/N)^{-\gamma}$. Thus (3) tends by Riemann summation to
$$
 t^{1/\gamma}\int_{\mathbb R}\Psi_{\sqrt{c/t}}(x)\,dx
                 =\frac c2\, t^{1/\gamma-1}.
$$
Indeed the kernel is Lipschitz in its arguments on the indicated ranges by its expectation formula, and integrating in $x$ gives $\mathbb E(hZ)_+^2=h^2/2$. If $t^{1/\gamma}$ lies strictly outside $[a,b]$, all retained grid points eventually leave each bounded $x$-interval, yielding limit zero. The two endpoints are immaterial.

Dominated convergence in (2) therefore gives
$$
              \int_{a^\gamma}^{b^\gamma}\frac c2\,t^{1/\gamma-1}\,dt
              =(b-a)c\gamma/2=\frac{b-a}{2(d+2)}.
$$
The rounding contribution follows from (9) of Theorem A.

Finally, nonnegativity and the result for $a=1$, $b=2$ bound the partial sums through $M$ by $O(M)$: cover by dyadic blocks with integer power-of-two endpoints. For $a=0$ discard the initial segment through $\epsilon N$, at cost $O(\epsilon)$ after division by $N$, and let $\epsilon\downarrow0$. This proves (1).

The theorem uses no phase example or regularity beyond Theorem A. Its averaging is over ordinary integer sample sizes of one law, not over a randomized instance or budget.

