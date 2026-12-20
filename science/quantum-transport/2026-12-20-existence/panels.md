# A second enclosure without residues

The [independent checker](panels.py) proves the two endpoint signs of the critical-width bracket in [the chain example](drift.md) by real-axis Taylor integration. It uses no special functions, interval library, floating point, or code from the residue calculation.

Write $j=\pm1$, $a_{-}=4$, $a_+=-8$, $b_-=h/2$, $b_+=h$, $F(t)=1/(1+e^t)$. Pair the two halves of the line, using $p_j(-u)=p_{-j}(u)$ and $F(t)+F(-t)=1$. This gives
$$
 \frac{A_h}{h^2}
  =\int_0^\infty \sum_{j,d=\pm1}
       u p_{dj}(u)F(da_j+b_j u)\,du
       -\left(\frac{8\log2}{21}+\frac{32\pi\sqrt3}{63}\right).
$$
The two signs vary independently. The subtracted term is the integral of $u(p_-(u)+p_+(u))$ over the positive half-line. With $w=u^2$, an antiderivative is
$$
 \frac4{21}\log(w+1)-\frac2{21}\log(w^2-4w+16)
 +\frac{16\sqrt3}{21}\arctan\!\frac{w-2}{2\sqrt3}.
$$

Use the interval $[0,64]$. For both test widths the omitted integral is at most
$4\int_{64}^\infty u\exp(4-1.74u)\,du<10^{-43}$, since probabilities are at most one and the two arguments with $b_j=h$ exceed $-4+1.74u$ there.

On each of 256 equal panels write $u=x+t/8$, where $x$ is the midpoint. In the complex disk $|t|\le3$ each of the six denominator roots in the $u$ coordinate is at distance at least $5/8$. The Fermi arguments have imaginary parts at most $3h/8<\pi/2$, hence the Fermi factors have modulus at most one. Using $|u|<65$, the whole integrand has modulus bounded by $10^9$ there. Cauchy's coefficient inequality bounds the integrated error from dropping all powers starting at 104 by
$$
                64\cdot10^9\cdot\frac{3^{-104}}{1-1/3}.
$$
Together with the tail this is below $10^{-36}$.

The program computes coefficients by power-series division, integrating the even terms exactly up to outward rounding. Endpoints are integers in units of $10^{-82}$. The constant exponential uses its degree-63 Taylor polynomial after division of the argument by 512, with remainder below $2/(2^{64}64!)$, followed by nine squarings. Machin's formula for $\pi$ and $\log 2=2\operatorname{arctanh}(1/3)$ use 100 terms each, padding the series at $1/n$ by $2/n^{201}$. An integer square root bounds $\sqrt3$. The [printed enclosures](panels.txt) are for the normalized energy moment times $10^{35}$. The strict derivative sign for all positive widths follows from [the analytic calculation](drift.md).
