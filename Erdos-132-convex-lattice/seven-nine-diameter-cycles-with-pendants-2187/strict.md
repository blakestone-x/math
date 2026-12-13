# Strict-level exclusions for seven and nine

Use the [common ledgers](ledgers.md). In this file assume $\lambda\ne\tau$.

## 1. A loaded index cannot face a critical angle for free

First $\lambda>\tau$. At seven this is in the word lemma. At nine the argument of [2176 §5](../large-odd-diameter-cycles-with-pendants-2176/level.md) applies: if $\lambda<\tau$, at the right neighbor of any value-two center the inside opposite length is at least $\Phi(\tau,\tau)>d$, excluding the opposite payment and all singles. The other effective flank has opposite length $\Phi(\tau,\tau)$ across a unit first pair or strictly below $d$ across a missing one. A far target beyond a leaf cannot pay there either. Thus these $r$ distinct neighbors have value zero, contradicting (1).

There are at least three ordinary indices of angle $\lambda$ by the neighbor union argument, and two other indices at $\tau$. Thus $3\lambda+2\tau\le\pi$. The following strict comparison from 2176 §5 uses only these inequalities and (2) of the ledgers:
$$
 R(\tau,\lambda)\ge R(\lambda,\tau)>\rho .
$$
Indeed with $x=\lambda/2,y=\tau/2,C=\cos(x+y)$, the displacement formula at a value-two arc gives
$$
 1-\rho=\frac{w(\lambda)\sin(x+y)}{D\sin y}>
            \frac{4\sin x\,C\sin(x+y)}{\cos x},
 \qquad R(\lambda,\tau)-\rho>
 \frac{2\sin x\sin y\cos(3x+2y)}{C\cos x}\ge0 .
$$
Here $w(\lambda)>p/(2D\cos x)$ and $F(\lambda,\tau)=p$. By (5) of the ledgers, if a loaded list faces an **ordinary** neighbor of angle $\lambda$ or $\tau$, its $W_i$ must therefore be at least one. Otherwise its facing neighbor gap $B$ equals that angle and $F(A,B)=p$ forces $A$ to be the other one.

## 2. Seven-cycle strict lemma

The only strict words are $(5,1,1)$ and $(3,3,1)$, and $W=0$, by the seven-cycle word lemma. All loaded indices are singletons. In either arrangement every singleton touches an ordinary $\lambda$ end of a path containing a value two, even when both singletons in the first arrangement are loaded. This contradicts §1 and excludes seven.

## 3. Nine-cycle strict lemma

Cut the word at its $k\ge3$ full cuts. A critical block is one containing a member of $\mathcal R$. It has ordinary entries alternating between $\lambda$ and $\tau$. The next block on either side may be a loaded singleton.

### No positive interior high

Suppose some interior $\lambda$ of a critical block has $v>0$. Both opposite lengths there are $\Phi(\tau,\tau)<d$, so a single must pay both flanks. The equality of the two tested gaps forces the midpoint. We recall why each end of that block must cost at least one in $L+W$.

If its exterior neighbor is loaded, use that neighbor's $W_i$ by §1. If ordinary, the exterior angle $\gamma$ exceeds the alternate of the boundary angle by the strict full-cut inequality. At a $\tau$ end this gives inside opposite length $\Phi(\gamma,\lambda)>d$, forbidding singles and that endpoint. The other opposite length is below $d$ by the cut, so $v=0$. At a $\lambda$ end the inside flank requires the midpoint by the assumed single. Its opposite junction is not there: the displacement $\epsilon_\gamma=\arcsin(D\sin(\gamma/2))-\gamma/2$ is less than $\sigma/(\sqrt3D)<\lambda/2$. The exterior opposite length is below $d$. A midpoint single cannot pay both because
$$
           J_{\gamma/2}(\lambda/2)>J_{\tau/2}(\lambda/2),\qquad
 J_s(t)=4D\sin s[\sin(s+t)-D\sin s].
$$
This is the local sign in [2117 (10)](../three-subunit-legs-odd-diameter-cycle-rarity-2117/theorem.md): $\gamma/2>\tau/2$ for the positive prefactor, and the bracket uses just $\tau<\theta_*<\lambda$, $\gamma/2<\arcsin(1/(2D))$, $D<5/4$. Thus $v\le0$ at this end too.

The two charges are distinct. In particular the two ends cannot have the same loaded exterior vertex: that would leave the block and just one singleton, contradicting $k\ge3$. Hence (1) gives $r\ge4$. The $r$ ordinary centers of angle $\tau$ and at least $r+1$ distinct ordinary neighbors of angle $\lambda$ already occupy nine indices, leaving none for a loaded list. This proves that every interior $\lambda$ in a critical block has $v\le0$.

### The forced arrangement

Call a block positive if $\sum(v_i-1)>0$ on it. In a critical block the interior $\tau$ entries contribute at most one each, the interior $\lambda$ entries at most negative one, and the ends at most zero since only interior entries can have value two. By alternation only a block with both ends $\lambda$ can be positive, with surplus at most one. Noncritical blocks contribute at most zero termwise.

By (1), at least $2+e+W$ positive blocks are needed. Each uses at least three ordinary vertices. Since at least one of nine indices is loaded there are exactly two, $e=W=0$, and no loaded vertex touches either block by §1. Choose **any** loaded vertex. It and its two immediate neighbors are three distinct indices outside the positive blocks. There can be no more, so these three indices are consecutive and the two positive blocks have exactly three vertices each. Neither neighbor of the chosen vertex can be loaded, since it touches a positive block. Up to cyclic shifts and reversal the only possible word, with bars separating blocks, is therefore
$$
                  \lambda,\tau,\lambda\mid
                  \lambda,\tau,\lambda\mid
                  A\mid\Theta\mid B ,
$$
where $\Theta$ is the only loaded angle. In fact all three final indices are singleton blocks: the loaded one is, and its two neighbors cannot extend either positive block. The argument does not cut the cycle at a preassigned index.

The common boundary between the two positive blocks is an ordinary full cut and $e=0$, so $F(\lambda,\lambda)=p+\delta$. The other two outer boundaries are also ordinary full cuts. Therefore $F(\lambda,A)=F(\lambda,B)=p+\delta$, forcing $A=B=\lambda$. But now the only loaded vertex has an ordinary $\lambda$ neighbor, contradicting $W=0$ by §1.

This excludes the strict case in both sizes without invoking the interval exclusion for longer cycles.
