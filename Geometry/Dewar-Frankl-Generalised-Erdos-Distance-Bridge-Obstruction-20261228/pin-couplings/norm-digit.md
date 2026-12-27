# Letting the predictors use the leading digit of the squared length

27 December 2026 · Proposed strengthening for independent review

The extra input here is just a unit modulo $p$. It allows the sparse rectangle estimate of [leading digits](leading-digits.md) (LD) to handle some sets with **both** local projections much larger than the allowed lists. It also gives a stronger hypothesis for [local predictors](local-predictors.md) (LP), with the same dependencies as there. In particular LP's sharp pin conclusion remains conditional on its one-step and terminal preprint inputs.

## 1. Extension to both results

Use the reference ideal $\mathfrak c=\mathfrak a$ in LD, $\mathfrak c=\mathfrak b$ in LP. For any nonzero displacement $d$ set
$$
    m(d)=N((d)\mathfrak c^{-1})=\frac{|d|^2}{N\mathfrak c},\qquad
    \omega_p(d)=p^{-t_p(d)}m(d)\bmod p\in\mathbb F_p^* ,
$$
where $t_p(d)$ is the sum of the two orders at a split prime. With either reference ideal $m(d)$ is a positive integer.

**Claim.** All conclusions and error tolerances of LD and LP hold if one allows the following additional dependence.

* In LD (1) and LP III use $\lambda_{p,x,t,\omega}$.
* In LP II use $f_p(x,t,\omega)$.

