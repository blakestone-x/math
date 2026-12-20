# Moving probes retain a square-root correction near Carnot

## 1. Result

Use the models and notation of [the moving cut comparison](../2026-12-20-moving-cut/cut.md). Fix positive lead temperatures $T_H>T_C$, a finite list of positive integer mode counts, and at least **two** floating probes. Keep the full freedom of directional probabilities, including time-dependent ones, and of storage densities. Consider the sustained-power supremum $P_{\max}(\delta)$ under the same target efficiency as in that comparison. Let $C$ be the mode-weighted maximum cut and $D(\delta)$ the optimal one-mode direct power.

**Proposed theorem.** For these fixed resources, as $\delta\downarrow0$,
$$
               C-\frac{P_{\max}(\delta)}{D(\delta)}
                       \ \gtrsim\ \sqrt\delta .
$$
With **four or more probes** this order is sharp, by the [steady construction and its first correction](../2026-12-19-approach/README.md). Thus the absolute power gap then has order $\delta^{5/2}$ even after allowing moving probes. The argument here gives no optimal constant. For two or three probes the obstruction alone does not settle sharpness. See the [three-probe construction](relay.md) for a matching case.

The key point is to combine the [perturbed entropy price](../2026-12-20-moving-cut/strict.md) with a gradient that vanishes at the exact lead states. A change in available particle and energy inventories can pay no net reward to this gradient in the long run. We use the inverse width of a near-Carnot band as the spatial scale of the gradient in state space.

## 2. A price depending on both inventories

Write $h=T_C/(T_H-T_C)$, $g=1/T_C-1/T_H$. Use large supporting parameters $q$ in [the finite comparison](../2026-12-20-moving-cut/cut.md), so the original prices are
$$
       p_i=q+h+1-\chi_i,\qquad
       x_i=\beta_i/g,\qquad
       \chi_i=[x_i-h]_0^1,\qquad \ell_i=\beta_i(E-\mu_i).
$$

Take $c=\pi^2/3$. For each lead $l=H,C$ choose a smooth cutoff $\zeta_l(T)$ equal to one near $T_l$, supported in a compact positive temperature interval. Use disjoint supports. Write $\sigma_H=-1,\sigma_C=1$ and choose $\alpha>0$ with $c\alpha<1$. Put
$$
   r_l^2=(T-T_l)^2+\alpha^2(\mu-\mu_l)^2,\qquad
   \phi(s)=s^2/(1+s^2),
$$
$$
   V(\mu,T)=\sum_l\sigma_l c(T-T_l)\zeta_l(T)\phi(qr_l).
$$
All terminals use this same bounded function. In the per-density inventory coordinates $(\mu,(\mu^2+cT^2)/2)$ write its gradient evaluated on the direction $(1,E)$ as
$$
       e_i(E)=\partial_\mu V(\mu_i,T_i)
                    +\frac{\ell_i}{c}\partial_T V(\mu_i,T_i).
$$
Here the partial derivatives on the right are in the variables $\mu,T$. On the leads the gradient vanishes. On each probe the integral of $e_i$ against the outgoing particle current density has time average zero. Indeed this integral is minus the storage density times the derivative of $V$, and $V$ is bounded. The same holds under compact invariance.

We will use the affine prices
$$
                       P_i(E)=p_i\ell_i+\varepsilon e_i(E).
$$
Consequently the time average of their total integrated reward remains $P/\Delta-q\Sigma$ exactly as in the finite comparison. To prove a strict upper bound it now suffices to bound the instantaneous total reward, using the same perturbation throughout a run.

### Two facts about the gradient

Uniformly over all states and lead potentials, for $q\ge1$ the partial derivatives of $V$ are bounded, with Lipschitz constants $O(q)$. Indeed the derivatives up to order two of $t(t^2+y^2)/(1+t^2+y^2)$ of positive order are bounded, and each uncut summand is obtained by scaling $(t,y)=q(T-T_l,\alpha(\mu-\mu_l))$ and dividing by $q$. The cutoff derivatives only see bounded $T-T_l$.

