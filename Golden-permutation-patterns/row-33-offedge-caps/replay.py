#!/usr/bin/env python3
"""Check and replay the seven depth-bounded, off-edge-0 exclusions."""
from argparse import ArgumentParser
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from inputs import T,TARGET,load,input_rows

HERE=Path(__file__).resolve().parent
CUTS=(1,19,20,21,31)
INC=(20,12)
PRIOR_LOW=6_555_685_052
PREV_EXACT=6_573_980_328
MAX_OFF=6_617_926_075

def ledger(paired,scored):
    vec,baseline,_=input_rows(paired,scored)
    txt=''.join(' '.join(map(str,r))+'\n' for r in vec)
    assert txt==(HERE/'prefix-input.txt').read_text()
    inp={(c,g):(p,h) for c,g,p,*h in vec}
    assert set(inp)==TARGET and {c for c,g in inp}==set(CUTS)
    bounds={}
    for c,g,j,u,done,tail,flag in load(HERE/'depth12-bounds.txt'):
        k=c,g
        assert k in TARGET and k not in bounds and -1<=j<=12 and not flag
        s,h=inp[k]
        assert tail==sum(h[j+1:]) and u==s+done+tail
        assert 0<=done<=sum(h[:j+1]) and u<min(T,baseline[k])
        bounds[k]=u
    assert set(bounds)==TARGET
    assert max((u,k) for k,u in bounds.items())==(MAX_OFF,(19,14))
    # Close coverage explicitly across all ancestor ledgers.
    all_options={(c,g) for c in range(32) for g in range(33)}
    s=load(scored/'shape-capped-static.txt')
    assert len(s)==len({(c,g) for c,g,e,v,u in s})==660
    assert all((c,g) in all_options and e==(c+g)%32 and u<=v for c,g,e,v,u in s)
    merged=dict.fromkeys(all_options,PRIOR_LOW)
    for c,g,e,v,u in s:merged[c,g]=u
    # The original full-score certificate gave these two exact values.
    merged[0,20]=PREV_EXACT
    merged[INC]=T
    prev=load(paired/'previous-42.tsv')
    keep=load(paired/'remaining-28.tsv')
    drop=load(paired/'excluded-14.tsv')
    prev_keys={(c,g) for c,g,e,u in prev}
    keep_keys={(c,g) for c,g,e,u in keep}
    drop_keys={(c,g) for c,g,e,u in drop}
    assert len(prev)==len(prev_keys)==42 and len(keep)==len(keep_keys)==28 and len(drop)==len(drop_keys)==14
    assert keep_keys|drop_keys==prev_keys and not keep_keys&drop_keys
    assert prev_keys=={k for k,u in merged.items() if u>=T}
    for c,g,e,u in keep+drop:
        assert u<=merged[c,g] and e==(c+g)%32
        assert (u>=T)==((c,g) in keep_keys)
        merged[c,g]=u
    assert keep_keys=={k for k,u in merged.items() if u>=T}
    merged.update(bounds)
    r=[(c,g,(c+g)%32,u) for (c,g),u in sorted(merged.items()) if u>=T]
    assert r==load(HERE/'remaining-21.tsv')
    assert len(r)==21 and all(e==0 for c,g,e,u in r)
    assert max((u,k) for k,u in merged.items() if sum(k)%32)==(MAX_OFF,(19,14))
    print(f'All seven exclusions checked: global off-edge-0 upper at most {MAX_OFF:,}; margin at least {T-MAX_OFF:,}.')
    print('Every maximizing circle is edge 0. Exactly 21 linear seams remain unexcluded, including the scored incumbent.',flush=True)
    return txt

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('mode',nargs='?',choices=('ledger','bounds'),default='ledger')
    p.add_argument('--paired',type=Path,default=HERE.parent/'row-33-paired-shadow')
    p.add_argument('--scored',type=Path,default=HERE.parent/'row-33-finite-scope')
    a=p.parse_args()
    txt=ledger(a.paired,a.scored)
    if a.mode=='bounds':
        compiler=which('g++') or which('clang++')
        if not compiler:raise RuntimeError('C++20 compiler required')
        with TemporaryDirectory() as d:
            exe=Path(d)/'partial'
            check_call([compiler,'-O3','-march=native','-std=c++20',str(HERE/'partial.cpp'),'-o',str(exe)])
            observed=''.join(check_output([str(exe),str(c),str(T),'12'],input=txt,text=True,timeout=45) for c in CUTS)
            assert sorted(tuple(map(int,l.split())) for l in observed.splitlines())==load(HERE/'depth12-bounds.txt')
        print('All seven exact old-prefix comparisons regenerated, at no more than depth 12.')
