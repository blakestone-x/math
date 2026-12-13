"""Exact independent diagnostics for the no-cut matching transfer (1968).
The examples test the support lemma and extreme-rank count; they need
not satisfy the additional richness hypotheses of the application.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import defaultdict

def uv(t):
    return ((1-t*t)/(1+t*t), 2*t/(1+t*t))
def mul(u,v):return u[0]*v[0]-u[1]*v[1],u[0]*v[1]+u[1]*v[0]
def times(r,u):return r*u[0],r*u[1]
def sub(u,v):return u[0]-v[0],u[1]-v[1]
def dist(u,v):
    x,y=sub(u,v);return x*x+y*y
def det(x,y,z):
    a,b=sub(y,x);c,d=sub(z,x);return a*d-b*c

R=F(5001,10000);D=2*R
blocks=triples=pairs=0
for g in range(1,14):
    h=[uv(F(j,g)) for j in range(g)]
    dirs=h+[times(-1,z) for z in h]
    A=[times(R,z) for z in dirs]
    B=[[sub(a,mul(z,uv(F(t,600)))) for t in range(-3,4)] for a,z in zip(A,dirs)]
    points=A+sum(B,[])
    assert len(set(points))==len(points)
    for i,j in combinations(range(2*g),2):
        assert dist(A[i],A[j])==D*D if j-i==g else dist(A[i],A[j])<1
    for i,L in enumerate(B):
        for X in L:
            for j,Y in enumerate(A):
                assert dist(X,Y)==1 if i==j else dist(X,Y)<1
    mixed={}
    for (i,x,X),(j,y,Y) in combinations([(i,x,X) for i,L in enumerate(B) for x,X in enumerate(L)],2):
        d=dist(X,Y)
        assert 0<d<1
        mixed[(i,x,j,y)]=d
    rank={d:j for j,d in enumerate(sorted(set(mixed.values()),reverse=True),1)}
    sizes=defaultdict(int)
    for (i,x,j,y),d in mixed.items():
        assert min(x,6-x)<rank[d] and min(y,6-y)<rank[d]
        sizes[d]+=1
        pairs+=1
    for d,t in sizes.items():assert t<=2*rank[d]*(2*g)**2
    # A longest permissible block starts at each ray. All shorter blocks
    # inherit every strict cyclic orientation and triple comparison.
    B2=B+B
    for i in range(2*g):
        block=sum(B2[i:i+g],[])
        blocks+=g
        # Precompute squared chords, then check every triple exactly.
        DD={(j,k):dist(x,block[k]) for j,x in enumerate(block) for k in range(j+1,len(block))}
        for j,k,l in combinations(range(len(block)),3):
            assert DD[j,l]>max(DD[j,k],DD[k,l])
            triples+=1
        assert all(det(x,y,z)>0 for x,y,z in zip(block,block[1:]+block[:1],block[2:]+block[:2]))
print('blocks',blocks,'triple comparisons',triples,'rank tests',pairs)
for factor in (256,255):
    # Compare from the weakest admissible population bound including +1.
    n=2048 if factor==256 else 2048*256
    u=F(factor*n,512)-F(5*n,4096)+F(1,2)
    L=F(129*n,256)
    margin=57*u-56*L-150
    assert margin>0
    print(factor,'lower slack',margin)
for nu in range(1,256):
    for w in range(2*nu,5*nu):
        assert 2048*nu*(5*w-1)>=10*w*w and 5*w*w<2**23
print('PASS')
