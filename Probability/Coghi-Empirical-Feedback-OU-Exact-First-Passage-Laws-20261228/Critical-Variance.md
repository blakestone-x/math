# Closed form offset variance and exact critical moment threshold

Mandatory arithmetic enhancement to critical 14412B candidate. Its v=∫g(u)^2du is exactly π²/8−1/2, hence γ=1/(2v)=4/(π²−4)≈0.6815. No new stochastic assumptions.

Tonelli on g(u)=∫_0∞e^-ut/(1+t)^2dt gives v=∫_0∞dr/r ∫_0^r [(1+t)(1+r−t)]^-2dt. For a=1+t,b=1+r−t,A=a+b=r+2, 1/(a²b²)=(a^-2+b^-2)/A²+2(a^-1+b^-1)/A³. Integrate t: inner=2r/[(r+1)(r+2)^2]+4log(r+1)/(r+2)^3. Set w=r+1, split v=I+J. I=∫_1∞2/[w(w+1)^2]dw=2log2−1 by partial fractions. For J use
4/[(w−1)(w+1)^3]=(1/2)/(w−1)−(1/2)/(w+1)−1/(w+1)^2−2/(w+1)^3.
The first paired log integral is ∫_1∞ log w/(w²−1)dw=∫_0^1 (−log x)/(1−x²)dx=Σ_{j≥0}(2j+1)^−2=π²/8. The remaining negative terms by integration by parts integrate to −∫_1∞1/[w(w+1)]dw=−log2 and −∫_1∞1/[w(w+1)^2]dw=−log2+1/2. Total v=π²/8−1/2. Each integral converges, termwise expansion nonnegative. This exact closed form replaces only lower-bound/numerical characterization of γ, all proof unchanged.