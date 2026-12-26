# Audit of the mean-two oscillation certificate, 26 December 2026

I checked transit-certificate.tex and check-transit.py against the exact unscaled outgoing recurrence and ran a separate certificate with a different polynomial inequality check, rounding grid, depth and logarithm series. I found no gap. The conclusion is a strict separation of values of \(\tau_{\rm out}(f)-\log_2 f\) at two points of the outgoing curve. Applying it to the input law uses the separately proved transit theorem.

## Barrier proof

At \(m=2,d=1\), \(\sigma=2\), \(a=1\), \(h=u\), \(w(x)=2(1+x)/(2+x)\). Hence \(w'(0)=1/2\), \(w''(0)=-1/2\), \(\alpha=1/4\), \(\beta=-1/16\), and \(\chi=2\). The clock is \(-4/x+2\log x\). These are the unscaled coordinates of the transit theorem, so the comparison requires no shift of its additive normalization. The outgoing graph covers every \(x>0\) by monotonicity, continuity and iteration.

The two polynomial expressions in the manuscript agree with the implemented polynomial compositions, including the factor \(1+p/x\) and the powers removed from the graph and time polynomials by division by \(x\) and \(x^2\). There is no truncation in the polynomial operations. I recomputed the four leading coefficients. They agree exactly with the table. For each choice of sign the implemented coefficient test gives strict positivity on the indicated interval by bounding the absolute sum of all higher terms after dividing by the leading power. I independently checked positivity using the Bernstein basis on each interval.

For \(D_e(y)=yw(x+y)-p(x+y)\), the derivative in \(y\) is \(w(x+y)+yw'(x+y)-p'(x+y)>0\) since \(w\ge1\), \(w'\ge0\), \(p'<1\) through \(2R\). At \(y=p(x)\), \(eD_e(p(x))=-G_e/(2+x+p(x))<0\). Therefore a strict positive violation \(e(h'-p(x'))>0\) forces the corresponding violation one step earlier. All comparisons from previous points use \(h<x'\le R\), so the derivative test applies. On the full segment between \(h\) and \(p(x)\) at a sufficiently early point, \(y=O(x^2)\), giving \(w(x+y)-p'(x+y)=1+O(x^2)\). Thus the product of amplification bounds is finite by summability of the squared coordinates. Since earlier violations tend to zero, no such violation is possible.

For the upper graph \(e=1\), the time polynomial is the lower barrier. The odd degree-seven logarithm expansion bounds \(\log(1+v)\) above because \(0<v<1\), and \(B_e>0\) implies the upper bound on the clock increment is below one. The actual next coordinate is smaller, and the clock increases on the necessary interval. For the lower graph the even degree-eight logarithm bound and all increment comparisons reverse. The two time polynomials vanish at zero, so summing the inequalities through the past gives exactly the required clock brackets.

## Interval evaluation

The input points and all logarithm arguments in check-transit.py are fractions, including the argument \(2\). All divisions in the series are exact rational operations. The choice \(v=(y-1)/(y+1)\) puts \(v\in[0,1/3]\), and after the last included exponent \(71\) the omitted series is bounded by \(2v^{73}/(73(1-v^2))\). Directed rounding by signed integer floor division encloses the initial coordinates and updates because both components of the recurrence are increasing. At depth \(N\) one has \(h_N-1\le2^N f\le h_N\) by the mean bounds and \(h=u\). The lower endpoint after subtraction is checked positive, and the reduced logarithm arguments all lie in \([1,2]\), permitting division by the specified opposite logarithm endpoints. The printed decimal bounds are parsed exactly as rational numbers. Subtracting the second upper bound from the first lower bound already gives \(2.237\cdot10^{-16}>2.23\cdot10^{-16}\).

## Independent certificate

The reference check ran under Python 3.12.14 on x86_64 with its standard library. The second check, check-certificate-independent.py, uses Python 3.12.14 and SymPy 1.14.0. Run each from the directory holding the scripts.

    python3 check-transit.py
    python3 check-certificate-independent.py

For the second check, given \(\sum_{j=0}^n a_j u^j\) after removing the leading power and rescaling the interval to \([0,1]\), I used the Bernstein coefficients \(\sum_{j\le k}\binom{k}{j}a_j/\binom{n}{j}\) for \(0\le k\le n\). Every one is positive. The recurrence was evaluated on a \(2^{-188}\) grid to depth \(40170\) by writing the new mean as \(2h-2h/(2+x')\) and rounding the subtracted part outward. I used the first 92 terms of \(-\log(1-w)\) for \(w=1-1/y\in[0,1/2]\), bounding the remaining terms by \(w^{93}/(93(1-w))\). All comparisons used integers or exact rational arithmetic. The resulting enclosures are shown in units of \(10^{-24}\).

| \(x\) | Lower | Upper |
|---|---:|---:|
| \(1/10000\) | 1025075944474640176994103 | 1025075944474640176994123 |
| \(80001/800000000\) | 1025075944474639953098866 | 1025075944474639953098886 |

Each is strictly contained in the corresponding interval of the manuscript. The second check uses the manuscript's analytic barriers, so it is a separate arithmetic verification of those witnesses.
