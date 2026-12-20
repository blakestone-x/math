# Restoring the sharp two-probe coefficient under concentration

Consider the [moving-probe bound](../2026-12-20-moving-cut/cut.md) with one mode per terminal, two probes, and a **fixed** doubly stochastic scattering matrix during each run. At each efficiency gap $\delta$ take a compactly supported invariant probability measure of the instantaneous inventory dynamics. Any of the scattering data, the measure and the positive constant densities may change with $\delta$. Shift and reflect energy so $\mu_H=0$ and $\mu_C=V\ge0$.

**Proposed theorem.** Suppose all nonreflecting transmission is confined to a fixed bounded energy interval, and all lead and probe states belong to a common compact range of finite potentials and strictly positive temperatures. If for at least one probe
$$
                \operatorname{Var}(\mu_i/T_i)
                      +\operatorname{Var}(1/T_i)\longrightarrow0 ,
$$
then at efficiency at least $(1-\delta)(T_H-T_C)/T_H$,
$$
                 \limsup_{\delta\downarrow0}
                    \frac{P}{K_*\delta^2}\le3 .
$$
The coefficient is sharp by the steady constructions. In particular the oscillation size may vanish arbitrarily slowly compared with $\delta$. Uniform pointwise convergence on the supports of the invariant laws is unnecessary.

The proof uses a weighted fluctuation estimate. One can replace the variance hypothesis by (1) below, involving only the transmitting energies. The argument does not prove the same bound for unrestricted invariant laws.

## 1. A variance estimate from invariance

Write $x_i(E)=(E-\mu_i)/T_i$, $F(x)=(1+e^x)^{-1}$, and $T_{ij}(E)$ for the probability from $j$ to $i$. A bar denotes integration against the invariant law. Put
$$
             v_i=x_i-\bar x_i,\qquad m_{ij}=\bar x_j-\bar x_i .
$$
The fluctuations vanish on both leads. The [moving-probe bound](../2026-12-20-moving-cut/cut.md) gives $P=O(\delta^2)$ and consequently $\Sigma=O(\delta^3)$ for mean entropy production. With energies restricted to the fixed interval, all logits are uniformly bounded. The stationary directional entropy identity holds pointwise before averaging,
$$
  -\sum_i x_i j_i=\sum_{ij}T_{ij}D_{\rm Ber}(F_j\Vert F_i)
           \ge c\sum_{ij}T_{ij}|x_i-x_j|^2 .
$$
Here $F_i=F(x_i)$, $j_i=\sum_j T_{ij}(F_i-F_j)$, and the identity follows by cancellation of Bernoulli entropies. Thus $\int\sum T_{ij}m_{ij}^2=O(\delta^3)$. In place of the variance hypothesis we may assume only
$$
          \int (T_{AB}+T_{BA})m_{AB}^2
               \min(\overline{v_A^2},\overline{v_B^2})\,dE=o(\delta^3).
                                                             \tag{1}
$$
This follows from the stated hypothesis because at least one variance tends uniformly to zero on bounded energies.

We claim the stronger estimate
$$
     \int\sum T_{ij}\overline{|v_i-v_j|^2}\,dE=o(\delta^3).       \tag{2}
$$
Both mean balances and the entropy differential at each probe imply
$$
             0=-\int\sum_i\overline{v_i j_i}\,dE
                =\int\sum_{ij} T_{ij}
                      \overline{(v_i-v_j)(F_j-F(\bar x_j))}\,dE .
$$
The last equality uses $\overline{v_i}=0$ and the time independence of $T$. Split the matrix pointwise into weighted simple directed cycles, including loops, by repeatedly finding a cycle on positive edges and subtracting its smallest weight. Equality of incoming and outgoing sums at each vertex persists, one edge vanishes at each step, and any fixed order of cycle choices makes the decomposition measurable.

At any fixed energy and for any fixed cycle, replace the differences $F_j-F(\bar x_j)$ by
$$
              F(a+v_j)-F(a)
$$
with one common $a$. Lead terms are unchanged whatever $a$ we use. On cycles with one probe use its mean logit. On cycles with both probes adjacent, choose the mean logit of the probe having larger variance. Thus only the smaller-variance probe, say $A$, changes its term. Its error in the observation is bounded by $C|m_{AB}|\,|v_A|$, by boundedness of $F''$. The cycle weight is at most the weight on the adjacent $AB$ or $BA$ arc. On a cycle where the two probes are nonadjacent no replacement is needed. Each nonzero term then has a lead on its other end and satisfies
$$
       -v_j(F_j-F(\bar x_j))\ge c|v_j|^2.
