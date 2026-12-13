# Analytic localization improves the soft splice to exp(−cS/log S)

Cycle 20 internally reviewed proof for independent expert audit. This reconstructs the Cycle 19 soft splice and adds local analytic differentiation and weighted error propagation. The new rate needs both additions. No sharpness claim is intended.

## 1. Model and conclusion

Let any fixed radius set satisfy $\mathbb N_{>0}\subset\Lambda\subset[1,\infty)$. Allow arbitrary finite lists, repeated radii, and real clamped $w_i\in H^2_0(0,1)$, with $k_i\in\Lambda$. Write
$$
 e_k(w)=k^{-2}w''{}^2+2w'{}^2+k^2 w^2,\qquad E_k(w)=\int e_k(w),\quad
 X=\tfrac18\sum_i E_{k_i}(w_i),\quad q=\sum_i w_i^2,
$$
$$
 R_S=\int_0^1(q+e^{-S})^{-1}dz,\qquad J_S=X+R_S,\qquad P(S)=\inf J_S.
$$
There exist $c,C>0$ and a finite $C_*$ such that, for large real $S$,
$$
 |P(S)-4S-C_*|\le C\exp(-c S/\log S).                         \tag{1}
$$
Constants may change at each occurrence. For the fixed-budget flux $M(B)$ in §7, set
$$
 b=B^2/2,\quad D_0=C_*/4-1,\quad Ue^U=e^{D_0} b/16,\quad U>0.
$$
Then
$$
 b/M(B)=32U(U+2)+O(\exp(-c U/\log U)).                      \tag{2}
$$
Neither conclusion identifies constants between different radius sets.

## 2. Uniform controls from the two walls

Use inward distance $r\in(0,1/2]$ on each wall, $x=-\log r\ge\ell=\log2$, $p=(1-2r)^2$, $y_i=\log k_i$, $v=q/r$, $a=v+e^{x-S}$. The resistance is the sum over walls of $\int_\ell^\infty 1/a$. Extend wall densities $v$, including weighted ones, by zero for $x<\ell$. For a nonnegative function $g$ on log radii, a subscript $g$ denotes weighting the squared amplitudes by $g(y_i)$.

Put $\mathcal E=E_1$ on the clamped half-line, $u(t)=t^2 e^{-t}/\sqrt2$, and $\gamma=\langle f,u\rangle_{\mathcal E}$. Then $\mathcal E(u)=1$ and
$$
 \mathcal E(f)/8-\int_0^\infty f^2/t^2\,dt
 \ge c_0\mathcal E(f-\gamma u).                            \tag{3}
$$
Indeed the difference multiplied by eight equals $\int |f''-4f'/t+(6/t^2-1)f|^2$ by expansion for compactly supported smooth functions. The embedding $f\mapsto f/t$ into $L^2$ is compact by $|f(t)|^2\le t^3\|f''\|_2^2/3$ at zero, the $t^{-2}$ tail and interior compactness. Density extends the inequality and forces equality solutions to solve $(f/t^2)''=f/t^2$ on every interior interval. Only multiples of $u$ have finite energy. A unit-energy sequence orthogonal to $u$ approaching equality would have a weak limit orthogonal to $u$ with weighted mass $1/8$, contradicting this characterization. This proves (3).

For a clamped trace at $r=0$ only, integration by parts gives on $[0,1/2]$
$$
 E_k(pw)=\int p^2 e_k(w)-16\int p w^2\le\int e_k(w).
$$
The $k^{-2}$ remainders vanish since $2p'^2-4pp''=pp^{(4)}=0$ and midpoint boundary terms vanish by $p=p'=0$. Thus $f_i(t)=\sqrt{k_i}(pw_i)(t/k_i)$ extended by zero has half-line energy bounded by the corresponding half-slab energy. Define, with wall indices suppressed on $f_i,\gamma_i$,
$$
 \nu=\sum_{\rm walls,i}\mathcal E(f_i-\gamma_i u)\delta_{y_i},\quad
 D=\nu+\sum_{\rm walls}{\bf1}_{[\ell,S]}(a-1)^2 dx.
