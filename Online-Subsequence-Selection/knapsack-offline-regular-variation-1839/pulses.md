# A positive part of the horizon average carried by a density-zero set

This consequence requires **both** [Theorem B](averages.md) and [the examples in Theorem C](examples.md). Use either realization there with $\alpha>2$ and $d>0$. The notation $v_j,t_j,c,\Psi$ is unchanged.

**Corollary D.** For every $\epsilon>0$ the exceptional set
$$
                 \{n:|\Delta_n-1/2|>\epsilon\}
$$
has natural density zero, even though the ordinary Cesàro mean of $\Delta_n$ tends to $1/2+1/[2(d+2)]$ and its limsup is infinite. More precisely for fixed $T>0$ use the union of pulse windows
$$
       E_T=\bigcup_{i\ge J}\left\{n:\ |n v_i-1|\le T i^{-\alpha/2}\right\},
$$
starting at any sufficiently large fixed index $J$. It has natural density zero and
$$
 \lim_{N\to\infty}\frac1N\sum_{\substack{N<n\le 2N\\ n\in E_T}}
                 (\Delta_n-1/2)
           =\frac1{d+1}\int_{-T}^T \Psi_{\sqrt c}(x)\,dx .                \tag{1}
$$
The right side increases to $1/[2(d+2)]$ as $T\to\infty$.

**Proof.** Write $h_i=1/v_i$. By (3) in the examples,
$$
 h_i\sim a_0^{-1}i^{\alpha(d+1)},\qquad
 h_{i+1}-h_i\sim\alpha(d+1)h_i/i,\qquad a_0=d/(d+1).
$$
The windows have centers $h_i$ and half-lengths $T h_i i^{-\alpha/2}$, tending to infinity but of smaller order than the center spacings. They are eventually disjoint. Those meeting $(N,2N]$ have $i\asymp M=N^{1/(\alpha(d+1))}$ and $h_i\asymp N$. Thus they contain in total $O_T(M+NM^{1-\alpha/2})=o(N)$ integers. Summing over dyadic blocks proves density zero.

For $n$ in the $i$th window the nearest rank to $1/n$ is $v_i$ for all large $i$, and the index $j$ in (5) of the examples is either $i$ or $i-1$. Uniformly on this window,
$$
          \Delta_n-1/2=i^{\alpha/2-1}
          \left[\alpha\,\Psi_{\sqrt c}\big(i^{\alpha/2}(n/h_i-1)\big)
          +o(1)\right]
$$
by (5) and boundedness of the scaled arguments. Uniformity follows from the sequential $o(1)$ there and $j/i\to1$. The spacing in the scaled variable is $i^{\alpha/2}/h_i\to0$. Consequently the sum over one whole window equals
$$
           \frac{\alpha h_i}{i}
             \left[\int_{-T}^T\Psi_{\sqrt c}(x)\,dx+o(1)\right]
$$
by Riemann summation. The at most two cut windows at the endpoints cost $O_T(N/M)=o(N)$ by the same bound on absolute values. For the full windows $\sum_i \alpha h_i/i\sim N/(d+1)$ by telescoping the center spacings: the first and last centers differ from the ends of the block by at most $O_T(N/M)$. This proves (1), whose limit as $T\to\infty$ follows from $\int_{\mathbb R}\Psi_{\sqrt c}=c/2$.

Finally $\Delta_n-1/2=H_n-\mathbb E P_{f,n}+o(1)$ by Theorem A, so its negative part is uniformly $o(1)$ on the block. Theorem B minus (1) bounds the limiting average of the positive part **outside** $E_T$ by
$$
                  \frac1{2(d+2)}
                   -\frac1{d+1}\int_{-T}^T\Psi_{\sqrt c}(x)\,dx .
$$
Use Markov's inequality and let $T\to\infty$ after taking the block limit. Since each $E_T$ has density zero, this proves the asserted convergence in natural density by another dyadic summation. The divergence of the limsup is Theorem C.

A single density-zero set carrying the entire excess average can also be obtained without a prescribed window shape. For each $l\ge1$ choose increasing integers $N_l$ so that for all $N\ge N_l$ the fraction up to $N$ with $|\Delta_n-1/2|>1/l$ is at most $1/l$. In $[N_l,N_{l+1})$ keep those exceeding that threshold. The cumulative kept fraction up to $N$ in this block is at most $1/l$ (apart from any fixed initial segment), because all earlier thresholds were larger. Off the resulting set $\Delta_n-1/2\to0$, so the entire excess Cesàro mean is carried by this one set.

