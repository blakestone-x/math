# Where the largest clock errors occur in a variable field

**Supplement to critical.md.** The limit law for a homogeneous slab has a different form if the speed at which clocks advance relative to the range coordinate has a strict minimum. A single isolated minimum changes the logarithmic threshold and can turn a continuous part of the limiting error distribution into point masses. This is a property of the specified local network with a range measured in coordinate time.

## 1. The general law through directional isolation

Use the smooth slab $M=[0,1]\times\mathbb T^{d-1}$, density $f$, local velocities $w+B^{-1}u$ for $\|u\|<1$, and independent link probability $p_n a$ at the sender, up to positive time range $r_n$, as in local.md. Let $E_n$ be the maximum absolute error of the normalized path lengths against $\tau_g$, as in critical.md. Suppose $p_n,r_n\to0$, $T_n=(np_n)^{1/d}\gg\log n$ and
$$
 m_n=np_nr_n^d,\qquad \kappa(z)=\frac{v_{d-1}}d\frac{f(z)a(z)}{|\det B(z)|},
 \qquad \kappa_* =\min_M\kappa,\qquad \kappa_*m_n\sim\log n .
$$
In the limiting metric (3) of local.md the lapse in this slicing is $N=(-g^{tt})^{-1/2}=(fa/|\det B|)^{1/d}$. Hence $\kappa=v_{d-1} N^d/d$. The lapse depends on the coordinate specifying the link range.

Define
$$
 U_+(z)=\max_{y\in M}\tau_g(z,y),\qquad U_-(z)=\max_{y\in M}\tau_g(y,z).
$$
Both are continuous by compactness and continuity of the separation function. Let $q_{n,+}(z)$ be the probability that a site at $z$ sends a retained link to one additional independent site. Define $q_{n,-}(z)$ analogously for receipt, using the other site's sender probability. These are exact position-averaged link probabilities, including the eligibility condition. For $b>0$ write
$$
 \Lambda_n(b)=n\sum_{\sigma\in\{+,-\}}
    \int_{U_\sigma(z)>b} f(z)\exp[-nq_{n,\sigma}(z)]\,dz .
$$

**Proposition.** For $0<\eta<b$,
$$
 e^{-\Lambda_n(b-\eta)}-o(1)\le\Pr(E_n\le b)
       \le e^{-\Lambda_n(b+\eta)}+o(1).                       \tag{1}
$$
In particular if $\Lambda_n$ converges to a continuous limit at and near $b$, the distribution function there converges to the exponential of its negative. The bounds also apply when the relevant means diverge.

**Proof.** Denote by $M_n$ the largest $U_+$ over sampled vertices without an outgoing link or $U_-$ over vertices without an incoming link. Empty maxima are zero. Then $E_n-M_n\to0$ in probability. Indeed, every such directional isolation gives a zero graph reading to or from every other site in that direction. Uniform density of the sample and continuity of $\tau_g$ approximate its maximum possible loss uniformly. For the converse fix a positive separation margin. The relevant endpoints are a fixed coordinate time away from the corresponding slab end since $N$ is bounded. On this bulk and a smaller buffer, conditional mean degrees given all positions are between $(1-o(1))\log n$ and $C\log n$ with high probability. The deterministic averages obey these bounds by smoothness and $\kappa\ge\kappa_*$. For the random means, each term is bounded by $C p_n$ and the variance sum is at most $C p_n\log n$. Bernstein's inequality with deviation $p_n^{1/4}\log n$ permits a union bound.

Consequently no edge joins two bulk senders both below a fixed degree cutoff, with probability tending to one. Conditional on that edge, the remaining two outgoing counts are independent given the positions and each small-degree probability is at most $n^{-1+o(1)}$ by the binomial or Poisson-binomial lower tail. The total of all candidate edge probabilities is $O(n\log n)$ on the position event. The same argument works for receivers. Thus any nonisolated relevant endpoint with a small degree can move one edge in the appropriate direction to reach the required cutoff. This moves it by $O(r_n)$ in coordinates. The uniform transmission estimate in Section 2 of critical.md, uniform continuity, and the uniform upper bound of local.md show that every pair without a relevant endpoint isolation satisfies the desired accuracy. Take the accuracy and the margin arbitrarily small to obtain $E_n-M_n\to0$ in probability.

It remains to count the isolated roles with $U_\sigma>b$. Their total count $Z$ has mean $(1+o(1))\Lambda_n(b)$ since $nq_{n,\sigma}^2=O(\log^2(n)/n)$. For any fixed $k$, choose $k$ ordered roles on different labels and condition on their positions. For each new independent site the factor for avoiding all their links is
$$
            1-\sum_i q_{n,\sigma_i}(z_i)+O_k(p_n^2 r_n^d).
