# Independent audit: hierarchy of active Pollard levels

**Date:** 2026-12-17. **Verdict:** PASS, internal mathematical review of
version 2, SHA-256
`8e076b9f96145709909a0bc7cd0723edfada86e0decf6565214a0f720603b69d`.
This is not external peer review, a novelty finding or formal verification.

## Inputs and strict periods

I read the cited immutable manuscripts [Pair], [Sharp] and [Tight] and
checked the use of their respective §7/Theorem 2, §2 and definition
(1)–(2). The all-threshold theorem is a prior input to this review;
this is not a new audit of its full induction.

In the finite proper-output case the third coordinate is a maximizing
response, hence exactly its completion. Dividing degrees by \(h\)
and outside-pair totals by \(h^2\) gives the normalized tight pair.
Full output gives the singleton quotient directly. For arbitrary
abelian groups each filled coset meets its summand, so the indicated
finite difference sets contain all shifts with nonzero overlap.
Injectivity on each difference set and the corresponding filled
support preserves the counts and membership tests; a shift with
zero overlap has degree at least \(M+h\). A period of either filled
summand stabilizes the output cut, hence both input periods are exact.

The half-symmetric-difference formula gives a change at most the
total edit count. On the period the completed shift loss is zero,
and outside it both tagged losses are positive multiples of \(h\).
Since \(e\le h-2\), the two ranges are separated even at the strict
threshold \(h\). Therefore the periods nest in order of cardinality,
not necessarily in order of the active thresholds.

## Lower bounds and equality

Consecutive completions differ on at least one whole smaller coset
in each coordinate. This proves (5), in particular \(h_2\ge6\).
If \(h_d<2^{d+1}\), then \(h_2<8\); divisibility and (5) force
\(h_2=6\), \(h_1=2\), and any later index at least three already
exceeds the budget. This argument also covers \(d=2\) directly.

In that chain (5) forces exactly one order-two flip on each side in
the first step. At a subsequent step the distance between completions
is less than \(3h_i\), hence again one \(H_i\)-coset per coordinate.
Missing the old exceptional coset would give at least
\(4h_i/3+2h_i/3=2h_i\) new errors, impossible. Thus the exceptional
cosets nest, giving \(h_i/3\) errors per side. Equality at the top
requires a single full coset per completed input and only deletions;
centering the first flip separately on each side and reversing all
flips gives precisely (4).

Conversely for the shell example, each majority fill has the claimed
exact period by the unique partial next coset; the initial case uses
a singleton coset or its complement in a quotient of order three.
The symmetry \(P=-P\) makes the representation loss equal the shift
loss. At \(t_i\) the internal move sum is \(2h_i^2/9\) for \(i\ge2\),
giving \(D_{t_i}=h_i^2/36\), and the bottom level gives 1. The
size bound excludes further distinct periods. Only the subgroup
chain was used, not cyclicity of the ambient group.

## All windows and multiplicity

Deleting holes removes at most \(M\rho\) outside pairs. Each added
tagged outlier is counted only with surviving model points of the
other summand, giving disjoint contributions at least
\(M+h-\rho\) each. This proves \(W\ge0\). The strict inequalities
in (8) place every actual count strictly on its prescribed side of
\(t\), including at the integer endpoints, and guarantee
\(t<\min(a,b)\). Expanding the truncated sum gives exactly
\((u-\ell)(h-\rho-u)-W\), a symmetric concave quadratic. The outside
test is constant on each pair of cosets. At an active level, the
remainder is nonzero, so the stated floor rule and strict occupancy
cut recover the model. Distinct input completions at a fixed period
among nonempty windows are at binary tagged distance one, which
precludes a third. In the stated order-five times infinite-cyclic
example the truncated totals at 1 and 3 are 10 and 25; the defects
are \(11-10=1\) and \(27-25=2\), as required.

## Supplemental finite check

I also enumerated the 54,676 ordered pairs of subsets each containing
zero in the ten abelian group types of orders 2 through 8. Direct
convolution found 41,273 active pair-thresholds. For each I compared
the shift sublevel with the actual stabilizer, reconstructed the
occupancy completion and checked the window defect identity. I also
checked nesting, both hierarchy bounds, the shell test at size-sum
equality and the two-completion upper bound. No counterexample arose.
The following Python 3.10+ check is supplementary only.

```python
from itertools import product
for ns in [(2,),(3,),(4,),(2,2),(5,),(6,),(7,),(8,),(2,4),(2,2,2)]:
 g=list(product(*map(range,ns))); n=len(g)
 plus=[[g.index(tuple((x+y)%m for x,y,m in zip(a,b,ns))) for b in g] for a in g]
 full=(1<<n)-1; ss=list(range(1,full+1,2)); elems={s:[i for i in range(n) if 1<<i&s] for s in range(full+1)}
 shift=[[sum(1<<plus[z][x] for x in elems[s]) for z in range(n)] for s in range(full+1)]
 def stab(s):
  return sum(1<<x for x in range(n) if s==shift[s][x])
 total=ac=eq=multi=0
 for A in ss:
  a=A.bit_count()
  for B in ss:
   b=B.bit_count(); r=[0]*n
   for x in elems[A]:
    for y in elems[B]:r[plus[x][y]]+=1
   delta=[(shift[A][z]&~A).bit_count()+(shift[B][z]&~B).bit_count() for z in range(n)]
   Hs={};total+=1
   for t in range(1,min(a,b)+1):
    D=t*(a+b-t)-sum(min(t,c) for c in r)
    if D<=0:continue
    ac+=1; X=sum(1<<i for i,c in enumerate(r) if c>=t); assert X
    H=stab(X);h=H.bit_count();u=t%h;M=t-u
    assert H==sum(1<<x for x,d in enumerate(delta) if d<h)
    U,V=[sum(1<<z for z in range(n) if (shift[H][z]&s).bit_count()>u) for s in [A,B]]
    assert stab(U)==stab(V)==H
    ell=(A&~U).bit_count()+(B&~V).bit_count()
    rho=(U&~A).bit_count()+(V&~B).bit_count()
    W=sum(r[i] for i in elems[full^X])-(M+ell)*(M+h-rho)
    assert ell<u<h-rho and W>=0 and D==(u-ell)*(h-rho-u)-W
    Hs.setdefault(H,set()).add((U,V))
   d=len(Hs);assert all(len(z)<=2 for z in Hs.values())
   multi+=any(len(z)==2 for z in Hs.values())
   if d>=2:
    chain=sorted(Hs,key=int.bit_count)
    assert all(x&y==x for x,y in zip(chain,chain[1:]))
    assert chain[-1].bit_count()>=3*2**(d-1) and a+b>=2**(d+1)
    if a+b==2**(d+1):
     eq+=1;P=0
     for H in chain:P^=H
     assert A in shift[P] and B in shift[P]
 print(ns,total,ac,eq,multi)
```
