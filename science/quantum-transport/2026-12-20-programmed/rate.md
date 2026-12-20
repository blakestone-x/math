# An explicit loss below the finite efficiency cut

The [strict comparison](../2026-12-20-moving-cut/strict.md) can be made quantitative, with one constant for the full efficiency range. Use the same model and notation, $m=\min(n_H,n_C)$ and $h=T_C/(T_H-T_C)>0$.

**Proposed theorem.** At every $0<\delta<1$ put
$$
          \eta=\frac{3h}{8(h+1)},\qquad
          K_h=\frac{15\pi^2}{4}\left(1+\frac{1}{2h}\right)^2.
$$
Then
$$
       \boxed{\displaystyle
           P\le\left[C-\frac{\eta}{10 K_h}(C-m)\delta\right]D(\delta).}
$$
This covers all finite mode lists simultaneously, all admissible probe trajectories and all allowed directional scattering laws. For $T_H/T_C=2$ the coefficient of $(C-m)\delta$ exceeds $.000225$. The coefficient need not be optimal. For fixed lists with at least two probes the [square-root estimate](root_gap.md) improves the order near Carnot.

## 1. Contract the probe prices toward one common value

Choose the supporting $q\ge0$ of [the folded proof](../2026-12-20-moving-cut/folded.md) for the given deficit, using zero if the unrestricted optimum is eligible. Write $p=h+q$, so $p/h\le1/\delta$. For positive $q$ this follows from the direct window mean $\bar t<X/q$ and $\delta=h\bar t/(X+h\bar t)$. Put $M=\max_X A_q(X)$.

Use the folded prices $p_i$ in $[p,p+1]$. Leave the two lead prices $p+1,p$ unchanged. Replace every probe price by
$$
          r_i=(1-\epsilon)p_i+\epsilon(p+1/2),
          \qquad \epsilon=\eta\delta/K_h .
$$
The new prices depend on the individual temperatures alone, so the average entropy primitive is unchanged at the leads and still gives zero probe contribution.

For an unordered pair write $k=|p_i-p_j|$ and let $B_{ij}$ be the integrated positive score per mode in [the strict comparison](../2026-12-20-moving-cut/strict.md). We have $B_{ij}(p_\bullet)\le kM$. For a pair of probes,
$$
                  B_{ij}(r_\bullet)\le (1-\epsilon) kM
$$
since any common price gives a nonpositive integrand.

For a lead paired with a probe, the new price gap is $k'=(1-\epsilon)k+\epsilon/2$, with the same ordering. If $k\ge5/8$ then $k'\le(1-\epsilon/5)k$. The score increases at most proportionally to the new gap when the gap contracts. Indeed the new prices on that pair are a convex combination of the old prices, with weight $k'/k$, and the common lead price. Hence
$$
                  B_{ij}(r_\bullet)\le (1-\epsilon/5) kM .        \tag{1}
$$

## 2. Slack for narrower gaps to a lead

For every lead-probe pair with $k\le5/8$ the old score satisfies
$$
                  B_{ij}(p_\bullet)\le(1-\eta) kM .              \tag{2}
$$
Ties are immediate. Write $x=\beta_{\rm probe}/g$. For a hot lead paired with $x<h$ this follows from the reversed-price bound $35/72$ in the folded proof. For a cold lead and $x<h$ it cannot arise, since $z=\xi(x)-h< h/3$ and $z\le1/6$ give
$$
                     k=\frac{p(1-z)}{p+z}>5/8.
$$
If $x\ge h+1$ we have either a tie or $k=1$.

For $h\le x\le h+1$ set $z=x-h$. With the hot lead the gap is $(p+1)z/(p+z)\ge z$, so $z\le5/8$. With the cold lead the gap is $p(1-z)/(p+z)$, so $z\ge 3p/(8p+5)\ge\eta$.

At any crossing $X>0$, comparison to the direct score per unit price gap now just removes part of the slope interval from
$$
      gA_q(X)=\int_h^{h+1} L(s)\,ds,\qquad
       L(s)=\int_0^\infty (X-qt)_+ t w(X+st)\,dt,
       \qquad w=-F'.
