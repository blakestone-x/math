"""Exact checks for critical Derrida-Retaux moment and characteristic recurrences.
Run with Python 3.10+ from any directory.  No external dependencies.
These finite tests do not prove the limiting assertions.
"""
from fractions import Fraction as Q
from collections import defaultdict
from itertools import product
from math import comb

def mul(u,v):
    out=defaultdict(int)
    for x,px in u.items():
        for y,py in v.items():
            out[x+y]+=px*py
    return out

def data(m,weights,n):
    """Input weights are positive integers for the positive states only."""
    a=m-1
    nums=dict(weights)
    nums[0]=sum((a*k-1)*m**k*w for k,w in weights.items())
    den=sum(nums.values())
    A=P=Q(1)
    for t in range(n+1):
        assert 0<nums[0]<den and sum(nums.values())==den
        p=Q(nums[0],den)
        f={x:Q(c*m**x,den) for x,c in nums.items() if x}
        H={x+t:w/A for x,w in f.items()}
        g=p+sum(f.values())
        M=[sum(x**r*w for x,w in f.items()) for r in range(4)]
        assert a*M[1]==g
        J=(M[3]+Q(m-2,a)*M[2]-g/a**2)/P
        if t==0:
            J0=J
        assert J==J0>0
        yield p,A,P,g,M,H
        if t<n:
            counts={0:1}
            for _ in range(m):
                counts=mul(counts,nums)
            nums=defaultdict(int)
            for s,c in counts.items():
                nums[max(0,s-1)]+=c
            den=den**m
            P*=g**a
            A*=p**a

def test(m,weights,n):
    a=m-1
    rows=list(data(m,weights,n))
    totals=0
    for t,((p,A,P,g,M,H),(p1,A1,P1,g1,M1,H1)) in enumerate(zip(rows,rows[1:])):
        assert m*g1==g**m+a*p**m
        assert M1[2]==g**a*M[2]-(g**m+a*p**m)/(a*m)
        assert M1[3]==g**a*M[3]+(p**m-g**m/a**2)/m
        assert P1==P*g**a and A1==A*p**a
        pred={b:w for b,w in H.items() if b>t+1}
        conv=H
        for r in range(2,m+1):
            conv=mul(conv,H)
            c=comb(m,r)*p**(m-r)*A**r/(m*A1)
            for s,w in conv.items():
                K=s-(r-1)*t
                assert K>=t+2
                pred[K]=pred.get(K,0)+c*w
        assert pred==H1
        totals+=len(H1)
    # Explicit tuples for the first two transitions, checking multiple generations jointly.
    last=2
    for K in range(last+1,max(rows[last][-1])+1):
        res=rows[0][-1].get(K,0)
        for r in range(2,m+1):
            char=set().union(*(row[-1] for row in rows[:last]))
            for tup in product(char,repeat=r):
                t,rem=divmod(sum(tup)-K,r-1)
                if rem or not 0<=t<last or min(tup)<=t: continue
                p,A,_,_,_,H=rows[t]
                term=comb(m,r)*p**(m-r)*A**r/(m*rows[t+1][1])
                for b in tup: term*=H.get(b,0)
                res+=term
        assert res==rows[last][-1].get(K,0)
    print('m',m,'positive weights',weights,'steps',n,'point equalities',totals,'passed')

if __name__=='__main__':
    for args in [(2,{2:1},5),(2,{1:13,3:4,7:1},4),(3,{1:1},4),(3,{2:5,4:1},3),(4,{1:1,2:1},3)]:
        test(*args)
