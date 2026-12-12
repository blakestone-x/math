#!/usr/bin/env python3
"""Sound finite row-33 candidate reduction, not a global exact sweep."""
from argparse import ArgumentParser
from hashlib import sha256
from math import factorial,comb
from pathlib import Path
from shutil import which
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory
from collections import Counter

from parent import N,PARENT,PROFILE,SCORE,breadth,candidate

HERE=Path(__file__).resolve().parent
PIN_PREFIX="7be36031ec7b0bf34c13a39f854556de781f220f1fe390378819adf550f59b61"
PIN_23="d6002e3e1e7cf246d48eae00e0e4f025d9386a5247e7cc2cf9205f536df49a02"
PIN_TAIL="612954967d76051d0d0fe4de578c57b2945e2220a06ad0f0584b28194bbb02d3"
PIN_20="113c3b29fc181ad50a8bbbb34f4cafdf6c224d9c748905738d968eadadea040e"
SETTLED_PREV=6_558_943_708
MOVE0=(0,20)
MOVE20=(20,12)

def get(x):return (HERE/x).read_text()
def tbl(s):return [tuple(map(int,l.split())) for l in s.splitlines()]
def pin(x,digest):
    raw=get(x)
    assert sha256(raw.encode()).hexdigest()==digest
    return raw

def exact0():
    a,b=pin("challenger-prefix.txt",PIN_PREFIX).split("|")
    h=tuple(map(int,b.split()))
    assert a.strip()=="cut=0 gap=20 exact=0 lower=6530930229"
    assert len(h)==23 and sum(h)==6_515_901_531 and h[-1]==92_349_698
    assert sum(h)+sum(PROFILE[23:])==6_530_930_229
    s=pin("literal-length-23.txt",PIN_23)
    assert s==f"cut=0 gap=20 child-length=23 masks={comb(33,10)} distinct={h[-1]}\n"
    a,b=pin("tail-0-20.txt",PIN_TAIL).split("|")
    t=tuple(map(int,b.split()))
    assert a.strip()=="cut=0 gap=20 lengths=24..33 tail=58078797"
    assert len(t)==10 and sum(t)==58_078_797
    assert all(0<x<=comb(33,k) for k,x in enumerate(h+t,1))
    assert sum(h+t)==6_573_980_328
    return sum(h+t)

def exact20():
    a,b,c=pin("exact-20-12.txt",PIN_20).split("|")
    h=tuple(map(int,b.split()))
    h0=tuple(map(int,c.split()[1:]))
    u=sum(h);u0=sum(h0)
    assert a.strip()==f"cut=20 gap=12 exact=1 score={u}"
    assert c.split()[0]==f"old={u0}"
    assert len(h)==33 and len(h0)==32 and max(h)>0 and max(h0)>0
    assert all(0<v<=comb(33,k) for k,v in enumerate(h,1))
    assert all(0<v<=comb(32,k) for k,v in enumerate(h0,1))
    assert all(v>=w for v,w in zip(h,h0))
    assert (u,u0)==(6_617_973_188,3_244_018_303)
    assert u0<=SCORE
    return u,u0

