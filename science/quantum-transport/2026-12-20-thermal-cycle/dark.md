# Four simple poles with exactly zero direct lead transmission

## 1. Simultaneous constraints

The [thermal oscillation theorem](thermal.md) holds with **all** the following constraints simultaneously.

* One channel at each of the two leads and each of the two unit-density probes.
* A symmetric rational inner scattering matrix with four simple determinant poles.
* $S_{HC}(E)=S_{CH}(E)=0$ identically.
* Arbitrarily small probability of leaving the incident port, uniformly in port and energy.

In particular the oscillations can be driven solely by the temperature difference at zero voltage. For $\mu_C>\mu_H$ the same construction yields strictly positive period-averaged power. The proof also reduces the deterministic implementation to **five** swap intervals.

We give the changes to [the proof](thermal.md), retaining its notation. All reference to currents below is in the auxiliary normalization until a final common width scaling.

## 2. One lead per external center

Fix $T_C<s<T_H$, $1<\ell<T_H/s$. Keep the constants $L,K_*,D,K$ as before. Replace the physical energy origin by
$$
 E_* = \mu_C+T_C F^{-1}\big(F(a)(1-1/K)\big)-s(a-1),\qquad
 E(x)=E_*+s(x-1).
$$
This is finite and bounded as $\epsilon\to0$. Keep *all* internal contacts and external signed incoming currents $J$. Replace the effective occupations $m$ at $a,X,d$ respectively by
$$
 f_C(a),\qquad f_H(X),\qquad f_C(d).
$$
There is only one lead attached to each of these sites in this five-pair model. The first replacement gives exactly the original value $F(a)(1-1/K)$ by the energy choice. The other two weights $W=J/(m-f_B^0)$ are positive and satisfy
$$
 W_X F(R)=O(e^{-\eta R}),\qquad
 W_d F(R+D)=\frac{X-a}{D}(1+O(e^{-\eta R}))
$$
for some $\eta>0$, by $s\ell/T_H<1<s\ell/T_C$. Thus the current-change table in Section 3 of the thermal proof holds with the factor 2 replaced by 1 at $d$. Equations (1), (3), (4) there are unchanged. In the particle equation for $B$ and in the fast $Q$ equation replace $2\ell Q/D$ by $\ell Q/D$. The first limiting graph becomes
$$
                         Q=-D(\ell-1)fP/\ell,
$$
still strictly normally attracting. This gives the same attracting orbit and unstable equilibrium.

The sole hot contact now has
$$
 I_H=W_X(f_H(X)-f_B(X))\sim\ell R/D.
$$
Compared to its value at the trial state, its change is
$$
        -W_X F(R)\big[\epsilon D v+O(\epsilon^2)\big].              \tag{1}
$$
The factor $W_X F(R)$ is small but strictly positive. Since $v$ varies on the limiting ellipse, the current is nonconstant. The heat is $(E(X)-\mu_H)I_H>0$. The cold current is strictly negative at large $R$, with its dominant contribution at $d$. Thus replacing each pair by a swap on a shrinking interval gives the stated five-interval variant, by the same $C^1$ persistence argument. For the rational version we first adjust the point network as follows.

## 3. Two orthogonal channel combinations

Let $e_H,e_C,e_A,e_B$ denote the physical ports. Use
$$
 t=\epsilon^{40},\quad
 h=\sqrt{t}\,e_A+\sqrt{1-t}\,e_B,\qquad
 q=\sqrt{1-t}\,e_A-\sqrt{t}\,e_B.
$$
The subspaces $\operatorname{span}(e_H,h)$ and $\operatorname{span}(e_C,q)$ are orthogonal. We will put each scattering row entirely in one of them. The probe occupations are still assigned to the physical ports $A,B$.

Write $w_1,w_X$ for the original internal weights, $W_a,W_X,W_d$ for the external weights in Section 2 here. At each center choose one real unit row $v_j$ and a positive scalar $L_j$. Its isolated point weight on a physical pair $i,k$ is
$$
                         2L_j v_{ji}^2 v_{jk}^2.
$$
Take
$$
 \begin{aligned}
 v_1&=h,\\
 v_a=v_d&=\sqrt{1-t}\,e_C+\sqrt t\,q,\\
 v_X&=\sqrt{1-p}\,h+\sqrt p\,e_H,\qquad
         p=\frac{t W_X}{w_X+t W_X}.
 \end{aligned}
$$
In particular $p\to0$ since $w_X\sim \epsilon^4 e^R/\ell$ while $W_X=O(R e^{(s\ell/T_H)R})$. Choose the four positive $L_j$ by matching the following individual weights exactly.

