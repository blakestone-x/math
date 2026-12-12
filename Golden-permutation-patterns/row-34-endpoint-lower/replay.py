#!/usr/bin/env python3
"""One structural feasible score lower bound and reuse of existing static bounds."""
from argparse import ArgumentParser
from collections import Counter
from hashlib import sha256
from math import comb
from pathlib import Path
from parent import PARENT,N,SCORE,PROFILE,candidate

HERE=Path(__file__).resolve().parent
OLD_LOWER=9_991_928_073
LOWER=13_166_277_450
SCORE_SHA='113c3b29fc181ad50a8bbbb34f4cafdf6c224d9c748905738d968eadadea040e'
OLD_PROFILE_SHA='a992bfa2360eb0b158ee2c431dba21a3dddcc5084714815d7959e1d6e748c709'
UPPER_LEDGER_SHA='8fd5c95094aefb6db7137a4e6fd607b64180555905e847717abbcdff82110a23'

def lock(p,d):
    a=p.read_bytes()
    assert sha256(a).hexdigest()==d
    return a.decode()
def load(t):return [tuple(map(int,l.split())) for l in t.splitlines()]
def ts(r):return ''.join(' '.join(map(str,a))+'\n' for a in r)

def calculate(scored):
    a,b,c=lock(scored/'exact-20-12.txt',SCORE_SHA).split('|')
    assert a.strip()==f'cut=20 gap=12 exact=1 score={SCORE}'
    assert tuple(map(int,b.split()))==PROFILE and sum(PROFILE)==SCORE
    assert c.split()[0]=='old=3244018303'
    raw=' '.join(c.split()[1:])+'\n'
    old=tuple(map(int,raw.split()))
    assert len(old)==32 and sum(old)==3_244_018_303
    assert sha256(raw.encode()).hexdigest()==OLD_PROFILE_SHA
    assert len(PARENT)==33 and N==33 and candidate(0,33)==PARENT+(34,)

    # First construct each continuation as a literal set of old labels.
    sets=[{x for x in PARENT[:i] if x<v} for i,v in enumerate(PARENT)]
    idx=[i for i,s in enumerate(sets) if not any(s<t for t in sets)]
    assert idx==[25,30,32]
    assert all(any(s<=sets[i] for i in idx) for s in sets)
    # A separate running-prefix mask construction checks the census.
    masks=[]
    prefix=0
    for v in PARENT:
        masks.append(prefix&((1<<(v-1))-1))
        prefix|=1<<(v-1)
    assert masks==[sum(1<<(x-1) for x in s) for s in sets]
    assert [i for i,a in enumerate(masks) if not any(a!=b and (a&b)==a for b in masks)]==idx
    sources=[(i,PARENT[i],len(sets[i]),masks[i],*sorted(sets[i])) for i in idx]
    assert [(i,x,n) for i,x,n,*_ in sources]==[(25,32,24),(30,29,26),(32,21,20)]

    # There are exactly seven nonempty intersection terms.
    ie=[]
    for mask in range(1,8):
        ids=[idx[k] for k in range(3) if mask>>k&1]
        s=set.intersection(*(sets[i] for i in ids))
        m=masks[ids[0]]
        for i in ids[1:]:m&=masks[i]
        assert m==sum(1<<(x-1) for x in s)
        sign=(-1)**(len(ids)+1); n=len(s)
        ie.append((mask,sign,n,m,sign*(1<<n)))
    assert [x[2] for x in ie]==[24,26,22,20,16,19,16]
    q=(1,)+old+(0,)
    counts=[]
    for j in range(34):
        U=sum(sign*comb(n,j) for mask,sign,n,m,z in ie)
        assert 0<=U<=comb(33,j)
        counts.append((j,U,q[j],min(q[j],U)))
    assert sum(r[1] for r in counts)==sum(r[-1] for r in ie)==80_216_064
    cap=sum(r[-1] for r in counts)
    assert cap==69_668_927 and 2*SCORE+1-cap==LOWER
    assert LOWER-OLD_LOWER==3_174_349_377
    return raw,sources,ie,counts

def exclusions(static,lowk,endpoints):
    bounds=load(lock(static/'one-swap-bounds.tsv',UPPER_LEDGER_SHA))
    assert len(bounds)==len({(c,g) for c,g,e,u,v in bounds})==204
    assert {e for c,g,e,u,v in bounds}=={11,12,13,14,25,26}
    assert all(0<=c<33 and 0<=g<34 and e==(c+g)%33 and v<=u for c,g,e,u,v in bounds)
    prev={}
    for d,f in [(lowk,'endpoint-excluded.tsv'),(endpoints,'new-exclusions.tsv'),(static,'new-exclusions.tsv')]:
        for c,g,e,*_ in load((d/f).read_text()):
            assert (c,g) not in prev and e==(c+g)%33
            prev[c,g]=e
    assert len(prev)==11
    strict=[(c,g,e,v) for c,g,e,u,v in bounds if v<LOWER]
    still=[(c,g,e,v) for c,g,e,u,v in bounds if v>=LOWER]
    X={(c,g) for c,g,e,u in strict}
    assert len(X)==196 and prev.keys()<=X
    assert len(prev.keys()|X)==196 and len(X-prev.keys())==185
    assert len(still)==8 and Counter(e for c,g,e,v in still)=={11:2,12:1,13:1,14:2,25:1,26:1}
    return strict,still

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('--scored',type=Path,default=HERE.parent/'row-33-finite-scope')
    p.add_argument('--lowk',type=Path,default=HERE.parent/'row-34-lowk')
    p.add_argument('--endpoints',type=Path,default=HERE.parent/'row-34-endpoint-more')
    p.add_argument('--static',type=Path,default=HERE.parent/'row-34-static-lowbreadth')
    a=p.parse_args()
    raw,sources,ie,counts=calculate(a.scored)
    strict,still=exclusions(a.static,a.lowk,a.endpoints)
    assert (HERE/'old-minus-33-profile.txt').read_text()==raw
    for name,v in [('maximal-sources.tsv',sources),('inclusion-exclusion.tsv',ie),('overlap-caps.tsv',counts),
                   ('strict-exclusions.tsv',strict),('retained-eight.tsv',still)]:
        assert (HERE/name).read_text()==ts(v)
    print(f'Row34 cut 0 / slot 33 (edge 0) score at least {LOWER:,}.')
    print('Pinned old profile checked; three maximal continuations and all seven inclusion-exclusion terms replayed.')
    print('196 unique strict exclusions after set union with the known 11 (185 new). Eight low-breadth words remain unexcluded in the scoped table.')
