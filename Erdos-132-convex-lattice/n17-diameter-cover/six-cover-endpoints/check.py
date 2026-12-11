"""Enumerate six-cover convex diameter graphs and verify their exact rank logs.

Use --replay with python-flint==0.9.0 to recompute ranks, or --logs DIR to
audit logs from a previous run. The upstream checkout must be at the pin.
"""
from argparse import ArgumentParser
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import json, subprocess, sys

PIN = 'c2b14bc8c617fbcb1ef8eea993b1185acc4d5642'
COUNTS = {12:30,13:98,14:179,15:133}

def meet(e,f):
    a,b=e; c,d=f
    return bool(set(e)&set(f)) or ((a<c<b)!=(a<d<b))

def canonical(edges,m):
    return min(tuple(sorted(tuple(sorted(((s*a+r)%m,(s*b+r)%m))) for a,b in edges))
               for r in range(m) for s in (-1,1))

def graphs(m):
    all_edges=list(combinations(range(m),2))
    out=set()
    for v in combinations(range(m),12):
        # Unique cyclic pairing for six pairwise-crossing disjoint chords.
        M=tuple(zip(v[:6],v[6:]))
        opts=[e for e in all_edges if e not in M and all(meet(e,f) for f in M)]
        covers=[sum(1<<i for i in C) for C in product(*M)]
        for k in range(5):
            for E in combinations(opts,k):
                if len(set(v)|{a for e in E for a in e})!=m: continue
                if not all(meet(e,f) for e,f in combinations(E,2)): continue
                masks=[(1<<a)|(1<<b) for a,b in E]
                if any(all(C & e for e in masks) for C in covers):
                    out.add(canonical(M+E,m))
    return sorted(out)

def main():
    cli=ArgumentParser(description=__doc__)
    cli.add_argument('checkout',type=Path)
    cli.add_argument('--logs',type=Path)
    cli.add_argument('--replay',action='store_true')
    cli.add_argument('--m',nargs='+',type=int,choices=COUNTS,default=[14,15])
    a=cli.parse_args()
    up=a.checkout.resolve()
    rel='eight-distances/independent/ranksearch.py'
    if a.replay:
        blob=subprocess.check_output(['git','-C',str(up),'show',f'{PIN}:{rel}'])
        assert (up/rel).read_bytes()==blob
        sys.path.insert(0,str((up/rel).parent))
        from ranksearch import search
    for m in a.m:
        E=graphs(m)
        assert len(E)==COUNTS[m],(m,len(E))
        if a.logs:
            L=[json.loads(row) for row in (a.logs/f'm{m}.jsonl').read_text().splitlines() if row]
            assert [x['i'] for x in L]==list(range(len(E)))
        hist=Counter()
        for i, G in enumerate(E):
            if a.replay:
                st,c,s=search(m,G)
                r={'i':i,'stats':dict(st),'circles':{str(k):n for k,n in c.items()},'survivors':s[:3]}
                if a.logs: assert r==L[i],(m,i,r,L[i])
            elif a.logs: r=L[i]
            else: continue
            assert 'error' not in r and r['stats']['nodes']>=1
            if m in (14,15): assert not r['survivors'] and not r['circles'],(m,i)
            hist.update(r['stats'])
        print(m,len(E),dict(hist),flush=True)

if __name__=='__main__': main()
