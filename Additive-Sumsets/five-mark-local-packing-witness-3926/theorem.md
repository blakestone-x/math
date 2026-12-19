# The known five-mark witness is a strict local minimum, including the shape parameter

December 19, 2026 UTC. Independently internally audited. Refer to the [finite global problem](../five-mark-global-forty-nine-direction-test-3920/theorem.md). The local optimization below concerns one known witness, not the global minimum.

Use unsheared N_s(x,y,z)=(|x|+|y|+|z|+|z+sy|+|x+(1-s)y|)/2 and the unscaled basis A0 whose rows are (2,3,2), (2,-2,-3), (1,2,-2), det=35. Here admissible scales have N_s(Am)>=5. Put m in the following ordered list:
(0,0,1),(0,1,0),(1,-1,0),(1,-1,1),(1,0,0),(1,0,1).
All five arguments of the absolute values are nonzero on these contacts at (0,A0). They all have N_0=5. Let h_i=N_s(A m_i)-5 be their smooth signed residuals; they are nonnegative for admissibility. The remaining kink contact m=(0,1,1) is not needed for the lower bound.

Let d,e,f denote the increments in the second row of A. The coordinates (s,h_1,...,h_6,d,e,f) give smooth local coordinates: at s=0, h=0 the six equations uniquely determine first/third row increments as
 z=(d-e-f)/2, w=(-d+e-f)/2,
 first row (-d-z,-w,d+2z-f), third row (z,w,-f).
Uniqueness is by the following explicit contact equations on the row increments (x_1,x_2,x_3),(d,e,f),(z,w,v):
 -f-v=0; x_2+w=0; d-e-z+w=0;
 x_1-x_2+x_3+d-e+f-z+w-v=0;
 x_1+d+z=0; x_1+x_3-z-v=0.
Thus the first+third 6 by 6 coefficient matrix is invertible, and so is the full Jacobian. In fact the first+third coefficient matrix remains constant near A0, since s only changes the coefficient of y on smoothly signed contacts.

The determinant gradient in h at origin is (4,4,3,3,4,3): multiplying these coefficients by the six above displayed linear contact forms gives the cofactor differential with matrix rows (10,1,6), (10,-6,-1), (-5,10,-10). The derivative in s with h=0,d=e=f=0 is +12: explicitly the corresponding A_s has rows (2+3s,3-s,2-7s), (2,-2,-3), (1-3s,2+s,-2), and determinant 35+12s+28s². At s=h=0 the determinant linear term in d,e,f vanishes, and its quadratic term is
 (11/2)d²+e²+5f²-(7/2)de+(1/2)df-2ef.
For the symmetric matrix of this quadratic form, leading principal minors are 11/2, 39/16, 15/2, so it is positive definite; the remainder is a homogeneous cubic. Consequently det A(0,0,d,e,f)>=35+c_0(d²+e²+f²) in some neighborhood. Independently, by continuity, all seven derivatives of det A with respect to s and h_i are bounded below by a uniform positive c_1 in a smaller rectangular coordinate neighborhood. For admissible s>=0,h_i>=0, integrate those derivatives along a straight segment from (0,0,d,e,f) to get det A>=35+c(s+sum_i h_i+d²+e²+f²). Equality only at A=A0,s=0 in this chart. Scaling by 5 yields the strict local lower bound 7/25 for covolume. Discrete change of lattice basis gives the same local statement in lattice space. This does not prove that a distant lattice, or another shape, cannot improve on the witness.

## Explicit comparison path (optional)
The above path A_s is admissible after scaling by five for 0<=s<=1/25. Six smooth contacts remain exactly at five by construction (signs stay fixed on this range); at kink m=(0,1,1) one has (x,y,z)=(5-8s,-5,s), so its gauge is also exactly five. For all other primitive vectors in {-1,0,1}³ the endpoint value is at least six (3827); use |N_s(A_s m)-N_0(A0 m)|<=22s ||m||∞ from |δx|<=11s ||m||∞, |δz|<=4s ||m||∞, |y|<=7||m||∞. For coefficient norms at least 2, the endpoint dual bound of 3827 gives N_0(A0 m)>= (7/2)||m||∞, hence at s<=1/25 the new gauge is at least 2(7/2-22/25)>5. This supplies comparison upper det A_s/125 and a first derivative +12/125 for this explicit comparison path, not necessarily for global optimum.

Run `node check.cjs` for 2,502 exact arithmetic assertions, including all small coefficient vectors and 328 feasible vertex triples (with repeats).