"""Exact arithmetic diagnostics for the new outer estimator, not the ERS classifier."""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import ceil, factorial
import random

rng = random.Random(20261230)
graphs=seeds=transitions=finals=searches=0
for n in range(3,8):
    vs=list(range(n))
    pairs=list(combinations(vs,2))
    for trial in range(55):
        p=rng.random()
        edges={e for e in pairs if rng.random()<p}
        nbr={v:{u for u in vs if tuple(sorted((u,v))) in edges} for v in vs}
        m=len(edges)
        if m==0: continue
        alive=set(vs); b=0
        while alive:
            v=min(alive,key=lambda x:len(nbr[x]&alive))
            b=max(b,len(nbr[v]&alive)); alive.remove(v)
        for k in range(3,min(5,n)+1):
            O={t:[q for C in combinations(vs,t)
                  if all(e in edges for e in combinations(C,2))
                  for q in permutations(C)] for t in range(2,k+1)}
            assigned=[]
            for C in combinations(vs,k):
                if all(e in edges for e in combinations(C,2)) and rng.randrange(3):
                    assigned.append(tuple(rng.sample(C,k)))
            w={t:{U:sum(Q[:t]==U for Q in assigned) for U in O[t]} for t in O}
            T=len(O[k])//factorial(k); A=len(assigned)
            assert T<=m*b**(k-2)
            graphs+=1
            for t in range(2,k+1):
                assert sum(w[t].values())==A
                assert sum(min(len(nbr[v]) for v in U) for U in O[t])<=2*m*factorial(t)*b**(t-1)
            h=max(1,T+1); L=7
            tau={t:max(1,max(w[t].values(),default=0)) for t in O}
            s=ceil(F(2*m*tau[2]*L,h)); scale=F(2*m,s)
            vals=list(w[2].values())
            mean=F(sum(vals),2*m)
            var=F(sum(x*x for x in vals),2*m)-mean**2
            assert scale*s*mean==A
            assert scale**2*s*var<=F(h*A,L)
            seeds+=1
            for t in range(2,k):
                if not O[t]: continue
                for _ in range(8):
                    copies=rng.choices(O[t],k=rng.randint(1,7))
                    scale=F(rng.randint(1,15),rng.randint(1,13))
                    vals=[]; N=0
                    for U in copies:
                        v=min(U,key=lambda x:(len(nbr[x]),x))
                        for z in nbr[v]:
                            Q=U+(z,)
                            valid=Q in w[t+1]
                            vals.append(w[t+1].get(Q,0))
                            N+=int(valid)
                    D=len(vals)
                    assert D>0
                    size=ceil(L*scale*D*tau[t+1]/h)
                    next_scale=scale*D/size
                    W=scale*sum(w[t][U] for U in copies)
                    mean=F(sum(vals),D)
                    var=F(sum(x*x for x in vals),D)-mean**2
                    assert next_scale*size*mean==W
                    assert next_scale**2*size*var<=F(h,L)*W
                    transitions+=1
                    if t==k-1:
                        assert F(size*N,D)<=1+L*scale*N/h
                        finals+=1

for T in range(1,513):
    for eta in [F(1,100),F(1,1000),F(1,16)]:
        first=1
        while first<T: first*=2
        h=first
        while h>T/4:
            low=T-eta*F(T+h,4)-eta*max(T,h)
            high=T+eta*max(T,h)
            if h<=T:
                assert low>F(h,2)
                assert h>F(T,4)
            if T/2<=h<=4*T:
                assert low>=(1-6*eta)*T and high<=(1+4*eta)*T
            h//=2
            if h<1: break
        h=first*8
        assert h>4*T and T+eta*h<F(h,2)
        searches+=1
print('PASS graph/k instances:',graphs)
print('PASS exact seed expectations/variance bounds:',seeds)
print('PASS exact conditional transitions:',transitions)
print('PASS final sample ceiling bounds:',finals)
print('PASS dyadic search interval bounds:',searches)

