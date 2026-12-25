import itertools as it
from collections import Counter
from math import prod,lcm
import sympy as S
x=S.Symbol('x')
checks=0
for mod in [(2,), (3,), (4,), (5,), (6,), (8,), (2,2),(2,3),(2,4),(3,3),(2,2,2),(2,6),(3,4),(2,2,3)]:
    pts=list(it.product(*(range(m) for m in mod))); n=len(pts); L=lcm(*mod)
    phi=S.Poly(S.cyclotomic_poly(L,x),x); deg=phi.degree()
    rem=[]
    for j in range(L):
        p=S.Poly(x**j,x).rem(phi); rem.append(tuple(int(p.nth(i)) for i in range(deg)))
    def val(c): return tuple(sum(w*rem[j%L][i] for j,w in c.items()) for i in range(deg))
    def ex(a,b): return sum(u*v*(L//m) for u,v,m in zip(a,b,mod))%L
    def zero2(a): return all(2*u%m==0 for u,m in zip(a,mod))
    for a,b in it.product(pts,repeat=2):
        c,p=Counter(),Counter()
        for u,v in it.combinations(pts,2):
            e,f=ex(a,u)+ex(b,v),ex(a,v)+ex(b,u)
            c[0]+=2;c[(e-f)%L]+=1;c[(f-e)%L]+=1
            p[(2*e)%L]+=1;p[(2*f)%L]+=1;p[(e+f)%L]+=2
        ev=n*n*(1+int(a==b))-2*n
        ep=n*n*(int(zero2(a) and zero2(b))+int(all((u+v)%m==0 for u,v,m in zip(a,b,mod))))-2*n*int(all(2*(u+v)%m==0 for u,v,m in zip(a,b,mod)))
        assert val(c)==val({0:ev}), (mod,a,b,c,ev)
        assert val(p)==val({0:ep}), (mod,a,b,p,ep)
        checks+=1
print('exact characteristic covariance pairs',checks)
balsteps=graphs=0
for n in range(2,7):
    edges=list(it.combinations(range(n),2)); counts=Counter()
    for mask in range(1<<len(edges)):
        d=[0]*n
        for k,(i,j) in enumerate(edges):
            if (mask>>k)&1:d[i]+=1;d[j]+=1
        counts[tuple(d)]+=1;graphs+=1
    for d,num in counts.items():
        for i,j in it.permutations(range(n),2):
            if d[i]>=d[j]+2:
                e=list(d);e[i]-=1;e[j]+=1
                assert counts[tuple(e)]>=num
                balsteps+=1
    for d in range(n):
        if n*d%2==0:
            assert counts[(d,)*n]>=max(c for e,c in counts.items() if sum(e)==n*d)
print('exact graphs',graphs,'degree-balancing steps',balsteps)
