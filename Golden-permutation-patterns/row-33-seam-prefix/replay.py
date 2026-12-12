#!/usr/bin/env python3
"""Source-backed bounds for twenty linear seams of the unique row-33 circle."""
from argparse import ArgumentParser
from math import comb,factorial
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from inputs import T,CUTS,WORDS,INCUM,load,input_rows
from old_addresses import addresses

HERE=Path(__file__).resolve().parent

def text(rows):return ''.join(' '.join(map(str,r))+'\n' for r in rows)
def get(p):return (HERE/p).read_text()

def ledger(unique,paired,scored,prior):
    vec,initial=input_rows(unique,paired,scored)
    assert text(vec)==get('prefix-input.txt')
    rows={(c,g):(p,v) for c,g,p,*v in vec}
    assert rows.keys()==WORDS

    # Each old row-32 rotation also has an exact earlier
    # insertion address into the appropriate row-31 rotation.
    src=addresses()
    assert text(src)==get('old-addresses.txt')
    assert {c for c,u,g in src}==set(CUTS)
    prior_ps=tuple(map(int,(prior/'parent-caps.txt').read_text().split()))
    known={(u,g) for c,u,g in src}
    old={}
    for c,g,p,*v in load(HERE/'old-paired-tails.txt'):
        assert (c,g) in known and (c,g) not in old and p==prior_ps[c] and len(v)==32
        assert all(0<=u<=comb(31,j) for j,u in enumerate(v))
        old[c,g]=p+sum(min(u,(min(j,g)-max(0,j-(31-g))+1)*factorial(j)) for j,u in enumerate(v))
    assert old.keys()==known
    better={c:old[u,g] for c,u,g in src}
    assert sum(better[c]<p for c,g,p,*_ in vec)==11

    result={}
    input_score={}
    for c,g,k,v,part,tail,flag in load(HERE/'depth11-bounds.txt'):
        a=(c,g)
        assert a in rows and a not in result and -1<=k<=11 and flag==0
        p,h=rows[a]
        assert tail==sum(h[k+1:]) and v==p+part+tail and 0<=part<=sum(h[:k+1])
        assert v<=initial[a] and (k==11 or v<T)
        q=min(p,better[c])
        u=q+part+tail
        result[a]=(c,g,k,v,p,q,u)
        input_score[a]=u
    assert result.keys()==WORDS
    assert text(result[k] for k in sorted(result))==get('tightened-bounds.tsv')
    r=[(c,g,0,u) for (c,g),u in sorted((input_score|{INCUM:T}).items()) if u>=T]
    assert text(r)==get('remaining-11.tsv')
    assert len(r)==11 and {c for c,g,e,u in r}=={4,6,7,15,17,18,19,20,21,22,23}
    assert sum(v<T for c,g,k,v,p,q,u in result.values())==9
    assert [(c,g) for c,g,k,v,p,q,u in result.values() if u<T<=v]==[(14,18)]
    print('20 unscored edge-0 seams: 9 strict depth-11 exclusions and one additional transferred-parent exclusion.')
    print('11 edge-0 seams remain: 1 exact incumbent and 10 unscored; no global linear winner claim.',flush=True)
    return text(vec),known

def cc(cc0,out,name):
    check_call([cc0,'-O3','-march=native','-std=c++20',str(HERE/name),'-o',str(out)])
    return str(out)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('mode',nargs='?',choices=('ledger','old','bounds'),default='ledger')
    p.add_argument('--unique',type=Path,default=HERE.parent/'row-33-offedge-caps')
    p.add_argument('--paired',type=Path,default=HERE.parent/'row-33-paired-shadow')
    p.add_argument('--scored',type=Path,default=HERE.parent/'row-33-finite-scope')
    p.add_argument('--prior',type=Path,default=HERE.parent/'row-32-global')
    a=p.parse_args()
    txt,known=ledger(a.unique,a.paired,a.scored,a.prior)
    if a.mode!='ledger':
        compiler=which('g++') or which('clang++')
        if not compiler:raise RuntimeError('A C++20 compiler is required')
        with TemporaryDirectory() as d:
            b=Path(d)
            inp=(a.prior/'parent-caps.txt').read_text()+text(sorted(known))
            e=cc(compiler,b/'old','old-paired.cpp')
            assert check_output([e,'15','2200000'],input=inp,text=True,timeout=60)==get('old-paired-tails.txt')
            print('All 20 predecessor rotation bounds regenerated.',flush=True)
            if a.mode=='bounds':
                e=cc(compiler,b/'partial','partial.cpp')
                out=''.join(check_output([e,str(c),str(T),'11'],input=txt,text=True,timeout=25) for c in CUTS)
                assert sorted(tuple(map(int,l.split())) for l in out.splitlines())==load(HERE/'depth11-bounds.txt')
                print('All 20 shallow exact prefix bounds regenerated.',flush=True)
