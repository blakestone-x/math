from itertools import combinations_with_replacement, combinations
from random import Random
from collections import Counter

rng=Random(20261223)

def coeffs(k,b):
    if not k:
        yield ()
    else:
        for x in range(-b,b+1):
            for t in coeffs(k-1,b-abs(x)):
                yield (x,)+t

def params(coins,A,q):
    D=2*q+2
    M=D*(q*max(coins)+A)+2*q+1
    ell=[M+D*a for a in coins]
    s=1+q*(M-1)+D*A
    m=2*(s+q*max(ell)+q+2)+1
    return D,M,ell,s,m

def lenmod(n,k):
    return min(k%n,(-k)%n)

def path_witness(m,ell_list,s):
    P=list(range(m))
    for ell in ell_list:
        x=P[-1]-ell
        i=P.index(x)
        assert P[i+1]==x+1
        P=P[:i+1]+P[i+1:][::-1]
    assert P[-1]==m-s and len(set(P))==m
    C=Counter(lenmod(m,P[i+1]-P[i]) for i in range(m-1))
    assert C==Counter({1:m-1-len(ell_list),**dict(Counter(ell_list))})
    return P

def lift(m,P,ell,s,q):
    n=2*m; Y=q+1; X=2*q+2; K=m*X+Y+q
    def even(r): return r if r%2==0 else m-r
    def odd(r): return r if r%2 else m-r
    cost={m:0, even(1):X, odd(s):X+Y}
    cost.update({even(t):X+1 for t in ell})
    T=[]; u=0
    for i in range(m):
        assert u%m==P[i]
        T.extend((u,(u+m)%n)); u=(u+m)%n
        delta=(P[(i+1)%m]-P[i])%m
        r=min(delta,m-delta)
        a=odd(r) if i==m-1 else even(r)
        step=a if a%m==delta else -a
        u=(u+step)%n
    assert u==0 and len(T)==n and len(set(T))==n
    actual=[lenmod(n,T[(i+1)%n]-T[i]) for i in range(n)]
    assert sum(cost[r] for r in actual)==K and actual.count(m)==m
    H=K+1
    assert sum(cost[r]+H for r in actual)==K+n*H

digit_checks=0
for k in range(1,6):
    R=k+1
    for _ in range(6):
        w=[rng.randint(1,12) for i in range(k)]
        T=rng.randrange(sum(w)+1)
        coins=[R**i+flag*R**k*w[i] for i in range(k) for flag in (0,1)]
        A=sum(R**i for i in range(k))+R**k*T
        truth=any(sum(w[i] for i in comb)==T for j in range(k+1) for comb in combinations(range(k),j))
        sol=[z for z in combinations_with_replacement(range(2*k),k) if sum(coins[i] for i in z)==A]
        assert bool(sol)==truth
        for z in sol: assert len(set(i//2 for i in z))==k
        digit_checks+=1

coin_checks=0; coefficient_checks=0; lifts=0
for q in range(1,5):
    for _ in range(36):
        coins=sorted(rng.sample(range(1,12),rng.randint(2,5)))
        A=rng.randrange(q*max(coins)+2)
        D,M,ell,s,m=params(coins,A,q)
        sols=[z for z in combinations_with_replacement(range(len(coins)),q) if sum(coins[i] for i in z)==A]
        rel=[]
        for c in coeffs(len(coins),q):
            coefficient_checks+=1
            v=(-s-sum(ci*a for ci,a in zip(c,ell)))%m
            candidates=[u for u in (v,v-m) if abs(u)<=q+1]
            if candidates:
                assert all(ci<=0 for ci in c) and sum(c)==-q
                assert -sum(ci*a for ci,a in zip(c,coins))==A
                rel.append(c)
        assert bool(rel)==bool(sols)
        if sols:
            P=path_witness(m,[ell[i] for i in sols[0]],s)
            lift(m,P,ell,s,q); lifts+=1
        coin_checks+=1
print(f"PASS {digit_checks} digit-reduction instances, {coin_checks} coin instances, {coefficient_checks} signed coefficient vectors, {lifts} explicit full tour and metric lifts")
