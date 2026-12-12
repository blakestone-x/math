#!/usr/bin/env python3
"""Finite row-32 greedy candidate sieve. Run without Python -O."""
from argparse import ArgumentParser
from pathlib import Path
from math import comb
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from collections import Counter

HERE=Path(__file__).resolve().parent
P31=(12,25,4,17,30,9,22,14,1,27,6,19,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20)
P30=tuple(x for x in P31 if x!=31)
OLD=1_594_754_276
TARGET=3_253_746_652
BUDGET=2_200_000
ARCHIVE_EXACT={(0,23):OLD,(12,11):1_592_061_157}

def get(name):return (HERE/name).read_text()
def table(text):return [tuple(map(int,l.split())) for l in text.splitlines()]
def put_cut(p,c,g):
    p=p[c:]+p[:c]
    return p[:g]+(len(p)+1,)+p[g:]

def derive_parent_caps(prior):
    bounds={}
    for filename in ('static-bounds.txt','depth12-bounds.txt','depth13-bounds.txt'):
        seen=set()
        for row in table((prior/filename).read_text()):
            k=row[:2]
            assert k not in seen and 0<=k[0]<30 and 0<=k[1]<=30
            seen.add(k)
            if filename=='static-bounds.txt':u=row[-1]
            else:
                assert k in bounds
                u=row[3]
            bounds[k]=min(bounds.get(k,OLD),u)
        if filename=='static-bounds.txt':assert len(seen)==930
    for k,v in ARCHIVE_EXACT.items():
        assert bounds[k]>=v
        bounds[k]=v
    out=[]
    for c in range(31):
        w=P31[c:]+P31[:c]
        g=w.index(31)
        old=w[:g]+w[g+1:]
        u=P30.index(old[0])
        assert put_cut(P30,u,g)==w
        out.append(bounds[u,g])
    assert out[0]==max(out)==OLD
    return out

def ledger(prior):
    a={(c,g):put_cut(P31,c,g) for c in range(31) for g in range(32)}
    byword={v:k for k,v in a.items()}
    assert len(a)==len(byword)==992
    b={}
    for e in range(31):
        p=put_cut(P31,0,e)
        for t in range(32):
            w=p[t:]+p[:t]
            assert w not in b
            b[w]=e
    assert b.keys()==byword.keys()
    assert all(b[w]==(c+g)%31 for w,(c,g) in byword.items())

    ps=derive_parent_caps(prior)
    assert ps==list(map(int,get('parent-caps.txt').split()))
    static={}
    for c,g,e,breadth,available,used,removed,upper in table(get('static-bounds.txt')):
        k=c,g
        assert k in a and k not in static and e==b[a[k]]
        w=a[k]
        assert breadth==min(min(j-i,32-j+i)+abs(w[i]-w[j]) for i in range(32) for j in range(i+1,32))
        assert 0<=used<=available and 0<=removed<=2**31
        assert upper==ps[c]+2**31-removed
        static[k]=upper
    assert static.keys()==a.keys()
    static_live={k for k,u in static.items() if u>=TARGET}
    assert Counter(b[a[k]] for k in static_live)=={0:5,11:2,12:19,13:11,14:1}
    tails={}
    for c,g,p,*v in table(get('tail-input.txt')):
        k=c,g
        assert k in static_live and k not in tails and p==ps[c] and len(v)==32
        assert min(v)>=0 and sum(v)+p==static[k]
        tails[k]=v
    assert tails.keys()==static_live

    def depths(name,keys,limit):
        done={}
        for c,g,j,u,part,tail,complete in table(get(name)):
            k=c,g
            assert k in keys and k not in done
            assert -1<=j<=limit and not complete and (j==limit or u<TARGET)
            assert u==ps[c]+part+tail and tail==sum(tails[k][j+1:])
            assert 0<=part<=sum(tails[k][:j+1])
            done[k]=u
        assert done.keys()==keys
        return done
    d12=depths('depth12-bounds.txt',static_live,12)
    live={k for k,u in d12.items() if u>=TARGET}
    print('992 addresses verified; 954 static exclusions; 38 bounded through at most old-cardinality 12.')
    print('Depth-12 residual:',sorted((u,*k,(k[0]+k[1])%31) for k,u in d12.items() if k in live))
    return ps,static_live,live,depths,static|d12

