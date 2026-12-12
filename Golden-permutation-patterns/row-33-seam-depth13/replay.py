#!/usr/bin/env python3
"""Three old-core depth-13 comparisons and a purely inherited cap refinement."""
from argparse import ArgumentParser
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from inherited import CUTS,rows,old_tightened

HERE=Path(__file__).resolve().parent
T=6_617_973_188
INCUM=(20,12)

def get(f):return (HERE/f).read_text()
def text(rs):return ''.join(' '.join(map(str,r))+'\n' for r in rs)

def ledger(prior,preprefix,row32):
    f=rows((prior/'remaining.tsv').read_text())
    assert len(f)==4 and {r[:2] for r in f}=={(c,32-c) for c in CUTS}|{INCUM}
    assert all(e==0 and (c+g)%32==0 and u>=T for c,g,e,u in f)
    assert (20,12,0,T) in f
    old_bound={(c,g):u for c,g,e,u in f if (c,g)!=INCUM}
    vec=[r for r in rows((prior/'prefix-input.txt').read_text()) if r[:2] in old_bound]
    assert len(vec)==3 and text(vec)==get('prefix-input.txt')
    keys={(c,g):(p,h) for c,g,p,*h in vec}
    inherited=old_tightened(preprefix,row32)
    assert text(inherited)==get('inherited-parents.txt')
    caps={c:x for c,i,g,d,s,x,z,t in inherited}

    final={}
    for c,g,j,u,part,tail,flag in rows(get('depth13-bounds.txt')):
        k=c,g
        assert k in keys and k not in final and -1<=j<=13 and not flag
        p,h=keys[k]
        assert tail==sum(h[j+1:]) and 0<=part<=sum(h[:j+1])
        assert u==p+part+tail and u<=old_bound[k] and (j==13 or u<T)
        new=min(p,caps[c])
        final[k]=(c,g,j,u,p,new,new+part+tail)
    assert final.keys()==keys.keys()
    assert text(final[k] for k in sorted(final))==get('tightened-bounds.tsv')
    totals={k:v[-1] for k,v in final.items()}|{INCUM:T}
    remaining=[(c,g,0,u) for (c,g),u in sorted(totals.items()) if u>=T]
    assert text(remaining)==get('remaining.tsv')
    print(f'Three edge-0 alternatives checked: {4-len(remaining)} strict exclusions, {len(remaining)} seams unexcluded.')
    print('Remaining:',remaining,flush=True)
    return text(vec)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('mode',nargs='?',choices=('ledger','bounds'),default='ledger')
    p.add_argument('--prior',type=Path,default=HERE.parent/'row-33-seam-depth12')
    p.add_argument('--preprefix',type=Path,default=HERE.parent/'row-33-seam-prefix')
    p.add_argument('--row32',type=Path,default=HERE.parent/'row-32-global')
    a=p.parse_args()
    inp=ledger(a.prior,a.preprefix,a.row32)
    if a.mode=='bounds':
        cc=which('g++') or which('clang++')
        if not cc:raise RuntimeError('C++20 compiler required')
        with TemporaryDirectory() as d:
            e=Path(d)/'partial'
            check_call([cc,'-O3','-march=native','-std=c++20','-o',str(e),str(HERE/'partial.cpp')])
            out=''.join(check_output([str(e),str(c),str(T),'13'],input=inp,text=True,timeout=60) for c in CUTS)
            assert sorted(rows(out))==rows(get('depth13-bounds.txt'))
        print('All three declared depth-13 prefix comparisons reproduced.')
