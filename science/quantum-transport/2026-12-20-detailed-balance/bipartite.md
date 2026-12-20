# A real leading exponent on bipartite probe graphs

Use the grounded constant-scattering network of [the network theorem](../2026-12-20-thermal-network/network.md) and its notation, at a common equilibrium temperature one. Assume irreducibility of the probe matrix $P$, and assume the undirected graph of **off-diagonal** probe links is bipartite. Self-reflection is unrestricted. Put $K=I-P$ and $A=K^{-1}\Lambda$ with arbitrary positive diagonal $\Lambda$.

**Proposed theorem.** The eigenvalue of $A$ of smallest real part is real, strictly positive, algebraically simple and strictly separated in real part from every other eigenvalue. Its right and left eigenvectors have strictly alternating signs on the two classes.

In particular this conclusion holds for a directed cycle of any even length with uniform leakage to leads, for example $P=S/2$ with $S$ the cyclic shift. At lengths at least four this example is not reversible by diagonal weighting. The theorem limits how far oscillating pre-pulse signs at individual probes follow from failure of reversibility.

## 1. A reciprocal eigenvalue comparison

The one-vertex case is immediate. Otherwise write
$$
             A^{-1}=\Lambda^{-1}K=D-C
$$
with $D$ diagonal positive and $C$ nonnegative irreducible with zero diagonal. A signature matrix equal to $+1$ and $-1$ on the two classes conjugates $D-C$ to $D+C$. The latter has simple Perron eigenvalue $\rho>\max_i D_i$ by its strictly positive eigenvector and nonzero entries of $C$ in every row. Hence $1/\rho$ is a simple positive eigenvalue of $A$, with the claimed signs. Also $\rho(D^{-1}C)<1$ since $(D-C)^{-1}$ is nonnegative with positive diagonal, so $(D-C)^{-1}\mathbf1$ is a strict positive supersolution for $D^{-1}C$. All eigenvalues of $D-C$ lie in the open right half-plane by the same diagonal scaling and Gershgorin.

Suppose $\mu=t+i y$ is an eigenvalue of $A$ with $0<t\le1/\rho$. Define $\theta=t^2/|\mu|^2$ and the positive diagonal $L_i=|1/\mu-D_i|$. Then
$$
  L_i^2=(1-\theta)D_i^2+\theta(1/t-D_i)^2
       \ge D_i^{2(1-\theta)}(\rho-D_i)^{2\theta}.
$$
Taking absolute values in the eigenvector equation gives $\rho(L^{-1}C)\ge1$. On the other hand, with $v,w$ positive Perron vectors for $D^{-1}C$ and $(\rho I-D)^{-1}C$ respectively, test $L^{-1}C$ on $v^{1-\theta}w^\theta$ with componentwise powers. Rowwise Hölder and the diagonal bound give
$$
     \rho(L^{-1}C)\le
          \rho(D^{-1}C)^{1-\theta}
          \rho((\rho I-D)^{-1}C)^\theta
                          =\rho(D^{-1}C)^{1-\theta}.
$$
The equality uses the Perron vector of $D+C$. This contradicts the lower bound unless $y=0$. For real $\mu$ in the claimed range the Perron bound on $1/\mu$ forces $\mu=1/\rho$, proving the theorem.

## 2. Pre-pulse signs

Scale all densities by a common small factor $\alpha>0$. At equal unit lead temperatures and zero baseline voltages the unstable thermal exponents are
$$
                  2\alpha\mu+2\sqrt{B+\alpha^2\mu^2},
                          \qquad \mu\in\operatorname{spec} A ,
$$
with the square root near $\sqrt B$. Thus for all sufficiently small fixed $\alpha$ the slowest backward decay is governed by a simple real exponent with the alternating eigenvector from §1. This conclusion alone does not ensure its excitation.

For example let $l$ be the real left eigenvector of $A$ for $\mu=1/\rho$. Suppose a lead column $D_{\cdot j}^{\rm lead}$ of the network input matrix satisfies
$$
                         l^TK^{-1}D_{\cdot j}^{\rm lead}\ne0 .
$$
This holds if the lead transmits to just one probe since $l^TK^{-1}=\mu l^T\Lambda^{-1}$. Apply a voltage pulse $\epsilon U(t/d)$ on that lead alone, with a fixed nonzero smooth real $U$ supported in $(0,1)$. For every sufficiently small fixed $d>0$ and then sufficiently small nonzero amplitude $\epsilon$, the unique confined response has alternating signs of $T_i-1$ on the two classes for all sufficiently early times.

Indeed, in the [pulse argument](../2026-12-20-thermal-network/ring-pulse.md) the leading forcing coefficient $h$ in $f=\mathbf1+\epsilon^2 h$ has
$$
       \int_0^\infty e^{-\lambda t}l^T h(t)\,dt
         =\frac d v\,l^TK^{-1}D_{\cdot j}^{\rm lead}
                      \int_0^1 U(s)^2\,ds+O(d^2)
$$
for the leading exponent $\lambda$. This uses the $O(d)$ bound for the particle response per amplitude and its exponential decay after the pulse. The projection by $l^T$ obeys the same scalar Green formula as in that proof, so the coefficient of $e^{\lambda t}$ in $l^T m$ is nonzero at order $\epsilon^2$. On the invariant complement the unstable exponents have strictly larger real part. For clarity the weighted contraction used there extends to Jordan blocks by taking $\gamma$ strictly below the minimum unstable real part and $2\gamma$ strictly above the maximum, possible for small $\alpha$. Polynomial factors in exponential kernels remain integrable under the resulting strict gaps. The nonlinear remainder for $t<0$ is $O(\epsilon^4 e^{2\gamma t})$, so every complementary term is $o(e^{\lambda t})$ as $t\to-\infty$. Since $T_i=e^{-2m_i}$ the alternating signs follow.

This is an AI-assisted mathematical derivation for independent review.