$$
Here $L$ is decreasing and $s^2L(s)$ is nondecreasing by the substitution $u=st$. For the cold lead one removes the initial segment of length $z$, losing at least the fraction $z$. For the hot lead one removes the terminal segment starting at $h+z$, losing at least
$$
       \frac{\int_{h+z}^{h+1}s^{-2}\,ds}{\int_h^{h+1}s^{-2}\,ds}
              =\frac{(1-z)h}{h+z}\ge\eta .
$$
The inequality follows by comparing means of the nondecreasing $s^2L(s)$ under the two normalized weights. This proves (2), including negative crossings by reflection.

## 3. What it costs to widen a small gap

If $1/2\le k\le5/8$ the score cannot increase and (2) gives (1). For $k<1/2$ let the gap $\kappa$ vary from $k$ to $k'$, keeping the lead price fixed. Write $Z$ and $Y$ for absolute values of the lead and probe logits. A positive score requires the same sign of the two logits, with the larger magnitude carrying the smaller price and giving the smaller priced magnitude. Its derivative in $\kappa$ is then $Y|F(Z)-F(Y)|$.

With the hot lead let $a=p+1$ and $R=a/(a-\kappa)$. On this set
$$
       Z<Y<RZ,\qquad Y-Z\le \kappa R Z/a .
$$
Thus the derivative of the integrand is at most $\kappa R^2 Z^2 w(Z)/a$. With the cold lead let $R=(p+\kappa)/p$. Then
$$
       Z/R<Y<Z,\qquad Z-Y\le \kappa Z/(pR).
$$
The derivative is at most $\kappa Z^2 w(Z/R)/(pR)$.

These estimates integrate directly since a positive part of an affine function is absolutely continuous in $\kappa$ at every fixed energy and has derivative zero off its positive set almost everywhere. Change variables to the signed lead logit, using $\int_{\mathbb R}u^2 w(u)\,du=\pi^2/3=c$. The upper bounds on the integrated derivatives, multiplied by $g$, are respectively
$$
         \frac{c\kappa R^2}{h(p+1)},\qquad
         \frac{c\kappa R^2}{(h+1)p} .
$$
In both cases $R\le1+1/(2h)$. Section 4 of the folded proof gives
$$
      gM\ge\frac{1/5}{(h+3q/2)(h+1+3q/2)}
           \ge\frac4{45p(p+1)} .
$$
Since $(p+1)/(h+1)\le p/h\le1/\delta$, the derivative bounds relative to $gM$ are at most $K_h\kappa/\delta$. Now $0<k'-k\le\epsilon/2$. Integration and (2) give
$$
 \begin{aligned}
  \frac{B_{ij}(r_\bullet)}M
    &\le(1-\eta)k +\frac{K_h}{\delta}
                       (k\epsilon/2+\epsilon^2/8)\\
    &=(1-\eta/2)k+\eta\epsilon/8
     \le(1-\epsilon/5)k+\eta\epsilon/8 .
 \end{aligned}                                                   \tag{3}
$$

## 4. Sum over the modes

Equation (3) now holds on all pairs other than the direct lead pair. The original threshold cut bounds the capacity-weighted sum of their gaps by $C-m$. Their total capacity is at most $2(C-m)$ by assigning probes to the two sides independently with probability $1/2$. Including the direct score, the average entropy argument gives
$$
   P/\Delta-q\Sigma\le
   \left[m+\big(1-\epsilon/5+\eta\epsilon/4\big)(C-m)\right]M.
$$
Since $\eta\le3/8$, the factor on $C-m$ is at most $1-\epsilon/10$. The direct equality argument of the folded proof gives the stated bound. In particular at fixed temperatures the gap from the cut is at least of order $(C-m)\delta^3$ near Carnot, using $D(\delta)\sim K_*\delta^2$.

This is an AI-assisted mathematical derivation for independent review.
