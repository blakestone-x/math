# The equal level: a debit for every loaded list

Use the [common ledgers](ledgers.md). Suppose $\lambda=\tau=\theta_*$ and write $\theta=\theta_*$. Then $k\ge4$ there. A critical block (one with a value two) is constant at $\theta$. At each end the exterior full angle exceeds $\theta$ by strict increase of $F$. The inside opposite length therefore exceeds $\Phi(\theta,\theta)=d$ and is subunit. It excludes all singles at the end and any opposite endpoint payment on the inside flank. The exterior flank cannot pay at its opposite endpoint unless its first pair is unit: a far target beyond a leaf is strictly short there. Thus $v\le0$ at this end, with only one possible exception giving $v\le1$: a **loaded** exterior neighbor with facing gap exactly $\theta$. Call such an incidence a rescue, whether or not its possible payment is used.

## 1. Seven-cycle equal lemma

The word is $(4,1,1,1)$ and $W=L=0$. No loaded list can be adjacent to the constant block: otherwise (5) of the ledgers gives $\rho=R(\theta,\theta)$. But $R(\theta,\theta)>\rho$ by the comparison in [the strict argument §1](strict.md), whose algebra and strict inequality apply also with $x=y=\theta/2$ since $5\theta\le5\pi/8<\pi$. We only need $F(\theta,\theta)=p$ and $d=\Phi(\theta,\theta)$ for its formulas. Both ends of this block therefore have $v\le0$, contradicting $L=0$.

## 2. Nine-cycle plateau-end lemma

Here $\theta\le\pi/10<.35$, $D<1.109$. At every loaded index $i$, let $b_i$ be the number of rescues it supplies, counting its two sides separately. We prove
$$
                 W_i+(1-v_i)_+\ \ge\ 1+b_i .                \tag{6}
$$

### Removing exceptional rows

With $x=\theta/2$, $G=\cos x$, $M=w(\theta)$, formula (2) of the ledgers gives
$$
     \rho=1-2MG/D=(1-M^2)/D^2>1/(D+p).
$$
Indeed $2DGM=p+M^2$ and $M^2<\sigma/(D+p)$ by $M<2\sigma/\sqrt3$, $\sigma<.109$ and $D+p<1.34$. Thus $\rho>d^2/D$, so (4) of the ledgers excludes far substitutions. Loaded junctions are absent already, hence $W_i=E_i$.

A loaded arc can have positive value only via one single paying both flanks. In fact on either side the effective flank target has distance at most one to the **full** opposite core mate of the loaded center, and strictly below one because this core mate is not first in the loaded list. The opposite junction is strictly closer to the target by projection (the target is either core or sees both supporting centers within one). Thus this opposite length is below $d$. Same-side junctions never pay retained contacts.

### A loaded list with no expense in $W$

If $W_i=0$, (5) of the ledgers gives equal subangles $A,A$ and two equal facing gaps $B$ with $F(A,B)=p$. Then $A>\theta>B$. Otherwise $A\le\theta$ gives
$$
 1-\rho=4\sin^2(A/2)+\frac{p}{4D^2\cos^2((A+B)/2)}
       \le\frac{\sigma}{D}\left(1+\frac{1}{2(.77)^2}\right)
       <1.85\,\sigma/D ,
$$
since $\cos((\pi/10+\pi/3)/2)>.77$ and $\sin^2 x=\sigma/(4D)$. But $1-\rho=2MG/D>1.97\,\sigma/D$ since $M>\sigma$ and $G>.985$. The inequality for $B$ follows by monotonicity.

A single paying both would be at displacement $A$ from either ray, by symmetry. Yet
$$
 J_{B/2}(A)=p/D-4D\sigma\sin^2(B/2)
 >J_x(\theta)>J_x(f)=\delta,\qquad
 f=\theta-\epsilon_\theta,\quad
 \epsilon_\theta=\arcsin(D\sin x)-x .
$$
Here $J_s(t)=4D\sin s[\sin(s+t)-D\sin s]$,
$J_{u/2}(v)=F(u,v)/D-4D\sigma\sin^2(u/2)$ and the last equality is the opposite contact in (2). Thus $v_i\le0$. Since $A>\theta$ this list provides no rescue, proving (6) for $W_i=0$. It is automatic when $W_i\ge1,\ b_i=0$.

### A list providing a rescue

Let its full angle be $\Theta$, with gap $\theta$ toward a critical end of angle $\theta$ and gap $B$ from the other end of the list. Thus $\Theta\ge\theta+B$. Write $C$ for the other neighbor's facing gap; $F(B,C)\ge p$.

There is a unique $\gamma$ with $F(\theta,\gamma)=p+\delta$ in $(\theta,\Theta]$, since the full join there is missing. We use the local window
$$
                            2f<\gamma<2\theta
$$
from [2152 §2](../odd-diameter-cycles-seven-nine-eleven-2152/theorem.md). Its hypotheses are precisely $\theta\le\pi/9$, $D<1.14$, the equal-level relation and $J_x(f)=\delta$ with the given junction displacement. Neither the tested angle $\gamma$ nor the displacements have to be selected sites. For clarity the lower comparison comes from $F(\theta,2f)-p<\delta$, equivalent to $\cos(2\theta-\epsilon_\theta)<\cos\theta/D$; the upper is $\rho<\cos(2\theta)/\cos\theta=(F(\theta,2\theta)-p)/p$.

A single paying both flanks of the loaded arc would have displacement $f$ from the critical-end ray by strict monotonicity of $J_x$. Its other displacement is $\Theta-f\ge B+\epsilon_\theta$ and also $\Theta-f>f$. If $C\le\theta$ then
$$
 J_{C/2}(\Theta-f)>J_{C/2}(B)
 \ge p/D-4D\sigma\sin^2 x=J_x(\theta)>\delta.
$$
If $C>\theta$, the sign test in 2152 §2 gives $J_{C/2}(f)>J_x(f)$: it uses $x<C/2<\pi/6$, $x<.175$, $f>.925\theta$ and $D-1\le D\theta^2$. Again $J_{C/2}(\Theta-f)>\delta$. Thus $v_i\le0$ in all rescue cases.

One rescue already implies $W_i\ge1$ by the previous paragraph on zero expense. Two rescues require $W_i\ge2$. With two or more leaves this follows from $E_i\ge2(\ell_i-1)$; with one leaf the angle is $2\theta$, both neighboring ends have angle $\theta$, and $F(\theta,2\theta)>p+\delta$ by the window. Neither active second can occur. This verifies (6), including two blocks using the same loaded index.

### Summation

Let $\mathcal C$ be the set of critical blocks and $l_C$ their lengths. Each has $l_C-2$ interior indices contributing at most one each to $\sum(v_i-1)$. The two ends each cost one except for rescues, charged separately in (6). Noncritical ordinary entries contribute at most zero, and a loaded singleton is never critical. Thus by (1) and (6)
$$
         2+\#\{\text{loaded indices}\}
            \le \sum_{C\in\mathcal C}(l_C-4).
$$
The right side is at most two. In fact a block giving a positive summand uses at least five vertices, so at most one exists, and its length is at most $9-(k-1)\le6$. There is at least one loaded index, a contradiction.

Together with the [strict exclusions](strict.md) this proves the [theorem](theorem.md). $\square$
