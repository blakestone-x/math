"""Exact rational checks of dyadic separator and conditional surrogate."""
from fractions import Fraction as F
from random import Random
from itertools import combinations
R=Random(8825)
def build(X,I,N,h,E):
    types={}
    for v in I:types.setdefault(frozenset(N[v]),[]).append(v)
    conflicts=set(E)
    J=[]
    for ns,vs in types.items():
        if len(ns)<h:conflicts.update(tuple(sorted(e)) for e in combinations(ns,2))
        else:J+=vs
    return conflicts,J
def solve(X,I,N,h,E):
    C,J=build(X,I,N,h,E); x=len(X)
    a=max(1,(len(C)+x-1)//x)
    b=max(1,(sum(len(N[v]) for v in J)+x-1)//x)
    j0=1
    while a*F(1,2**j0)>F(1,4):j0+=1
    L=16*b
    def prob(p,t,s):
        if t>=2:return F(1)
        if t==1:return 1-(1-p)**s
        if s==0:return F(0)
        return 1-(1-p)**s-s*p*(1-p)**(s-1)
    def value(p,yes,no):
        rem=set(X)-yes-no
        out=len(yes)+p*len(rem)
        for u,v in C:
            if u in no or v in no:continue
            out-=p**((u in rem)+(v in rem))
        for v in J:out-=prob(p,len(N[v]&yes),len(N[v]&rem))
        return out
    p=max((F(1,2**j) for j in range(j0,j0+L)),key=lambda p:value(p,set(),set()))
    yes=set();no=set();initial=value(p,yes,no)
    assert initial>=F(x,2**(j0+L))
    for v in X:
        cur=value(p,yes,no)
        z0=value(p,yes,no|{v});z1=value(p,yes|{v},no)
        assert (1-p)*z0+p*z1==cur
        if z1>=z0:yes.add(v)
        else:no.add(v)
        assert value(p,yes,no)>=cur
    Z={v for v in J if len(N[v]&yes)>=2}
    Y=set(yes)
    for u,v in sorted(C):
        if u in Y and v in Y:Y.remove(v)
    assert len(Y)-len(Z)>=initial
    assert all(not (u in Y and v in Y) for u,v in E)
    assert all(len(N[v]&Y)<=1 for v in I if v not in Z)
    return len(C),len(J),len(Y)-len(Z)
checks=0;cf=0;hi=0;gain=0
for x in range(1,11):
    X=list(range(x))
    for z in range(50):
        I=list(range(x,x+R.randrange(0,12)))
        N={v:{u for u in X if R.randrange(3)==0} for v in I}
        E={e for e in combinations(X,2) if R.randrange(3)==0}
        c,h,g=solve(X,I,N,R.randrange(2,6),E)
        cf+=c;hi+=h;gain+=g;checks+=1
print({'graphs':checks,'conflict_pairs':cf,'high_outsiders':hi,'sum_separator_savings':gain,'status':'all exact'})
