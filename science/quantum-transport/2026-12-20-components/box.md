# Bounded probe states change the mode law, even with autonomous motion

## 1. Results

Use [the autonomous model](active.md), with lead temperatures 2 and 1, one mode per lead, static reciprocal scattering and the instantaneous unit flat-density law. Evaluate mean powers and heats over compactly supported invariant probabilities. Take either exact heat $Q_*$ or the positive cap. Let $N$ be the probe budget, $M\ge N$ the total probe mode budget and $E$ the number of allowed internal links. Use $\Delta=P_m-P$, where $P_m$ is the [matched ceiling](../2026-12-19-support/matched_saddle.md). Write $x$ for energy relative to the cold potential $v$, and $\nu=\mu-v$ for probe potential in that reference.

**Proposed theorem.** There are finite constants $K_0,\Lambda_0$ such that for each fixed $K\ge K_0$, requiring all probe states on the support to satisfy
$$
                         |\nu|\le K,\qquad 1\le T\le 2
$$
gives the following sharp orders.

* With one mode per probe, uniformly as $\min(N,E)\to\infty$,
$$
                 \inf\Delta\asymp\big(\min\{N^2,E\}\big)^{-1/2}.
$$
* With no link limit, uniformly for $M\ge N$ as $N\to\infty$,
$$
                 \inf\Delta\asymp
                        \max\{N^{-2},(NM)^{-1/2}\}.             \tag{1}
$$

The orders do not change if all **internal** transmissions must vanish outside $|x|\le\Lambda_0$. The upper constructions have steady balances, strictly $1<T<2$ and that internal energy bound. No bound is imposed on exterior energies. The lower estimates hold for any fixed larger temperature interval $[T_-,T_+]$ with $0<T_-<T_+<3T_-$. With a fixed internal energy bound they hold for $T\ge T_->0$ without any upper temperature bound.

Two separate obstructions give the result. A fixed bound on probe potentials alone prevents the $N^{-4}$ loss possible with enough modes and [unrestricted probe states](../2026-12-19-resource-rates/resources.md). For the internal link cost we sample an affine test at an independent state of the device. This allows the test to be any of the geometric prices in the steady argument, even if its two coefficients do not arise by differentiating a storage function.

## 2. Potential alone forces inverse-square loss

Fix any finite $K$. Assume only $|\nu|\le K$ throughout the support, with no temperature or mode limit. We prove $\Delta\gtrsim_K N^{-2}$. It suffices to work on approaching sequences, so $v\to v_m$. By [the exterior score bound](active.md), Sections 2 and 3, the total expected exterior shortfall is $O(\Delta)$, as is total expected internal entropy. At the fixed matched prices let $Z_{H,v}$ be the hot return logit outside the direct band. On any compact subinterval strictly inside the last contact ray, the hot score has a unique strict optimum and a quadratic penalty for small logit errors. For a uniform penalty take the subinterval far enough out that the optimum has nonzero current there. Direct transfers and unused hot capacity have strictly positive shortfall on that subinterval, uniformly for nearby voltages.

At the limiting voltage write $Z=Z_{H,v_m}$. By the [positive hot price and displacement asymptotics](../2026-12-19-resource-rates/resources.md), Section 4,
$$
             Z(x)=x/2+\log x+O(1),\qquad
             Z'(x)=1/2+O(1/x)
$$
on the positive tail. The potential of the tangent probe there is $x-Z(x)/Z'(x)\to-\infty$. Fix a closed unit interval so far out that this potential is strictly less than $-K-1$ throughout. The gap persists with slack at nearby voltages by smooth dependence on the compact interval. Take the interval with $x>K+1$.

Write $B=1/T>0$. If $|B(x-\nu)-Z_{H,v}(x)|\le\eta$ there, then
$$
                B-Z_{H,v}'(x)\ge b_K>0
$$
for all sufficiently small $\eta>0$. Indeed $Z_{H,v}(x)/(x-\nu)$ exceeds $Z_{H,v}'(x)$ with a uniform margin by the tangent potential gap. Thus the good set for one line has length at most $2\eta/b_K$. The difference is strictly increasing whenever it lies in the indicated strip, so it cannot return after exiting at the upper edge. At every instant, taking $\eta=c_K/N$ sufficiently small leaves at least half the interval unmatched by every probe, regardless of modes. The exterior shortfall there is at least a positive constant times $\eta^2$. Averaging proves the bound. The constant may be extremely small as $K$ increases.

## 3. Testing one state against the currents of another