$$
Scaling and (3) imply
$$
 X_g\ge\sum_{\rm walls}\int_\ell^\infty p^2 v_g\,dx+c_0\int g\,d\nu.       \tag{4}
$$

The following controls hold for $J_S\le P(S)+1$:
$$
 P(S)=4S+O(1),\quad D(\mathbb R)\le C,\quad
 \sup_j\sum_{j\le y_i\le j+1} E_{k_i}(w_i)\le C,\quad
 v\le C,\quad a\ge m>0,\quad a\le C\ \text{on }[\ell,S].                \tag{5}
$$
Here $j$ ranges over all real numbers. For the upper test, take profiles $2kr^2(1-r)^2e^{-kr}$ on the whole slab from each plate, $1\le k\le n=\lfloor e^S\rfloor$. Each costs $8/k+O(k^{-2})$ in energy since its scaled profile is $\sqrt{8/k}(1-t/k)^2 u(t)$ on $[0,k]$, with $O(1/k)$ error after removing the prefactor in energy norm. On either half-slab the nearer-wall variance divided by $r$ is $4(1-r)^4 r\sum_{k=1}^n(kr)^2e^{-2kr}$. On $[1/(2n),1/2]$ this is bounded below by a positive constant by retaining $kr\in[1/4,1/2]$ for $r\le1/4$ and $k=1$ otherwise. Its difference from one is $O(r+(1+(nr)^2)e^{-2nr})$ by the bounded-variation Riemann sum estimate and explicit tail integration. This is integrable uniformly against $dr/r$ on that interval. Use the molecular term alone closer to the wall. This proves $J_S\le4S+O(1)$ for the test.

Subtract $\sum_{\rm walls}\int_\ell^S(2p-p^2e^{x-S})dx=4S+O(1)$ from $J_S$. The exact remainder is
$$
 X-\sum_{\rm walls}\int_\ell^\infty p^2v+
 \sum_{\rm walls}\left(\int_\ell^S(pa-1)^2/a+\int_S^\infty(p^2v+1/a)\right).
$$
All terms are nonnegative by (4), giving the lower bound, bounded total $\nu$, and bounded unit integrals of $p^2v+1/a$. Also
$\sum_i(E_{k_i}(w_i)-\sum_{\rm walls}\gamma_i^2)\le C$ because this is the localization loss plus projection residual energies. Each summand is nonnegative.

For each wall put
$$
 K(s)=4e^{-3s-2e^{-s}},\quad \mu=\sum_i(\gamma_i^2/8)\delta_{y_i},\quad
 Q=K*\mu,\quad Q_g=K*(g\mu).
$$
Then $\int K=1$, and for $0\le g\le1$, $t_i=e^{y_i-x}$,
$$
 |p\sqrt{v_g}-\sqrt{Q_g}|^2\le
 \sum_i g(y_i)|f_i(t_i)-\gamma_i u(t_i)|^2/t_i.
$$
Indeed $u(t_i)^2/t_i=K(x-y_i)/8$. The right side has bounded integral over the line by (3). Hence unit integrals of $Q$ are bounded, and $\min_{[-1,1]}K>0$ bounds unit masses of $\mu$. Adding the bounded total loss gives the energy-band estimate in (5).

For $b_i=w_i/\sqrt r$ and $E_i=E_{k_i}(w_i)$, clamping, followed at large $t_i$ by $\|h\|_\infty^2\le2\|h\|_2\|h'\|_2$ for $h=w_i,w_i'$, gives
$$
 |b_i|^2\le C E_i\min(t_i^2,t_i^{-1}),\qquad
 |\partial_x b_i|^2\le C E_i\min(t_i^2,t_i).                \tag{6}
$$
Summing gives $v\le C$. For $0<h\le1$ sum the squared increment bounds from derivatives up to $t_i\le1/h$ and from values at both endpoints above that threshold. Geometric series give $\sum_i|\Delta_h b_i|^2\le Ch$. Thus $\sqrt a$ has a fixed $1/2$-Hölder bound $L>0$ on $[\ell,S]$. The integral of $1/a$ on an adjacent half-unit therein dominates $\int_0^{1/2}(2a(x)+2L^2s)^{-1}ds$, giving the floor. Beyond $S$ use the molecular term. Bounded $a$ on $[\ell,S]$, the remainder above and $1-p=O(e^{-x})$ now bound $\int_\ell^S(a-1)^2$. This proves (5).

