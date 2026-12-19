---
title: "Four floating probes beat every two-probe engine at matched heat"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** With one mode per terminal at lead temperatures 2 and 1, exactly two individually balanced Fermi probes, reciprocal scattering and hot heat $0<Q\le Q_*$, the power satisfies
$$
 P\le 0.380 .
$$
Here $Q_*\simeq1.520925068455$ is the hot input of the best direct engine. The bound permits arbitrary bias, unbounded probe potentials, all positive probe temperatures and arbitrary measurable transmission functions. The same result holds under exact heat equality. With fewer probes one may pad with disconnected terminals.

This improves the [two-probe ceiling](../2026-12-19-two-probe-ceiling/bound.md) from $0.390$ to $0.380$. At the same exact heat, the [four-probe network](../2026-12-19-networks/windows.md) with two internal links and eight bands exceeds $0.38099258$. A second network with four internal links exceeds $0.38195750$. Even the [six-probe passive rational filter](../2026-12-19-networks/banks.md) with eleven distinct poles and determinant degree 18 exceeds $0.38003850$. All these circuits have one mode per terminal. Thus four probes suffice for a strict separation. The corresponding question with three remains open.

# Conventions and scope

This supplement uses the matching reduction, analytic error estimates, compactification and verification conventions of the previous proof. We give all changes below. The new finite certificate covers the entire compact domain independently of the old subdivision.

Use $k_B=h_{\rm Planck}=1$, $\mu_H=0$, $\mu_C=v$, $E\in\mathbb R$ and $x=E-v$. Zero bias gives zero power and particle-hole reflection permits $v>0$. Write $F(z)=(1+e^z)^{-1}$. The occupations are $f_i=F(z_i)$ with $z_H=E/2$, $z_C=x$ and $z_i=\beta_i(E-\mu_i)$ for $i=A,B$, where $\beta_i>0$. The pair transmissions are symmetric, nonnegative and have row sums at most one. The currents $j_i=\sum_jT_{ij}(f_i-f_j)$ obey $\int(1,E)j_i=0$ separately for both probes. Set $P=v\int j_H$, $Q=\int E j_H$.

Use $p_H=v-\lambda E$, $p_C=0$ and affine $p_A,p_B$. The integrated price reward is $P-\lambda Q$. At each energy the reward is bounded by the best matching of exchanges with payoffs $(p_i-p_j)(f_i-f_j)$, allowing unused vertices. This follows from [current projection](../2026-12-19-current-projection/README.md). Add $\lambda Q_*$ after integration when $\lambda\ge0$.

# Five necessary contacts

The following exclusion is independent of heat. Take $m=31/20$, $\lambda=0$ and $p_i=m z_i-x$ for both probes. The internal reward is nonpositive. The direct positive reward integrates to $v\log(1+e^{-v})\le v e^{-v}$. The contact with lead logit $bt$ is bounded by
$$
 D_b(t)=\sup_z(t-mz)\big(F(bt)-F(z)\big),
 \qquad (b,t)=(1/2,E)\ \text{or}\ (1,x).
$$
These functions are even. Their integrated sum is below $0.404$, checked at zero bias as in the previous proof by translating the two integration variables separately.

For a threshold bias $V$, use the two inner hot intervals $0<|E|<2a$, the positive outer hot interval $2a<E<V-a$, and both cold intervals $0<|x|<a$. The trial $z=(b+1/m)t/2$ gives the following strict lower bounds for each window of the indicated type.

| $V$ | $a$ | Inner hot | Outer hot | Cold | Claimed exclusion for $v\ge V$ |
|---:|---:|---:|---:|---:|---:|
| 10 | 2.3 | 0.031839 | 0.032500 | 0.028330 | $P<0.380$ |
| 12 | 2.6 | 0.039241 | 0.035456 | 0.036031 | $P<0.369$ |

For the first row it suffices to check that every trial exceeds $0.028$, and for the second $0.0354$. The direct term is below $0.0005$ or $0.0001$ respectively. If the claimed exclusion failed, some probe would have to give strictly positive reward somewhere on each of the five intervals. Otherwise subtract the entire missing contact window from the integrated bound. This gives
$$
 P<0.404+0.0005-0.028
 \quad\text{or}\quad
 P<0.404+0.0001-0.0354,
$$
respectively, both impossible. A positive contact requires the probe logit strictly between $bt$ and $t/m$.

