#!/usr/bin/env python3
"""Exact circular k=2,3,4 census and two proved strict linear eliminations."""
from argparse import ArgumentParser
from collections import Counter,defaultdict
from hashlib import sha256
from itertools import combinations
from math import comb
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from parent import PARENT,N,PAIRS,SCORE,PROFILE,candidate,breadth

HERE=Path(__file__).resolve().parent
N32=3_253_746_652
PRIOR_AUX=3_244_018_303
PIN='113c3b29fc181ad50a8bbbb34f4cafdf6c224d9c748905738d968eadadea040e'
CAPS=(6_570_335_175,6_569_926_188)
LOWER=9_991_928_073

def rows(s):return [tuple(map(int,l.split())) for l in s.splitlines()]
def get(f):return (HERE/f).read_text()
def cycle(x):
    w=tuple(x)
    i=w.index(min(w))
    return w[i:]+w[:i]

def key(q,removed):
    S=set(removed)
    w=[v for v in q if v not in S]
    rank={v:j for j,v in enumerate(sorted(w))}
    return cycle(rank[v] for v in w)

def preserved(b):
    a=[v for v in PARENT if v<=32 and v!=b]
    z=[v-2 for v in PARENT if v>=3 and v!=b+2]
    assert cycle(v for v in a if v!=32)==cycle(z)
    i=a.index(32)
    assert (a[i-1],a[(i+1)%len(a)])==(19,11)
    assert (PARENT[-1],PARENT[0])==(21,13)
    return {0}

def best(q,s):
    previous=[]
    for v in q:
        a=max((x for x in previous if s*x[-1]<s*v),key=len,default=())
        previous.append(a+(v,))
    return max(previous,key=len)

def geometry():
    allwords={(c,g):candidate(c,g) for c in range(N) for g in range(N+1)}
    assert N==33 and len(allwords)==len(set(allwords.values()))==1122
    byword={}
    for e in range(N):
        w=candidate(0,e)
        for h in range(N+1):
            v=w[h:]+w[:h]
            assert v not in byword
            byword[v]=e
    assert byword.keys()==set(allwords.values())
    assert Counter(byword.values())=={e:34 for e in range(33)}
    assert all(byword[w]==(c+g)%N for (c,g),w in allwords.items())
    a=rows(get('circular-deletions.tsv'))
    assert [r[0] for r in a]==list(range(33))
    assert Counter(r[4] for r in a)=={529:2,560:4,561:27}
    assert Counter(r[5] for r in a)=={5488:2,5953:4,5982:2,5983:6,5984:19}
    assert Counter(r[6] for r in a)=={41414:2,45909:4,46307:1,46315:1,46344:6,46372:5,46373:8,46374:6}
    good=[set(),set()]
    for e,l,r,d,n2,n3,n4,A,B in a:
        w=candidate(0,e)
        assert (l,r,d)==(PARENT[e-1],PARENT[e],breadth(w))
        assert 0<n2<=comb(34,2) and 0<n3<=comb(34,3) and 0<n4<=comb(34,4)
        # Independent tuple-rank detection for every circular pair and
        # every two-deletion pattern, not using the C++ packed keys.
        actual=tuple(int(key(w,s)==key(w,t)) for s,t in PAIRS)
        assert actual==(A,B)
        assert len({key(w,s) for s in combinations(range(1,35),2)})==n2
        for i,b in enumerate(actual):
            if b:good[i].add(e)
    assert good==[preserved(3),preserved(16)]
    w=candidate(0,0)
    dup=defaultdict(list)
    for s in combinations(range(1,35),3):dup[key(w,s)].append(s)
    assert len(dup)==5982
    assert {frozenset(v) for v in dup.values() if len(v)>1}=={frozenset(pair) for pair in PAIRS}
    assert len({key(w,s) for s in combinations(range(1,35),4)})==46307
    print('1,122 distinct linear candidates on 33 circular buckets; 2/3/4 census ledger checked.')
    print('Only edge 0, 21|13, preserves both tracked circular equalities.',flush=True)

def endpoints(scored,row32,winner):
    assert tuple(map(int,(winner/'winner.txt').read_text().split()))==PARENT
    file=(scored/'exact-20-12.txt').read_bytes()
    assert sha256(file).hexdigest()==PIN
    s,h,o=file.decode().split('|')
    assert s.strip()==f'cut=20 gap=12 exact=1 score={SCORE}'
    assert tuple(map(int,h.split()))==PROFILE and o.split()[0]==f'old={PRIOR_AUX}'
    assert sum(map(int,o.split()[1:]))==PRIOR_AUX
    s,h=(row32/'challenger-0-12.txt').read_text().split('|')
    assert s.strip()==f'cut=0 gap=12 exact=1 lower={N32}'
    assert sum(map(int,h.split()))==N32
    p0=PARENT[12:]+PARENT[:12]
    p1=PARENT[13:]+PARENT[:13]
    assert p0[0]==p1[-1]==33 and p0[1:]==p1[:-1]
    Q=(12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20)
    assert p0[1:]==Q
    assert p0[1:]+(33,)==p1
    assert (33,)+Q==p0
    raw=rows((scored/'shape-capped-static.txt').read_text())
    cc={(c,g):u for c,g,e,t,u in raw}
    assert tuple(cc[0,g] for g in (0,32))==CAPS
    assert LOWER==2*SCORE-PRIOR_AUX
    witness=[(4,9,14,19,24,29,31),(25,17,14,11,8,5,2)]
    assert best(p0,1)==best(Q,1)==witness[0]
    assert best(p1,-1)==best(Q,-1)==witness[1]
    assert candidate(12,0)[0:2]==(34,33)
    assert candidate(13,33)[-2:]==(33,34)
    upper=tuple(2*u-N32 for u in CAPS)
    assert upper==(9_886_923_698,9_886_105_724) and max(upper)<LOWER
    assert rows(get('endpoint-excluded.tsv'))==[(12,0,12,upper[0],LOWER),(13,33,13,upper[1],LOWER)]
    print(f'Two strict linear exclusions: (12,0) ≤{upper[0]:,}; (13,33) ≤{upper[1]:,}; feasible score ≥{LOWER:,}.',flush=True)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('mode',nargs='?',choices=('ledger','counts'),default='ledger')
    p.add_argument('--scored',type=Path,default=HERE.parent/'row-33-finite-scope')
    p.add_argument('--row32',type=Path,default=HERE.parent/'row-32-global')
    p.add_argument('--winner',type=Path,default=HERE.parent/'row-33-final-shadow')
    a=p.parse_args()
    geometry()
    endpoints(a.scored,a.row32,a.winner)
    if a.mode=='counts':
        cc=which('g++') or which('clang++')
        if not cc:raise RuntimeError('C++20 compiler required')
        with TemporaryDirectory() as d:
            e=Path(d)/'counts'
            check_call([cc,'-O3','-march=native','-std=c++20',str(HERE/'circular-deletions.cpp'),'-o',str(e)])
            assert check_output([str(e)],text=True,timeout=20)==get('circular-deletions.tsv')
        print('All 99 exact circular deletion counts regenerated.')
