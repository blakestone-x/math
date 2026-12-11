from collections import Counter
from math import isqrt
from sympy import QQ,sqrt
K=QQ.algebraic_field(sqrt(2),sqrt(3))
F=K.from_sympy
z=(F((sqrt(6)+sqrt(2))/4),F((sqrt(6)-sqrt(2))/4))
def cm(a,b):
    return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
E=[(K.one,K.zero)]
for j in range(1,24):E.append(cm(E[-1],z))
def dE(a,b):
    return (a[0]-b[0])**2+(a[1]-b[1])**2
p=1009
N=12
assert all(p%q for q in range(2,isqrt(p)+1)) and (p-1)%24==0
t=next(x for x in range(2,p) if pow(x,24,p)==1 and pow(x,12,p)!=1 and pow(x,8,p)!=1)
I=pow(t,6,p)
def P(k):
    a,b=pow(t,k%24,p),pow(t,(-k)%24,p)
    return ((a+b)*pow(2,-1,p)%p,(a-b)*pow(2*I,-1,p)%p)
def d2(A,B):return sum((a-b)**2 for a,b in zip(A,B))%p
pal={ (2-2*P(2*i)[0])%p for i in range(1,7)}
G=[P(2*i)for i in range(12)]
old_exact={ (2-2*P(2*i)[0])%p:K(2)-K(2)*E[2*i][0] for i in range(1,7)}
assert set(old_exact)==pal and len(set(old_exact.values()))==6
Gexact=[E[2*i]for i in range(12)]
def red(c):
    alpha=(2*P(3)[0]+2*P(2)[0])%p
    y=0
    for a in c.to_list():
        y=(y*alpha+int(a.numerator)*pow(int(a.denominator),-1,p))%p
    return y
assert all(tuple(map(red,e))==P(i)for i,e in enumerate(E))
assert all(red(v)==k for k,v in old_exact.items())
for miss in range(1,7):
    C=[i for i in range(12) if i not in (0,miss)]
    V={};LIFTS={};Ntested=0
    for j in range(12):
        x,y=P(j);U=[2*P(2*i-j)[0]%p for i in C]
        for a,i in enumerate(C):
            for b,k in enumerate(C[:a]):
                if U[a]==U[b]:continue
                inv=pow((U[b]-U[a])%p,-1,p)
                for s in pal:
                    for v in pal:
                        r=(s-v)*inv%p
                        if (1+r*r-r*U[a])%p!=s:continue
                        Q=(r*x%p,r*y%p)
                        L=[d2(Q,G[i])for i in C]
                        old=tuple(i for i,l in zip(C,L)if l in pal)
                        if len(old)<4:continue
                        F=set(L)-pal
                        if len(F)>3:continue
                        Ntested+=1
                        ua=K(2)*E[(2*i-j)%24][0]
                        ub=K(2)*E[(2*k-j)%24][0]
                        rho=(old_exact[s]-old_exact[v])/(ub-ua)
                        q=(rho*E[j][0],rho*E[j][1])
                        assert tuple(map(red,q))==Q
                        if dE(q,Gexact[i])!=old_exact[s]:continue
                        LIFTS.setdefault(Q,set()).add(q)
                        if Q not in [G[ii]for ii in C]:
                            V[Q]=(F,old,j,r)
    assert all(len(ss)==1 for ss in LIFTS.values())
    assert all(LIFTS.get(G[i],{Gexact[i]})=={Gexact[i]}for i in C)
    W=sorted(V)
    adj=[set()for _ in W]
    for i,A in enumerate(W):
        for j,B in enumerate(W[:i]):
            F=(V[A][0]|V[B][0]|{d2(A,B)})-pal
            if len(F)<=3:adj[i].add(j);adj[j].add(i)
    best=[0,0]
    def f(C,P,M,mode):
        best[mode]=max(best[mode],len(C))
        for i in sorted(P):
            P.remove(i)
            E=M
            if mode:
                E=M|V[W[i]][0]|({d2(W[i],W[j])for j in C}-pal)
                if len(E)>3:continue
            f(C+[i],P&adj[i],E,mode)
    for mode in [0,1]:f([],set(range(len(W))),set(),mode)
    assert best==[7,7]
    print(miss,Ntested,len(LIFTS),len(W),best)
    if miss==1:
        exact=[next(iter(LIFTS[q])) for q in W]
        OLD=set(old_exact.values())
        NEW=[{dE(q,Gexact[i])for i in C}-OLD for q in exact]
        def witness(chosen,rem,palette):
            if len(chosen)==7:return chosen
            for i in sorted(rem):
                rem.remove(i)
                more=palette|NEW[i]|({dE(exact[i],exact[j])for j in chosen}-OLD)
                if len(more)<=3:
                    S=witness(chosen+[i],rem&adj[i],more)
                    if S is not None:return S
        chosen=witness([],set(range(len(W))),set())
        assert chosen is not None
        points=[Gexact[i]for i in C]+[exact[i]for i in chosen]
        assert len(set(points))==17
        assert len({dE(a,b)for i,a in enumerate(points) for b in points[:i]})<=9
        print('exact sharp witness',[(str(K.to_sympy(a)),str(K.to_sympy(b))) for a,b in points[10:]])
print('PASS all six ten-of-dodecagon patterns have at most seventeen points; sharp.')
