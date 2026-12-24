from itertools import product, combinations
from fractions import Fraction
V=[(0,0),(1,0),(0,1)]
for L in range(1,7):
    P=4**L
    A=[]
    for C in product(range(3),repeat=L):
        X=sum(3*4**(L-i-1)*V[k][0] for i,k in enumerate(C))
        Y=sum(3*4**(L-i-1)*V[k][1] for i,k in enumerate(C))
        for u,v in V: A.append((X+u,Y+v,C[0]))
    vals=set(); pairs=0
    for (x,y,i),(u,v,j) in combinations(A,2):
        if i==j:continue
        a,b=x-u,y-v
        vals.add(a*a+a*b+b*b);pairs+=1
    assert min(vals)==P*P//4
    assert max(vals)==P*P
    assert 9*P*P//16 in vals
    sv=sorted(vals)
    # Adjacent squared distances have ratio <4 because 9/16 interior witness.
    assert max(Fraction(b,a) for a,b in zip(sv,sv[1:])) < 4
    print(f"L={L} sites={len(A)} cross_pairs={pairs} distinct_sq={len(vals)} min_sq=1/4 interior_sq=9/16 max_sq=1 internal_gap_ratio_sq_max={float(max(Fraction(b,a) for a,b in zip(sv,sv[1:]))):.7f}")