Near $T_l$ the gradient has a definite sign at the crossings of interest. Suppressing the index and writing $a=T-T_l,\ d=\mu-\mu_l,\ s=q r_l$ we have
$$
   \sigma_l e=\phi(s)\ell+s\phi'(s)
           \left(\frac{a^2}{r_l^2}\ell+
                       \frac{c\alpha^2 a d}{r_l^2}\right).
$$
Interpret the second term as zero at the center. Since $0\le s\phi'(s)\le2\phi(s)$ and $2\alpha|ad|\le r_l^2$,
$$
          \sigma_l\operatorname{sign}(\ell)e
                          \ge (|\ell|-1)\phi(qr_l) .              \tag{1}
$$

## 3. Scores on one pair

Write $M=M(q)=\max_X A_q(X)$. With $w=-F'$, let $v_*$ be the unique positive maximizer of $v^3w(v)$, satisfying $v_*\tanh(v_*/2)=3$. In particular $v_*>3$. We have
$$
                      g q^2 M(q)\to v_*^3 w(v_*)/6
$$
by the direct interval formula and its uniform exponential bound. Let
$$
     B_{ij}(\varepsilon)=\int
        \big[(P_i-P_j)(F(\ell_i)-F(\ell_j))\big]_+\,dE.
$$

Put $k=|p_i-p_j|=|\chi_i-\chi_j|$. The finite comparison gives $B_{ij}(0)\le kM$. In what follows consider any sequence
$$
              q\to\infty,\qquad \varepsilon>0,\qquad
                             \varepsilon\sqrt q\to0.
$$
We show
$$
    \limsup \frac{B_{ij}(\varepsilon)/M-k}{\varepsilon}\le0.     \tag{2}
$$
We also track what is necessary for convergence of this quotient to zero.

### Small price differences

First take a sequence with $k\to0$. If both gradients vanish identically on the pair, the claim follows directly. Otherwise use as endpoint $i$ one with temperature in the fixed compact supports. Use $z=\ell_i$ as integration variable. Set
$$
  d(z)=\ell_j-\ell_i=A+Bz,\qquad Y=|A|+|B|.
$$
When $Y=0$ the occupations agree. Otherwise $k\le C_1 Y$ since $x_i$ is bounded and $B=\beta_j/\beta_i-1$. We also have
$$
       |e_i-e_j|\le C_1\min(1,qY)(1+|z|+|d|).
$$
For $qY\ge1$ this follows from bounded gradient coefficients. In the other case with $q$ large, the two temperatures stay in a common compact interval and $|\mu_i-\mu_j|+|T_i-T_j|\le C_2Y$ since $A=\beta_j(\mu_i-\mu_j)$. Apply the Lipschitz estimates of Section 2. This step uses that even on the leads the same gradient formula applies.

On the positive set the sign of $(p_i-p_j)z-p_j d+\varepsilon(e_i-e_j)$ must agree with $d$. Since $p_j\ge q$, absorbing the term involving $|d|$ gives
$$
 \begin{split}
     |d|&\le a(1+|z|),\\
     |P_i-P_j|&\le C_3 q a(1+|z|),\qquad
     a=\frac{C_4}{q}\big(k+\varepsilon\min(1,qY)\big).
 \end{split}
$$
Here $a\to0$, so $|F(\ell_i)-F(\ell_j)|\le C_5 |d|e^{-|z|/2}$ on this set.

On $n\le|z|\le n+1$ the sublevel $|d|\le a(1+|z|)$ has length at most $C_6(n+2)^2a/Y$. Indeed, if nonempty then $Y\le(n+2)(a+|B|)$. For $|B|\ge Y/(2(n+2))$ use the slope bound, and otherwise use the length of the whole shell. Summing with the exponential weight, and using $dE=T_i\,dz$, gives
$$
 \frac{B_{ij}(\varepsilon)}M
 \le C_7\frac{q^3a^3}{Y}
 \le C_8\big(k^2+\varepsilon^3 q\big).
$$
In the second inequality we used $\min(1,qY)^3\le qY$. Since $\varepsilon^3 q=o(\varepsilon)$, this proves (2) in the small-gap case.

### Price differences bounded below

