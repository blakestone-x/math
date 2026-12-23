from profiles import alltypes
from collections import Counter
from links import components,keep
from pathlib import Path
T=1<<75
S=1<<144
HINGE=(1<<56)-(1<<44)
def decode(t):
    return t<<18 if t<=HINGE else (HINGE<<18)+(t-HINGE)
def triples(n,W):
    with open(f'profiles{n}.txt') as data:
        for i,w in enumerate(W):
            assert list(map(int,next(data).split()))==[len(w)]+[a for z in w for a in z]
        assert not data.read()
    with open(f'tri{n}.txt') as data:
        for s in data:
            a,b,c,l,h=map(int,s.split())
            i,j,k=sorted([a,b,c])
            lo,hi=decode(l),decode(h)
            assert 0<=i<j<k<len(W) and 0<=lo<hi<=T//2
            yield i,j,k,lo,hi
def profile_counts(r,W):
    def kind(t):
        k={W[x][-1][1] for x in t[:3]}
        if len(k)==1:return 'equal'
        if 0 in k:return 'run'
        if len(k)==2:return 'twin'
        return 'high' if 100*t[3]>=49*T else 'far'
    return Counter(map(kind,r))

