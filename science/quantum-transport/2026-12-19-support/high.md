# Global power limits with and without the direct heat cap

Use the [reciprocal model](../2026-12-19-jeffreys/frontier.md) with lead temperatures 2 and 1 and unrestricted finite counts of individually balanced Fermi probes. Let $Q_*$ be the heat drawn by the maximum-power direct one-mode engine. Write $P_*$ here for its power. For the full reciprocal model, without a heat cap, denote the supremum by $P_{\rm free}$. Use $P_{\rm matched}$ for the reciprocal supremum subject to $q\le Q_*$.

**Proposed computer-assisted bounds.**
$$
 \boxed{.431622963\le P_{\rm matched}<.431623000,\qquad
        .438541827\le P_{\rm free}\le.438541860 .}
$$
The first bracket holds also for **exactly** $Q_*$. Both brackets persist even if operating points can be combined with [time sharing](mixed.md). These bounds improve the earlier [global matched-heat comparison](../2026-12-19-contacts/README.md) and give a separate unrestricted reciprocal ceiling. By comparison $P_*=.31634671137\ldots$.

## 1. Reproduction

Run the following standard-library Python commands with assertions enabled, with [continuation.py](../2026-12-19-corner/continuation.py) in the sibling directory and [matched_prices.txt](matched_prices.txt) and [free_prices.txt](free_prices.txt) beside these scripts.

~~~sh
export PYTHONPATH=../2026-12-19-corner:../2026-12-19-jeffreys
python3 -B high_support.py matched
python3 -B high_support.py free
python3 -B high_primal.py matched
python3 -B high_primal.py free
~~~

The [support computation](high_support.py) and [feasible designs](high_primal.py) are independent. See the [matched upper](matched.txt), [free upper](free.txt), [matched lower](matched_primal.txt) and [free lower](free_primal.txt) transcripts. The support calculations can take several minutes.

## 2. Upper bounds

We certify $p\le I+\lambda q$ globally for each of the following lines.

| Case | $\lambda$ | $I$ |
|---|---:|---:|
| Matched | .06474287333 | .33315394 |
| Free | 0 | .43854186 |

The [support calculation](mixed.md) for average heat $1.066$ defines the notation. The same inequalities apply at every heat. In particular the contact test is
$$
 \beta=1+s+(d-e)/v>0,\qquad 0\le a=1-t+2s\le2\lambda\beta,
 \qquad 2A(t,d)+A(s,e)+D(v)\le I\beta .
$$
Here $v=V$, the lead prices are $tx_H+d$ and $sx_C+e$, and $D$ is the integrated positive part of the direct excess over both contact rewards. These conditions suffice for $q\ge0$. For $q<0$ use $p\le q/2$. Since $Q_*<1.52092508$, the matched line gives $p<.431623000$ throughout the reference cap.

For $v\ge6$ take $d=e=0$ and $s=-.33$ for matched or $s=-.355$ for free. Round $t=1+2s-2\lambda(1+s)$ upward to a multiple of $10^{-13}$. The check uses $D(v)\le(t-s)ve^{-v}\le6(t-s)e^{-6}$. Indeed for $y=x_C-x_H>0$ the price factor $b-a y$ is at most $b=(t-s)v$ and the occupation difference is at most $e^{-v}(e^{-y}-e^{-2y})$. Negative $y$ cannot contribute.

For $0<v\le6$, cover the voltage range by the adjacent panels $[L_0,U_0]$ of the respective price table. Use $d=hv,e=-kv$, fixed $s$, and round $t=1+2s-2\lambda(1+s+h+k)$ upward as above. The [compact-voltage interpolation proof](mixed.md) applies with $0<t\le.3$, $-.4\le s<0$, $-1\le s-k<0$, $0\le d,-e\le.5$. The expression $\beta=1+s+h+k$ extends continuously to the endpoint zero. Include the extra cold curvature term $[-1-2(s-k)]_+$ there as specified in that proof. The compact calculation does not divide by $a$, which is exactly zero in the free case, except for an optional earlier termination of the energy sum when $a>0$.

Specifically at a sampled voltage, truncate the integral for $D$ to $0\le y\le26$. On this interval rounding $d,e$ upward to multiples of $10^{-13}$ costs at most $2\cdot26\cdot4\cdot10^{-13}$ by the price Lipschitz bound. For either exact or rounded prices $0\le b=(t-s)v+d-e\le5.2$. The omitted tail and last trapezoid endpoint together cost at most $2.05\cdot5.2 e^{-26}$ since the energy mesh is at most $.05$. The checker includes $2\cdot10^{-10}$ for these errors combined. The remaining [integer energy quadrature](../2026-12-19-corner/continuation.md) is unchanged, with the following observations.

* The second derivative estimate there needs $|b-ay|\le b$ only where the unclipped reward is positive, by applying the interpolation argument on each positive component. Hence the bound holds here even when $b<.1$. Its exponential envelope uses $1+s\ge.6$. The contact signs and slopes give the same inequalities, and $s\ge-.4$ ensures that the cold effective slope for the **energy** interpolation has $1+s>1/2$.
* The grid code **Truncated** omits points at or beyond $b/a$ when $a>0$ since their positive part vanishes. It always omits the point at 26, covered above. A trial logit in the lower contact support needs no optimality guarantee. The integer occupation table verifies that every argument evaluated lies in range.

