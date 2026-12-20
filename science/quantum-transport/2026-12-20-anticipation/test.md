# A finite-time test with explicit margins

Take the [voltage-pulse example](pulse.md) with exact Fermi occupation, $v=c=\pi^2/3$ and probe density $N=1/(4\pi^2)$ at unit lead temperature. Write $u=4\pi^2t$ for scaled time in this note. Use any smooth applied potential $U$ with
$$
   0\le U\le\sqrt v,\qquad
   U=\sqrt v\quad (1/4\le u\le1),\qquad
   U=0\quad (u\le0\ \text{or}\ u\ge5/4).
$$
For example take $U=\sqrt v\,b(4u)b(5-4u)$ with $b(x)=p(x)/(p(x)+p(1-x))$, $p(x)=e^{-1/x}$ for $x>0$ and zero otherwise.

Measure the probe temperature in units of its initial equilibrium temperature. The two response rules have the following rigorous margins.

| Observation | Confined whole line | Equilibrium past |
|---|---:|---:|
| $u=-1/4$ | $>1.00429$ | $1$ |
| $u=3$ | $>1$ | $<0.772$ |
| $u=5$ | $>1$ | $<0.491$ |
| $u=8$ | $>1$ | $<0.116$ |

Thus even a numerical solver with absolute temperature error bounded by $0.01$ can separate the two classes from one output at $u=5$. A computed value between $0.51$ and $0.98$ there is inconsistent with **both** under that error bound. This assumes the stated parameters and pulse class exactly. It does not include uncertainty about the feedback model.

## Verification

In this scaled time the coefficients of (1) in the pulse proof are $A=1,B=1/4$, and the potential obeys $r'=U-r$. Hence $0\le r\le\sqrt v$, so $f\le1$ and the confined lower bound on $z$ improves to $2^{-1/4}>0.84$. Since $r(u)\le\sqrt v(1-e^{-u})$ after time zero, on the plateau we have $f\ge e^{-2u}$.

In the lower comparison in (3) of the pulse proof take $m=0.84$, $p=2.6$ and $r_0=0.8$. They satisfy
$$
      p^2>2p+D_+,\qquad r_0^2+r_0>D_+,\qquad
                 D_+=\tfrac14(1+m^{-1}+m^{-2}+m^{-3}),
$$
and $C=z^{-4}\le2$. Thus the same subsolution proof works. Use $T-1\ge2(1-z)$ at $u=-1/4$ to get
$$
   T(-1/4)-1\ge
       \frac{m e^{-p/4}}{2(p+r_0)}
       \frac{e^{-(p+2)/4}-e^{-(p+2)}}{p+2}.
$$
For the equilibrium start at any $u>1$, the causal lower bound on $z$ gives
$$
   T(u)\le\left[1+\tfrac14\sinh((u-1)/2)(e^{-1/2}-e^{-2})\right]^{-2}.
$$
The [rational checker](margins.py) bounds these expressions by summing the positive exponential series and bounding the tail by twice its first omitted term. The [reported enclosures](margins.txt) refer to bounds on the response, not estimates of the actual solution.

## Scale check

Restoring constants for a base temperature of 50 mK, one unit of $u$ corresponds to $h_{\rm Planck}/(4\pi^2 k_B T_0)$, about 24.3 ps. A potential difference $\sqrt v$ corresponds to about $7.82$ microvolts for electrons. The flat-density heat capacity at equilibrium would be $Nc k_B=k_B/12$. Such a small heat capacity and rapid drive call into question a deterministic local Fermi description. This example is useful as a test of continuum calculations. It gives no experimental resolution guarantee or claim that the temperature trajectory can be realized.