$$
Indeed each pair of potential incident links requires the new location to lie in a region of volume $O(r_n^d)$ and both independent marks to succeed. If the corresponding neighborhoods are disjoint there is no remainder. The internal links among the selected labels produce a factor $1+O_k(p_n)$. When $p_n\le n^{-1/2}$, the total multiplicative correction relative to $\prod_i e^{-nq_{n,\sigma_i}}$ is $1+o(1)$ uniformly. Otherwise the region where two selected neighborhoods intersect has volume $O_k(r_n^d)=O_k(n^{-1/2}\log n)$. There the correction is at most $\exp(O_k(p_n\log n))=n^{o(1)}$, whereas the product is bounded by $n^{-k+o(1)}$ on the required bulk. Hence the absolute contribution of overlaps after the label sum is $o(1)$. Repetition of a label once in each role is harmless, since its outgoing and incoming eligibility regions are disjoint. The same upper bound $n^{-k+o(1)}$ for role probabilities and the loss of a factor of $n$ dispose of all repeated labels.

Therefore the $k$th factorial moment of $Z$ is $(1+o(1))\Lambda_n(b)^k+o(1)$. On subsequences with convergent finite mean these are the factorial moments of a Poisson limit. On diverging subsequences the second moment proves $Z>0$ with probability tending to one. In all cases $\Pr(M_n\le b)=e^{-\Lambda_n(b)}+o(1)$. This establishes (1).

## 2. One isolated minimum

Suppose $\kappa$ has a unique minimum at an interior point $z_0$ and its Hessian $H$ there is positive definite in the slab coordinates. Suppose first that $r_n\log n\to0$. At
$$
          \kappa_*m_n=\log n-\frac d2\log\log n+\xi+o(1)
$$
define
$$
          \mu=\frac{(2\pi\kappa_*)^{d/2} f(z_0)}{\sqrt{\det H}}\,e^{-\xi}.
$$
For every $b>0$ distinct from $U_+(z_0),U_-(z_0)$,
$$
 \Pr(E_n\le b)\longrightarrow
 \exp\!\left[-\mu\left(
    {\bf1}_{\{U_+(z_0)>b\}}+{\bf1}_{\{U_-(z_0)>b\}}\right)\right].     \tag{2}
$$
The limiting distribution is concentrated on zero and at most two positive values. Equal values combine. In particular the limiting mass at zero is $e^{-2\mu}$. This is a weak limit and makes no assertion that the finite graph is exactly error free.

**Proof.** On the relevant bulk $n q_{n,\sigma}=m_n(\kappa+O(r_n))=m_n\kappa+o(1)$. The portion outside any fixed neighborhood of $z_0$ is negligible after multiplication by $n$ because $\kappa$ has a strict gap there. In a small neighborhood put $z=z_0+y/\sqrt{m_n}$. The exponent after extracting $e^{-m_n\kappa_*}$ converges to $-y^\mathsf{T}Hy/2$, bounded above by $-c\|y\|^2$. Gaussian integration gives the factor $(2\pi/m_n)^{d/2}/\sqrt{\det H}$. For each sign the restriction to $U_\sigma>b$ either includes the whole small neighborhood or excludes it. This yields (2) from (1). For finitely many nondegenerate interior minima, add the corresponding contributions in the exponent.

## 3. When the range correction matters

There is a more precise form requiring no extra bound $r_n\log n\to0$. Put $D=\partial_t+w\cdot\nabla_x$. Away from the relevant slab end,
$$
 n q_{n,\sigma}=m_n\big(\kappa+r_n h_\sigma+O(r_n^2)\big),\qquad
 h_+=\frac d{d+1}\kappa D\log f,\qquad
 h_-=-\frac d{d+1}\big(D\kappa+\kappa\nabla_x\cdot w\big).       \tag{3}
$$
For the outgoing probability, integrate $f(t+s,x+s(w+B^{-1}u))$ over $\|u\|<1$ and $0<s<r_n$ with Jacobian $s^{d-1}/|\det B|$, multiplying by the sender factor. The terms linear in $u$ integrate to zero. For receipt, at fixed $s,u$ push forward the density $fa/|\det B|$ at time $t-s$ by $y\mapsto y+sV(t-s,y,u)$, $V=w+B^{-1}u$. This is a diffeomorphism for uniformly small $s$ by the bounded derivative on the torus. Expanding the inverse and its determinant gives the first-order change $-s(\partial_t F+\nabla_x\cdot(FV))$ for $F=fa/|\det B|$. Integrating over the unit ball and $s^{d-1}ds$ yields (3).

Here $m_n r_n^2=m_n^{1+2/d}/T_n^2=o(1)$ since $d\ge2$ and $T_n\gg\log n$. The Laplace estimate therefore holds with the intensity at each included minimum and each sign replaced by
$$
 \mu_{n,\sigma}=
 \frac{(2\pi)^{d/2} f(z_0)}{\sqrt{\det H}}
 \ n m_n^{-d/2}
 \exp\{-m_n\kappa_*-m_nr_n h_\sigma(z_0)\}.                     \tag{4}
$$
The variation of the extra exponent after rescaling is at most $O(\sqrt{m_n}r_n\|y\|)=o(1)\|y\|$, absorbed by the Gaussian bound. If a minimum is excluded there is only a vanishing contribution. For fixed $b$ off the two levels, (1) thus gives the exponential of minus the sum of the included (4) up to an additive $o(1)$, even if these means vary with $n$. Outgoing and incoming failures can separate at first order through different density and drift effects. At a minimum $D\kappa=0$, so the receiving correction there involves only the spatial divergence of the drift. All conclusions concern the range and eligibility rule stated above. No physical field equation is assumed.