After extraction suppose $k\to k_*>0$ and $x_i\le x_j$. Write $b=x_j-x_i\ge k$, so $x_i\le h+1$. With $X$ the signed crossing logit use
$$
  \begin{gathered}d=\ell_j-\ell_i=gb(E-E_{\rm cross}),\qquad
   \ell_i=X+(x_i/b)d,\\
   P_i-P_j=kX-Jd+\varepsilon(e_i-e_j),\quad
                    J=p_j-kx_i/b=q+O(1).\end{gathered}
$$
Both $\ell_i,\ell_j$ are bounded in absolute value by $|X|+C_9|d|$, as $x_i/b$ is bounded. Thus on the positive set for either score we have $q|d|\le C_{10}(1+|X|)$, as before. The positive part is Lipschitz. Using $|e_i-e_j|\le C_{11}(1+|X|+|d|)$ and integrating over this interval gives
$$
 \frac{|B_{ij}(\varepsilon)-B_{ij}(0)|}{\varepsilon M}
                  \le \frac{C_{12}}b (1+|X|)^3 e^{-|X|/2}.       \tag{3}
$$
The same bound holds for $B_{ij}(0)/M$. Constants in this paragraph may depend on the positive lower bound for $k$.

Hence to prove (2), or to approach equality there, it suffices to treat $B_{ij}(0)/M-k\to0$ with $b,X$ bounded. Extract limits denoted by stars. Substituting $z=qd$ gives
$$
       k_*=\lim \frac{B_{ij}(0)}M
           =\frac{k_*^3}{b_*}
                 \frac{|X_*|^3 w(X_*)}{v_*^3 w(v_*)}.
$$
Indeed on the compact scaled support the limiting integrand before normalization is $[(k_*X_*-z)z w(X_*)]_+$. Since $b_*\ge k_*$ and $k_*\le1$, we have $k_*=b_*=1$, $x_i\to h,\ x_j\to h+1$ and $|X_*|=v_*$.

Along this sequence $e_i-e_j$ on the scaled interval differs from its value at $d=0$ by $O(1/q)$ since the price gradients are affine in the logits with bounded coefficients. Extract a limit $e_*$ of that difference at zero. By (1),
$$
   \operatorname{sign}(X_*) e_*
       \le -(v_*-1)\lim\big[\phi(q r_H(\mu_i,T_i))+
                                   \phi(q r_C(\mu_j,T_j))\big],
$$
taking another subsequence for the limit on the right. In $z=qd$ the difference quotient of the positive-part integral converges by domination. The zero set of the untruncated limiting product in the preceding paragraph has measure zero. Thus
$$
  \lim \frac{B_{ij}(\varepsilon)-B_{ij}(0)}{\varepsilon M}
           =\frac{3}{v_*}\operatorname{sign}(X_*)e_*\le0 .
$$
Here one integrates $e_* z w(X_*)$ between $0$ and $X_*$ in increasing order. This proves (2). In particular, if the quotient in (2) converges to zero and $k_*>0$, each endpoint is within $o(1/q)$ in both state coordinates of its own corresponding lead.

## 4. Why a simultaneous approach to equality is impossible

The directional projection used in the finite comparison gives effective coefficients $0\le t_{ij}\le m_{ij}=\min(n_i,n_j)$. We specifically use the occupation-level construction of [the directional proof](../2026-12-19-directional-law/law.md). For the actual instantaneous reward $B_{\rm act}$ of the prices $P_i$ this yields
$$
        B_{\rm act}\le\sum_{i<j} m_{ij} B_{ij}(\varepsilon),
         \qquad \sum_{i<j}m_{ij} k_{ij}\le C,
$$
with the first inequality obtained pair by pair by dropping negative parts and filling the positive parts to capacity. The second is thresholding of the original prices.

Suppose along a sequence as in (2) we have
$$
                         B_{\rm act}/M\ge C-o(\varepsilon).
$$
Since there are finitely many pairs, each quotient in (2) must converge to zero. All capacity and threshold losses just displayed must be $o(\varepsilon M)$ and $o(\varepsilon)$, respectively. Pass to a subsequence with all $k$ convergent. Each probe has a price gap at least $1/2$ from one of the two leads. The conclusions of Section 3 force it to be within $o(1/q)$ of one lead state. Thus the partition by limiting temperatures attains the maximum cut.