Denote states by $y$ and take two independent samples $y,y'$ of the invariant law. A probe $i$ has logit $z_i(x;y)=A_i+B_i x$. Use the [thermal price test](../2026-12-19-thermal/thermal.md), Section 1, in the form
$$
                p_i(x;y')=u_i(y')+w_i(y')z_i(x;y').
$$
Here $u_i,w_i$ are the same bounded Lipschitz functions of the compactified line coordinates $a_i=A_i/(1+B_i),d_i=B_i/(1+B_i)$ at every probe. Their construction has two properties on limiting optimal contact curves. If a line passes through $(x,Z_l(x))$ on a contact ray, its test there times the signed current $j_l^*(x)$ is nonnegative. On a particular closed hot interval of positive length it is uniformly positive for all such lines. The test uses a cutoff around lines passing through one hot point of logit $2.425$, with three affine tests in overlapping slope ranges. These properties are exactly (3) and the strict margin in that proof.

We use bounded $|\nu|$ and $T\ge T_->0$, so $A_i,B_i$ range over a fixed bounded set, allowing $B_i=0$ in its closure. The prices are affine in $x$ with uniformly bounded coefficients. The contact currents $j_{li}(x;y)$ are positive into probe $i$ by convention. The external payment
$$
         \sum_{l,i}\int \mathbb E_{y,y'}[p_i(x;y')j_{li}(x;y)]\,dx
$$
has positive limit inferior on every approaching sequence. Indeed by (3) of [the averaged argument](active.md), one may replace $j_{li}$ by the deterministic optimal current times the contact transmission and the contact-set indicator, with summed error tending to zero even with the $1+|x|$ weight. The transmissions are fixed in time. At $y'$ the same estimate gives convergence to zero of the summed mismatch with the optimal logit, truncated at one and weighted by those absolute deterministic currents. On any compact energy interval the bounded probe logits have a uniformly Lipschitz inverse occupation map. The two sign properties thus pass to the limit by compactness of the line parameters and continuity. Tails contribute arbitrarily little by exponential decay. On the distinguished hot interval total contact transmission tends to one in local mean, yielding strict positivity.

For any fixed $y'$ every price is affine in energy. The mean particle and energy balances at $y$ are zero separately at every probe, so this external payment equals
$$
 \sum_{i<j}\int T_{ij}(x)\,
    \mathbb E_{y,y'}\left[(p_i(x;y')-p_j(x;y'))
                   (F(z_i(x;y))-F(z_j(x;y)))\right]\,dx .        \tag{2}
$$
Here $T_{ij}$ denotes a transmission and $F(z)=1/(1+e^z)$. Invariance is used only for the averaged entropy and inventory identities. The independent sample permits time-varying probe prices in (2) without assuming any instantaneous balance.

## 4. A two-state estimate for one link

Fix an internal link and the two states. Denote its logit difference at $y$ by $D=z_i-z_j$ and put
$$
     G=\int_0^1 g((1-s)z_i+s z_j)\,ds,\qquad g=F(1-F).
$$
Use tildes for the corresponding quantities at $y'$. Write $P'=p_i(x;y')-p_j(x;y')$. The absolute occupation difference at $y$ is $G|D|$ and its entropy density per unit transmission is $GD^2$. For $r\ge1$ we claim
$$
       \int\left[ |P'|G|D|-
              r(GD^2+\widetilde G\widetilde D^2)\right]_+dx
                           \le C/r^2.                           \tag{3}
$$
For bounded internal energies integrate only on that fixed band.

Suppose first $\alpha\le B_i,B_j\le\beta$ at both states, with $\alpha=1/T_+>0$ and $\beta=1/T_-<3\alpha$. On a slice $n\le |x|\le n+1$, put $H=n+2$. Uniformly
$$
      c e^{-\beta n}\le G,\widetilde G\le C e^{-\alpha n} .
$$
Indeed the intercepts are bounded, all slopes are positive, and $g(z)$ is comparable with $e^{-|z|}$. Lipschitz continuity gives, with $b=\widetilde B_i-\widetilde B_j$,
$$
         |P'|\le CH,\qquad
         |P'|\le CH^2(|\widetilde D|+|b|),
$$
using $\widetilde A_i-\widetilde A_j=\widetilde D-bx$.

