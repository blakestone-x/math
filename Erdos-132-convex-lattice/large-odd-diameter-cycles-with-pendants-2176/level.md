# The symmetric level survives split angles

Continue with [the notation](theorem.md) and [the two ledgers](active.md), whose equation numbers are used below. We prove
$$
              \lambda=\tau=\theta,\qquad 2\cos\theta-1=1/D.
                                                               \tag{8}
$$
In particular every reserved junction has this angle. This is a local-to-global transfer of the strict-level argument, not an application of a no-pendant theorem to a pruned set.

## 5. Boundaries of ordinary paths

Keep only ordinary indices and their mutual unit interfaces, forming paths in the cyclic traversal. A path is critical if it contains an index in $\mathcal R$. Each critical path alternates $\lambda,\tau$ by (5) and the strict increase of $F$. Every member of $\mathcal R$ is interior to such a path.

At a boundary of a critical path consider the exterior neighboring list of full angle $\Theta$ with facing gap $\gamma$. If it is ordinary then $\gamma=\Theta$ and the outgoing interface is missing. If it is loaded then $\gamma<\Theta$ and the outgoing interface may be unit or missing. For an end of angle $\lambda$ we have $\gamma\ge\tau$ by $F(\lambda,\gamma)\ge p$, and analogously $\gamma\ge\lambda$ at a $\tau$ end. Equality requires a unit interface and therefore a loaded exterior neighbor. Opposite endpoint tests in [§4](active.md) use $\Theta$ for the junction side and the facing gap for the tested flank. At a single, a far substitution uses the **full** flank angle in (3).

First $\lambda\ge\tau$. Otherwise at the ordinary neighbor $j=i+1$ of any $i\in\mathcal R$ the inside flank has opposite endpoint length
$\Phi(\theta_{j+1},\tau)\ge\Phi(\tau,\tau)>d$.
Here $\theta_{j+1}\ge\tau$ follows even with leaves by the first-gap inequality. No single is possible, since its distance on that inside flank would be strictly between $d$ and one. The outside flank also cannot pay: if the interface is unit the effective opposite length is $\Phi(\tau,\tau)>d$, and if missing it is below $d$. Any far target beyond a leaf is strictly below $d$ there too. Same-side junctions do not pay retained contacts. Thus $v_j=0$. The indices $j$ are distinct, so $L\ge r$, contradicting (4).

Assume henceforth for contradiction that $\lambda>\tau$. The $r$ centers and their neighbors account for at least $r$ angles $\tau$ and $r+1$ angles $\lambda$, disjoint since unequal. In particular $3\lambda+2\tau\le\pi$.

### A loaded index touching a critical path has $W_i\ge1$

This is automatic for a missing interface at the loaded index unless an extra used its place; any such extra implies a far contact and hence $W_i\ge1$ by §4. More directly, if $W_i=0$, §4 gives one leaf, both unit interfaces and both seconds at $d$. Call its two facing gaps $a_1,a_2$, and the facing gaps of its left and right neighbors $b_1,b_2$. Then
$$
 F(a_1,b_1)=F(a_2,b_2)=p,\qquad
 F(a_1+a_2,b_1)=F(a_1+a_2,b_2)=p+\delta .
$$
It follows that $b_1=b_2=B$, $a_1=a_2=A$. The adjacent critical end forces $\{A,B\}=\{\lambda,\tau\}$. Thus
$$
 \rho=R(A,B):=\frac{F(2A,B)-F(A,B)}{F(A,B)}
      =1-4\sin^2(A/2)-\frac{2\sin(A/2)\sin(B/2)}
                                  {\cos((A+B)/2)} .
$$
This last identity is algebraic and can be compared in both orders even if one doubled angle need not be a realizable spacing. It gives $R(A,B)\ge R(\lambda,\tau)$.

Set $x=\lambda/2,\ y=\tau/2,\ u=\sin x,\ v=\sin y,\ C=\cos(x+y)$. At a value-two arc the opposite displacement from its bounding ray is $\epsilon_\lambda=\arcsin(D\sin x)-x$. Formula (3) or [2151 (1)](../irregular-odd-cycle-strict-level-obstruction-2151/theorem.md) gives
$$
 \rho=\frac{\sin(y-\epsilon_\lambda)}{D\sin y},\qquad
 1-\rho=\frac{w(\lambda)\sin(x+y)}{Dv}>
                      \frac{4uC\sin(x+y)}{\cos x}.
