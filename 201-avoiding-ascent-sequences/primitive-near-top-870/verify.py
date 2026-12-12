#!/usr/bin/env python3
"""Independent finite audits of the exact near-top primitive coefficient."""
from collections import Counter, defaultdict
from math import comb

def cat(n):
    return comb(2*n,n)//(n+1)

def det(n):
    return cat(n)*cat(n+2)-cat(n+1)**2

def marked(max_n):
    # Stores a pair (number of walks, total number of permitted marks).
    # b is whether the previous block's downward decrement was zero.
    table={(0,0,True):(1,0)}
    out=[]
    for n in range(max_n+1):
        pairs=[table.get((0,0,b),(0,0)) for b in (False,True)]
        a,u=(sum(x) for x in zip(*pairs))
        assert a==det(n)
        out.append((a,u))
        if n==max_n:break
        nxt=defaultdict(lambda:(0,0))
        for (A,S,prev_zero),(v,m) in table.items():
            for j in range(S+2):
                for d in range(A+j+1):
                    k=(A+j-d,S+1-j,d==0)
                    s,t=nxt[k]
                    nxt[k]=(s+v,t+m+v*(prev_zero and j>0))
        table=nxt
    return out

def word_statistics(w):
    E=H=L=K=0
    olds=0
    for i in range(1,len(w)+1):
        v=w[:i]
        M=max(v)
        f=set()
        for h,x in enumerate(v):
            for y in v[h+1:]:
                if y<x:f.update(range(y+1,x))
        a=sum(x not in f for x in range(M))
        if i>1:
            x,y=v[-2:]
            m=max(v[:-1])
            assert x!=y
            if x<y:K+=1
            elif x==m:
                H+=1
                E+=olds-a
            else:
                L+=1
                E+=olds-a-1
        olds=a
    return K,H,L,E,M,olds

def literal(kmax):
    detail=Counter()
    tops=Counter()
    below=Counter()
    w=[0]
    def go(k):
        n=len(w)
        if k and n==3*k:tops[k]+=1
        if k and n==3*k-1:
            below[k]+=1
            K,H,L,E,M,a=word_statistics(w)
            assert K==k and a+L+E==M
            assert n==1+K+H+L
            d=(k-H,k-M,a-1,E)
            assert sum(d)==1 and min(d)>=0
            detail[k,d.index(1)]+=1
        if n==3*kmax:return
        for v in range(k+2):
            if v==w[-1]:continue
            new=k+(v>w[-1])
            if new>kmax:continue
            if any(w[j]<v<w[i] for i in range(n) for j in range(i+1,n)):continue
            w.append(v)
            go(new)
            w.pop()
    go(0)
    return tops,below,detail

def all_state_counts(kmax):
    current={(0,0,1,True):1}
    tops=Counter()
    below=Counter()
    for l in range(1,3*kmax+1):
        after=Counter()
        for (k,a,s,high),b in current.items():
            if k and l==3*k:tops[k]+=b
            if k and l==3*k-1:below[k]+=b
            for i in range(1,a+1-(not high)):
                after[k,i,s,False]+=b
            if k==kmax:continue
            if not high:after[k+1,a,s+1,True]+=b
            for j in range(1,s+1):after[k+1,a+j,s+1-j,True]+=b
        current=after
    return tops,below

def main():
    kmax,nliteral=16,5
    pairs=marked(kmax-1)
    top,near=all_state_counts(kmax)
    lt,ln,cases=literal(nliteral)
    for k,(a,u) in enumerate(pairs,1):
        assert top[k]==a
        b=1 if k==1 else (k+1)*a+u
        assert near[k]==b
        if k<=nliteral:
            assert lt[k]==a and ln[k]==b
            expected=(1,0,0,0) if k==1 else (u,a,a,(k-1)*a)
            assert tuple(cases[k,c] for c in range(4))==expected
        print(k,a,u,b)
    print("Literal words through five ascents, with all four defect classes; independent state enumeration and marked-walk DP through sixteen ascents.")

if __name__=='__main__':
    if not __debug__:raise RuntimeError("Run without optimization")
    main()
