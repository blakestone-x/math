#!/usr/bin/env python3
"""One symbolic triple-shadow certificate and global 1,056-address coverage."""
from argparse import ArgumentParser
from hashlib import sha256
from math import comb
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory

HERE=Path(__file__).resolve().parent
T=6_617_973_188
WIN=(20,12)
LAST=(21,11)
OLD=6_555_685_052
PIN='113c3b29fc181ad50a8bbbb34f4cafdf6c224d9c748905738d968eadadea040e'
PARENT=(12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20)

def rows(p):
    return [tuple(map(int,l.split())) for l in p.read_text().splitlines()]

def word(c,g):
    w=PARENT[c:]+PARENT[:c]
    return w[:g]+(33,)+w[g:]

def ledger(scored,paired,unique,d11,d12,d13):
    a=(scored/'exact-20-12.txt').read_bytes()
    assert sha256(a).hexdigest()==PIN
    x,y,z=a.decode().split('|')
    assert x.strip()==f'cut=20 gap=12 exact=1 score={T}'
    prof=tuple(map(int,y.split()))
    assert len(prof)==33 and sum(prof)==T and all(0<v<=comb(33,k) for k,v in enumerate(prof,1))

    [r]=[r for r in rows(d13/'depth13-bounds.txt') if r[:2]==LAST]
    c,g,j,u,part,tail,flag=r
    assert j==13 and not flag
    [v]=[r for r in rows(d13/'prefix-input.txt') if r[:2]==LAST]
    initial,h=v[2],v[3:]
    assert tail==sum(h[j+1:]) and u==initial+part+tail
    [w]=[r for r in rows(d13/'tightened-bounds.tsv') if r[:2]==LAST]
    assert len(w)==7 and w[:5]==(c,g,j,u,initial)
    p=w[5];prior_bound=w[6]
    assert (initial,p,prior_bound)==(3_245_632_096,3_243_954_766,6_618_302_293)
    assert prior_bound==p+part+tail
    [(x,y,s,*cap)]=rows(HERE/'singleton-tail.txt')
    assert (x,y)==LAST and s==initial and len(cap)==33
    assert all(0<=a<=comb(32,l) for l,a in enumerate(cap))
    new_tail=sum(min(a,b) for a,b in zip(h[j+1:],cap[j+1:]))
    bound=p+part+new_tail
    assert tail-new_tail==733_309 and bound==6_617_568_984<T
    assert rows(HERE/'last-bound.tsv')==[(21,11,j,p,part,new_tail,bound)]

    # The predecessor numerical ledgers are the premises. Recheck
    # their address coverage, comparable inequality values and nesting.
    all_options={(c,g):word(c,g) for c in range(32) for g in range(33)}
    assert len(all_options)==len(set(all_options.values()))==1056
    byword={}
    for e in range(32):
        w=word(0,e)
        for h0 in range(33):
            v0=w[h0:]+w[:h0]
            assert v0 not in byword
            byword[v0]=e
    assert set(all_options.values())==byword.keys()
    assert all(byword[v0]==(c+g)%32 for (c,g),v0 in all_options.items())
    assert tuple(map(int,(HERE/'winner.txt').read_text().split()))==all_options[WIN]

    initial_rows=rows(scored/'shape-capped-static.txt')
    assert len(initial_rows)==len({(c,g) for c,g,e,u,v in initial_rows})==660
    merged=dict.fromkeys(all_options,OLD)
    for c,g,e,u,v in initial_rows:
        assert (c,g) in merged and e==(c+g)%32 and v<=u
        merged[c,g]=v
    # Complete profiles independently verified in the scored certificate.
    merged.update({(0,20):6_573_980_328,WIN:T})
    alive=lambda: {k for k,u in merged.items() if u>=T}
    batch=lambda rr: {(c,g):v for c,g,e,v in rr}

    assert len(alive())==42 and batch(rows(paired/'previous-42.tsv'))=={k:merged[k] for k in alive()}
    def assign(d,required):
        assert d.keys()==required and all(u<=merged[k] for k,u in d.items())
        merged.update(d)

    oldset=alive()
    pv=rows(paired/'remaining-28.tsv')+rows(paired/'excluded-14.tsv')
    assert len(pv)==42
    assign(batch(pv),oldset)
    assert len(alive())==28 and batch(rows(paired/'remaining-28.tsv'))=={k:merged[k] for k in alive()}

    off={(c,g):u for c,g,j,u,part,tail,flag in rows(unique/'depth12-bounds.txt')}
    assign(off,{k for k in alive() if sum(k)%32})
    assert len(off)==7 and max(off.values())==6_617_926_075
    assert len(alive())==21 and batch(rows(unique/'remaining-21.tsv'))=={k:merged[k] for k in alive()}

    s={(c,g):v for c,g,j,u,p,s,v in rows(d11/'tightened-bounds.tsv')}
    assign(s,alive()-{WIN})
    assert len(s)==20 and len(alive())==11
    assert batch(rows(d11/'remaining-11.tsv'))=={k:merged[k] for k in alive()}

    s={(c,g):u for c,g,j,u,part,tail,flag in rows(d12/'depth12-bounds.txt')}
    assign(s,alive()-{WIN})
    assert len(s)==10 and len(alive())==4
    assert batch(rows(d12/'remaining.tsv'))=={k:merged[k] for k in alive()}

    s={(c,g):v for c,g,j,u,p,s,v in rows(d13/'tightened-bounds.tsv')}
    assign(s,alive()-{WIN})
    assert len(s)==3 and alive()=={WIN,LAST}
    assert batch(rows(d13/'remaining.tsv'))=={k:merged[k] for k in alive()}

    assign({LAST:bound},alive()-{WIN})
    assert alive()=={WIN} and len(merged)==1056
    other=max((u,k) for k,u in merged.items() if k!=WIN)
    assert other==(6_617_926_075,(19,14))
    print('Final alternate: exact prefix 296,293,820; refined parent 3,243,954,766; tail cap 3,077,320,398.')
    print(f'Cut 21 / slot 11 upper {bound:,} < exact cut 20 / slot 12 score {T:,}.')
    print(f'All 1,056 addresses covered: unique greedy winner; largest other certified bound {other[0]:,}, margin >= {T-other[0]:,}.',flush=True)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('mode',nargs='?',choices=('ledger','bounds'),default='ledger')
    for flag,dirname in (('scored','finite-scope'),('paired','paired-shadow'),('unique','offedge-caps'),
                         ('d11','seam-prefix'),('d12','seam-depth12'),('d13','seam-d13-certified')):
        p.add_argument('--'+flag,type=Path,default=HERE.parent/('a371823-row33-'+dirname))
    a=p.parse_args()
    ledger(a.scored,a.paired,a.unique,a.d11,a.d12,a.d13)
    if a.mode=='bounds':
        cc=which('g++') or which('clang++')
        if not cc:raise RuntimeError('A C++20 compiler is required')
        with TemporaryDirectory() as d:
            exe=Path(d)/'singleton'
            check_call([cc,'-O3','-march=native','-std=c++20',str(HERE/'singleton.cpp'),'-o',str(exe)])
            inp=(a.scored/'parent-caps.txt').read_text()+'21 11\n'
            assert check_output([str(exe),'15','8000000'],input=inp,text=True,timeout=12)==(HERE/'singleton-tail.txt').read_text()
        print('Final singleton three-swap tail reproduced byte for byte.')