$$
Indeed $\sin\epsilon_\lambda=u w(\lambda)$, $\cos\epsilon_\lambda=D-w(\lambda)\cos x$, and $w(\lambda)>p/(2D\cos x)$ with $p=8D^2uvC$. Subtracting $1-R(\lambda,\tau)$ yields
$$
      R(\lambda,\tau)-\rho>
       \frac{2uv\cos(3x+2y)}{C\cos x}\ge0 .
$$
For the simplification use $C\sin(x+y)-u\cos x=v\cos(2x+y)$. This contradiction proves the claim.

## 6. Interior high angles and surplus paths

We give the boundary checks needed for the argument of [2124 §§2–3](../odd-cycle-alternating-block-surplus-2124/theorem.md). A $\tau$ end beside an ordinary exterior angle $\gamma>\lambda$ has $v=0$: the inside opposite length $\Phi(\gamma,\lambda)>d$ rules out its endpoint and all singles and the exterior missing flank gives no endpoint. The same argument holds beside a loaded index if the exterior effective gap exceeds $\lambda$. Beside a loaded index with facing gap equal to $\lambda$ we allow $v\le1$, and the loaded index contributes $W_i\ge1$.

Suppose an interior $\lambda$ has positive value. The two opposite lengths there are $\Phi(\tau,\tau)<d$. Thus a single must pay both flanks, necessarily at the midpoint since the two neighboring angles agree. In the variables above,
$$
          \delta=J_y(x),\qquad \rho<1/(2D\cos(x+y)).
                                                               \tag{9}
$$
The strict inequality follows by expanding the sine as in [2117 (9)](../three-subunit-legs-odd-diameter-cycle-rarity-2117/theorem.md).

At every $\lambda$ end, the inside flank, if paid, now requires the same midpoint. Its opposite junction is not there: for any neighboring full angle $\Theta$, its displacement from the exterior ray satisfies
$$
 \epsilon_\Theta=\arcsin(D\sin(\Theta/2))-\Theta/2
   <\sigma/(\sqrt3D)<\lambda/2=x.
$$
The first bound follows by the derivative of arcsine up to $1/2$ and $2D\sin(\Theta/2)<1$; the second uses (1). With $\gamma>\tau$ the exterior flank has no opposite payment, and a midpoint single cannot pay both because
$$
          J_s(x)-J_y(x)=4D\sin(s-y)[\sin(s+y+x)-D\sin(s+y)]>0
$$
for $s=\gamma/2$ or the full $\Theta/2$ if a far target is tested. Here [2117 (10)](../three-subunit-legs-odd-diameter-cycle-rarity-2117/theorem.md) applies: $s>y$ for the prefactor, $s<\arcsin(1/(2D))$, and $y<\eta<x$ for $F(2\eta,2\eta)=p$; the bracket comparison there uses only these upper bounds and $D<5/4$. Thus $v\le0$. If instead $\gamma=\tau$ the loaded exterior index contributes $W_i\ge1$.

Consider the two ends of the critical path containing this interior $\lambda$. Each thus gives one charge to $L$ or to the exterior $W$. They are distinct unless both use the same loaded index. In the distinct case (4) gives $r\ge4$, hence $5\lambda+4\tau\le\pi$. In the shared case the path occupies $h-1\ge12$ vertices and alternates, giving that same angle bound. This is incompatible with (9): the final comparison in 2117 §3 uses just $5\lambda+4\tau\le\pi$, $\lambda>\tau$, $F(\lambda,\tau)=p$, $d=\Phi(\lambda,\lambda)$ and $D<1.14$. It gives $2\cos(x+\psi_\lambda)-w(\lambda)>1.125>1/\cos(x+y)$, contradicting (9) by the formula for $\rho$ in §4. Hence every interior $\lambda$ has $v\le0$.