Choose $A$ serving the negative cold interval. Its logit is negative there, later than both positive hot intervals. Since every logit increases with energy, $B$ must serve both positive hot intervals. On the outer one $z_B>E/2>a$. Thus $B$ cannot serve the later positive cold interval where a logit below $a$ is required.

Now $A$ serves both cold signs. The secant slope lies in $(1/m,1)$ and the negative cold contact gives $\mu_A>v-a(1-1/m)>0$. At every $E<0$ this forces $z_A(E)<E/m$, excluding $A$ from the negative hot interval. Thus $B$ serves both inner hot signs and $1/2<\beta_B<1/m$. Its positive inner hot contact gives $\mu_B<2a(1-m/2)$.

Across the partition $\{H,B\}$ to $\{C,A\}$, every temperature difference is at most one. The potential increases by more than $v-d$, where $d=2$ or $2.1$ respectively because $a(1-1/m)+2a(1-m/2)<d$. By particle balance, the hot current integrates to the flow across this partition. For a pair with positive potential increase $w$ and absolute temperature difference $q$, the integrated favorable flow is $q\log(1+e^{-w/q})$ by formula (1) of the previous proof, zero when $q=0$. Summing the four bounds yields
$$
 P\le4v e^{d-v}\le4V e^{d-V}<
 \begin{cases}
 0.014 & (V=10),\\
 0.003 & (V=12).
 \end{cases}
$$
This contradiction proves both exclusions. In particular, any improvement on the local construction requires $|v|<12$, even without a heat constraint.

# A sharper internal exchange estimate

For $0\le v\le10$ retain the previous compact coordinates, binary cuts and affine prices
$$
 p_A=r+s x+m z_A-t,\qquad p_B=r+s x+m z_B+t .
$$
After exchanging labels as needed take $t\ge0$. A positive internal reward requires $0<y=z_A-z_B<2t/m$, and is exactly
$$
 (2t-my)y\,G(z_A,z_B),\qquad
 G(w,z)=\int_0^1g((1-u)w+uz)\,du,\qquad g=F(1-F).
$$
As before the code bounds the quadratic over the whole possible interval of $y$ on each cell. Only the factor $G$ changes.

Write $[l_i,r_i]$ for each logit enclosure clipped at $\pm24$. The previous upper bound $g(\max(0,l_B,-r_A))$ still applies. If $l_A,l_B\ge0$, both true logits are at least their lower endpoints, including a possible clipped endpoint of $+24$. Since $g$ decreases on this half-line,
$$
 G(z_A,z_B)\le G(l_A,l_B)
 =\frac{|F(l_A)-F(l_B)|}{|l_A-l_B|}\quad (l_A\ne l_B).
$$
If $r_A,r_B\le0$ the corresponding inequality holds with $r_A,r_B$ by reflection. For identical endpoints the code simply uses the original estimate. Each tabulated occupation has absolute error at most $2/T$ at scale $T=10^{13}$. Thus for distinct integer endpoints $L_1,L_2$ at scale $K=1000$, the code can minimize its previous upper bound for $TG$ with
$$
 \left\lfloor
 \frac{K\big(|F_{\rm tab}(L_1)-F_{\rm tab}(L_2)|+4\big)}
 {|L_1-L_2|}
 \right\rfloor+1 .
$$
All quantities inside this operation fit in signed 64-bit arithmetic, since $(T+4)K<2^{63}$. The resulting internal reward is constant as an upper bound on the cell, so the interpolation argument for external contacts is unchanged.

# Certificate and remaining gap

The new price data and trees cover 200 bias intervals. The verifier checks 5,264 binary cuts and 325,666 affine price bounds. Its numerical threshold in units of $10^{-7}$ is $3{,}800{,}000$. It rejects missing subtrees, invalid price parameters and unverified leaves. No numerical search is required during replay.

Run the two scripts listed in the README. The main replay checks the $V=10$ exclusion and the full compact certificate. The second script checks the optional stronger $V=12$ exclusion. These use the [contact enclosures](../2026-12-19-contacts/README.md) and standard-library rational arithmetic in Python. The compact replay also uses GNU C++17 with undefined-behavior sanitization.

The updated bracket using the [local construction](../2026-12-19-local/README.md) is
$$
 0.37038077406152<P_2\le0.380 .
$$
This leaves a positive gap. The result concerns an ideal scattering and balance model. It is an AI-assisted proposal for independent review.
