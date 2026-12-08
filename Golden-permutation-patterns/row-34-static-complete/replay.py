#!/usr/bin/env python3
"""Full-address row-34 one-swap ledger, with three bounded symbolic groups."""
from argparse import ArgumentParser
from collections import Counter
from hashlib import sha256
from math import comb,factorial
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from parent import PARENT,N,SCORE,candidate

HERE=Path(__file__).resolve().parent
T=13_166_277_450
LOW_EDGES={11,12,13,14,25,26}
GROUPS=(tuple(range(9)),(9,10,15,16,17,18,19,20,21),(22,23,24,27,28,29,30,31,32))
WIN_LOWER=(0,33)
CAP_SHA='91e79cbfbfbd823cac8ea058feb4134bdae4039b90d1ad5524718be6244963f1'
LOW_LEDGER_SHA='8fd5c95094aefb6db7137a4e6fd607b64180555905e847717abbcdff82110a23'
OVERLAP_SHA='02ff5cc13e5b1f04510d50e8b45d3cd74c51b533909dbb7519fd07bc7106418b'
CENSUS_SHA='9ffa9ceafd0d07c916a637155534de3c46772edcf5cbe77bec5534789a53f2e7'

def get(n):return (HERE/n).read_text()
def table(s):return [tuple(map(int,l.split())) for l in s.splitlines()]
def text(r):return ''.join(' '.join(map(str,a))+'\n' for a in r)
def pinned(p,h):
    a=p.read_bytes()
    assert sha256(a).hexdigest()==h
    return a.decode()

def build(first,lower,lowk):
    a=pinned(first/'old-rotation-caps.tsv',CAP_SHA)
    assert a==get('old-rotation-caps.tsv')
    rotations=table(a)
    assert [c for c,u,g,v in rotations]==list(range(N))
    q=tuple(x for x in PARENT if x!=33)
    h=q.index(12);q=q[h:]+q[:h]
    for c,u,g,v in rotations:
        w=PARENT[c:]+PARENT[:c]
        assert w[g]==33 and w[:g]+w[g+1:]==q[u:]+q[:u]
        assert (u+g)%32==0 and 0<v<=SCORE
    cap={c:v for c,u,g,v in rotations}
    assert cap[0]==SCORE==max(cap.values())

    ov=table(pinned(lower/'overlap-caps.tsv',OVERLAP_SHA))
    assert [j for j,*_ in ov]==list(range(34))
    assert 2*SCORE+1-sum(b for j,u,q,b in ov)==T
    census=table(pinned(lowk/'circular-deletions.tsv',CENSUS_SHA))
    assert {e for e,a,b,d,*r in census if d<4}==LOW_EDGES

    # Independently verify the two complete address enumerations.
    words={(c,g):candidate(c,g) for c in range(N) for g in range(N+1)}
    assert len(words)==len(set(words.values()))==1122
    seam={}
    for e in range(N):
        w=candidate(0,e)
        for h in range(N+1):
            v=w[h:]+w[:h]
            assert v not in seam
            seam[v]=e
    assert seam.keys()==set(words.values())
    assert all(seam[w]==(c+g)%33 for (c,g),w in words.items())
    assert Counter(seam.values())=={e:34 for e in range(33)}

    merged={}
    for c,g,e,u,v in table(pinned(first/'one-swap-bounds.tsv',LOW_LEDGER_SHA)):
        k=c,g
        assert k in words and k not in merged and e==seam[words[k]] and v<=u
        assert e in LOW_EDGES
        merged[k]=(c,g,e,v)
    assert len(merged)==204
    assert set(merged)=={k for k,w in words.items() if seam[w] in LOW_EDGES}
    earlier=table((lower/'strict-exclusions.tsv').read_text())
    assert earlier==[r for r in sorted(merged.values()) if r[-1]<T] and len(earlier)==196
    assert len(set().union(LOW_EDGES,*map(set,GROUPS)))==33
    assert len(LOW_EDGES)+sum(map(len,GROUPS))==33

    for gid,s in enumerate(GROUPS):
        scope=[k for k,w in words.items() if seam[w] in s]
        assert len(scope)==306 and text(scope)==get(f'addresses-g{gid}.txt')
        seen=[]
        for c,g,p,*h in table(get(f'tails-g{gid}.tsv')):
            k=c,g
            assert k in words and k not in merged and seam[words[k]] in s
            assert p==cap[c] and len(h)==34 and all(0<=x<=comb(33,j) for j,x in enumerate(h))
            u=p+sum(min(x,(min(j,g)-max(0,j-(33-g))+1)*factorial(j)) for j,x in enumerate(h))
            merged[k]=(c,g,seam[words[k]],u)
            seen.append(k)
        assert seen==scope
    assert merged.keys()==words.keys() and len(merged)==1122

    full=[merged[k] for k in sorted(merged)]
    strict=[r for r in full if r[-1]<T]
    X={r[:2] for r in strict}
    assert {r[:2] for r in earlier}<=X and WIN_LOWER not in X
    stay=[r for r in full if r[-1]>=T]
    assert len(X)+len(stay)==1122
    summary=[]
    for e in range(33):
        v=[u for c,g,f,u in full if f==e]
        assert len(v)==34
        summary.append((e,sum(u<T for u in v),sum(u>=T for u in v),min(v),max(v)))
    forced=[e for e,x,r,lo,hi in summary if r==0]
    print(f'{len(X)} strict exclusions: {len(X)-196} additional beyond the 196 earlier. {len(stay)} addresses remain.')
    print(f'{len(forced)} circles excluded entirely:',forced)
    print('Seams remaining by surviving circle:',[(e,r) for e,x,r,lo,hi in summary if r],flush=True)
    return full,strict,stay,summary,cap

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('mode',nargs='?',choices=('ledger','bounds'),default='ledger')
    p.add_argument('--first',type=Path,default=HERE.parent/'row-34-static-lowbreadth')
    p.add_argument('--lower',type=Path,default=HERE.parent/'row-34-endpoint-lower')
    p.add_argument('--lowk',type=Path,default=HERE.parent/'row-34-lowk')
    a=p.parse_args()
    full,strict,stay,summary,cap=build(a.first,a.lower,a.lowk)
    for name,data in [('all-1122-uppers.tsv',full),('strict-exclusions.tsv',strict),
                      ('remaining.tsv',stay),('circle-summary.tsv',summary)]:
        assert get(name)==text(data)
    if a.mode=='bounds':
        cc=which('g++') or which('clang++')
        if not cc:raise RuntimeError('C++20 compiler required')
        with TemporaryDirectory() as d:
            exe=Path(d)/'symbolic'
            check_call([cc,'-O3','-march=native','-std=c++20',str(HERE/'static.cpp'),'-o',str(exe)])
            line=' '.join(str(cap[c]) for c in sorted(cap))+'\n'
            for gid in range(3):
                inp=line+get(f'addresses-g{gid}.txt')
                out=check_output([str(exe),'33','2200000',str(gid)],input=inp,text=True,timeout=90)
                assert out==get(f'tails-g{gid}.tsv')
                print(f'Group {gid}: all 306 one-swap bound vectors reproduced exactly.',flush=True)
