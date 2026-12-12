#!/usr/bin/env python3
"""Recheck only the ten unresolved depth-11 edge-0 seams at depth 12."""
from argparse import ArgumentParser
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
T=6_617_973_188
CUTS=(4,6,7,15,17,18,19,21,22,23)
INCUM=(20,12)

def rows(s):return [tuple(map(int,l.split())) for l in s.splitlines()]
def text(t):return ''.join(' '.join(map(str,r))+'\n' for r in t)
def get(f):return (HERE/f).read_text()

def derive(prior):
    p=rows((prior/'remaining-11.tsv').read_text())
    assert len(p)==11 and {r[:2] for r in p}=={(c,32-c) for c in CUTS}|{INCUM}
    assert all(e==0 and (c+g)%32==0 and u>=T for c,g,e,u in p)
    assert (20,12,0,T) in p
    prev={(c,g):u for c,g,e,u in p if (c,g)!=INCUM}
    tighter={(c,g):x for c,g,j,u,b,x,v in rows((prior/'tightened-bounds.tsv').read_text())}
    vec=[(c,g,tighter[c,g],*v) for c,g,s,*v in rows((prior/'prefix-input.txt').read_text()) if (c,g) in prev]
    assert len(vec)==10 and text(vec)==get('prefix-input.txt')
    return vec,prev

def ledger(prior):
    vec,prev=derive(prior)
    origin={(c,g):(p,h) for c,g,p,*h in vec}
    known={}
    for c,g,j,u,z,tail,f in rows(get('depth12-bounds.txt')):
        k=c,g
        assert k in origin and k not in known and -1<=j<=12 and f==0
        p,h=origin[k]
        assert tail==sum(h[j+1:]) and 0<=z<=sum(h[:j+1])
        assert u==p+z+tail and u<=prev[k] and (j==12 or u<T)
        known[k]=u
    assert known.keys()==origin.keys()
    all_scores=known|{INCUM:T}
    left=[(c,g,0,u) for (c,g),u in sorted(all_scores.items()) if u>=T]
    assert text(left)==get('remaining.tsv')
    print(f'10 unscored candidates checked: {11-len(left)} strict exclusions; {len(left)} survivors including the exact incumbent.')
    print('Unscored residual (cut,slot,edge,upper):',sorted([r for r in left if r[:2]!=INCUM],key=lambda r:-r[-1]),flush=True)
    return text(vec)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('mode',nargs='?',choices=('ledger','bounds'),default='ledger')
    p.add_argument('--prior',type=Path,default=HERE.parent/'row-33-seam-prefix')
    a=p.parse_args()
    inp=ledger(a.prior)
    if a.mode=='bounds':
        cc=which('g++') or which('clang++')
        if not cc:raise RuntimeError('C++20 compiler required')
        with TemporaryDirectory() as d:
            exe=Path(d)/'partial'
            check_call([cc,'-O3','-march=native','-std=c++20',str(HERE/'partial.cpp'),'-o',str(exe)])
            raw=''.join(check_output([str(exe),str(c),str(T),'12'],input=inp,text=True,timeout=45) for c in CUTS)
            assert sorted(rows(raw))==rows(get('depth12-bounds.txt'))
        print('All ten exact prefix comparisons reproduced.')
