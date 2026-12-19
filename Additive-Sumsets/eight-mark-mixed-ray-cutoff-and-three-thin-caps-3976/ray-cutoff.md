# Effective cutoff of mixed-ray sums for eight marks

December 19, 2026. Independently internally audited. Local and shell consequence, not an unconditional arithmetic mean theorem. It uses the existing weighted-ray descent in 3922, 3940, 3942, 3946, 3957 and 3963.

At exact order ell|b and common numerator width U'=C U ell/b, a nonaxis rank-one prefix generator (a,y), y>0, has multiplicity t bounded by L_W=min(U'/|a|,W/y) at physical width W. The existing weighted estimate (3922, exceptional ray charges) gives
sum_{gen,h} gcd(y,b) 1_{L_W >= T} <<_eps b^eps U' W / T²
for T>=1. Directly, ranges 0<|a|<=U'/T and 0<y<=W/T; for fixed f=gcd(a,ell), f|y and at most f units h per generator. To see the gcd weight explicitly, put A=U'/T, B=W/T and fix f. Each qualifying a is a nonzero multiple of f (O(A/f) choices); weights over positive multiples y of f are at most sum_{d|b} phi(d) floor(B/lcm(f,d)) ≤ B tau(b), since phi(d)/lcm(f,d)≤1. Multiplying by f possible units and summing f|ell yields O(A B tau(b) tau(ell)), with no additive 1 from any positive-multiple count. This is the same weighted divisor argument used in 3922. Crucially the tail vanishes for T>min(U',W) by nonzero integer a,y. Dyadic summation yields for any fixed s>2:
sum gcd(y,b) L_W^s <<_eps b^eps U' W min(U',W)^(s−2).
Alternatively the refined moment bound follows by using T=1 and the elementary tail integration formula. Exact-order losses are only improvements when U' is replaced by O(U).

In the unrestricted local cap descent for k ray marks, fixing t_k as local upper endpoint and summing the product of k−1 local caps costs O_eps(t_k^(k+eps)) (for k=3,4,5 use 3897/3919/3957 respectively). The congruence solve for the last ray exponent costs at most O(gcd(t_k,b)gcd(y,b)) by the O(b) height box. Summing gcd(t_k,b) against t_k^k gives O_eps(b^eps L_W^(k+1)), since sum_{t<=L} gcd(t,b)<=L tau(b). The untouched rank-two outer marks remain neutral O(b) per factor of count times cap. Hence the normalized ray charge improves from W U^k/b^k to
U W min(U,W)^(k−1)/b^k
up to divisor and logarithmic losses.

For k=3 or 4 the existing restricted local results (3922, 3940 and 3942) replace the local product cost by O_eps(t_k^(k−1+eps) L_Z), where Z is the restricted effective width W_max(2,j) for greatest fat pivot position j (take Z=W if j=k, and use constant-comparability in dyadic edge bins). For k=3 the proof uses the two-free bound when q2 <= t3/2 and its unrestricted bound otherwise by dyadic comparability; for k=4 use the extended nested cap theorem removing the top-gap restriction. Thus the weighted local sum is O_eps(gcd(y,b) L_Z L_W^k b^eps). On every occupied generator shell t_k y>W/2 and t_k<=L_W; therefore L_Z <= Z/y <= (2Z/W)L_W, including the case where L_Z is controlled by U'/|a|. The refined normalized charge becomes
U Z min(U,W)^(k−1)/b^k.

Here is the exponent check for d=6, with v=log_b U<=5/6 (harmless o(1) omitted), w=log_b W, z=log_b Z. The exception threshold of the existing weighted shell model is v + sum_{i=2}^k w_max(i,j) <= k−1−xi, so v+w+(k−2)z <= k−1−xi. The charge exponent obeys
E = v+z+(k−1)min(v,w)−k
 <= v+(k−1−v−w−xi)/(k−2)+(k−1)min(v,w)−k.
The bound is piecewise linear as a function of w, with positive slope for w<v and negative slope for w>v, so lies below its value at w=v. Thus E <= (k−2/(k−2))v +(k−1−xi)/(k−2)−k. At v=5/6 this is −1/6−xi for k=3, and −xi/2 for k=4. This closes all k=3 and k=4 ray exception exponent tests in that model (after choosing epsilon smaller than the fixed savings), including high and lower pivots, rather than only the highest-pivot examples. The proof introduces no new local cap assumption for k<=4. For k=5 a restricted four-free sum O(n^4 E) for q2<=E would yield the same method with exponent at most −1/18−xi/3; that local restriction is not established here. For k=5 high pivot all padded widths equal W and the refined unrestricted cap already works; all lower-pivot cases do not automatically follow. General d=6 fixed-gap/coverage must be checked separately before claiming full eight-mark convergence.