$$
The sum of squares of the fluctuations at probe vertices in such a cycle is half the sum of the squared edge differences.

For the common-logit cycles, set
$$
     H_a(v)=\int_0^v [F(a+t)-F(a)]\,dt .
$$
It is uniformly strongly concave on the relevant compact range, so
$$
   (v_i-v_j)(F(a+v_j)-F(a))\ge
          c|v_i-v_j|^2+H_a(v_i)-H_a(v_j).
$$
The last two terms telescope round the cycle.

Now apply Cauchy–Schwarz to the errors over all cycles, energies and states. Their total is bounded by a constant times the geometric mean of the left sides of (1) and (2). This proves (2).

For later use note that we can now upgrade (1) to
$$
         \int\sum T_{ij}m_{ij}^2(\overline{v_i^2}
                               +\overline{v_j^2})\,dE=o(\delta^3).
                                                               \tag{2a}
$$
Indeed for lead contacts use boundedness of $m_{ij}$ and (2). For probe pairs bound the larger variance by twice the smaller plus twice the variance of the difference and use (1) and (2).

## 2. The static comparison

Evaluate the same scatterer at the affine mean logits $\bar x_i$, denoting the resulting currents and entropy integrals by stars. The static probe balances need not hold. Nevertheless (2) gives
$$
 \begin{aligned}
  \int |\bar j_i-j_i^*|\,dE &=o(\delta^3)\quad(i=H,C),\\
            \Sigma^*&=\Sigma+o(\delta^3).
 \end{aligned}                                                    \tag{3}
$$
Indeed for $e_i=\overline{F_i}-F(\bar x_i)$ we have $|e_i|\le C\overline{v_i^2}$ by Taylor expansion. Each incident edge of a lead has one fluctuation zero, giving the first assertion directly. For the second write the binary divergence as $(x_i-x_j)^2 R(x_i,x_j)$ with bounded Lipschitz $R$ on the compact set, using the Taylor integral remainder. Replacing the square by $m_{ij}^2$ costs $o(\delta^3)$ by (2) and Cauchy–Schwarz. Replacing $R$ by its value at the mean logits then costs $o(\delta^3)$ by (2a).

On cycles containing a lead the integrated weighted error from all $e_i$ on their vertices is $o(\delta^3)$ by (2) as one vertex fluctuation vanishes and each other one is a sum of at most three edge differences. On the two-probe cycle the current error involves $e_A-e_B$. We have
$$
            \int T_{AB}|e_A-e_B|^2\,dE=o(\delta^3)               \tag{4}
$$
and the same with $T_{BA}$. Indeed, compare $F(\bar x_i+v_i)-F(\bar x_i)$ for the two probes by changing the fluctuation first and then changing the mean logit. The difference is bounded by $C(|v_A-v_B|+|m_{AB}|\,|v_B|)$. Use (2a) and (2). Consequently one may replace the averaged currents by static currents at cost $o(\delta^3)$ in testing any uniformly bounded affine prices $p_i$ for which
$$
         |p_A-p_B|\le C(\delta+|m_{AB}|),
        \qquad \int T_{AB}\,dE=O(\delta).
$$
This follows by Cauchy–Schwarz in (4). The mass condition holds whenever the mean probe slopes stay separated. Indeed the interval $|m_{AB}|\le\delta$ has length $O(\delta)$ and the integral outside is $O(\delta)$ by the mean-square estimate preceding (1).

## 3. Passing the two-probe estimates to the limit

Here are the details needed because the static comparison is not exactly balanced. Use the two-probe notation of [the directional upper proof](../2026-12-19-directional-law/law.md), Section 3, and [the outer proof](../2026-12-19-two-probes/outer.md) for the **mean logits**. Write $v=V/(T_H-T_C)$, $U=T_Hv$, $y=E-U$, $c=\beta_C-\beta_H$, and
$$
     (\bar x_i-x_H)/c=(0,ay+u,by-w,y)
                \quad\text{in order }H,A,B,C,\quad a\le b .
