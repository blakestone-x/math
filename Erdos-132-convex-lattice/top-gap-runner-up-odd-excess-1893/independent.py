#!/usr/bin/env python3
"""Independent finite checks of the twisted half-word mechanism and angle accounting.
Integer arithmetic only. Python 3.9+. No analytic or unbounded conclusion by enumeration.
"""
from collections import Counter
from itertools import product
from math import gcd

def swap(w):
    return ''.join({'B':'B','X':'Y','Y':'X'}[c] for c in w)

def edge(i,j):
    return (min(i,j),max(i,j))

def graph(w):
    d=len(w)
    a=d+w.count('B')
    i,j=0,d-w.count('Y')
    path=[]
    ww=w+swap(w)
    for c in ww:
        path.append((i%a,j%a))
        i+=c!='Y'
        j+=c!='X'
    assert all(path[k+d]==path[k][::-1] for k in range(d))
    assert i==a and j==d-w.count('Y')+a
    D={edge(*p) for p in path}
    assert len(D)==d and all(i!=j for i,j in D)
    U=[]
    for k,c in enumerate(w):
        i,j=path[k]
        if c=='B':
            p,q=path[k+1]
            U.extend((edge(i,q),edge(p,j)))
        elif ww[k:k+2]=='XY':
            U.append(edge(i,path[k+2][1]))
        elif ww[k:k+2]=='YX':
            U.append(edge(path[k+2][0],j))
    assert len(set(U))==len(U) and all(i!=j for i,j in U)
    assert not D.intersection(U)
    return D,set(U)

def regular(k,r):
    return {edge(i,(i+r)%k) for i in range(k)}

def remove(edges,x):
    return {edge(i-(i>x),j-(j>x)) for i,j in edges if x not in (i,j)}

def alt(d,repeat=-1,first='X'):
    s=first
    for i in range(1,d):
        s+=s[-1] if i==repeat else swap(s[-1])
    return s

def tilted_words():
    counts=Counter()
    for k in range(5,42,2):
        h=k+2
        # The odd diameter step is coprime; three times the star step
        # gives the next chord up to reversal.
        assert gcd((h+1)//2,h)==1
        assert (3*((h+1)//2))%h==h-(h-3)//2
        D0=regular(k,(k-1)//2)
        U0=regular(k,(k-3)//2)
        D1=regular(h,(h-1)//2)
        U1=regular(h,(h-3)//2)
        models={(frozenset(remove(D1,i)),frozenset(remove(U1,i))) for i in range(h)}
        for c in 'XY':
            assert graph(alt(k,first=c))==(D0,U0)
            counts['cycle']+=1
            for r in range(k+1):
                word=alt(k+1,r,c)
                D,U=graph(word)
                degree=Counter(t for e in D for t in e)
                leaf,=[i for i,d in degree.items() if d==1]
                assert len(U)==k and sum(leaf in e for e in U)==2
                assert remove(D,leaf)==D0
                assert len(remove(U,leaf))==k-2 and remove(U,leaf)<U0
                counts['one repetition']+=1
            word='B'+alt(k-1,first=c)
            ww=word+swap(word)
            for start in range(k):
                D,U=graph(ww[start:start+k])
                assert (frozenset(D),frozenset(U)) in models
                counts['one B']+=1
    return dict(counts)

def positive(a,b):
    # a+b*sqrt(2)>0
    if b==0: return a>0
    if b>0: return a>=0 or 2*b*b>a*a
    return a>0 and a*a>2*b*b

def budget():
    # Directly evaluate sum of run costs, without using the stated
    # 2s+v+Cs+C formula.  Classify each admissible lambda.
    counts=Counter()
    for d in range(3,11):
        for word in map(''.join,product('XYB',repeat=d)):
            s=word.count('B')
            ww=word+swap(word)
            u=sum(ww[i:i+2] in ('XX','YY') for i in range(d))
            v=sum(ww[i:i+2] in ('XY','YX') for i in range(d))
            if not s:
                assert v%2==1
                continue
            cut=word.index('B')
            runs=[]
            prev='B'
            for c in ww[cut+1:cut+d+1]:
                if c=='B':
                    prev=c
                    continue
                if c==prev or prev=='B': runs.append(0)
                runs[-1]+=1
                prev=c
            assert sum(r-1 for r in runs)==v
            a,b=0,2*s
            for r in runs:
                if r%2==0: a+=r
                elif r>=3:
                    a+=r-3
                    b+=2
            for lam in range(4,2*s+v-u+1):
                if lam%2==0:
                    assert not positive(lam-4-a,4-b)
                    counts['even']+=1
                elif s==1 and v==lam-2:
                    assert u==0 and d==lam and runs==[lam-1]
                    counts['path']+=1
                else:
                    assert not positive(lam+2-a,-b)
                    counts['odd nonpath']+=1
    return dict(counts)

if __name__=='__main__':
    print('odd sizes 5..41, all twists:',tilted_words())
    print('half-periods 3..10, integral excess tests:',budget())
    print('Finite symbolic diagnostics only: PASS')