## 3. The localized analytic estimate

For central cuts $S/8\le Z\le7S/8$, put
$$
 f_Z(y)=e^{-2e^{y-Z}},\quad L_Z=v_{f_Z},\quad H_Z=v_{1-f_Z},\quad
 B_Z(x)=(1+e^{x-Z})^{-3},\quad \phi_Z(x)=x-\log(1+e^{x-Z}).
$$
Here $f_Z$ denotes a weight, distinct from the clamped functions $f_i$. Direct substitution gives
$$
 Q_{f_Z}(x)=B_Z(x)Q(\phi_Z(x)),\qquad K*f_Z=B_Z.            \tag{7}
$$
Define the signed single-cut error
$$
 z_Z(x)=\begin{cases}
 L_Z(x)-B_Z(x)&x\ge Z,\\
 (1-B_Z(x))-H_Z(x)&x<Z .
 \end{cases}
$$
Both $L_Z$ and $Q_{f_Z}$ are $O(e^{-2(x-Z)})$ for $x\ge Z$, by summing the $t_i^2$ branch of (6) with the weight. Both $H_Z$ and $Q_{1-f_Z}$ are $O(e^{(x-Z)/2})$ for $x\le Z$, using $1-f_Z(y)\le C e^{(y-Z)/2}$ and both branches of (6). The corresponding bounds hold for $B_Z,1-B_Z$. In particular $|z_Z(x)|\le C e^{-|x-Z|/2}$.

Set
$$
 w=10\log S,\qquad G_Z(x)=\exp[-(|x-Z|-w)_+/8].
$$
We claim
$$
 \int_{\mathbb R}|z_Z(x)|^2/G_Z(x)\,dx
 \le C\int G_Z\,dD+Ce^{-cS}.                               \tag{8}
$$

First, $Q$ is uniformly bounded analytic in $|\Im x|<1$, by the unit masses and the envelope $4e^{-3\Re s-2\cos(1)e^{-\Re s}}$ for $|K(s)|$. For $F=Q-1$ this implies
$$
 |F'(x)|\le C S^3\|F\|_{L^2([x-1/4,x+1/4])}+Ce^{-cS}.       \tag{9}
