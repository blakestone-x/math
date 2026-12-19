# Every maximizing profile is even and unique

**Proposed theorem.** Normalize a maximizer to mean zero and $\sqrt3\sigma=1$. Write $W=Q^2/(P^2+Q^2)$ as in the structure theorem, with $P$ monic of degree $n$ and $Q$ of degree $q=n-2$ or $n-3$. Then $P$ has parity $n$, $Q$ is even, and $q=n-2$ for even $n$, $q=n-3$ for odd $n$. The normalized probability profile is unique at every order.

## Two alternating regions

By the spectral identity the real function
$$
 H(x)=(x^2-1)P(x)Q(x)/(P(x)^2+Q(x)^2)
$$
has the form $c\cos(2\theta)+e\sin(2\theta)$ where $\theta=\arg\Delta$ decreases strictly by $n\pi$. Put $\tau=\sqrt{c^2+e^2}>0$. Use the compactified real line, identifying the two ends at infinity. There are exactly $2n$ simple zeros and $2n$ alternating extrema $\pm\tau$, cyclically interlacing. In the case $q=n-3$ one zero is at infinity. The phase derivative there in the local coordinate $1/x$ is nonzero, as follows by expanding the lower-half-plane linear factors.

The central arc $[-1,1]$ contains $n+1$ extrema in its interior, one between each consecutive pair of zeros among the two endpoints and the $n$ roots of $P$. The outside arc from $1$ to $-1$ through infinity contains the remaining $n-1$ extrema, one between each consecutive pair of zeros including a zero at infinity when present.

At any finite extremum $|x^2-1|\ge 2\tau$ because $|PQ|/(P^2+Q^2)\le1/2$. In particular $0<2\tau<1$, since the central arc has several extrema. Thus the central extrema all lie in
$$
 C=[-\sqrt{1-2\tau},\sqrt{1-2\tau}],
$$
and all outside extrema in
$$
 E=\{x:|x|\ge\sqrt{1+2\tau}\}\cup\{\infty\}.
$$
Every root of $P$ lies strictly inside $C$, by its neighboring extrema. On the interior of $C$, $|P/Q|<1$ throughout. It is zero somewhere and cannot reach one, since then $|H|>\tau$. On the interior of $E$, $|Q/P|<1$ throughout by the same reasoning, starting at infinity. Consequently on $C$ the magnitude of $P/Q$ and on $E$ that of $Q/P$ are bounded by the smaller nonnegative solution of
$$
 u/(1+u^2)=\tau/|x^2-1|.
$$
There is equality at each finite extremum. The right side and the smaller solution are increasing in $\tau$ on their domains.

## Comparison on the compactified line

Compare two optimizers with heights $\tau_1\ge\tau_2$, the same degree $n$ and possibly different degrees $q$. Take $Q_1(0),Q_2(0)>0$ by choosing the irrelevant signs, with both $P_j$ monic. On $C_1$, the ratio $P_2/Q_2$ obeys the bound for $P_1/Q_1$ since $C_1\subseteq C_2$. On $E_1$ the same holds for $Q_2/P_2$. At infinity compare the continuous functions $(x^2-1)Q_j/P_j$ on the outside arc, whose envelope tends to $\tau_1$. Use the cross polynomial
$$
 B=P_1 Q_2-P_2 Q_1 .
$$

At the $n+1$ central extrema the signs of $B$ alternate weakly, since $B/(Q_1Q_2)$ is the difference of the two central ratios and the denominator has fixed nonzero sign. Likewise, at the $n-1$ outside extrema the signs of the homogeneous function $B(x)/(1+x^2)^{n-1}$ alternate weakly in the order along the outside arc. Indeed $(x^2-1)(Q_2/P_2-Q_1/P_1)$ is that function times a strictly positive continuous factor, also positive at infinity.

Most importantly, **the two alternating lists join with opposite signs across $+1$**. On the central arc the last extremum before $+1$ has $P_1/Q_1>0$, since every $P_1$ root precedes it and $Q_1(0)>0$. Thus the homogeneous cross polynomial there is nonnegative. On the outside arc, $(x^2-1)Q_1/P_1$ is positive just after $+1$ and remains positive until the first outside extremum, with no zero between them. There the homogeneous cross polynomial is nonpositive. The prescribed signs therefore alternate weakly over **all $2n$ samples in sequence**, starting at the leftmost central extremum, proceeding through $+1$ and ending at the final outside extremum.

If $B$ is nonzero this forces at least $2n-1$ zeros counted with multiplicity, including infinity as a zero of order $2n-2-\deg B$ if positive. For the elementary weak-sign rule, between any two consecutive nonzero samples separated by $k$ steps there are at least $k-1$ zero samples. The parity of the total multiplicity must agree with $k$, so at least $k$ zeros occur there. Initial and terminal strings of zero samples contribute their own lengths, and the all-zero case is immediate. This proof applies through infinity in the real coordinate $1/x$ because the homogeneous denominator has even total degree. But $B$ has at most $2n-2$ projective zeros. Thus $B$ vanishes identically.

Coprimality and monicity now force equality of both polynomial pairs. Reflection sends $(P(x),Q(x))$ to $((-1)^nP(-x),Q(-x))$, which satisfies the same conventions and is also optimal. Uniqueness therefore forces $P$ to have parity $n$ and $Q$ to be even, proving the degree claims. The argument in fact gives uniqueness for every normalized stationary candidate satisfying the root conditions and the spectral identity, since it used no comparison of their achieved objective values.