The lists $R_p$ must still be fixed at each prime. The reason to use $\omega$ is that it is determined by length while also being the product of the two leading projection digits up to a fixed local factor. Indeed writing $g,g'$ for the two local generators identifying the projections of $\mathfrak c$ with $\mathbb Z_p$, we have
$$
             \omega_p(d)=\eta_p\, b_p(d)b'_p(d),\qquad
                  \eta_p=(gg'/N\mathfrak c)\bmod p\ne0 .             \tag{1}
$$
The expression defining $\eta_p$ is a unit since the two generator orders add to $v_p(N\mathfrak c)$. In the Gaussian lattice with the usual projections $\eta_p=1$.

For LD partition the failure indicators in §2 further by $\omega$. For given $j,j'<H_p$, formula (1) evaluates this additional condition modulo $p^{H_p}$ in the coefficient differences. The multiplier for fixed $j,j',\omega$ then depends only on the pin. The number of terms in LD (5) is now $O(T^{3A+2})$, so take error exponent $D>3A+10$. No new primes enter a moment. Every comparison in LD §§3–5 has the same length and hence the same $\omega$ on its two arms. The cancellation of the multipliers and the rest of the proof are unchanged.

For LP, the change in §3 at $p\le P_0$ is identical with $D>3a+20$. On the exceptional set $J$ we have $p\le e^{2T}$, so the extra partition at those primes gives at most $e^{4T}O(T^2)$ terms before slicing. The $e^{-1000T}$ in each high Gram error absorbs that cost together with the slice factor $O(e^{13T})$. Formula (1) again uses only the capped modulus. In the list argument in LP §4 both arms have the same prediction data whenever their pin and length agree.

There is an extra issue for LP III at large primes. The density bound in LP §2 when both relative orders vanish now involves a multiplier depending on the two projected residues. In the **pair lattice** $\mathfrak b_{mk}$ the two projections modulo $p$ are jointly uniform and independent under uniform coefficient residues. This follows from CRT on the two distinct prime ideals, or the decomposition of this invertible lattice modulo $p$ into two one-dimensional factors. With $x$ fixed, subtracting $x$ preserves uniformity. On the two nonzero residues, the leading digits relative to $\mathfrak b$ are fixed nonzero multiples of these projections by LP (4). By (1), **conditional on their product**, either digit is uniform on $\mathbb F_p^*$. In this case $t$ is fixed. The unconditional probability of both residues nonzero and the prediction succeeding is thus at most
$$
                (1-1/p)^2\frac{p^\beta}{p-1}\le p^{\beta-1}.
$$
Adding $2/p$ for a vanishing residue gives exactly the bound used in LP §2. This joint uniformity is used only on the pair lattice in LP. It is not required for generators of a nonmaximal order in LD.

Finally, on restriction to a smaller reference ideal $\mathfrak c_0\subseteq\mathfrak c$, write $I=N\mathfrak c_0/N\mathfrak c$. Then $m_{\rm old}=I m_{\rm new}$. To recover the old data from the new, add $v_p(I)$ to $t$ and multiply $\omega$ by the fixed unit $I/p^{v_p(I)}\bmod p$. Apply the generator and order adjustments of LP §6. A direct similarity scaling the reference ideal and all displacements by the same field element preserves $m$. This finishes the extension including the iteration.

## 2. A family with two large projections and few residue differences

Work in the Gaussian square. Use (3) of LD with $A=2$ and fix its $\beta<1/10$. For split primes in $[X,2X]$ put
$$
  Z=\sum_p\log p,\quad s=\#\{p\},\quad Q=\prod_p p,\quad
          H=\lceil e^{X^3}\rceil,\quad m=QH,\quad N=m^2 .
$$
Here $Z\asymp X$ and $s\asymp X/\log X$ by the prime number theorem for this fixed residue class. Take a fixed integer $k>1/\beta$. For each such prime put $d=\lfloor p^{1/5}\rfloor$, $w=\lfloor p^{1/(5k)}\rfloor$, and select the two local projection sets
$$
          A_p=\{0,\ldots,d-1\},\qquad
          B_p=\{c\cdot v: v\in\{0,\ldots,w-1\}^k\}\subseteq\mathbb F_p.
$$
The coefficient vector $c$ may vary with the prime. Choose it so for integers $0<|h|,|h'|<d$ and vectors $u,v\in\{1-w,\ldots,w-1\}^k$,
$$
             h(c\cdot u)=h'(c\cdot v)\pmod p
                           \quad\Longrightarrow\quad hu=h'v
                           \quad\text{over }\mathbb Z^k.             \tag{2}
$$
In fact the nonzero vectors $hu-h'v$ have coordinate sizes $<2dw<p$ and number $O_k(d^2w^{2k})=O_k(p^{4/5})$. Each rules out a fraction $1/p$ of possible $c$, so the choice exists. Taking a zero vector on one side also shows $|B_p|=w^k$.

Use all square sites in the allowed projection pairs at each prime. CRT gives
$$
            n=H^2\prod_p d w^k,\qquad
       T=\log(N/n)=(8/5+o(1))Z=o(\sqrt{\log N}).
$$
In particular $Z$ and the primes lie in the ranges of LD for all sufficiently large $X$.

For $t=0$ the digit $\omega$ of an arm is a nonzero product $h(c\cdot u)$ of its two residue differences. At each attainable value of $\omega$ fix one representation $h'(c\cdot v)$ and set the multiplier equal to $h'$. By (2), $h/h'=v_i/u_i$ at a coordinate with $u_i\ne0$. Thus the leading digit $h$ belongs to the required multiple of the reduction of the **same rational list** at every prime, namely
$$
   \left\{a/b:0<|a|\le W,\ 1\le b\le W\right\},\qquad
                      W=\lfloor(2X)^{1/(5k)}\rfloor .
$$
Its size is at most $2W^2\le T^\beta$ and its heights satisfy LD. At other inputs set arbitrary multipliers. The probability of a tie in one of the two coordinates is at most $1/d+1/w^k=o(1)$ uniformly. Thus the weighted error in LD (1) tends to zero. The conclusion is
$$
                          \sum_xD_x(P)\gg n^2\sqrt{T/L},
                          \qquad L=\log(2n).                         \tag{3}
$$

In contrast, at a fixed pin and conditional on $t=0$, either leading digit is uniform on at least $\min(d-1,w^k-1)$ values. A list of $T^\beta$ entries with any multiplier depending on just $p,x,t$ therefore has conditional success probability $o(1)$ for either orientation on these primes. The new input $\omega$ matters.

The example retains many additive coincidences. A difference has at most $(2d-1)(2w-1)^k$ possibilities in the two projections and every combined residue modulo $Q$ has at most $4H^2$ lifts. Therefore
$$
           |P-P|\le 4n\,2^{(k+1)s},\qquad
          \log\big(n^3/E(P)\big)\le O_k(T/\log T).
$$
The last inequality is Cauchy–Schwarz. The fixed positive error tolerance also permits restricting to any fixed positive fraction of the sites above, with no CRT independence on the retained subset. Indeed the weighted failure probability increases by at most the reciprocal square of that fraction, and the exponent and size bounds have slack.

## 3. A family where the unit determines the allocation

We next illustrate the LP extension. Use the split primes through $X$, omitting finitely many small ones. At each such $p$ take $D=\lfloor p^{1/6}\rfloor$, $S=\{\pm1,\ldots,\pm(D-1)\}$ and choose 32 multipliers $l_0,\ldots,l_{31}$ so that the sets $l_j SS$ are pairwise disjoint in $\mathbb F_p^*$, where $SS=\{ab:a,b\in S\}$. A previously chosen multiplier excludes at most $|S|^4=O(p^{2/3})$ new multipliers, so this greedy choice is possible.

Use the first 32 least significant digits at each side in the projections modulo $p^{32}$. At level $i$ allow $\{0,\ldots,D-1\}$ on the second side and the reduction of $l_i\{0,\ldots,D-1\}$ on the first, using standard digit representatives. Take the full product of all these choices. With $Q=\prod p^{32}$ and $H=\lceil e^{X^{400}}\rceil$ take all allowed sites in a square of side $QH$. As in LP §7 the log inverse density is $O(X)$ in the required box range.

Unless either full local word ties, the leading digits of a difference belong to $l_j S$ and $S$ respectively. Their product therefore determines $j$. Thus test II with input $\omega$ costs at most $\sqrt{2D^{-32}}\ll p^{-8/3}$. The primes omitted below and above this interval are covered as in LP §7 using test I. The sharp conditional conclusion follows.

For comparison, in the original tests I and II both sides have first-order tie probability $1/D$. At every pin each of the possibilities $(j,j')=(1,0),(0,1)$ has probability $(1-1/D)^2/D$ with a random endpoint. So even the best prediction from $x,t$ alone misses at least this probability. In III without $\omega$, already at $t=0$ each digit is uniform on $D-1$ possibilities for a given pin. A $p^\beta$-element list for $\beta<1/6$ covers a vanishing fraction. Consequently even a mixture of the original three tests costs $\gg p^{-1/6}$ at each listed prime and fails LP (1) for the indicated small $\delta$. The difference ideal has zero local order on both sides at every listed prime since the projections vary. This comparison is between sufficient conditions, with no assertion that the sharp bound fails outside their scope.

[Finite checks](check_norm_digit.py) · [Output](norm-digit-results.txt)