def ledger():
    q={(c,g):candidate(c,g) for c in range(N) for g in range(N+1)}
    assert len(q)==len(set(q.values()))==1056
    active={k for k,w in q.items() if breadth(w,True)>=5}
    cold=q.keys()-active
    assert len(active)==660 and len(cold)==396 and MOVE0 in active and MOVE20 in active
    assert q[MOVE0][19:22]==(21,33,13)
    assert (q[MOVE20][11:14])==(20,33,12)
    parent=tuple(map(int,get("parent-caps.txt").split()))
    assert len(parent)==32 and max(parent)==parent[0]==SCORE
    bounds={}
    for c,g,e,b,n,t,z,u in tbl(get("structural-survivor-static.txt")):
        k=c,g
        assert k in active and k not in bounds and e==(c+g)%32
        assert b==breadth(q[k],True) and 0<=t<=n and 0<=z<=2**N
        assert u==parent[c]+2**N-z
        bounds[k]=u
    assert bounds.keys()==active
    sharp={}
    for c,g,s,*h in tbl(get("survivor-tails.txt")):
        k=c,g
        assert k in active and k not in sharp and s==parent[c] and len(h)==33
        assert s+sum(h)==bounds[k] and all(0<=x<=comb(32,j) for j,x in enumerate(h))
        nu=[min(x,(min(j,g)-max(0,j-(32-g))+1)*factorial(j)) for j,x in enumerate(h)]
        sharp[k]=s+sum(nu)
    assert sharp.keys()==active
    assert [(c,g,(c+g)%32,bounds[c,g],sharp[c,g]) for c,g in sorted(active)]==tbl(get("shape-capped-static.txt"))
    known={MOVE0:exact0()}
    y=exact20()
    known[MOVE20]=y[0]
    assert y[1]<=parent[20]
    assert all(value<=sharp[k] for k,value in known.items())
    t=max(known.values())
    assert t>SETTLED_PREV
    final=sharp|known
    left={k for k,v in final.items() if v>=t}
    assert max(known.values()) in {final[k] for k in left}
    eq=[(c,g,(c+g)%32,final[c,g]) for c,g in sorted(left)]
    assert eq==tbl(get("remaining.tsv"))
    assert len(left)==42 and MOVE20 in left and MOVE0 not in left
    assert Counter((c+g)%32 for c,g in left)=={0:26,1:7,20:2,31:7}
    assert max(v for (c,g),v in sharp.items() if g in (0,N))==6_570_335_175
    print(f"Pinned row 33: 1,056 total addresses; 396 previously excluded; {660-len(left)} newly excluded; {len(left)} unresolved-or-incumbent.")
    print(f"Exact complete profiles: {known}; all other addresses not completely scored by this certificate.")
    print(f"Best proved challenger: {t:,}. Remaining counts by edge:",dict(sorted(Counter((c+g)%32 for c,g in left).items())),flush=True)
    return parent,active,eq

def compiler():
    cc=which("g++") or which("clang++")
    if not cc:raise RuntimeError("C++20 compiler required")
    return cc

def cc(build,out,source):
    exe=build/out
    check_call([compiler(),"-O3","-march=native","-std=c++20",str(HERE/source),"-o",str(exe)])
    return str(exe)

def live_static(parent,active,build,prior,preprior):
    regenerated=check_output([__import__("sys").executable,"-B",str(HERE/"parent-caps.py"),str(prior),str(preprior)],text=True)
    assert regenerated==get("parent-caps.txt")
    assert list(map(int,regenerated.split()))==list(parent)
    inp=regenerated+"".join(f"{c} {g}\n" for c,g in sorted(active))
    exe=[cc(build,"static","static-range.cpp"),"32","2200000"]
    assert check_output(exe,input=inp,text=True,timeout=90)==get("structural-survivor-static.txt")
    assert check_output(exe+["layers"],input=inp,text=True,timeout=90)==get("survivor-tails.txt")
    print("All parent rotation bounds and 660 cardinality-resolved static caps regenerated.",flush=True)

if __name__=="__main__":
    if not __debug__:raise RuntimeError("Run without Python optimization")
    ap=ArgumentParser()
    ap.add_argument("mode",nargs="?",choices=("ledger","static","literal","score"),default="ledger")
    ap.add_argument("--prior",type=Path,default=HERE.parent/"row-32-global")
    ap.add_argument("--preprior",type=Path,default=HERE.parent/"row-31-global")
    ap.add_argument("--scratch",type=Path,default=HERE.parent)
    ap.add_argument("--timeout",type=int,default=660)
    cfg=ap.parse_args()
    parent,active,eq=ledger()
    if cfg.mode=="ledger":raise SystemExit
    with TemporaryDirectory() as build:
        b=Path(build)
        if cfg.mode=="static":
            live_static(parent,active,b,cfg.prior,cfg.preprior)
        elif cfg.mode=="literal":
            for f in ("literal-length-23","tail-0-20"):
                exe=cc(b,f,f+".cpp")
                assert check_output([exe],text=True,timeout=200)==get(f+".txt")
            print("Independent literal child lengths 23 through 33 all reproduced.",flush=True)
        else:
            exe=cc(b,"exact20","exact-20-12.cpp")
            with TemporaryDirectory(dir=cfg.scratch) as scratch:
                observed=check_output([exe,scratch],text=True,timeout=cfg.timeout)
            assert observed==get("exact-20-12.txt")
            print("Full exact score at cut 20 / slot 12 reproduced.",flush=True)
