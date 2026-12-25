import itertools as it
from collections import Counter
from math import lcm,prod
import sympy as S
X=S.Symbol('X')
cases=[((3,),{(-1,):1,(1,):1}),((5,),{(-2,):3,(2,):3,(-1,):-2,(1,):-2}),((3,4),{(1,1):2,(-1,-1):2,(0,2):-3,(0,-2):-3}),((4,3),{(1,-1):3,(-1,1):3,(2,0):-2,(-2,0):-2}),((2,3,3),{(1,-1,1):2,(-1,1,-1):2,(0,0,2):-1,(0,0,-2):-1}),((2,4,3),{(1,0,-1):3,(-1,0,1):3,(0,3,0):-2,(0,-3,0):-2})]
num=0
for m,a in cases:
    pts=list(it.product(*(range(k) for k in m))); L=lcm(*m); N=len(pts)
    phi=S.Poly(S.cyclotomic_poly(L,X),X); dg=phi.degree()
    rem=[]
    for j in range(L):
        p=S.Poly(X**j,X).rem(phi); rem.append(tuple(p.nth(i) for i in range(dg)))
    def phase(u,v): return sum(i*j*(L//k) for i,j,k in zip(u,v,m))%L
    def val(c): return tuple(sum(w*rem[j%L][i] for j,w in c.items()) for i in range(dg))
    for alpha,beta in it.product(pts,repeat=2):
        lhs=Counter();rhs=Counter()
        for u,v in it.product(pts,repeat=2):
            s=tuple(j-i for i,j in zip(u,v))
            if s in a:lhs[(phase(alpha,u)+phase(beta,v))%L]+=a[s]
        kap=tuple((i+j)%k for i,j,k in zip(alpha,beta,m))
        for s,w in a.items():
            choices=[]; wt=w
            for i,k in enumerate(kap):
                if k==0: wt*=m[i]-abs(s[i]);choices.append([0])
                else:
                    wt*=-1
                    choices.append(list(range(-s[i],0)) if s[i]>0 else list(range(0,-s[i])))
            for v in it.product(*choices):
                rhs[(phase(beta,s)+phase(kap,v))%L]+=wt
        assert val(lhs)==val(rhs), (m,alpha,beta)
        num+=1
    frob=sum(a.get(tuple(j-i for i,j in zip(u,v)),0)**2 for u,v in it.product(pts,repeat=2))
    assert frob==sum(w*w*prod(max(0,k-abs(t)) for k,t in zip(m,s)) for s,w in a.items())
print('Exact cyclotomic identities:',num,'coefficient pairs; exact pair count:',len(cases),'boxes')
