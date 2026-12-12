# AP4 crossings sharing three arc labels: a finite shifted-reflection ledger

Normalize the diameter to one. Let a degree-four vertex \(O\) have four equally spaced unit neighbors on an open arc shorter than \(\pi/3\), with step \(2u>0\). For a true crossing \(PQ\), write each endpoint's four squared anchor distances in its own near-to-far order. These lists are strictly increasing. Suppose the lists share at least three labels.

## 1. Equal radius and only two reflection axes

For an endpoint at radius \(r\in(0,1)\), let \(\theta>0\) be its increasing angular deviation from the anchor ray and put \(\lambda=2\arcsin(|P-A|/2)\). As in the old-hit rotor proof, \(\cos\lambda=A+r\cos\theta\), where \(A=(1-r^2)/2\), and
\[
 (\lambda')^2
 = 1-\frac{2A}{1+\cos\lambda}-\frac{A^2}{\sin^2\lambda}.
\]
For fixed positive \(\lambda\) throughout any common realized interval, the positive speed \(\lambda'\) strictly increases with \(r\). Between any two common labels \(\lambda_1<\lambda_2\), the required anchor angular span is the integral of \(1/\lambda'\) on that interval. Therefore if one radius were smaller, that endpoint would need strictly larger angular spans between each consecutive pair of three common labels. Since each span is a positive integer multiple of \(2u\), the smaller-radius endpoint would need at least two slots for each of the two spans, impossible in a four-slot list. Thus \(|P|=|Q|\).

Equal radii give identical slot gaps between paired labels. If the slots coincide, the two endpoints are reflected in the **central short-arc bisector**. In fact equal virtual chord angle at equal radius forces equal angular deviation at that label, so matching one slot then forces reflection. If the slots differ, the only possibility is two triples of consecutive slots, shifted by one. In original angles \(\alpha_i=(2i-3)u\) and endpoint arguments \(p<\alpha_0\), \(q>\alpha_3\), a match of slot \(i\) on the left with slot \(j\) on the right gives \(\alpha_i-p=\alpha_j+q\), so \(p+q=2u(i-j)\). The endpoints are then reflected in one of the interior anchor rays, at angle \(+u\) or \(-u\) relative to the central bisector. These are called shifted reflections. If four arc labels are shared, the slots are identical and only the central case is possible.

## 2. Every shifted reflection has finitely many possible phases

Assume now at most eight distances. By overall reflection choose the shifted axis so that, in its frame, the four anchor angles are \(-4u,-2u,0,2u\). Write \(P=(h,-1/2)\), \(Q=(h,1/2)\) with \(0<h<\sqrt3/2\). The two lists collectively contain the five strictly increasing values
\[
 F(\gamma)=\tfrac54+h^2-2h\cos\gamma+\sin\gamma,\qquad
 \gamma=-4u,-2u,0,2u,4u .
\]
Their common radial value is \(\rho=h^2+1/4\). The old squared labels are \(S_j=4\sin^2(ju)\) for \(j=1,2,3\) and \(1\).

The farthest incidence \(F(4u)\le1\) has vertical distance \(1/2+\sin4u\), so \(u\le\pi/24\); equality would require \(h=\cos(\pi/6)\), giving radius one, so \(u<\pi/24\). It follows that \(F(4u)>S_3\), since \(1/2+\sin4u>2\sin3u\); \(F(2u)>S_2\), since \(1/2+\sin2u>2\sin2u\); and \(F(0),\rho>S_1\), since both exceed or equal \(1/4>S_1\). Only the last arc slot can have value one. The eligible old hits are all of \(S_1,S_2,S_3\) in each of the first two slots, \(S_2,S_3\) in the middle slot, only \(S_3\) at \(2u\), and only \(1\) at \(4u\).

At least one of the five increasing \(F\) values is old, or there would be five novel values. If exactly one is old then all four novel slots are already used; necessarily \(\rho\) is an old \(S_2,S_3\) or one of the other \(F\) values. Thus all possibilities are enumerated by these two rows:

* Choose two eligible old arc hits \(F(\gamma_i)=L_i,F(\gamma_j)=L_j\) with \(i<j\), \(L_i<L_j\). The difference gives
\[
 2h(\cos\gamma_j-\cos\gamma_i)
   =L_i-L_j+\sin\gamma_j-\sin\gamma_i .
\]
For distinct cosine functions substitute the resulting rational \(h\) into the first old incidence; for identical cosines keep the right-hand phase equation and reconstruct \(h\) from the original quadratic. There is no phase identity: the right side has a nonzero linear term near \(u=0\), or a nonzero constant if there is a unit contact; in the distinct-cosine case the coefficient of \(h\) is of order \(u^2\), so the substituted \(h\) diverges near zero and cannot satisfy the original equation identically.
* Choose one eligible old hit \(F(\gamma_i)=L_i\) and a radial tie. If \(\rho=S_j\), then \(h=(1+S_j+\sin\gamma_i-L_i)/(2\cos\gamma_i)\) and \(h^2=S_j-1/4\). This is not an identity since the right hand side tends to \(-1/4\). If \(\rho=F(\gamma_j)\) then \(h=(1+\sin\gamma_j)/(2\cos\gamma_j)\); the substituted incidence tends to \(1/2\) whereas \(L_i\) tends to zero or one. These again give nonzero univariate equations.

Use \(t=\tan(u/2)\in(0,33/500)\); the upper bound follows from \(u/2<\pi/48<11/168\) and \(\tan x\le x/(1-x^2/2)\). The standalone checker constructs the exact univariate polynomials with denominator \((1+t^2)^4\) and counts the retained irreducible factors' roots by exact Sturm tests.

| Scope | Assignments | Phase factors in scope | Assignment/factor rows | Real phase rows |
|---|---:|---:|---:|---:|
| At least two old arc hits | 23 | 17 | 26 | 29 |
| Exactly one old arc hit, radial tie | 60 | 25 | 31 | 31 |

There are 60 real phase rows total, counted with repeats across assignments. In their union there are 38 different irreducible factors of degrees at most 28. Each row determines at most two values of \(h\), before applying the remaining geometry and palette tests. **This packet is a finite reduction, not an exclusion of the shifted configurations.**

**Replay.** `python ap4-shifted-phases.py | diff -u ap4-shifted-phases-replay.txt -`, Python 3 with SymPy 1.14.
