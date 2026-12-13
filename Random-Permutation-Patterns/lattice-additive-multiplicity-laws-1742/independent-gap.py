"""An independent exact spacing check. Q counts direct substitutions for a target;
P is its conditional chance of at least one substitution. No imported checker."""
from fractions import Fraction as F
from math import factorial
from itertools import permutations
from collections import Counter

if not __debug__: raise SystemExit("enable assertions")

total=0
for k in range(1,9):
    H=HH=P=PP=Q=QQ=0
    for a in permutations(range(k)):
        total+=1
        h=sum(abs(x-y)==1 for x,y in zip(a,a[1:]))
        H+=h; HH+=h*h
        tab=Counter((i+dx,x+dy) for i,x in enumerate(a) for dx in range(2) for dy in range(2))
        assert len(tab)==4*k-h
        assert sum(tab.values())==4*k and max(tab.values())<=2
        # Exact second-moment numerator by row and column aggregations.
        def num(mult):
            row=[0]*(k+1); col=[0]*(k+1); z=diag=0
            for (x,y),w in tab.items():
                if not mult: w=1
                z+=w; diag+=w*w; row[x]+=w; col[y]+=w
            return z*z+diag+sum(w*w for w in row+col)
        q2=num(True); p2=num(False)
        assert q2==16*k*k+36*k-16+2*h
        assert p2==(4*k-h)**2+36*k-16-15*h
        Q+=4*k; P+=4*k-h; QQ+=q2; PP+=p2
    D=factorial(k)
    h=F(2*(k-1),k)
    hh=h+(F(4*(k-2)**2,k*(k-1)) if k>=2 else 0)
    assert H==D*h and HH==D*hh
    assert F(Q-P,D)==h and F(P,D)==4*k-h
    assert F(QQ,D)==36*k+k*(k-1)*(4+F(2,k))**2
    assert F(PP,D)==16*k*k-(8*k+15)*h+hh+36*k-16
    print("k",k,"E P",F(P,D*(k+1)**2),"E P^2",F(PP,D*((k+1)*(k+2))**2))
print("permutations",total,"PASS")

