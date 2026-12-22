# Full finite double-star gain reduced to one degree-boundary scalar inequality
Dec22. New structural reduction based on finite endpoint pair proof 1935. This does not yet close all finite p, but removes the entire interior scalar pair domain in one derivative identity. If the remaining one-dimensional boundary inequality (B) below holds for every a,b,p,y, full ZWW for finite double-stars follows. No claim of proof of (B) yet.

Let n=a+b, α=1/(n+1), r=q^(1/n), c=r^(n+1), h=1−c, f_c(v)=1−c+cv, tmax(c)=(1−c)/(c^α−c)=1/ρ_m(p).
Define J_c(v)=1−c+c v^(n+1)−f_c(v)^(n+1), D(t,s)=(t^a−s^a)(t^b−s^b), and
 H_c(t,s)=J_c(t)/t+J_c(s)/s−c D(t,s)+c^α D(f_c(t),f_c(s)).
As prior double-star energy formula, H_c≥0 for all admissible 0<t,s≤tmax(c) suffices for exact gain (regular equality via strictness and zero-row deficit). Endpoint pair function H_0^end of 1935 has J0(v)=1−(n+1)v^n+n v^(n+1).

Fix t,s>0 and put K(c)=H_c/c, F=f_c(t),G=f_c(s).
Exact derivative identity:
 −c² K'(c) =
 c^α H_0^end(F,G)
 + J0(F)[1/t−c^α/F]
 + J0(G)[1/s−c^α/G].
Derivation: K=A+B+(1−c)(1/t+1/s)/c−(F^(n+1)/t+G^(n+1)/s)/c+c^(α−1)D(F,G), with A=t^a s^b,B=t^b s^a. Differentiate c²K'. Scalar parts give −J0(F)/t−J0(G)/s. Also c d/dc D(F,G)=n D(F,G)−[a(F^{a−1}−G^{a−1})(F^b−G^b)+b(F^{b−1}−G^{b−1})(F^a−G^a)]. The coefficient n+α−1=n²/(n+1)=nρ0 (ρ0=n/(n+1)), exactly the endpoint pair coefficient.

Whenever t,s in current admissible domain, f_c(v)−c^α v≥0 and
 f_c(v)≤f_c(tmax)=(1-c)/(1-c^{n/(n+1)}) ≤ (n+1)/n
 (by comparing power sums in r). Thus 1935 proves −K'≥0, strictly unless t=s=1. The admissible threshold tmax(c) is strictly decreasing in c, from ∞ at c→0 to (n+1)/n at c→1: equivalently in r, tmax=(1-r^{n+1})/[r(1-r^n)]=1+1/[r(1+r+...+r^{n−1})]. If max(t,s)≤(n+1)/n, integrate to c=1 where K(1)=0; H_c>0 unless t=s=1. Otherwise integrate to unique c*≥c such that max(t,s)=tmax(c*); then H_c≥(c/c*)H_{c*} with strict inequality if c<c*. Hence only degree boundary t=tmax(c), s≤t remains.

At this boundary actual first degree x=ρt=1, write y=ρs∈(0,1], z=p+qy. The (unscaled) pair criterion simplifies exactly to
 (Λ_m(p)-h_p(1))/1+(Λ_m(p)-h_p(y))/y -D(1,y)+D(1,z)
 = (1+1/y)[Λ_m(p)-B_{a,b,p}(y)]
where h_p(y)=z^m-y^m and
 (B)  B_{a,b,p}(y)=[y(z^a−y^a+z^b−y^b)+p(1-y)z^n]/(1+y).
Thus proving B≤Λ for all finite a,b,p and y would settle full finite double-star theorem. The p0 limit of (B) follows from 1935; equal-size finite p not automatically solved. At y=0 use continuous B=p^m≤Λ. Extensive numerical grid (72 million mixed pairs in broad q range) found no negative H beyond cancellation noise, but not proof.

One useful bound for future boundary proof: for u=−log y>0, θ=−log z/u, weighted continuous scalar maxima L(θ). Logistic mixed-scalar lemma can be sharpened to
 [2y/(1+y)] L(θ) ≤ L(q)·[2 tanh(u/2)/u].
Proof: r(u)=average logistic s(t)=q e^-t/(p+q e^-t); derivative log L(r)≤ [r−s(u)]/[u r(1−r)]. Since v(t)=s(t)(1−s(t)) has log derivative ≤1, weighted t-mean on [0,u] under v is ≤t-mean under e^t (monotone likelihood ratio), namely u[e^u/(e^u−1)−1/u]. Also mean v≤r(1-r). Therefore derivative ≤ e^u/(e^u−1)−1/u = derivative log[(e^u−1)/u]. Integrate and multiply 2/(e^u+1). This bounds the two cross terms in B, but not sufficient alone with the last term p tanh(u/2) z^n; relaxation slightly exceeds Λ near y≈ρ and small p. At those y the exponent sum a+b=n prevents both cross powers being at their continuous maxima, suggesting a sharper joint estimate. No claim that unresolved boundary is solved.
## Additional candidate route (not proved): constant-completed-degree path
Instead of keeping t,s fixed as c increases, keep F=f_c(t), G=f_c(s) fixed. Then c'≥c implies t(c')=1+(F−1)/c', s(c')=1+(G−1)/c' remain admissible up to c'=1: maximum permitted completed value f_c(tmax)=1+r^n/(1+...+r^{n−1}) increases with c, and degrees positive since G>1−c. Put z=1/c, t=1+(F−1)z, s=1+(G−1)z. Exact K formula:
 K(z)=t^a s^b+t^b s^a−2−z F(F^n−1)/t−z G(G^n−1)/s+z^{1−α}D(F,G).
Derivative:
 K'(z)=(F−1)[a t^{a−1}s^b+b t^{b−1}s^a]+(G−1)[b t^a s^{b−1}+a t^b s^{a−1}]
       − F(F^n−1)/t²−G(G^n−1)/s²+ρ0 z^{−α}D(F,G).
At z=1 exactly H_endpoint(F,G)>0 unless both1. Broad numerical derivative grid found K'(z)≥0 throughout mixed admissible domain (no certified proof). If proved, this path bypasses degree-boundary entirely and establishes all finite double-star positive p. K'' is not uniformly nonnegative (n=2,a=1,c≈.03957,t≈2.696,s=.775), so simple convexity unavailable. Comparing to endpoint at t,s via convexity of v(v^n−1) gives lower bound H_endpoint(t,s)/z + ρ0[z^(−α)D(F,G)−D(t,s)/z], not sufficient since t may exceed endpoint cap and second term negative. Preserve as next attack, don't claim result.
**Correction to constant-F path (negative result):** Wider small-c search disproves its monotonic derivative. Take n=3,a=2,b=1,r=1/100,c=r^4=10^-8, t=tmax(c)=(1−c)/(r−c), s=1/10, F=1-c+ct,G=1-c+cs. All parameters rational and z^-α=r. The displayed K'(z) is approximately −6.76705·10^-5 (term from A'+B'≈−7.03702·10^-5, scalar positive≈2.69970·10^-6, remaining D negligible). Thus the constant-F path cannot prove all-p positivity; the earlier fixed-t,s derivative identity and boundary reduction remain correct. Numerical derivative grid missed this far-endpoint regime. Do not pursue constant-F monotonicity.