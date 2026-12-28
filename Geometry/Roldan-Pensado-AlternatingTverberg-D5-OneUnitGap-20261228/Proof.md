# Alternating Tverberg in dimension five: rational 44-point counterexample, one-unit gap for every r≥6 and tolerance t

Candidate December 28, 2026. Source Edgardo Roldán-Pensado, *Alternating Tverberg partitions with tolerance*, arXiv:2612.40327v1 https://arxiv.org/html/2612.40327v1 (Dec23), Theorem4 and §5 line302 gives 41≤c_0(5,6)≤46, exact unknown; c_t(5,r) between r(t+7)−1 and r(t+8)−2 for r≥6. Direct source and indexed literature review confirms no exact 45/46 threshold or 44-point witness in WRS, Diderot, Hexagon, scoped Infinilux repository, Cinna Davis site or topical indexed searches. Cinna/Infinilux Dec26–27 solved general order O(dr) Question3 (Cinna later C=6); not claimed here, our independent Cauchy proof was stopped as duplicate. Their Q3 theorem does not settle d=5 exact values. Author's verifier https://github.com/edyrol/alternating-tverberg explicitly distinguishes SAT 45-row sign array from actual point realization. This candidate is an exact geometric counterexample with 44 points, not merely sign array. 

## Theorem (candidate)

For every integer r≥6 and t≥0,
  r(t+8)−3 ≤ c_t(5,r) ≤ r(t+8)−2.
The lower bound holds even restricting all points to the moment curve. In particular 45≤c_0(5,6)≤46. Thus only a single integer gap remains in dimension five for every r≥6 and t. Upper bound is source Theorem4, only lower is new. No full resolution yet.

## Exact rational lower certificate for r=6

Let the six polynomials F_j(u) have coefficient rows (in basis 1,u,u²,u³,u⁴,u⁵):
```
1656, -6865, -12796, 7994, 6956, -2165
2697, -10042, -26218, 1600, 14541, 2698
12134, -66543, -15376, 76534, 938, -16923
-25578, -8813, 73796, 24714, -25906, -5865
-14990, 76662, 48620, -66360, -18454, 8754
24081, 15601, -68026, -44482, 21925, 13501
```
Every column sums to zero. The table gives a rational parameter numerator 1000u, assigned colors in order, and signs of all six polynomials at u:
```
-4786   1234   ++++--
-1938   56123  +++-++
-1346   45612  ++-+++
-1040   345    --+++-
 -640   61234  ++++-+
  181   56123  +++-++
  635   456    ---+++
 1302   12345  +++++-
 1676   61234  ++++-+
 3626   561    ++--++
 4128   2      -+--++
```
Concatenated colors are exactly 1,2,...,6 repeated cyclically to length 44. Exact minimum assigned value is 37529867445038377/1000000000000000>37 over all 44 constraints. Each row is strictly positive in all assigned colors, and at multiple rows exactly five polynomials are positive. An explicit executable exact checker below independently establishes these facts.

Choose 44 distinct increasing real parameters sufficiently close to the corresponding table rows, preserving their group order. Continuity and strict positivity allow this perturbation. Their moment-curve points gamma(u)=(u,u²,...,u⁵) are order-type homogeneous by Vandermonde determinant positivity. F_j is restriction of affine functional f_j on R⁵; on all points of the jth alternating color, f_j is strictly positive. Therefore f_j>0 on that color's convex hull. But Σ_j f_j≡0; a common point would imply 0>0. Hence 44 points can fail and c_0(5,6)≥45.

### Tolerance
At u=1302/1000, colors 1 through 5 are strictly positive, color6 negative. Insert 6t extra distinct parameters at a gap arbitrarily close to this u, ordered consecutively. Because the number inserted is a multiple of6, all original assigned colors remain unchanged; the inserted parameters contain exactly t of every color. Delete t inserted points of color6, leaving all remaining points strictly positive for their corresponding affine functionals. Thus 44+6t points can fail tolerance t, establishing c_t(5,6)≥45+6t.

### Extending to all r≥6
Let q=t+8 and s=3. For m=6, 44+6t=q m−s−1. Among positions 1 through qr−s−1, the number with residues in the last six colors r−5,...,r (residue0 represented by r) is precisely 6q−4 =44+6t: there are q−1 complete r-blocks plus a last block of r−4 positions, containing exactly 2 of these six colors. Insert the established ordered moment-curve example into precisely those positions, with new points inserted in the other positions by arbitrary increasing moment parameters between, before or after the prescribed ones. These last-six color classes reproduce the counterexample, including deleted t specified points. Hence intersection of all r color hulls fails after deletion, and c_t(5,r)≥qr−3. This is exactly source Lemma1 lower-bound insertion (which is valid for any explicit counterexample size; no equality of c_t(5,6) needed). Source Theorem4 gives upper qr−2 for all r≥6, hence the stated one-unit gap. Equivalently replicate its exact 46-row UNSAT upper bound for r=6 plus tolerance block removal, then Helly on any six colors (each holds at least q m−2 total points for n=qr−2).

## Exact replay (standard-library Python)
```python
from fractions import Fraction as Q
P=[
[1656,-6865,-12796,7994,6956,-2165],
[2697,-10042,-26218,1600,14541,2698],
[12134,-66543,-15376,76534,938,-16923],
[-25578,-8813,73796,24714,-25906,-5865],
[-14990,76662,48620,-66360,-18454,8754],
[24081,15601,-68026,-44482,21925,13501]]
U=[-4786,-1938,-1346,-1040,-640,181,635,1302,1676,3626,4128]
G=['1234','56123','45612','345','61234','56123','456','12345','61234','561','2']
S=['++++--','+++-++','++-+++','--+++-','++++-+','+++-++','---+++','+++++-','++++-+','++--++','-+--++']
assert all(sum(row[j] for row in P)==0 for j in range(6))
assert U==sorted(set(U))
assert ''.join(G)==''.join(str(i%6+1) for i in range(44))
values=[]
for n,g,s in zip(U,G,S):
    u=Q(n,1000)
    v=[sum(a*u**k for k,a in enumerate(row)) for row in P]
    assert ''.join('+' if z>0 else '-' if z<0 else '0' for z in v)==s
    values.extend(v[int(c)-1] for c in g)
assert min(values)==Q(37529867445038377,1000000000000000)>37
assert S[7]=='+++++-'
print('exact 44-point witness; all assigned signs strict, 5-positive row')
```

Discovery method: randomized rationalizable LP feasibility on grouped colors and angle parameters θ, expressed in stable trig basis cos θ,sin θ,cos 3θ,sin 3θ,cos 5θ,sin 5θ. Each basis corresponds to degree≤5 polynomial after multiplying by (1+u²)^(5/2) with u=tan θ. A 44-point grouping found at margin 0.00464; integer rounding of coefficients and rational rounding of u followed by exact Fraction check (not relying on floating margin) gave certificate above. Source 45-row SAT array still not actual realization. Pursuit of 45-point actual counterexample ongoing separately; no claim that 45 is impossible. Priority provisional and independent cold audits passed.