| Center | Matched pair | Weight |
|:---:|:---:|---:|
| $1$ | $AB$ | $w_1$ |
| $a$ | $AC$ | $W_a$ |
| $X$ | $BH$ | $W_X$ |
| $d$ | $BC$ | $W_d$ |

At $X$ the ratio $AB/BH=t(1-p)/p=w_X/W_X$, so the fifth required weight is matched as well.

The extra isolated weights are exactly
$$
 \begin{array}{c|ll}
 a & BC:\ W_a t/(1-t) & AB:\ W_a t^2/(1-t)\\
 X & AH:\ W_X t/(1-t) &\\
 d & AC:\ W_d(1-t)/t & AB:\ W_d t .
 \end{array}
$$
Smallness is needed for the **currents** in the relevant neighborhoods. The $AC$ weight at $d$ is large. We check all effects before taking the final scattering limit.

* At $a$ the extra currents are $O(t)$ since $W_a$ is bounded and the occupation estimates at $1$ also hold at $a$.
* At $X$ the extra hot current is $O(Rt)$ by $W_X f_H(X)=O(R)$ and the exponential smallness of $f_A(X)/F(R)$.
* At $d$ both $f_C(d)$ and $f_A(d)$ are exponentially small relative to $F(R+D)$. Thus the extra $AC$ current is $O((R/t)e^{-\eta' R})$ for some $\eta'>0$. The $AB$ current is $O(Rt)$ since $f_B(d)=O(F(R+D))$.

As in the thermal proof these bounds hold with any fixed finite number of state derivatives, decreasing the exponential rate as needed. They bound the particle perturbations by $O(Rt)$ and the centered first-moment perturbations by $O(R^2t)$. In particular the expansions (1) and (2) of that proof, as modified in Section 2 here, remain valid. Indeed $R^2 t=\epsilon^{36}$, the derivatives converting first moments to $\dot u,\dot v$ are bounded, the largest factor $N_{i,u}$ or $N_{i,v}$ is $O(\epsilon^{-1})$, and division by either $N_{A,P}$ or $N_{B,Q}$ costs at most $O(\epsilon^{-8})$.

The fast graph argument, the first correction (3), and the attracting return therefore carry over. The trial state need no longer be an exact equilibrium. The reduced field (4) at the origin is $o(\epsilon)$ in slow time and has an invertible limiting derivative there. By the implicit function theorem or a fixed-inverse contraction there is a zero at distance $o(\epsilon)$. Its trace is still $\epsilon(C-J_0)+o(\epsilon)>0$ by the $C^1$ expansion and smooth limiting field. Its determinant still tends to $AB>0$. Together with the two fast directions this gives an unstable hyperbolic equilibrium.

The only additional hot contact is at $X$ and goes to $A$. Its **change** from the trial current is $O(W_X F(R)t e^{-\eta'R})$, since the part proportional to $f_H$ is state-independent. This retains the asymptotic (1) on the perturbed orbit, even though the oscillatory part of the original current is exponentially small. The leading signs of the particle currents and heat are preserved.

## 4. One mode and four simple poles

For the four physical centers use the matrix
$$
 V_{ji}=\sqrt{\sigma L_j/(2\pi)}\,v_{ji},\qquad
 S(z)=I-2iV^\top(zI-\operatorname{diag}(E(j))+iVV^\top)^{-1}V .
$$
The rows at $1,X$ lie entirely in $\operatorname{span}(e_H,h)$, and those at $a,d$ lie entirely in $\operatorname{span}(e_C,q)$. Thus $VV^\top$ is block diagonal by these two groups. The physical $HC$ and $CH$ entries vanish **identically for every $\sigma$**. This uses a fixed channel rotation only within the scattering construction.

By the isolated-row proof in [the weak-contact realization](../2026-12-20-multistability/poles.md), $S$ is symmetric rational inner with four simple determinant poles for small enough positive $\sigma$ at each fixed $\epsilon$. Currents divided by $\sigma$ converge in $C^1$ to precisely the isolated weights used above. The isolated probability of leaving an incident port with squared row component $p_i$ is bounded by $4p_i(1-p_i)$. Every row has a squared component tending to one, and the others tend to zero as $\epsilon\downarrow0$. Hence first choosing $\epsilon$ sufficiently small and then $\sigma$ sufficiently small gives any prescribed uniform leakage bound. The $C^1$ convergence and persistence of the transverse return map retain the two hyperbolic invariant sets and all strict observable properties.

Some row weights are exponentially large before common scaling, and the hot-current variation may be extremely small. The result is existential within the instantaneous inventory model. It gives no minimum physical signal size or frequency.

This is an AI-assisted mathematical result for independent review.
