# Equality across dimensions at B = 12

Run `python equality.py` with assertions enabled. The sole input is 1200.json. The checker uses exact arithmetic. See checked.txt for the output. Here \(b=B^2/2=72\). We use the clamped energy, Fourier reduction and Hermite certificate argument of the [onset note](../onset/README.md).

For integer squared radius t define
\[
 \mu_t(h)=\sup_{E_t(v)\le1}\int h^2v^2.
\]
Let S be the optimum restricted to t=25. Its dual functional is \(D(h)=\|h\|_2^2+72\mu_{25}(h)\), with \(\int h=1\). To see equality, maximize the reciprocal resistance over the closed convex hull of the unit-energy squares at radius 5. Compactness follows from the compact Sobolev embedding and finite nets. At an optimum q the first variation shows that for \(h_*=S/(1+72q)\), the maximum of the pairing \(\int h_*^2 q'\) occurs at \(q'=q\). Hence \(D(h_*)=S\). The vertical trial gives the converse bound.

## Witness and numerical checks

The JSON format, polynomial reciprocal bound and Schur elimination are as in the onset note. Use 30 subcells per panel for the lower bound from the radius-5 cubic w. The checker uses the same precision parameters \(P=10^{40}\) and \(H=10^{36}\). For the dual function use 230 subcells per panel. On each such cell with midpoint x set
\[
 g=10^{-13}\left\lfloor\frac{202985003562304}{1+72w(x)^2}\right\rfloor.
\]
This uses the raw cubic before energy normalization. The third entry of the JSON is an unused search estimate. With \(I=\int g\), \(J=\int g^2\), the exact checks give
\[
 1.670126548989\le S\le D(g/I)\le (J+72)/I^2\le1.670126549262,
 \quad \mu_{25}(g)\le1.
\]
For all other t the checker raises g by a factor of 1.00013, rounding up in units of \(10^{-13}\), then takes the maximum on groups of 23 consecutive cells, using groups of 5 for t=24 and 26. Both group sizes divide 230 so the coarsened cells fit their panels. Testing this upper envelope for each omitted t through 412 gives \(\mu_t(g)\le1/(1.00013)^2\le0.99975\). For larger t the mass term alone suffices.

## Transfer to the exact optimizer

By convexity of the spectral term and the norm-square identity on segments from the minimizer,
\[
 \|h_*-g/I\|_2^2\le D(g/I)-S\le\epsilon=273\times10^{-12}.
\]
For unit-energy v, \(|v(z)|\le\sqrt{z(1-z)}\|v'\|_2\le1/\sqrt8\), by pairing the derivative with the indicator of \([0,z]\) minus z. Thus for every omitted t,
\[
 \|h_*\|_2^2+72\mu_t(h_*)\le
 (\sqrt{J}/I+\sqrt\epsilon)^2+
 72(\sqrt{0.99975}/I+\sqrt{\epsilon/8})^2
 \le1.670109838460<S.
\]
The last comparison rounds square roots upward in trillionths. Every horizontal lattice has radius 5 and all its squared radii are integers. Consequently the same dual optimizer gives the upper bound S in every dimension, and the restricted designs give the matching supremum.
