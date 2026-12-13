# 1922 independent audit — PASS

general_132_persistent_2125/m6_v1:
theorem.md 5cf059360f13509a8ebb9c9ceb96dfb5e7ee0655335b43c821bc87e507c2d877
verify.py 2d3e6f09bfcd927190002cf26ec779c1b8ec9eee6bfd7f32f46c6a9ffdaaf057
replay.txt 2e38449d092c57b9327f6966183d1c32fef7667a0d038185a25000683d591c4e

Cold python3 -B verify.py matched replay.txt exactly. I audited the
following points against the indicated prior proofs.

* In §§1–2 of 1871 the size assumptions beyond m<1 occur in
  excluding w=z, in 1−m+m²+mp<1, in the lower bound on r²+r, and
  in the strict bound on |γ|. For m in [1/2,.61) the same-side
  angular separation is at most acos(−1/12), so yz²≤13m²/6<1;
  m+p<1, r≥m, and 2r cos γ≥r² while the critical upper
  bound on cos(γ−α) is strict for r<1 and the angular upper bound
  is strict for r=1. The remaining radial endpoint is valid with
  ω≤φ since α<φ and 5π/6<φ+ω<π. This closes m≥1/2.
* In the smaller range the 1910 total and exact d/m follow at the
  critical identity furnished by 1871; the uniqueness and angle
  of mixed minimum ownership use 1894 with all B supported.
  Richness forces c≥7, hence both ends of a diameter represented;
  D−2m>2Rm rules out a full regular minimum cycle. This justifies
  the path count, including isolated runs, and V≥k+a₀+1.
* The short exposing turn across a B minimum side must contain
  that side: if it traverses the complement, the projected length
  of six sides already exceeds m. The cosine lower bound .092
  exceeds m/2. Eight or more consecutive edges produce internal
  vertices six steps apart and force a normal difference ≥R, too
  large. I checked both endpoint signs against v_x=D u_i−i in
  x=0 coordinates: only the upper choice at 120 degrees survives.
  Its slot is exactly the outward triangle on the preceding virtual
  side, with radius (1+√3)m about the dodecagon center. Consecutive
  slots share an actual vertex; differences 4–8 give a mate
  separation >1; difference 3 forces the 90-degree turn and
  D≤sec(π/8), again impossible. For difference 2 the intervening
  side is actual even with two virtual slots.
* For double runs, the active short and long bases have lengths
  g,G=D−g. Their permitted cross deficit is
  gG−p=m[D−(3+2√3)m]. Distinct double runs have disjoint owners
  and cannot be opposite since 2g<D. The midpoint check confines
  K strictly below the short base line and blocks the long-base
  support junction, giving one independent loss per double run.
  Under 1867, all three jumps are double steps, with no zero-contact
  nonvertex since B is supported. A chord in an occupied jump
  excludes both bracketing support pairs from J by strict half-lens
  and strict hull order. These are disjoint from the double-run
  losses. For positive deficit ρ≥2P, hence N−n≤6−Q−3P.
* At equality and P≥2, the two different 60-degree turns force
  all three projective turns equal. The two short-base vectors
  plus the opposite displacement yield alternating g,G exactly;
  G−√3m=2m. Two facing triangle-owner neighbors at this separation
  contradict the exact two lengths below or equal to 2m. Thus
  V≤3, incompatible with the owner and run counts. P≤1 forces
  (a₀,k,V,P)=(0,5,6,1). Every d-neighbor of an owner must be an
  m-extension at one of its mixed minimum contacts by the 45-degree
  bound; no active d-pair can occur. Two such expanded lists share
  at most two vertices, only in the unique double run. The last
  sum b+2+b+11=2n+1 suffices.

This establishes the specified all-supported three-edge matching
scope; 1917 supplies four or more edges separately. The argument
does not cover arbitrary sites unsupported at both top lengths.
