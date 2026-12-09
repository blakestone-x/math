# Symbolic checks for the five-deficit C5 dimension reduction.
import itertools
from collections import Counter
import sympy as s
x,y,t=s.symbols("x y t")
P,Q=1+x+y,x*y+x+y
z=-P-t
A=Q/(x*y)
f=t*t+P*t+P/A
assert s.cancel((1+1/x+1/y+1/t+1/z)*t*(P+t)/A)==s.cancel(f)
assert s.expand(f.subs(t,z)-f)==0
assert s.cancel(s.rem(t*z,f,t)-P*x*y/Q)==0
D=s.factor(s.discriminant(f,t))
assert s.cancel(D-P*(P*Q-4*x*y)/Q)==0
assert Q.subs(x,-1-y).expand()!=0 and (P*Q-4*x*y).subs(x,-1-y).expand()!=0
rows=[(a,b) for a in range(3) for b in range(3-a)]
counts=Counter()
for A in itertools.product(rows,repeat=3):
    rank=s.Matrix(A).rank()
    nonzero=[u for u in A if any(u)]
    if rank==0:
        typ="rank0"
    elif rank==2:
        typ="rank2"
    elif any(all(u) for u in nonzero):
        assert set(nonzero)=={(1,1)}
        typ="rank1 mixed"
    else:
        assert len({next(i for i,k in enumerate(u) if k) for u in nonzero})==1
        typ="rank1 one column"
    counts[typ]+=1
assert counts==Counter({"rank2":156,"rank1 one column":52,"rank1 mixed":7,"rank0":1})
print("closure, conjugation, product and discriminant identities PASS")
print("novel column row types", rows)
print(sorted(counts.items()))
