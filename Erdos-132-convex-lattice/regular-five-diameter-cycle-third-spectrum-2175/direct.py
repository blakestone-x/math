"""Independent scratch diagnostics only: floating coordinates do not prove geometry."""
from math import pi, cos, sqrt, sin
from cmath import exp
from collections import defaultdict
from itertools import combinations
a=pi/5
D,s=2*sin(2*a),2*sin(a)
A=[exp(2j*a*k) for k in range(5)]
def site(L,t,k=0):
    r=sqrt(L*L-sin(t)**2)-cos(t)
    return -A[k]*exp(1j*t)*r
def next_s(t):
    return sorted([abs(x-site(s,t)) for x in A])[-2]
def all10(t):
    return [site(s,t*z,k) for z in (-1,1) for k in range(5)]
P=sorted(abs(site(s,a)-x) for x in A)[2]
N=next_s(0)
lo=.5+.5*N
hi=next_s(a/2)
assert .78<P<1<lo<N<hi<s<D
alpha=[site(s,a,k) for k in range(5)]
zero=[site(s,0,k) for k in range(5)]
masks=defaultdict(set)
maxima=defaultdict(int)
configs=pairs=cases=0
def replay(j,b,i,kind,level,S,hits):
    global configs,pairs
    assert len(S)==j+b+i and j>i
    counts=[0,0,0]
    for x,y in combinations(A+S,2):
        z=abs(x-y)
        assert z>1e-9
        for p,L in enumerate((D,s,level)):
            if abs(z-L)<1e-9:
                counts[p]+=1
                break
        else:
            assert z<level-1e-9
        pairs+=1
    assert counts==[5,5+2*j+b,hits]
    maxima[len(S)]=max(hits,maxima[len(S)])
    masks[j,b,i,kind].add(hits)
    configs+=1
for f in list(range(1,24))+[73]:
    for i in range(5):
        for j in range(i+1,6):
            b=f-i-j
            if b<0: continue
            cases+=1
            if not i+b:
                replay(j,b,i,'P',P,alpha[:j],2*j)
            if not b and i==1:
                replay(j,b,i,'one',1,alpha[:j]+[0],5)
            for kind,d in [('low',lo),('N',N),('high',hi)]:
                if (kind=='low' and b) or (kind=='N' and b>5):
                    continue
                for n_hi in (range(min(b,10)+1) if d>N else [0]):
                    if kind=='high':
                        Y=all10(a/2)[:n_hi]+[site(s,a*(1+r)/(4+4*b)) for r in range(b-n_hi)]
                        ys=n_hi
                    else:
                        Y=zero[:b]
                        ys=2*b
                    for dual in range(i+1):
                        for mono in range(i-dual+1):
                            n=ys+2*dual+mono
                            if not n: continue
                            Z=[site(d,a,k) for k in range(dual)]
                            Z+=[site(d,a/3,k) for k in range(mono)]
                            Z+=[(d-1)*A[k]/3 for k in range(i-mono-dual)]
                            replay(j,b,i,kind,d,alpha[:j]+Y+Z,n)
            assert masks[j,b,i,'P']==({2*j} if b+i==0 else set())
            assert masks[j,b,i,'one']==({5} if not b and i==1 else set())
            assert masks[j,b,i,'low']==(set(range(1,2*i+1)) if not b else set())
            assert masks[j,b,i,'N']==(set(range(max(1,2*b),2*b+2*i+1)) if b<=5 else set())
            assert masks[j,b,i,'high']==set(range(1,min(10,b)+2*i+1))
    m=2*f if f<=5 else (f+4)//2*2 if f<=14 else min(f-1,18)
    assert maxima[f]==m
eqs=[p for p,T in masks.items() if 5+sum(p[:3]) in T]
assert eqs==[(5,0,0,'P')]
print('profiles, coordinate sets, unordered pairs:',cases,configs,pairs)
print('first 23 maxima:',*(maxima[x] for x in range(1,24)))
print('equality:',eqs,'; M(73):',maxima[73])