Both sides have at least two terminals. Indeed each layer of mode index $j$ contributes at most $\lfloor N_j^2/4\rfloor$, where $N_j$ counts terminals with at least $j$ modes. All these maxima are jointly attainable by alternately assigning probes, in decreasing order of mode count, starting opposite the larger lead. This is [the weighted cut argument](../2026-12-19-many-probes/weighted.md). Hence every maximizing cut is balanced in the first layer, which has at least four terminals.

Use the crossing of the two leads and, by reflection and translation of the energy and state variables, take $\mu_H=0,\ \mu_C>0$. Equivalently one can reflect just the energy and logit arguments in all pair comparisons. The lead crossing logit tends to $v_*$ by Section 3. Put $Z=q(\ell_C-\ell_H)$. Uniformly for
$$
                        v_*/4\le Z\le v_*/2 ,
$$
every hot-side logit equals $\ell_H+o(1/q)$ and every cold-side logit equals $\ell_C+o(1/q)$, since the energies in this normalization are bounded. Therefore, in hot-to-cold order, every cross occupation difference equals
$$
                        w(v_*) Z/q+o(1/q)
$$
and each corresponding price difference is bounded below by a fixed positive constant. The capacity loss estimate implies $t_{ij}\to m_{ij}$ in $L^1(dZ)$ on this interval for every cross pair. Indeed $dE=dZ/(gq)$ and $M$ is of order $q^{-2}$.

Choose a terminal $o$ with smallest mode count $n_o$. For all terminals $j$ on the other side $m_{oj}=n_o$. At a given energy in this interval their occupation differences from $o$ are of the same sign. The occupation-level projection obeys
$$
       \sum_j t_{oj}|f_o-f_j|
                  \le n_o \max_j |f_o-f_j|,\qquad f_i=F(\ell_i).
$$
Indeed the relevant occupation intervals are nested, and at every occupation level the total assigned magnitude at $o$ is at most $n_o$. Integrating over levels gives this inequality. Multiply by $q$ and integrate in $Z$. The left side tends to at least twice the strictly positive limit on the right because the opposite side has at least two terminals. This is impossible.

## 5. Converting the obstruction to power

Consequently there exist a fixed small $\tau>0$ and a threshold in $q$ such that with $\varepsilon=\tau/\sqrt q$, all larger $q$ and all instantaneous states obey
$$
                      B_{\rm act}/M\le C-\varepsilon^2\sqrt q .
$$
Otherwise choose $\tau=1/n$ and violating $q\ge n$, obtaining a sequence with loss at most $\varepsilon/n=o(\varepsilon)$, just excluded. Constants may depend on the fixed mode list and the lead temperatures.

Average this inequality using the inventory identities of Section 2. For every sufficiently small $\delta>0$ use a supporting $q$ with $\delta=\delta(q)$ from [the finite comparison](../2026-12-20-moving-cut/cut.md). We may take $q$ arbitrarily large as $\delta$ decreases, by continuity and positivity on compact $q$ intervals. Since $q<h/\delta$ and the direct window attains equality in the power conversion there, we get
$$
                 P\le\left(C-\frac{\tau^2}{\sqrt q}\right)D(\delta)
                   \le\left(C-\frac{\tau^2}{\sqrt h}\sqrt\delta\right)D(\delta).
$$

Finally $D(\delta)=K_*\delta^2(1+O(\delta))$. For instance the finite-gap estimate of [the directional law](../2026-12-19-directional-law/law.md) gives this upper bound for a single direct pair. For the lower bound take the fixed maximizing crossing $v_*$ and a direct interval $0<t<3v_*\delta(1-A\delta)/(2h)$ with $A$ a sufficiently large constant. The occupation difference there is $w(v_*)t+O(t^2)$, so the mean displacement is two thirds of the length with error of order the squared length. This meets the deficit requirement and gives the matching leading coefficient with relative error $O(\delta)$. The steady construction cited in Section 1 thus proves sharpness of the order for four or more probes.

This is an AI-assisted mathematical derivation for independent review.