## 3. Lower bounds with exact heat

Use [the finite-witness construction](../2026-12-19-jeffreys/transition.md). In each column at $l<y<h$ swap the leads directly. Elsewhere use separate optimizing contact logits with the stated prices.

| Parameter | Matched | Free |
|---|---:|---:|
| $q$ | $Q_*$ | 1.73242166 |
| $p$ | .431622963 | .438541827 |
| $v$ | 2.1398607294 | 1.81306497 |
| $l$ | .353601775763063 | .367755665919896 |
| $h$ | 6.973519799358132 | 11.407324946156198 |
| $t$ | .215878822833935 | .249205128121588 |
| $d$ | .175431844626297 | .208742870407190 |
| $s$ | $-.335384575059728$ | $-.375397435963593$ |
| $e$ | $-.275621175947252$ | $-.327127784669335$ |

The direct reference uses the [Fermi formula](../2026-12-19-local/frontier.md)
$$
 Q_*=2u\log(1+e^{-u})-3\operatorname{Li}_2(-e^{-u}),\qquad
 \log(1+e^{-u})=u F(u).
$$
The checker brackets $u$ between $1.14455444091190547020$ and that value plus $10^{-20}$ by opposite residuals of magnitude above $10^{-23}$. The root is unique because $\log(1+e^{-u})/F(u)$ decreases. Evaluate the heat expression at the left endpoint, using 60 terms of the alternating dilogarithm series with $e^{-u}<.32$. The error is less than $10^{-18}$ by the next term and the derivative bound 10 on this interval. The Decimal elementary functions round correctly to 46 significant digits and the fewer than 500 operations here on quantities below ten have error below $10^{-39}$. Thus $|Q_*-1.520925068455434|<10^{-15}$.

The checked four dimensionless moment errors before correction are all below $2\cdot10^{-12}$ and the reserves exceed $9\cdot10^{-10}$. Including the integration and reference errors below, the four errors are smaller than $3\cdot10^{-12}$ and the reserve exceeds $8.9\cdot10^{-10}$. Correct the contacted occupations on $[-1.5,-.5]$ and $[.5,1.5]$ in each lead coordinate by constants of magnitude at most $3\cdot10^{-12}$. Neither direct interval intersects them. The old logit satisfies $|z|\le1.5+.4(1.5)+.5=2.6$, so the absolute cost derivative stays below 25. The total increase is at most $4.5\cdot10^{-10}$. Thus the four moments can be matched exactly with strict reserve. Finite completion, including the distinct-state passive rational variant if desired, follows as in the [witness proof](../2026-12-19-jeffreys/transition.md). These are ideal existence bounds. The required resources are uncontrolled.

## 4. Precision with the larger price domain

For the [analytic strip argument](../2026-12-19-jeffreys/transition.md) allow $|t|\le.4$, $|d|\le.5$ at either contact. The normalized initial residual on the disk of radius $.1$ around a real coordinate is now at most $.107+.04=.147$. The derivative bound $.494$ is unchanged and $.147+.494(.30)<.30$, so the same contraction applies. In the strip the displacement satisfies $|\ell|\le.4|\operatorname{Re}x|+.8$ and $|\operatorname{Im}(x+\ell)|\le.4$. Every whole-line integrand is bounded by $12(1+|\operatorname{Re}x|)e^{-.6|\operatorname{Re}x|}$ using complements on the left. Thus the trapezoidal error with mesh $h$ is below $214/(e^{.2\pi/h}-1)$ and truncation to $[-64,64]$ adds less than $6\cdot10^{-14}$.

The upper checker uses $h=.02$. The same [integer residual test](../2026-12-19-corner/continuation.md) now allows $|\ell|\le27$. The exponential enclosures use only the previously verified table within its range. The residual below $10^{-11}$ gives that displacement accuracy because the stationarity derivative is at least one. The support error is quadratic by stationarity, with second derivative in displacement bounded by $2g(z)+|tx+d-\ell|g(z)<15$ in absolute value. Each occupation error is at most $2\cdot10^{-16}$. Summing over a total mesh length below 129 and using $|tx+d-\ell|<54$ gives an error below $4\cdot10^{-12}$ from occupations and residuals. Thus the $10^{-10}$ total allowance per whole-line support is sufficient.

The lower checker uses $h=.01$ and the finite-band [degree-20 quadrature](../2026-12-19-jeffreys/transition.md). Each band length is below 23. On the complex disks of radius $.1$ about all panel centers, every integrand is bounded by 150, by the strip envelope or the elementary direct formula. The band integration error is below $150(.1)^{21}(2002)(23/2)/.9<4\cdot10^{-15}$. The same Decimal argument applies with displacements checked up to magnitude 27 and exponents of magnitude below 93. Products in the displacement residual have absolute error below $10^{-30}$ even allowing $10^{-43}$ relative error times $e^{27}$. The stored residual below $10^{-29}$ still certifies root accuracy $2\cdot10^{-29}$. No sum has more than $3\cdot10^4$ terms, so arithmetic error stays below $10^{-18}$ by the same weight and accumulation estimates. These figures permit $10^{-13}$ per integral, as used above.