$$
Use $I=\int\bar j_H$, $D=Q-UI=\Sigma/c$ and $L=(3/2)U\delta/(1-\delta)$. The exact mean balances give $0\le D\le (2/3)L I$. Take subsequences for all limiting parameters, which are bounded under the compact hypotheses.

**Slope and inactive-edge estimates.** In the first dual estimate of the outer proof take fixed $\chi_i$ equal on classes of equal limiting slopes. Write $\lambda=cL/v$, independent of $v>0$ after cancellation. The mean objective
$$
                    \lambda(vI+\beta_C D)-cD
$$
is at least $\lambda v I/3$. It can be evaluated on the static comparison with prices $(1-\lambda\chi_i)\bar x_i$ up to $o(\delta^3)$. Indeed use (3) for the total entropy term, and (3)–(4) for the term with $\lambda$. For coincident limiting probe slopes the price difference is $O(|m_{AB}|)$, so (4) suffices without the mass condition. This proves the same limiting slope bound and crossing inactivity statements as in that proof. A coalescent pair with distinct limiting offsets may also receive unequal $\chi$ values, since then its mass is $O(\delta^3)$ on the compact interval and its reward vanishes. If $v=0$ exactly there is no power to bound.

By the slope and inactive-edge reductions we need only consider $|a|+|1-b|\le1/4$, with vanishing limiting offset at either coalescence with its adjacent lead. The boundary is already covered by the slope estimate. In particular all four pairs across $\{H,A\}\mid\{B,C\}$ have separated slopes.

**Separated offsets.** Apply the exact symmetric current projection of the directional proof to the static comparison. Use its individual edge currents $I_{ij}$ and entropy terms $D_{ij}$ in the notation of the outer proof. By (3) the sum of the $D_{ij}$ is $D+o(\delta^3)$, and the two lead particle currents and their $y$ moments are $I,-I$ and $D,-D$, respectively, up to $o(\delta^3)$. These are the only balances needed for the two identities (3) of the outer proof. In detail, put $p=1-a$, $q=1-b$, $J=I-I_{HC}$ and $D'=D-D_{HC}$. Then
$$
 \begin{aligned}
 D_{HA}&=uJ-(u+aw/b)I_{HB}+a(D'-D_{HB}/b)+o(\delta^3),\\
 D_{BC}&=wJ-(w+qu/p)I_{AC}+q(D'-D_{AC}/p)+o(\delta^3).
 \end{aligned}
$$
The static individual currents on the four separated pairs are $O(\delta^2)$ by splitting at logit difference $\delta$ and using the total entropy bound. Thus when $\max(|u|,|w|)/\delta\to\infty$ the larger-offset identity gives $J=O(\delta^2)$, and both remaining contact currents are $O(\delta^2)$ as well. If $v\to0$ the power is then $o(\delta^2)$. Otherwise apply the separated-offset argument of the outer proof verbatim. In the hot identity one divides by $u\delta^2$ only when $|w/u|$ stays bounded, and in the cold identity by $w\delta^2$ only when $|u/w|$ stays bounded. Hence both displayed errors disappear. All remaining individual entropy estimates are on the static pair representation and the total differs by $o(\delta^3)$, giving the factor three as there.

**Nearby offsets.** Finally suppose $u,w=O(\delta)$. If $v\to0$ take the two-valued cut between $\{H,A\}$ and $\{B,C\}$ in the first dual estimate. All crossing logits tend to zero. Otherwise $L$ is comparable to $\delta$ and the [analytic local prices](../2026-12-19-two-probes/analytic.md) multiplied by $L$ are uniformly bounded by $C(\delta+|y|)$, including the large-displacement subcases in their normalized coordinates. Since $m_{AB}=c((b-a)y-u-w)$ this gives exactly the condition after (4). Evaluate the objective $LI-D$ using the actual mean currents with those prices, and replace by static currents with error $o(\delta^3)$. The simultaneous-capacity calculation when both lines have type G is now performed directly on the static directional scatterer, as in Section 3 of the directional proof. All other price cases use only separate pair capacities. The local bound gives
$$
          LI/3\le LI-D\le
             cL^3\big(3(-F'(v))/6+o(1)\big) .
$$
Multiplication by $3V/L$ yields the claimed coefficient. This covers all subsequences.

The particular obstacle left by this argument is (1). A state average can retain substantial logit variance on an edge even if the two endpoint logits fluctuate almost together there. The cancellation in (2) requires control of the weighted variance on probe-to-probe transmissions.
