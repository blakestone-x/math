# Exact first differing face index refinement of 0148

Primary proof source: Ferroni-Schroeter-Fixed-Rank-Three-Simple-Face-Prefix-Review-0148.tex. Parent requested no delay of main proof; this is an optional exact sharpening.

In the notation of 0148, with total n fixed, let d_j(m)=[t^j]D_m(t). It has degree at most j+3 in m, as counted there. The leading coefficient is nonzero for every j. At j=0 only removed vertices contribute, hence d_0=binom(m,3), leading 1/6. For j≥1, only removed a=2 tuples or added a=1 tuples can contribute to degree j+3.

Removed a=2: p+q=j+1, p≥1; every such pair is allowed because j≥1. Its leading coefficient is (-1)^q/(2 p! q!). Summing p=1..j+1 and using the binomial identity ∑_{q=0}^{j+1} (-1)^q binom(j+1,q)=0 gives (-1)^j/(2(j+1)!).

Added a=1: p+q=j+2, p,q≥2. Leading coefficient is (-1)^q/(p!q!), subtracted from removed count. When j=1 no allowed pair and this sum vanishes. For j≥2, set s=j+2≥4; summing full p+q=s and deleting p=0,1 and q=0,1 (disjoint omissions) gives (1+(-1)^s)(s-1)/s!, i.e. (1+(-1)^j)(j+1)/(j+2)!. This formula also holds for j=1 (zero).

Therefore for odd j≥1 the leading coefficient of d_j is -1/(2(j+1)!), and for even j≥2 it is -(3j+2)/(2(j+2)!). In particular its degree is exactly j+3.

For the explicit 0148 finite-difference construction, L=c+2, signed d_k=(-1)^k binom(c+3,k), sizes A+k. The signed sums of powers vanish through c+2, while the signed sum of degree c+3 is (-1)^{c+3}(c+3)! (the (c+3)rd difference of monic degree c+3). Thus for distinct parameters ℓ,ℓ', the difference of the face numbers at index c equals minus (ℓ-ℓ') times the nonzero leading coefficient of d_c times (-1)^{c+3}(c+3)!, by F_M=F_Δ−∑D_m. Consequently their first distinguishing index is EXACTLY c, without relying on the middle-degree expansion at t=-1.

This is a strengthening, not needed to establish 0148. The original arbitrary tail agreement remains valid. For c≥1, the absolute f_c difference per unit ℓ is:

- odd c: (c+3)(c+2)/2;
- even c: (3c+2)(c+3)/2.

Examples c=1:6; c=2:20; c=3:15; c=4:49; these integer constants follow directly from factorial cancellation. Sign determined by parity and order parameters.

Independent audit requested before addon publication.