For each critical path call the number of its value-two centers minus its contribution to $L$ its surplus. The interior $\tau$ indices are the only possible positive contributions and each interior $\lambda$ costs at least one. Even allowing no expense at any boundary $\tau$, alternation gives surplus at most $1,0,-1$ for boundary types $(\lambda,\lambda),(\lambda,\tau),(\tau,\tau)$ respectively. A positive path therefore has surplus one, both boundaries $\lambda$ of value one, all interior $\tau$ of value two and all interior $\lambda$ of value zero. With $B_+$ the number of positive paths and $L_0$ the sum of $(1-v_i)_+$ **outside** all critical paths, (4) gives
$$
                         B_+\ge e+W+L_0+2 .                 \tag{10}
$$

## 7. Choosing a clean exterior test

There are $2B_+$ oriented ends of positive paths. Discard an end if its exterior neighbor is loaded or if its outgoing interface is short (first pair $<d$). Charge a loaded neighbor to its $W_i$ from §5, and an ordinary short interface to $e$ at its near endpoint. At most two inspections per loaded index and per short interface can be lost in this step. All survivors see an ordinary angle $\gamma>\tau$ across an actual $d$ interface. This angle is fixed by $F(\lambda,\gamma)=p+\delta$. Also $2\lambda+\tau\le\pi/2$ by the two positive paths.

If $\gamma\ne\lambda$, it lies outside every critical path. Apply three further exclusions to the surviving ends, looking in their direction of travel:

1. The interface beyond $\gamma$ is short.
2. The next site after $\gamma$ is loaded and has $W_i>0$.
3. The $\gamma$ site has $v\le0$.

Across both rounds the total lost is at most $2e+2W+2L_0$. For short interfaces use the near endpoint of the short interface: the first round uses a $\lambda$ end, the second a $\gamma$ site. For the latter the incoming other edge of that site determines the inspected end uniquely. For a loaded index use its side from which the inspection arrived. A direct arrival comes from a positive $\lambda$ end; a two-step arrival from a $\gamma$ outside those paths, and uniquely so on that side. Thus the same side cannot be spent twice. A nonpositive $\gamma$ site discards at most two ends via $L_0$. These charges work without any separation assumption on the loaded indices or on the cuts. By (10) at least four oriented ends survive.

In this latter case there are at least two distinct such $\gamma$ sites, so $2\lambda+\tau+\gamma\le\pi/2$. Each surviving $\gamma$ has either a following ordinary $d$ interface forcing the next angle to be $\lambda$, or a following unit interface forcing the next **facing gap** to be $\zeta<\lambda$ with $F(\gamma,\zeta)=p$. Indeed a surviving loaded successor has $W_i=0$, hence a unit interface and no far substitution by §4. The $\gamma$ arc has no retained endpoint contact: the incoming missing flank has opposite length below $d$; the other flank is either missing or has opposite length $\Phi(\lambda,\zeta)<d$. Its positive value therefore requires a single paying both flanks by (3), using the asserted facing gap.

We have recovered exactly the local inputs of [2151 §§1–3](../irregular-odd-cycle-strict-level-obstruction-2151/theorem.md). Explicitly the $\lambda$ end has one inside $\tau$ and one exterior ordinary $\gamma$ as just found. Positive value requires payment on the unit flank, either at the opposite junction of displacement $\epsilon_\gamma$ or by one single paying both flanks, as the missing flank cannot pay at a junction. For $\gamma=\lambda$ this is test A there (the junction option is excluded by $\Phi(\lambda,\tau)<d$). For $\gamma\ne\lambda$ we have the stronger angle bound and the exterior single with next angle $\lambda$ or effective $\zeta$ just proved, tests B and C. In C the adjacent effective flank is used only in the single displacement equation $J_{\zeta/2}(\gamma-f)=\delta$ there, not as a claim about the physical junction of a split angle. The numerical bounds $h\ge9,\ D<1.14$ are satisfied. The [interval proof of 2151](../irregular-odd-cycle-strict-level-obstruction-2151/verify.py) excludes these local systems. This contradiction proves (8) by the positive root of $F(\theta,\theta)=p$.

[Continue to the minimum-distance charge.](minimum.md)