Completing the square in $D$ bounds the positive part by $G|P'|^2/(4r)$. Where it is nonzero,
$$
   |\widetilde D|\le\frac{|P'|}{2r}\sqrt{G/\widetilde G}
        \le\frac{C H^2 e^{(\beta-\alpha)n/2}}r
                       (|\widetilde D|+|b|).
$$
If the final coefficient is less than $1/2$, absorb the first term. For $b\ne0$ the affine function $\widetilde D$ has slope $b$, so the possible length is at most $C'H^2 e^{(\beta-\alpha)n/2}/r$. For $b=0$ the positive part must vanish. If the coefficient is at least $1/2$ the same length bound follows from the total slice length two. Thus each slice costs at most
$$
              \frac{C H^4}{r^2} e^{-(3\alpha-\beta)n/2}.
$$
Summation proves (3). For the bounded internal band variant all logits stay in a fixed compact interval even at zero slope. The same calculation uses just finitely many slices with both $G$ and $\widetilde G$ bounded above and away from zero.

With $M_i$ the mode count at $i$ put
$$
              C_{\rm int}=\sum_{ij\ {\rm used}}\min(M_i,M_j)
$$
counting each internal edge once. Multiply the entropy terms by the actual transmission and bound the positive part using the smaller mode count. After averaging, both entropy charges have the same expectation. Thus (2) is at most
$$
                           C(r\Delta+C_{\rm int}/r^2).
$$
Its positive limit inferior implies $\Delta\gtrsim C_{\rm int}^{-1/2}$ on approaching sequences, by taking $r$ a sufficiently large fixed multiple of $\sqrt{C_{\rm int}}$. For one mode $C_{\rm int}\le\min(N^2,E)$, and always $C_{\rm int}\le NM$. This and Section 2 give the lower estimates.

## 5. Keeping all potentials and internal energies bounded

We modify the [thermal construction](../2026-12-19-thermal/thermal.md), Sections 4 and 6. The relevant parameters are a mesh index $k$ and a reserve $k^{-2}\le\rho\le k^{-1}$. We take $k$ auxiliary triples and use no energy rescaling. We give the modifications and the details ensuring the original internal completion estimates apply.

### A bounded intercept on the tails

Use the [contact mesh and four controls](../2026-12-19-resource-rates/resources.md), Section 4. Within $|x|\le L$ for a sufficiently large **fixed** $L$, use the slope $.57$ of the thermal construction. The intercept at mesh center $t_i$ is $Z_l(t_i)-.57 t_i$, up to the correction shifts. Take all four control intervals inside this fixed region. Split at $\pm L$, the direct endpoints and the control boundaries. On both tails $|t_i|>L$ take instead
$$
                       A_i=0,\qquad B_i=Z_l(t_i)/t_i .
$$
All slopes are strictly in $(.5,.75)$ for sufficiently large $L$. Indeed
$$
 \begin{split}
 Z_H(t)&=t/2+\operatorname{sgn}(t)\log|t|+O(1),\\
 Z_C(t)&=(1+s)t+e+\operatorname{sgn}(t)+O(e^{-b|t|})
 \end{split}
$$
for some $b>0$, by the displacement asymptotics used in Section 2, including reflection for the negative tail. Here $s,e$ are the matched cold slope and offset, with $1+s$ between $.6645$ and $.665$, and $|e|<.276$. The hot remainder has derivative $O(1/|t|)$, and the cold decaying remainder retains exponential decay on differentiation. Thus on each tail each function $Z_l(t)/t$ is strictly monotone with derivative of magnitude at least $c/|t|^2$.

These logits agree with the target at the bin center before correction, and have uniform error $O(h_i)$ on a cell of length $h_i$. As in the constant approximation, the four shifts are $O(1/k)$ and give total moments zero, reserve $\rho$, heat $Q_*$ and power loss $O(k^{-2}+\rho)$. Indeed the uniform slope and exponential derivative bounds give exactly the same integrated first and second error estimates, while the four control columns have unchanged limits. Write $b_i$ for the incoming particle and energy demands and $y_i=(-A_i,-B_i)$ for the corrected signatures. Then
$$
       \sum b_i=0,\qquad \sum y_i\cdot b_i=\rho,\qquad
       |b_i|\le C/k .
$$
The last bound uses the exponential decay of contact currents and the mesh lengths $O(k^{-1}e^{\kappa |t_i|/50})$ with small fixed $\kappa>0$. The intercepts stay uniformly bounded.

### Bounded separated crossings

Use auxiliary triples of slopes $.97,.98,.97$ with noncollinear center signatures and intercepts in $[1,4]$. For instance use center intercepts $1.5,2.5,3.5$ and $k$ equally spaced small offsets for each, small enough to keep the triangle area bounded below. Every contact probe meets every auxiliary, and no other internal links are needed. For any such pair the crossing is
$$
                       X_{ij}=(A_i-A_j)/(B_j-B_i).
$$
It is uniformly bounded. On a unit neighborhood of every crossing the logits are therefore uniformly bounded, so $g$ has a uniform positive lower bound.

For any fixed contact, crossings are spaced by at least $c/k$ within each of the three auxiliary lists. For a fixed auxiliary use separate contact lists by lead, tail or central segment and control status. On each central list the contact intercepts are monotone with derivative magnitude bounded below before binning, by $.5<Z_H'<.56$ and $.57<Z_C'<.90$ on this compact region. The shifts are constant within each list. On a tail list the intercept is zero and the auxiliary intercept exceeds or equals one, so the derivative of the crossing position with respect to the center has magnitude at least $c/|t_i|^2$ and fixed sign. The original mesh is uniform at scale $1/k$ in the coordinate with derivative $e^{-\kappa|t|/50}$. Each tail crossing function has derivative in that coordinate bounded away from zero since $e^{\kappa |t|/50}/|t|^2$ has positive infimum on $|t|\ge L$. The finitely many cells adjacent to added cuts may have singleton lists. Hence each list gives spacing at least $c'/k$ and the number of lists is bounded independently of $k$.

### Completing the demands

In Section 4 of the thermal proof one may now take all weights $w_i=1$. In more detail, if $n\asymp k$ is the number of contacts, prescribe on each oriented contact-to-auxiliary edge a moment vector with
$$
       (y_i-y_j)\cdot J_{ij}=\rho/(3kn),\qquad |J_{ij}|\le C/k^2.
$$
Each triple is to receive $b_i/k$ at its three edges from contact $i$ and have zero net current at each of its own vertices. Start with vectors parallel to $y_i-y_j$ fulfilling the indicated pairing. Correct the contact sums by perpendicular additions. Two of the three directions are uniformly independent, since a triangle of bounded signatures has area bounded below and the contact signatures are bounded. These corrections therefore cost $O(k^{-2})$ per edge. The auxiliary residuals are $O(1/k)$ with zero total and zero total signature pairing. Divide them over order $k$ disjoint triples of central hot contacts chosen on three separated fixed subintervals outside the controls. Their common slope and uniformly separated intercepts give the uniformly bounded right inverse for perpendicular additions by the three-by-three rank calculation in Section 4 of the thermal proof. Thus all residuals vanish at the asserted cost.

On each edge put $q=(J_{ij})_2-X_{ij}(J_{ij})_1$. Then $(B_j-B_i)q=\rho/(3kn)$, so $q\asymp \rho/k^2$ and $|(J_{ij})_1/q|\le C/\rho$. Take two intervals $h\le\pm(x-X_{ij})\le2h$ with $h=c_*\rho$. At unit transmission both give positive centered moment at least $c h^3$ by the uniform slope and $g$ bounds. Their particle-to-centered-moment ratios have opposite signs with magnitudes at least $1/(2h)$. Thus for sufficiently small $c_*$ positive transmission weights realize the desired vector, both bounded by $C/(k^2\rho^2)$. Windows in a single partner list are disjoint by spacing. Separate modes for the bounded number of lists, plus parallel channels to divide these weights into probabilities at most one, suffice. These are reciprocal two-mode swaps and partial swaps on the active bands. All potentials, temperatures and internal energies have the claimed bounds.

## 6. Budget choice

The designs use $O(k)$ probes and $O(1/(k\rho^2))$ total probe modes. At $\rho=1/k$ the modes per probe are bounded, so split into one-mode copies as in [the thermal proof](../2026-12-19-thermal/thermal.md), Section 4. In brief, pad the probes with reflection to a common bounded channel count. Cycle the channels simultaneously on an atomless partition of energy that divides each channel's particle and energy moments equally among all parts. Such a partition exists by convexity of the range of an atomless finite vector measure, then induction on the part count. Each copy then balances at the original state. Neither lead changes its channel count. The number of internal links is $O(k^2)$ and the state and internal energy bounds are unchanged. Taking $k$ a sufficiently small multiple of $\min(N,\sqrt E)$ proves the one-mode upper bound.

For a mode budget $M\ge N$ take $k=\lfloor c_0 N\rfloor$ and
$$
                  \rho=\max\{k^{-2},C_0/\sqrt{kM}\}.
$$
Take $C_0$ sufficiently large for the mode count, then $c_0$ sufficiently small for the probe count and $\rho\le1/k$. This gives the upper bound of (1). The constants $K_0,\Lambda_0$ are the uniform bounds from the construction and are independent of these budgets.

This is an AI-assisted mathematical derivation for independent review.
