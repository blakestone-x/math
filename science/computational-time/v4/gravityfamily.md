# How much dynamical time is hidden in the fixed-time reduction?

**Proposition.** Take the family constructed in Lemma F.2 of Doron-Arad and Mossel, [The Three-Body Problem is Computationally Hard](https://arxiv.org/pdf/2612.22767v1), in their explicit rational encoding. Write $L$ for the bit length of the Newtonian instance. As the construction parameter $n=n(\Phi)$ grows, the accumulated local dynamical time from the companion note satisfies
$$
 \boxed{A=2^{\Theta(L)}}.
$$
This deduction uses the preprint's trajectory and encoding estimates as lemmas. It assumes no separation of complexity classes and holds for either truth value of the formula. It measures an orbit quantity. A lower bound on the running time of arbitrary prediction algorithms would require a different argument.

Use Euclidean norms, $r_{ij}=\|x_i-x_j\|_2$, $v_{ij}=\dot x_i-\dot x_j$ and $G=1$ as in equation (1) of that paper. Our $A$ is defined here independently of the paper's uses of the letter,
$$
 \omega(t)=\max_{i<j}\max\left\{\frac{\|v_{ij}\|_2}{r_{ij}},
 \sqrt{\frac{m_i+m_j}{r_{ij}^3}}\right\},
 \qquad A=\int_0^T\omega(t)\,dt.
$$

## Lower bound

In the preprint's intermediate coordinates, the third mass is $\tilde m_3=1$. The proof of Lemma F.2 immediately before (483) gives $0<\tilde r_{13}(u)\le3$ throughout $0\le u\le t_*$. Hence the gravity term for this one pair gives $\tilde\omega(u)\ge1/\sqrt{27}$.

The rescaling in (486), with $T$ the fixed final time and $b=t_*/T$, is
$$
 x_i(t)=a\tilde x_i(bt),\qquad m_i=a^3 b^2\tilde m_i
 \quad(a,b>0).
$$
Each velocity-to-distance ratio scales by $b$. The square root of mass divided by distance cubed also scales by $b$. Consequently $\omega(t)=b\tilde\omega(bt)$ and
$$
 A=\int_0^{t_*}\tilde\omega(u)\,du\ge t_*/\sqrt{27}.
$$

Here are the estimates needed to evaluate that duration.

* The paragraph before (477), citing (298), gives $t_0/(BH)=2\pi+o(1)$. The proof around (488)–(491) gives $B\ge1$ and $\log_2 H>21n$.
* By (440a,b) and the bound on $c$ just before (442), $|Z_{\rm far}|\le1+3H^{-4}/16$ and $0<c<4/3$. Equation (442) gives $|t_*-(t_0-cZ_{\rm far})|\le H^{-4}$. Hence $|t_*-t_0|<3$ for large $H$.

Thus $A\ge(2\pi+o(1))BH/\sqrt{27}$. Crucially, the proof after (489) bounds the bit length of **each** rational entry by $O(\log H)$. There are a fixed number of entries. Conversely $m_3/m_1=H^6$ by the paragraph after (488), so explicit binary numerators and denominators require $L=\Omega(\log H)$. Therefore $L=\Theta(\log H)$, giving $A\ge2^{\Omega(L)}$. This uses the length of the constructed instance without extraneous padding.

## Upper bound

The physical speed bound (481b) gives $\|\dot x_i\|_2\le5/64$ throughout. Write
$$
 K(t)=\tfrac12\sum_i m_i\|\dot x_i(t)\|_2^2,\qquad
 U(t)=\sum_{i<j}\frac{m_im_j}{r_{ij}(t)},\qquad E=K-U .
$$
Each mass lies between $2^{-O(L)}$ and $2^{O(L)}$. For each pair, at least one initial coordinate difference is nonzero. Subtracting those two rationals gives $r_{ij}(0)\ge 2^{-O(L)}$. Thus $U(0)\le2^{O(L)}$ and $K(t)\le2^{O(L)}$. Energy conservation yields
$$
 \frac{m_i m_j}{r_{ij}(t)}\le U(t)=K(t)-K(0)+U(0)\le2^{O(L)}.
$$
Positivity now gives $r_{ij}(t)\ge2^{-O(L)}$. Both terms in $\omega$ are at most $2^{O(L)}$, and $T$ is fixed. This proves the matching upper bound. The upper argument applies to any collision-free fixed-time family with the same speed and encoding bounds.

## Relation to time regularization

The use of local time scales has a substantial precedent. Antoñana, Chartier, Makazaga and Murua, [Global time-renormalization of the gravitational N-body problem](https://arxiv.org/abs/2001.01221), establish uniform analytic control in a transformed time. Antoñana, Chartier and Murua, [Majorant series for the N-body problem](https://arxiv.org/pdf/2103.12839), equation (33) and Section 4, analyze the positive rate
$$
 \frac{d\tau}{dt}=\frac1{s}
 =\left[\sum_{i<j}\left(\frac{\|v_{ij}\|_2^2}{r_{ij}^2}
 +\frac{K_i+K_j}{r_{ij}}\right)\right]^{1/2},
 \qquad K_i=\sum_{k\ne i}\frac{Gm_k}{r_{ik}^2}.
$$
Here $K_i$ denotes an acceleration bound. The mutual terms in $K_i+K_j$ yield $G(m_i+m_j)/r_{ij}^3$ after division by $r_{ij}$, so $d\tau/dt\ge\omega$ pointwise. On the reduction family the same mass, speed and separation estimates give $\tau(T)-\tau(0)=2^{\Theta(L)}$ as well.

The two rates can differ greatly on general data. At rest, set $G=1$, put masses $\epsilon^3,\epsilon^3,1$ at coordinates $0,\epsilon,1$ on a line and take $0<\epsilon<1/2$. At this instant $\omega=O(1)$ while the third body's contributions to $(K_1+K_2)/r_{12}$ alone are at least $2/\epsilon$. The pair-specific estimate in the companion note exploits cancellation of the common acceleration of the nearby light bodies. Analytic regularization and a guarantee on the binary cost of achieving prescribed final relative accuracy are distinct results.
