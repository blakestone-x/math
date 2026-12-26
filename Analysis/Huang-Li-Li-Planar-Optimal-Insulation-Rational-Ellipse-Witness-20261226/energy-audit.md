# Independent cold audit of rational polynomial ellipse witness: PASS

Source exact frozen manuscript Huang-Li-Li-BBN-Planar-Insulation-Explicit-Rational-Axis-Mass-Polynomial-Witness-Companion-20261226.md (5876 bytes, SHA93d27994299a9e90a711678c6843adf4cf87aea0624152e48d05508c3f565273) and included Fraction Python checker frozen manuscript Huang-Li-Li-BBN-Planar-Insulation-Rational-Witness-Exact-Checker-20261226.py. I authored the separate critical spectral/analytic affine proof, not this rational polynomial witness.

Independent reconstruction used a separate JS BigInt rational code (pair numerator/denominator with gcd, direct term-by-term monomial integrals rather than the author's polynomial-array manipulation). Exact results:
D=784337/1152000000>0;
L0=487836217037717/1536000000000000;
U1/L0=1643138606692830/487836217037717<314/93;
2(22/7)/(169/50)<93/50.
N=691263848791243557959338522127/1468006400000000000000000000000;
X=5348094085814851111182137757/10485760000000000000000000000;
Y=30022002500439632038106683599/73400320000000000000000000000;
P1=517817563849/1638400000000;
Q1=15533422494747/51200000000000.
Exact generous quotient upper 1373554320820604269/406514176740000000 <169/50, gap 463596560595731/406514176740000000. Every printed rational value matches.

Analytic checks:
- J0 positive throughout [0,k] from j0−j1 lower bound with z≤169/200<1. For 2J1' terms decreasing in absolute value from j≥1 (j0→j1 may increase but odd truncation lower bound still follows positive alternating remainder j4 onward). Polynomial D(z) derivative ≤−3/2+5/6<0. Thus positive derivative throughout interval, first Neumann J1' root above k and m=93/50 strictly supercritical by exact prior HLL m0 μ=2π. J1(k)>0, J0 positive radial solution gives genuine first Robin eigenvalue q_test at α=kJ1/J0, not an excited eigenvalue; α<2π/m via numerator upper denominator positive lower. Strict Robin monotonicity gives disk value>q_test on known radial branch.
- u=P(v)+xQ(v) has strictly positive trace by P1>Q1>0, so absolute boundary integral equals signed. No need interior positivity for Rayleigh test. Under det-one affine deformation A=diag(s,1/s), gradient weights s^-2,s², norm unchanged. Outer boundary cofactor j(θ) invariant under θ+π, first angular odd trace term integrates zero. Jensen perimeter square ≤(2π)²(s²+s^-2)/2. Norm polynomials independently derived: radial term in either gradient angular mean 2v P'²; nonradial x derivative Q+2x²Q' gives Q²+2vQQ'+(3/2)v²Q'², y derivative 2xyQ' gives (1/2)v²Q'². All mixed radial/nonradial terms odd and vanish. Core L² mean P²+(v/2)Q². Dividing total energy by πN leaves boundary coefficient 4π/m P1²(s²+s^-2)/2, correct. Rational comparisons favorable direction, positive denominator. Area exact π; s=103/100 gives ratio10609/10000. Result valid without numerical eigenvalue or domain optimization.
- Literal source HLL arXiv2011.00291 p4 following Theorem1.4 global conjecture m>m0 already independently verified in flagship; prior BBN strict radial branch credited. One conjecture program, not additional count. No hardware, local-instability or all m>m0 claim. Cold math PASS.


Path redaction only; original audit SHA-256 639fc6cbbee519809a92817efe0ac411a54b5daa2250df5da0db3a47e93506bc.
