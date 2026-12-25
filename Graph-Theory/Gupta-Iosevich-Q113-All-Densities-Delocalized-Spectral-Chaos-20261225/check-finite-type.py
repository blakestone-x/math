from collections import Counter
from fractions import Fraction as F
from math import lcm
from itertools import product,permutations,combinations
from random import Random
import sympy as S
X=S.Symbol('X'); rng=Random(12345)
covchecks=noisechecks=meanchecks=0
for mod in [(4,), (2,2), (5,), (6,), (2,3), (2,2,2)]:
    pts=list(product(*(range(m) for m in mod)));n=len(pts); L=lcm(*mod)
    null=pts[0]; freq=pts[1:]
    ptypes=tuple(([0,1,2]*n)[:n]); p=[F(ptypes.count(a),n) for a in range(3)]
    phi=S.Poly(S.cyclotomic_poly(L,X),X);deg=phi.degree()
    rem=[]
    for j in range(L):
        g=S.Poly(X**j,X).rem(phi);rem.append(tuple(int(g.nth(i)) for i in range(deg)))
    def val(c):return tuple(sum(v*rem[j%L][i] for j,v in c.items()) for i in range(deg))
    def ex(a,u):return sum(i*j*(L//m) for i,j,m in zip(a,u,mod))%L
    def add(*args):return tuple(sum(x)%m for m,x in zip(mod,zip(*args)))
    def neg(a):return tuple(-i%m for i,m in zip(a,mod))
    E={(a,x):ex(a,x) for a in pts for x in pts}
    assign=list(set(permutations(ptypes))) 
    for a,b in product(freq,repeat=2):
        for i,j in product(range(3),repeat=2):
            # Uncentered type indicators suffice because nontrivial sums vanish.
            cc,pp=Counter(),Counter()
            for typ in assign:
                for u,v in product(range(n),repeat=2):
                    if typ[u]==i and typ[v]==j:
                        cc[(E[a,pts[u]]-E[b,pts[v]])%L]+=1
                        pp[(E[a,pts[u]]+E[b,pts[v]])%L]+=1
            base=F(n*n,n-1)*(p[i]*int(i==j)-p[i]*p[j])*len(assign)
            assert val(cc)==val({0:base*int(a==b)})
            assert val(pp)==val({0:base*int(a==neg(b))})
            covchecks+=2
    B=[[1,2,3],[2,4,5],[3,5,6]]
    V=[[2,3,5],[3,7,11],[5,11,13]]
    for typ in rng.sample(assign,min(4,len(assign))):
        for a,b in product(freq,repeat=2):
            lhs,rhs=Counter(),Counter()
            for u,v in product(range(n),repeat=2):
                wt=B[typ[u]][typ[v]]
                # Full mean same exact factorization as product of type sums.
                lhs[(E[a,pts[u]]+E[b,pts[v]])%L]+=wt
            for i,j in product(range(3),repeat=2):
                for u in range(n):
                    for v in range(n):
                        if typ[u]==i and typ[v]==j:
                            rhs[(E[a,pts[u]]+E[b,pts[v]])%L]+=B[i][j]
            assert val(lhs)==val(rhs);meanchecks+=1
        for _ in range(200):
            a,b,c,d=(rng.choice(freq) for _ in range(4))
            for sign in (-1,1):
                # sign=-1 covariance; +1 pseudocovariance
                lhs,rhs=Counter(),Counter()
                for u,v in combinations(range(n),2):
                    e,f=E[a,pts[u]]+E[b,pts[v]], E[b,pts[u]]+E[a,pts[v]]
                    g,h=E[c,pts[u]]+E[d,pts[v]], E[d,pts[u]]+E[c,pts[v]]
                    for x,y in product((e,f),(g,h)):
                        lhs[(x+sign*y)%L]+=V[typ[u]][typ[v]]
                for u,v in product(range(n),repeat=2):
                    w=V[typ[u]][typ[v]]
                    rhs[(E[a,pts[u]]+E[b,pts[v]]+sign*(E[c,pts[u]]+E[d,pts[v]]))%L]+=w
                    rhs[(E[a,pts[u]]+E[b,pts[v]]+sign*(E[d,pts[u]]+E[c,pts[v]]))%L]+=w
                for u in range(n):
                    rhs[(E[a,pts[u]]+E[b,pts[u]]+sign*(E[c,pts[u]]+E[d,pts[u]]))%L]-=2*V[typ[u]][typ[u]]
                assert val(lhs)==val(rhs)
                noisechecks+=1
print('exact finite-population covariance and pseudocovariance identities:',covchecks)
print('exact weighted conditional noise covariance identities:',noisechecks)
print('exact finite-type mean factorizations:',meanchecks)
