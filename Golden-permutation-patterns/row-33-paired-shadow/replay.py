#!/usr/bin/env python3
"""Replay one strict two-swap narrowing of the exact row-33 frontier."""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations
from math import comb,factorial
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
N=32
T=6_617_973_188
WIN=(20,12)
PARENT=(12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20)

def get(f):return (HERE/f).read_text()
def rows(t):return [tuple(map(int,l.split())) for l in t.splitlines()]
def candidate(c,g):
    p=PARENT[c:]+PARENT[:c]
    return p[:g]+(33,)+p[g:]

def literal_pair():
    q=candidate(6,25)
    pos={v:i for i,v in enumerate(q)}
    v=set(q)
    donor={1,14}
    receiver={3,11}
    a=v-{2,3,6,11,12,13,16,19,24,27,32}
    b=(a-donor)|receiver
    assert donor<=a and not receiver&a and 33 in a and 33 in b
    assert set(q)-b=={1,2,6,12,13,14,16,19,24,27,32}
    assert sum(1<<(x-1) for x in b)<sum(1<<(x-1) for x in a)
    def literal(S):
        out=tuple(x for x in q if x in S)
        return tuple(sum(y<x for y in out) for x in out)
    assert literal(a)==literal(b)
    # Exhaust every single lighter-label replacement, not just the
    # bounded one-swap list from the earlier certificate.
    for remove in a:
        for add in v-a:
            if add<remove:assert literal((a-{remove})|{add})!=literal(a)
    d=sorted(donor,key=pos.get)
    r=sorted(receiver,key=pos.get)
    assert (d[0]<d[1])==(r[0]<r[1])
    excluded=receiver|{z for x,y in zip(d,r) for z in v-donor
      if min(x,y)<z<max(x,y) or min(pos[x],pos[y])<pos[z]<max(pos[x],pos[y])}
    assert len(excluded|(donor-{33}))<=15 and not excluded&a
    print("Literal witness: two-swap equality, with no single-swap equality.",flush=True)

def ledger():
    ps=tuple(map(int,get('parent-caps.txt').split()))
    assert len(ps)==32
    prev={}
    for c,g,e,t in rows(get('previous-42.tsv')):
        assert (c,g) not in prev and 0<=c<N and 0<=g<=N and e==(c+g)%N and t>=T
        prev[c,g]=t
    assert len(prev)==42 and prev[WIN]==T
    out={}
    for c,g,p,*h in rows(get('tail-k15.txt')):
        k=c,g
        assert k not in out and k in prev and p==ps[c] and len(h)==N+1
        assert all(0<=n<=comb(N,j) for j,n in enumerate(h))
        cap=sum(min(n,(min(j,g)-max(0,j-(N-g))+1)*factorial(j)) for j,n in enumerate(h))+p
        if k==WIN:assert cap>=T
        out[k]=min(cap,prev[k])
    assert out.keys()==prev.keys()
    assert sum(out[k]<prev[k] for k in out)==41
    r=[(c,g,(c+g)%N,out[c,g]) for c,g in sorted(out) if out[c,g]>=T]
    x=[(c,g,(c+g)%N,out[c,g]) for c,g in sorted(out) if out[c,g]<T]
    assert r==rows(get('remaining-28.tsv')) and x==rows(get('excluded-14.tsv'))
    assert len(r)==28 and len(x)==14
    assert Counter(e for c,g,e,u in r)=={0:21,1:3,20:2,31:2}
    literal_pair()
    print("42 prior addresses checked; 14 newly excluded; 28 left (one exact incumbent plus 27 unscored).",flush=True)
    return prev

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('mode',nargs='?',choices=('ledger','bounds'),default='ledger')
    p.add_argument('--prior',type=Path)
    a=p.parse_args()
    if a.prior is not None:
        assert (a.prior/'remaining.tsv').read_text()==get('previous-42.tsv')
        assert (a.prior/'parent-caps.txt').read_text()==get('parent-caps.txt')
    k=ledger()
    if a.mode=='bounds':
        c=which('g++') or which('clang++')
        if not c:raise RuntimeError('C++20 compiler required')
        with TemporaryDirectory() as d:
            exe=Path(d)/'paired'
            check_call([c,'-O3','-march=native','-std=c++20',str(HERE/'double-shadow.cpp'),'-o',str(exe)])
            inp=get('parent-caps.txt')+''.join(f'{c} {g}\n' for c,g in sorted(k))
            assert check_output([str(exe),'15','2200000'],input=inp,text=True,timeout=60)==get('tail-k15.txt')
        print("All 42 exact capped-union cardinality tables regenerated.",flush=True)