EXTRA=(
    ('depth13-bounds.txt',{(20,23)},13),
    ('depth15-bounds.txt',{(0,13),(19,24),(19,25)},15),
)
WINNER=(0,12)

def final(data):
    _,_,residual,depths,full=data
    assert residual=={WINNER}|set().union(*(p for _,p,_ in EXTRA))
    for name,selected,depth in EXTRA:
        d=depths(name,selected,depth)
        assert all(v<TARGET for v in d.values())
        full.update(d)
    t,prof=get('challenger-0-12.txt').split('|')
    assert t.strip()==f'cut=0 gap=12 exact=1 lower={TARGET}'
    profile=list(map(int,prof.split()))
    assert len(profile)==32 and sum(profile)==TARGET and min(profile)>0
    assert profile[-6:]==[comb(32,k) for k in range(5,-1,-1)]
    assert profile[-7]==comb(32,6)-11
    full[WINNER]=TARGET
    assert len(full)==992 and {p for p,v in full.items() if v>=TARGET}=={WINNER}
    u,p=max((u,p) for p,u in full.items() if p!=WINNER)
    print(f'Unique greedy row-32 winner {WINNER}: exact {TARGET:,}; largest other bound {u:,} at {p}; margin >= {TARGET-u:,}.',flush=True)

def reproduce(mode,data,extra):
    ps,static_live,_,_,_=data
    compiler=which('g++') or which('clang++')
    if compiler is None: raise RuntimeError('A C++20 compiler is required')
    with TemporaryDirectory() as work:
        d=Path(work)
        def compile(name,file):
            dst=d/name
            check_call([compiler,'-O3','-march=native','-std=c++20','-o',str(dst),str(HERE/file)])
            return str(dst)
        args=[compile('static','static-range.cpp'),'31',str(BUDGET)]
        pin=' '.join(map(str,ps))+'\n'
        assert check_output(args,input=pin,text=True,timeout=180)==get('static-bounds.txt')
        pin+=''.join(f'{c} {g}\n' for c,g in sorted(static_live))
        assert check_output(args+['layers'],input=pin,text=True,timeout=180)==get('tail-input.txt')
        print('Reproduced all 992 static score bounds and all 38 tail vectors.',flush=True)
        if mode=='static':return
        partial=compile('partial','partial-compact.cpp')
        tail=get('tail-input.txt')
        def replay_depth(name,selected,depth):
            call_input=''.join(l+'\n' for l in tail.splitlines() if tuple(map(int,l.split()[:2])) in selected)
            res=''.join(check_output([partial,str(c),str(TARGET),str(depth)],
                    input=call_input,text=True,timeout=160) for c in sorted({c for c,g in selected}))
            # The scorer emits each cut's candidates in elimination-depth
            # order, while the archived ledger is sorted by cut and slot.
            # Compare full rows (including duplicates, if any), not just IDs.
            got=sorted(table(res),key=lambda row: row[:2])
            want=table(get(name))
            assert got==want, f"{name}: regenerated numerical rows differ"
        replay_depth('depth12-bounds.txt',static_live,12)
        print('Reproduced all 38 bounded exact extension comparisons through depth <=12.',flush=True)
        for name,selected,j in extra:
            replay_depth(name,selected,j)
            print('Reproduced',name, flush=True)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without Python optimization')
    p=ArgumentParser()
    p.add_argument('mode',nargs='?',choices=('ledger','static','bounds'),default='ledger')
    p.add_argument('--prior',type=Path,default=HERE.parent/'row-31-global')
    arg=p.parse_args()
    data=ledger(arg.prior)
    final(data)
    if arg.mode!='ledger':reproduce(arg.mode,data,EXTRA)
