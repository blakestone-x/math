#!/usr/bin/env python3
"""Three declared singleton two-swap checks and endpoint partition caps."""
from argparse import ArgumentParser
from collections import Counter
from hashlib import sha256
from math import comb,factorial
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from time import monotonic
from parent import N,candidate

HERE=Path(__file__).resolve().parent
ADDR=((13,3),(13,0),(12,33))
WIDTHS=(12,15,18)
LOWER=13_166_277_450
ROW32=3_253_746_652
TABLE_SHA='3ed33c0b10ca43a3bc0418da1d42188315ab73b03344b4c2196abf8c4f61c55a'
CAP_SHA='91e79cbfbfbd823cac8ea058feb4134bdae4039b90d1ad5524718be6244963f1'

def rows(s):return [tuple(map(int,l.split())) for l in s.splitlines()]
def get(n):return (HERE/n).read_text()
def ts(r):return ''.join(' '.join(map(str,t))+'\n' for t in r)
def lock(p,h):
    a=p.read_bytes();assert sha256(a).hexdigest()==h
    return a.decode()
def sumcap(g,vs):
    return sum(min(*(h[j] for h in vs),(min(j,g)-max(0,j-(N-g))+1)*factorial(j))
               for j in range(N+1))

def derive(full,first,row32):
    a=lock(full/'old-rotation-caps.tsv',CAP_SHA)
    assert a==get('old-rotation-caps.tsv')
    caps={c:s for c,u,g,s in rows(a)}
    assert sorted(caps)==list(range(N))
    old=rows(lock(full/'all-1122-uppers.tsv',TABLE_SHA))
    assert len(old)==len({r[:2] for r in old})==1122
    assert all(0<=c<33 and 0<=g<=33 and e==(c+g)%33 for c,g,e,u in old)
    table={r[:2]:r[-1] for r in old}
    assert sum(u<LOWER for u in table.values())==683
    hit=Counter(e for c,g,e,u in old if u>=LOWER)
    assert [e for e in range(33) if hit[e]==0]==[17]

    (header,body)=(row32/'challenger-0-12.txt').read_text().split('|')
    assert header.strip()==f'cut=0 gap=12 exact=1 lower={ROW32}'
    assert len(body.split())==32 and sum(map(int,body.split()))==ROW32
    Q=(12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20)
    assert candidate(13,0)==(34,)+Q+(33,)
    assert candidate(12,33)==(33,)+Q+(34,)
    endpoint=4*ROW32+3
    assert endpoint==13_014_986_611 and endpoint<LOWER

    old_tails={}
    for f in (first/'one-swap-tails.txt',*(full/f'tails-g{i}.tsv' for i in range(3))):
        for c,g,p,*h in rows(f.read_text()):
            if (c,g) not in ADDR:continue
            assert (c,g) not in old_tails and len(h)==34
            assert all(0<=x<=comb(N,j) for j,x in enumerate(h))
            old_tails[c,g]=h
    assert set(old_tails)==set(ADDR)
    result=[]
    for c,g in ADDR:
        e=(c+g)%33
        u=table[c,g]
        assert hit[e]==1 and u>=LOWER
        vs=[old_tails[c,g]]
        assert caps[c]+sumcap(g,vs)==u
        for k in WIDTHS:
            [(x,y,p,*h)]=rows(get(f'tail-{c}-{g}-{k}.tsv'))
            assert (x,y,p)==(c,g,caps[c]) and len(h)==34
            assert all(0<=a<=comb(N,j) for j,a in enumerate(h))
            vs.append(h)
        paired=caps[c]+sumcap(g,vs)
        other=endpoint if (c,g)!=(13,3) else -1
        new=min(u,paired,other) if other!=-1 else min(u,paired)
        assert new<LOWER
        result.append((c,g,e,u,paired,paired-LOWER,other,new))
        table[c,g]=new
    assert [r[4] for r in result]==[13_153_148_869,13_186_650_309,13_187_040_133]
    assert sum(u<LOWER for u in table.values())==686
    maxima=[]
    for e in range(33):
        v,k=max((u,k) for k,u in table.items() if sum(k)%33==e)
        if v<LOWER:maxima.append((e,*k,v,LOWER-v))
    assert [e for e,c,g,v,m in maxima]==[12,13,16,17]
    return result,maxima,caps

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('mode',nargs='?',choices=('ledger','bounds'),default='ledger')
    p.add_argument('--full',type=Path,default=HERE.parent/'row-34-static-complete')
    p.add_argument('--first',type=Path,default=HERE.parent/'row-34-static-lowbreadth')
    p.add_argument('--row32',type=Path,default=HERE.parent/'row-32-global')
    a=p.parse_args()
    r,z,cap=derive(a.full,a.first,a.row32)
    assert ts(r)==get('three-comparisons.tsv') and ts(z)==get('excluded-circles.tsv')
    print('Strictly excluded live seams:',[(c,g,e,u) for c,g,e,b,v,w,x,u in r])
    print('Paired-only positive gaps:',[(c,g,w) for c,g,e,b,v,w,x,u in r if w>0])
    print('Entire circles now excluded:',z)
    print('686 strict linear exclusions; 436 remain. No score was computed.',flush=True)
    if a.mode=='bounds':
        cc=which('g++') or which('clang++')
        if not cc:raise RuntimeError('C++20 compiler required')
        with TemporaryDirectory() as d:
            exe=Path(d)/'pair'
            check_call([cc,'-O3','-march=native','-std=c++20',str(HERE/'paired.cpp'),'-o',str(exe)])
            p=' '.join(str(cap[c]) for c in sorted(cap))+'\n'
            for c,g in ADDR:
                deadline=monotonic()+60
                for k in WIDTHS:
                    seconds=deadline-monotonic()
                    if seconds<=0:raise RuntimeError('Per-address symbolic time cap reached')
                    got=check_output([str(exe),str(k),'2200000'],input=p+f'{c} {g}\n',
                                     text=True,timeout=seconds)
                    assert got==get(f'tail-{c}-{g}-{k}.tsv')
                print(f'Three bounded paired-shadow vectors replayed exactly for cut {c}, slot {g}.',flush=True)
