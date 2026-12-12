# An additional analytic symmetry check for the four-far unit profile

This section supplies an optional second route through the final t/s mask (121211), independent of the unrestricted four-parameter replay of that mask.

Use the previous notation, with z=(1−t²)/(ab) and λ=(1−s²)/(ab)=z+K. For all intermediate thresholds define A(x)=arcsin((a+xb)/2), B(x)=arcsin((b+xa)/2). The values used below are well-defined in (0,π/2); the horizontal lead from the corresponding vertical-side axis in its own frame is strictly positive because the other hull points are strictly on the inward side of that physical hull edge. For A,B speeds, strictly subquadrant endpoints also persist at intermediate thresholds.

The following identity holds for the frame itself:
A(z)+A(λ)=B(z)+B(λ).
Indeed the two oriented unit vectors d1=Y−U, d2=V−X both have positive inward component perpendicular to the left side direction E. Their projections onto E are −(a+zb)/2 and (a+λb)/2 by their unit lengths and the known near distances to X,U. Thus their unsigned angular separation is A(z)+A(λ). Measuring instead relative to the right side F, with the perpendicular pointing horizontally from left to right, gives projections −(b+λa)/2 and (b+za)/2 and the same angular separation. Positivity of the common perpendicular components also follows directly: both unit diagonals go from the left supporting line to the right supporting line, lying in the inward halfplane when based on the left and in its appropriately reversed halfplane when based on the right. If a>b then z<1 implies A(z)>B(z), so A(λ)<B(λ), hence λ>1.

Let μ=(1−r²)/(ab)>λ. For all four far radii 1, the upper left and right corner directions turn away from the original spoke by x=A(λ)−A(z), x′=B(λ)−B(z), respectively. The lower left and right turn by y′=A(μ)−A(λ), y=B(μ)−B(λ). These follow by projection in the same side frames, changing near radius s→r for the lower corner and t→s for the upper one. At either unit spoke the upper and lower far arrows, expressed from left to right, turn in the same angular direction: the upper tips go above XY, and the lower ones below UV when the arrow is reversed. Equivalently setting the original unit arrow to e(0) gives transformed vectors e(x),e(y) both on the same angular side, so the opposite active corner squared separation is
F(x,y)=|e(x)+e(y)−e(0)|²=1+8sin(x/2)sin(y/2)cos((x−y)/2).
Thus the two squared diameters to be equated are F(x,y) and F(x′,y′).

Vary μ upward from λ. Both F's start at 1. Put u=[A(z)+A(λ)]/2=[B(z)+B(λ)]/2 and θ=A(λ)+B(λ). As sin A(λ)−sin A(z)=(λ−z)b/2, one has sin(x/2)=(λ−z)b/(4cos u). Differentiate F in its second argument and then use dy/dμ=a/(2cos B(μ)). The resulting derivative equals the strictly positive constant (λ−z)ab/(2cos u) times
cos(θ−u)+tan B(μ) sin(θ−u).
The other derivative has the identical expression with tan A(μ). Here θ−u=B(λ)+x/2 is strictly between 0 and π. Thus for a>b and μ≥λ>1 the first derivative is strictly greater, since B(μ)>A(μ). The two D values could not be equal at μ>λ. Reflect if a<b. Hence the all-far profile requires a=b. On this equality slice, set c=1 throughout the preceding exact rank/geometry tests. The independent reduced replay visits 34,565 boxes, maximum depth 24, zero unresolved.
