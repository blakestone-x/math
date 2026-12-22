"""Independent exact transition bracket examples for Conjecture 6.2.
The theorem proves no skips for all r. This checker is illustrative, not proof by census.
All comparisons are integer polynomial evaluations at dyadic probabilities.
"""
from math import comb, prod
from functools import lru_cache
import json

@lru_cache(None)
def W(n,k):
    if n==0:return (1,) if k==0 else ()
    if not 1<=k<=n:return ()
    out=[0]*(comb(n,2)+1)
    for j in range(1,n-k+2):
        c=comb(n-1,j-1);d=comb(j,2)
        for i,v in enumerate(W(n-j,k-1)):
            out[i+d]+=c*v
    while out and not out[-1]:out.pop()
    return tuple(out)

def falling(s,k):return prod(range(s-k+1,s+1))
def diff(r,s):
    D=[0]*(comb(r,2)+1)
    for k in range(1,r):
        c=falling(s,k)*(s-1)**r-falling(s-1,k)*s**r
        for j,v in enumerate(W(r,k)):D[j]+=c*v
    while D and D[-1]==0:D.pop()
    return D

def eval_scaled(poly,u,d):
    # d^degree * poly(u/d), exact
    scale=1;acc=poly[-1]
    for c in reversed(poly[:-1]):
        scale*=d;acc=acc*u+c*scale
    return acc

def bracket(poly,D):
    a,b=1,D
    assert eval_scaled(poly,a,D)>0 and eval_scaled(poly,b,D)<0
    while b-a>1:
        m=(a+b)//2;f=eval_scaled(poly,m,D)
        if f>0:a=m
        elif f<0:b=m
        else:
            assert eval_scaled(poly,m-1,D)>0 and eval_scaled(poly,m+1,D)<0
            return m-1,m+1
    return a,b

D=2**40
allr={}
for r in range(3,17):
    a=r-1;b=2 if r==3 else ((r-2)*(3*r+1)+5)//6
    rows=[]
    for s in range(b,a,-1):
        P=diff(r,s);lo,hi=bracket(P,D)
        assert eval_scaled(P,lo,D)>0 and eval_scaled(P,hi,D)<0
        if rows:assert rows[-1]['upper_num']<lo
        rows.append({'from':s,'to':s-1,'lower_num':lo,'upper_num':hi,'denominator':D})
    allr[r]=rows
print('PASS',sum(map(len,allr.values())),'strictly separated adjacent root brackets, r=3..16; exact rational comparisons')
for item in allr[8]:print(item['from'],item['to'],f"{(item['lower_num']+item['upper_num'])/2/D:.8f}")
with open('exact-transition-examples.json','w') as f:json.dump(allr,f,indent=2)

