#!/usr/bin/env python3
"""Symbolic row-34 upper bounds on exactly 204 low-breadth words."""
from argparse import ArgumentParser
from math import comb,factorial
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from parent import PARENT,N,SCORE,breadth,candidate

HERE=Path(__file__).resolve().parent
LOWER=9_991_928_073
EDGES={11,12,13,14,25,26}
NEW={(10,2),(11,1),(11,2),(14,31),(14,32),(15,31)}

def load(p):return [tuple(map(int,l.split())) for l in p.read_text().splitlines()]
def pack(a):return ''.join(' '.join(map(str,r))+'\n' for r in a)

def old_caps(scored,paired,unique,d11,d12,d13,final):
    q=tuple(x for x in PARENT if x!=33)
    i=q.index(12)
    q=q[i:]+q[:i]
    assert q==(12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20)
    m={(c,g):b for c,g,e,u,b in load(scored/'shape-capped-static.txt')}
    m[0,20]=6_573_980_328
    m[20,12]=SCORE
    for f in ('remaining-28.tsv','excluded-14.tsv'):
        for c,g,e,u in load(paired/f):m[c,g]=min(m[c,g],u)
    for c,g,j,u,part,tail,flag in load(unique/'depth12-bounds.txt'):m[c,g]=min(m[c,g],u)
    for c,g,j,u,p,new,b in load(d11/'tightened-bounds.tsv'):m[c,g]=min(m[c,g],b)
    for c,g,j,u,part,tail,flag in load(d12/'depth12-bounds.txt'):m[c,g]=min(m[c,g],u)
    for c,g,j,u,p,new,b in load(d13/'tightened-bounds.tsv'):m[c,g]=min(m[c,g],b)
    for c,g,j,p,part,tail,u in load(final/'last-bound.tsv'):m[c,g]=min(m[c,g],u)
    out=[]
    for c in range(N):
        w=PARENT[c:]+PARENT[:c]
        g=w.index(33)
        p=w[:g]+w[g+1:]
        u=q.index(p[0])
        assert q[u:]+q[:u]==p and (u+g)%32==0
        out.append((c,u,g,m[u,g]))
    assert len({(u,g) for c,u,g,b in out})==33
    assert out[0]==(0,20,12,SCORE) and max(v for c,u,g,v in out)==SCORE
    return out

def derive(lowk,endpoints,bases,tails):
    er={e for e,a,b,d,*_ in load(lowk/'circular-deletions.tsv') if d<4}
    assert er==EDGES
    scope=[(c,g) for c in range(N) for g in range(N+1) if (c+g)%N in er]
    assert len(scope)==204 and scope==load(HERE/'addresses.txt')
    assert all(breadth(candidate(c,g))<4 for c,g in scope)
    pp={c:v for c,u,g,v in bases}
    out={}
    for c,g,s,*h in tails:
        assert (c,g) in scope and (c,g) not in out and s==SCORE and len(h)==34
        assert all(0<=x<=comb(33,j) for j,x in enumerate(h))
        z=[min(x,(min(j,g)-max(0,j-(33-g))+1)*factorial(j)) for j,x in enumerate(h)]
        out[c,g]=(c,g,(c+g)%33,s+sum(z),pp[c]+sum(z))
    assert set(out)==set(scope)
    old={(c,g) for c,g,e,u,l in load(lowk/'endpoint-excluded.tsv')}
    assert all(l==LOWER for c,g,e,u,l in load(lowk/'endpoint-excluded.tsv'))
    more={(c,g) for c,g,e in load(endpoints/'new-exclusions.tsv')}
    assert len(old|more)==5
    X={k for k,r in out.items() if r[-1]<LOWER}
    assert len(X)==10 and sum(r[-2]<LOWER for r in out.values())==6
    assert X-(old|more)==NEW
    return [out[k] for k in scope],[out[k] for k in scope if k in NEW]

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('mode',nargs='?',choices=('ledger','bounds'),default='ledger')
    for key,folder in (('scored','finite-scope'),('paired','paired-shadow'),('unique','offedge-caps'),
                       ('d11','seam-prefix'),('d12','seam-depth12'),('d13','seam-depth13'),('final','final-shadow')):
        p.add_argument('--'+key,type=Path,default=HERE.parent/('row-33-'+folder))
    p.add_argument('--lowk',type=Path,default=HERE.parent/'row-34-lowk')
    p.add_argument('--endpoints',type=Path,default=HERE.parent/'row-34-endpoint-more')
    a=p.parse_args()
    bases=old_caps(a.scored,a.paired,a.unique,a.d11,a.d12,a.d13,a.final)
    bounds,new=derive(a.lowk,a.endpoints,bases,load(HERE/'one-swap-tails.txt'))
    for name,content in [('old-rotation-caps.tsv',bases),('one-swap-bounds.tsv',bounds),('new-exclusions.tsv',new)]:
        assert (HERE/name).read_text()==pack(content)
    print(f'Certified feasible lower bound {LOWER:,}. 10 strict static exclusions, six not in the five earlier endpoint exclusions.')
    for c,g,e,u,v in new:print(c,g,e,v)
    if a.mode=='bounds':
        cc=which('g++') or which('clang++')
        if not cc:raise RuntimeError('C++20 compiler required')
        with TemporaryDirectory() as d:
            exe=Path(d)/'static'
            check_call([cc,'-O3','-march=native','-std=c++20',str(HERE/'static.cpp'),'-o',str(exe)])
            inp=' '.join([str(SCORE)]*N)+'\n'+(HERE/'addresses.txt').read_text()
            got=check_output([str(exe),'33','2200000','layers'],input=inp,text=True,timeout=40)
            assert got==(HERE/'one-swap-tails.txt').read_text()
        print('All 204 symbolic cardinality bounds reproduced exactly.')