$$
Indeed Taylor truncation at $x$ to degree $n=\lceil S\rceil$ has error $O(2^{-n})$ there by Cauchy on radius $1/2$, and its derivative at the center is exact. Here is a self-contained polynomial bound. On $[-1,1]$ the symmetric operator $P\mapsto -[(1-t^2)P']'$ preserves degree at most $n$ and is triangular in monomials, with diagonal $j(j+1)$ for $0\le j\le n$. Hence $\int(1-t^2)|P'|^2\le n(n+1)\int|P|^2$. On the concentric half interval this bounds the derivative norm by $Cn\|P\|_2$. Applying the same argument on that interval to $P'$ bounds $\|P''\|_2$ on the concentric quarter by $Cn^2\|P\|_2$. The elementary one-dimensional $H^1$ bound for $P'$ on the quarter interval now gives $|P'(0)|\le Cn^2\|P\|_2$. Rescaling by a fixed factor and absorbing polynomial factors in the exponential remainder gives (9), even with $S^2$ in place of $S^3$.

For any $g\in[0,1]$, applying the value estimate (6) to the scaled residual vectors gives
$$
 |p^2v_g-Q_g|^2\le C(p^2v_g+Q_g)\int e^{-|x-y|}\,d\nu(y).
$$
Since $G_Z(x)\le G_Z(y)e^{|x-y|/8}$, it follows for $g=1$ that
$$
 \int_{\mathbb R}G_Z|F|^2\le C\int G_Z\,dD+Ce^{-cS}.          \tag{10}
$$
Indeed on $[\ell,S]$ add the squares of $1-p^2=O(e^{-x})$, $e^{x-S}$ and $a-1$. Outside use boundedness and the centrality of $Z$. For the one-sided choices of $g$ in $z_Z$, the gain $p^2v_g+Q_g\le Ce^{-|x-Z|/2}$ allows replacing $G_Z$ on the left by $1/G_Z$ for the residual error since $e^{-|x-Z|/2}/G_Z\le G_Z$. Replacing $p^2v_g$ by $v_g$ costs $O(e^{-cS})$ in the weighted squared norm, by $1-p^2=O(e^{-x})$ and the same one-sided tails. Below $\ell$ the two extensions of the actual density are zero.

It remains to bound the projected errors. For $x\ge Z$ they are $B_Z(x)F(\phi_Z(x))$. Here $\phi_Z(x)\in[Z-\log2,Z)$ and $B_Z^2/(G_Z\phi_Z')\le1$, so (10) suffices. For $Z-w\le x<Z$ the error up to sign is $F(x)-B_Z F(\phi_Z(x))$, with $\phi_Z(x)\in[Z-w-1,Z]$ and $B_Z^2/\phi_Z'\le1$. Again (10) suffices. For $d=Z-x>w$, use $1-B_Z\le3e^{-d}$, $x-\phi_Z(x)\le e^{-d}$ and (9). Thus
$$
 |F(x)-B_Z F(\phi_Z(x))|^2
 \le C e^{-2d}\left(|F(x)|^2+S^6\int_{x-2}^{x+2}|F(t)|^2dt+e^{-cS}\right).
$$
Since $S^6e^{-2d}/G_Z(x)\le G_Z(x)$, integrate and use local comparability of $G_Z$ and (10). This proves (8). No uniform control of a derivative by the local unweighted error alone is used.

## 4. Comparison at two lengths, including equal lengths

Let $S/2\le T\le2S$, $d=T-S$. Take $Z,W\in[S/8,7S/8]$ with $W-Z\ge S/10$, $W'=W+d$ and $W'-Z\ge S/10$. Thus $T-W'=S-W\ge S/8$. For any source with $J_S\le P(S)+1$ we prove
$$
 P(T)-4T\le J_S-4S-c_1D([Z+1,W-1])
 +C_1\int(G_Z+G_W)dD+C_1e^{-c_2 S}.                       \tag{11}
$$
All shifts act on densities in log coordinates. In this section $O_*(e^{-cS})$ denotes a function with both $L^1$ and $L^\infty$ norms of this order on the domain in use. Separate wall indices are implicit.

Split each old squared amplitude into $f_Z$, $g=f_W-f_Z$, $1-f_W$. Keep the low part unchanged. Discard the middle part, which by (4) costs
$$
 X_g\ge\sum_{\rm walls}\int_\ell^\infty v_g+c_1\nu([Z+1,W-1])-Ce^{-cS}.
$$
Indeed $g\ge e^{-2/e}-e^{-2e}>0$ on that interval. The $1-p^2$ error is exponentially small since $v_g\le H_Z$ on the left of $Z$ and $v_g\le C$ elsewhere.

For the high fraction drop terms with $y_i<W-S/32$. By unit energy bounds and $1-f_W(y)\le2e^{y-W}$ their weighted total energy is $O(e^{-S/32})$. By (6) this bounds both density norms up to a constant. Use the remaining high fractions on each wall separately with profiles
$$
 p(r)e^{-d/2}(pw_i)(e^d r),\quad 0\le r\le1/2,
$$
times the square root of the fraction. The old localized function is zero extended. The scaled full half-line energy at nominal $\kappa=e^d k_i$ equals the old localized energy by dilation. The new localization on the target half costs at most this energy, by the identity in §2 with no midpoint condition on the input. Adding both walls therefore costs at most the retained high energy. Nearest-integer rounding changes the energy by a factor at most $1+C/\kappa$ since $\log\kappa\ge W'-S/32\ge cS$. Total overrun is $O(e^{-cS})$ using $X=O(S)$. This works for either sign of $d$.

The new high density is $H_W(x-d)+O_*(e^{-cS})$ on $x\ge\ell$, with integral differing from the original high integral by $O(e^{-cS})$. Indeed the two cutoff multipliers are $p(e^{-x})^2$ and $p(e^{-(x-d)})^2$ when their arguments are in the appropriate half. The old high density is zero for $x-d<\ell$. In old coordinates $u=x-d\ge\ell$ integrate the bound $Ce^{-u}\min(1,e^{(u-W)/2})$ for the old localization loss. In target coordinates integrate $Ce^{-x}\min(1,e^{(x-W')/2})$ for the new one. Both control the supremum as well. The omitted interval $x<\ell$ contributes $O(e^{-W'/2})$ by the left high tail. These estimates explicitly include compression.

Insert a positive continuum on each wall with squared weight $g'=f_{W'}-f_Z$ in $dy$ and profiles $\sqrt8 e^{-y/2}u(e^y r)$, localized by $p$ at the target. Before localization the density is $B_{W'}-B_Z$ by (7), and the cost in $X$ is $W'-Z$ per wall, since the unweighted profiles have energy 8 and $\int g' dy=W'-Z$ by integrating $\partial_Zf_Z$ first in $y$. The density also integrates to $W'-Z$ on the line. Truncate to $[Z-S/32,W'+S/32]$. The omitted weight has mass $O(e^{-cS})$ from the tails of $f$, costing $O_*(e^{-cS})$ in density since $K\in L^1\cap L^\infty$. Localization cannot increase energy. Its effect on the density is bounded in both norms by integrating and maximizing $Ce^{-x}\min(1,3e^{x-Z})$ on $x\ge\ell$, since $B_{W'}-B_Z\le1-B_Z$. The missing left part below $\ell$ is exponentially small. Integer rounding on the retained interval costs at most $O(S e^{-Z+S/32})$ extra energy, without changing the density. A finite quadrature suffices, with positive cell masses $\int_{\rm cell}g' dy$ and any interior tags. Make the mesh so small that the $L^1$ and sup errors are each at most $e^{-S}$, by the translation bounds $\|K(\cdot-h)-K\|_p\le |h|\|K'\|_p$, $p=1,\infty$. The cost bound holds for every tag separately by the uniform localization and rounding bound, with no quadrature regularity of rounded energies required.

With $V=\sum_{\rm walls}\int_\ell^\infty v$, the resulting finite list satisfies
$$
 v'=L_Z(x)+H_W(x-d)+B_{W'}(x)-B_Z(x)+O_*(e^{-cS}),
$$
$$
 V'-V=2(W'-Z)-\sum_{\rm walls}\int_\ell^\infty v_g+O(e^{-cS}),\quad
 X'-X\le V'-V-c_1\nu([Z+1,W-1])+Ce^{-cS}.                    \tag{12}
$$

Let $A=a(x)$ for $x<Z$, $A=1$ for $Z\le x<W'$, and $A=a(x-d)$ for $x\ge W'$. Direct subtraction, using $B_W(x-d)=B_{W'}(x)$, gives
$$
 a'-A=z_Z(x)-z_W(x-d)+O_*(e^{-cS}).                         \tag{13}
$$
The molecular difference is $e^{x-T}-e^{x-S}$ on the left, $e^{x-T}$ in the middle and zero on the right, which has the stated bounds. There is a uniform floor for $a'$. Outside $[Z-b_0,W'+b_0]$ use (13), the one-sided tails and the old floor, with $b_0$ a fixed sufficiently large number. On the remaining interval the bridge $B_{W'}-B_Z$ alone has a positive lower bound for sufficiently large $S$. On the left half $B_{W'}$ is uniformly near one and $B_Z\le(1+e^{-b_0})^{-3}<1$. On the right half $B_Z$ is uniformly near zero and $B_{W'}\ge(1+e^{b_0})^{-3}$. Construction errors are uniformly smaller than half this lower bound.

For $\Psi(s)=s+s^{-1}$ and $h=a'-A$, use
$$
 \Psi(a')-\Psi(A)=h(1-A^{-2})+h^2/(A^2 a').
$$
The quadratic integral is bounded by $C\int(G_Z+G_W)dD+Ce^{-cS}$ by (8), (13) and the floors. For the linear integral, $|1-A^{-2}|$ is bounded and vanishes throughout the middle. On $x<Z$ the translated right trace has exponentially small integral by separation. The remaining term is bounded by weighted Young's inequality by
$$
 C\int |z_Z|^2/G_Z+C\int_\ell^Z G_Z(a-1)^2.
$$
On $x\ge W'$ use the analogous estimate in $u=x-d\ge W$, with $G_W(u)$ and $z_W(u)$. For $u>S$ bound $|1-A^{-2}|$ by a constant and use $\int_S^\infty G_W=O(e^{-cS})$. The left trace on this right region is exponentially small. Thus the integral of the difference of $\Psi$ is bounded above by the same error.

Subtract the corresponding molecular terms inside this difference, using zero in the reference middle. This costs $O(e^{-cS})$ by the molecular comparison above. The resulting integrals are finite. On each wall,
$$
 \int_\ell^\infty (v'+1/a')-\int_\ell^\infty(v+1/a)
 \le 2(W'-Z)-\int_Z^W(v+1/a)+C\int(G_Z+G_W)dD+Ce^{-cS}.
$$
The removed integral is at least $2(W-Z)+c\int_Z^W(a-1)^2-Ce^{W-S}$ since $v+1/a=2+(a-1)^2/a-e^{x-S}$. Summing the walls and using (12) gives (11). In particular no divergent integral of $\Psi$ was split into two separate improper integrals.

## 5. Weighted contraction on one fixed source

Take one list with $J_S\le P(S)+e^{-S}$. Set $T=S$ in (11) and vary cuts
$$
 a_0=S/8,\quad b_0=7S/8,\quad Z=a_0+t,\quad W=b_0-t,\quad 0\le t\le H=S/32.
$$
Each comparison starts from this single original list. With $r(x)=\min(x-a_0,b_0-x)$ it follows that
$$
 D\{r\ge t+1\}\le C\int(G_Z+G_W)dD+Ce^{-cS}.              \tag{14}
$$
For the endgame we use the integrated recurrence also identified independently in the Cycle 20 literature review. Set $\lambda=\eta/w$, $\eta>0$ a small absolute constant, $R(x)=\min(H,r(x)_+)$ and $Y=\int e^{\lambda R(x)}dD(x)$. Multiply (14) by $\lambda e^{\lambda t}$ and integrate from zero to $H$. By Tonelli the left side equals
$$
 \int\left[e^{\lambda\min(H,(r(x)-1)_+)}-1\right]dD(x)
 \ge e^{-\lambda}Y-D(\mathbb R).
$$
For every $x,t$, $|x-Z|$ and $|x-W|$ separately dominate $|r(x)-t|$ since $r$ is 1-Lipschitz and equals $t$ at both cuts. Projection onto $[0,H]$ gives the further bound $|R(x)-t|$. Thus
$$
 \int_0^H e^{\lambda t}(G_Z(x)+G_W(x))dt
 \le 2e^{\lambda R(x)}\int_{\mathbb R} e^{\lambda|s|-(|s|-w)_+/8}ds
 \le C w e^{\lambda R(x)}
$$
uniformly for $\eta\le1$ and large $S$. Hence $e^{-\lambda}Y\le C+C'\eta Y+Ce^{-cS+\lambda H}$. Choose $\eta$ small once and absorb. This proves
$$
 D([5S/32,27S/32])\le C e^{-c S/\log S}.                  \tag{15}
$$
The unequal weights in (8) and the exponential tail in (14) matter. A uniform additive error $e^{-cw}$ with $w\asymp\log S$ would leave only a power bound.

## 6. Comparisons and the limit

For $S/2\le T\le2S$ take $Z=S/5$, $W=4S/5$, $W'=T-S/5$. All separations hold. The cuts have positive distance proportional to $S$ from the complement of the interval in (15). Thus the weighted integrals in (11) are $O(e^{-c S/\log S})$ by (5) and (15). Discard the favorable negative term. Reverse the roles of $S,T$, starting from a near minimizer at $T$ and choosing the same fractions of that length. This bounds the absolute difference of the two centered actions. For arbitrary $T\ge S$ compare successive doublings and a last ratio at most two. For large $S$, $2s/\log(2s)\ge(3/2)s/\log s$ for all $s\ge S$, so the accumulated error remains $O(e^{-c S/\log S})$. The Cauchy criterion proves (1).

## 7. Fixed budget and physical normalization

In dimension $d\ge2$ take the horizontally $2\pi$-periodic unit slab with normalized horizontal averages and $\Lambda=\{|\xi|:0\ne\xi\in\mathbb Z^{d-1}\}$. Let $M(B)$ be the supremum of stationary unit-drop flux for conductivity $I+\tfrac12\sum_j u_j\otimes u_j$ over finite smooth, divergence-free, no-slip fields of total integrated gradient square at most $B^2$. Flux equals the minimum Dirichlet energy for the specified boundary values by integration by parts. Restricting to height-only trials bounds it above by the reciprocal of $\int_0^1(1+W/2)^{-1}$, $W=\sum_j\langle u_{j,z}^2\rangle$ with $u_{j,z}$ denoting the vertical component. The vertical horizontal mean vanishes by incompressibility and clamping. In a real orthonormal Fourier basis each vertical coefficient $w$ at radius $k$ forces the longitudinal coefficient $w'/k$ up to sign in the other quadrature. Both traces vanish, so $w$ is clamped. Parseval gives $W=\sum w^2$ and total cost at least $\sum E_k(w)$ from the vertical and forced longitudinal terms. Truncate countably many coefficients using dominated convergence for resistance.

Conversely, for $k=|\xi|$, $e=\xi/k$, $s=\xi\cdot x_{\rm hor}$, take the pair
$$
 (-e w'\sin(s)/k,w\cos s),\qquad(e w'\cos(s)/k,w\sin s).
$$
They are divergence-free and no-slip, with combined energy $E_k(w)$, normal variance $w^2$ and zero mixed covariance. The height-only solution therefore solves the full equation and realizes equality. Finite clamped Sobolev lists are approximable in $H^2$ and uniformly by smooth clamped lists, with rescaling to any prescribed positive limiting energy. The positive molecular term ensures continuity of resistance and increasing all squared amplitudes uses the full budget.

Set $S=U-D_0$ as in §1. Then $b=16Ue^S$ and scaling physical profiles by $\sqrt{16U}/B$ gives exactly
$$
 b/M(B)=16U\inf_{X=2U}R_S .
$$
Now $P(S)=4U+4+O(\varepsilon)$ with $\varepsilon=C e^{-c S/\log S}$, also chosen to bound the remainder in (1) uniformly on $[S-1,S+1]$ and the near-minimum tolerance $e^{-S}$. The shell infimum is at least $P(S)-2U$. For the upper bound use the original near minimizer with cost $X$ and resistance $R$. Multiplying its squared amplitudes by $e^{-t}$ gives
$$
 P(S+t)\le e^{-t} X+e^t R.
$$
Since $X+R=O(S)$, testing both signs $t=\pm\sqrt{\varepsilon/S}$ gives $|R-X-4|\le C\sqrt{S\varepsilon}$ by Taylor expansion. Thus $X=2U+O(\sqrt{S\varepsilon})$ and $R=2U+4+O(\sqrt{S\varepsilon})$. Rescale its squared amplitudes by $2U/X$. Pointwise comparison of denominators bounds the new resistance by $R\max(1,X/(2U))$. This proves (2) after multiplication by $16U$ and decreasing $c$.

For $T e^T=b/16$, solving $U+\log U=T+\log T+D_0$ gives $U=T+D_0-D_0/T+O(T^{-2})$. In particular
$$
 \frac{B}{16\sqrt{M(B)}}=\frac{T}{2}+\frac{C_*}{8}
 +\frac{1/4-C_*/8}{T}+O(T^{-2}).
$$
The correction to $\log B-\tfrac12\log\log B$ is $C_*/8-\tfrac12\log64$. This is a conversion of normalization only. No numerical enclosure or identity with a particular separate limiting variational problem is inferred here.
