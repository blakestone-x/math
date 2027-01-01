"""Replay six inequalities about rows 32 through 37. Run with assertions enabled."""
import argparse
import csv
from itertools import product
import json
from math import comb
import os
from pathlib import Path
import random
import subprocess as sp
from tempfile import TemporaryDirectory

ROOT=Path(__file__).resolve().parent


def rotate(w,k):
    return w[k:]+w[:k]


def standard(w):
    rank={x:i for i,x in enumerate(sorted(w),1)}
    assert len(rank)==len(w)
    return tuple(rank[x] for x in w)


def transform(x):
    v=standard(x)
    return tuple(len(x)-v.index(j) for j in range(1,len(x)+1))


def first(w):
    return sum(2**sum(y<x for y in w[i+1:]) for i,x in enumerate(w))


def firsttwo(w):
    return sum((1+sum(y<x for y in w[:i])) * 2**sum(y<x for y in w[i+1:]) for i,x in enumerate(w))


def indexed():
    rows=json.loads((ROOT/'rows.json').read_bytes())
    assert list(map(lambda v:len(v['row']),rows))==list(range(32,38))
    data={}
    with (ROOT/'counts.tsv').open(newline='') as f:
        reader=csv.reader(f,delimiter='\t')
        assert next(reader)==['mode','word','count']
        for mode,word,count in reader:
            w=tuple(map(int,word.split()))
            assert 1<=len(w)<=38 and sorted(w)==list(range(1,len(w)+1))
            assert mode in ('score','fixed') and (mode,w) not in data
            assert 0<int(count)<=2**(len(w)-1)
            data[mode,w]=int(count)
    return rows,data


def compare(rows,data):
    used=set()
    def get(mode,w):
        used.add((mode,w))
        return data[mode,w]
    def c(w):
        p=standard(w)
        return 1+sum(get('score',tuple(x for x in p if x<=j)) for j in range(1,len(p)+1))
    tasks=[]
    previous=()
    print('m rev     A       B       C       D       E       F')
    for row,gap in zip(rows,[1,20,31,14,23,34]):
        w=tuple(row['row'])
        m=len(w)
        assert sorted(w)==list(range(1,m+1)) and len(row['rank'])==2
        x=rotate(w,w.index(m)+1)[:-1]
        if previous:
            assert x in [rotate(previous,i) for i in range(m-1)]
        previous=w
        d=c(w)
        child=w[:gap]+(m+1,)+w[gap:]
        extra=c(child)
        if m>=33:
            assert extra>2*d
        v=rotate(w,19) if m==35 else w
        cv=c(v)
        for j in (0,1):
            step=1-2*j
            def oriented(a):
                return c(a[::step])
            u=x[::step]
            r=u[1:]
            # Reversing every pattern preserves distinctness.
            a=oriented(u)
            b=oriented(r)
            h=oriented((m,)+u)
            e=oriented(u+(m,))
            f=oriented(u[:1]+(m,)+r)
            t=2*b-oriented((m,)+r)
            zcount=get('fixed',transform(u))
            assert 1<=t<=b and b+zcount>=a>=max(b,zcount)
            rank=row['rank'][j]
            assert t<=rank<=zcount
            tasks.append((m,j,u,t,rank))
            margins=[
                d-f-(b+zcount-a),
                2*(2*a-h)-rank,
                d+3*h-2*f-4*a,
                2*cv+2*a-2*e-d-min(first(v),first(v[::-1])),
                2*d+2*a-2*f-firsttwo(u)-e,
                extra+2*a-2*d-e
            ]
            assert min(margins)>0
            print(m,j,*margins)
        print('child',m+1,'gap',gap,'C',extra,'C-2C(parent)',extra-2*d)
    assert used==set(data)
    print(len(data),'contribution records and',len(tasks),'rank records')
    return tasks


def build(src,out):
    path=out/(src+'.exe')
    sp.run([os.environ.get('CXX','c++'),'-O3','-std=c++20',str(ROOT/(src+'.cpp')),'-o',str(path)],check=True)
    return path


def count_ranks(exe,w):
    def one(order):
        out=sp.check_output([str(exe),str(order),*map(str,w)],text=True)
        lines=out.splitlines()
        assert lines[-1].split()[0]=='total' and len(lines)==len(w)+1
        a,b=map(int,lines[-1].split()[1:])
        profile=[tuple(map(int,line.split())) for line in lines[:-1]]
        for k,(l,p,q,r) in enumerate(profile):
            assert k==l and p<=q<=r<=comb(len(w)-1,k) and q<=(k+1)*p
        assert a==sum(p for _,p,_,_ in profile) and b==sum(q for _,_,q,_ in profile)
        return a,b,profile
    result=one(0)
    assert result==one(1)
    return result[:2]


def subs(w):
    return [tuple(x for b,x in zip(e,w) if b) for e in product((0,1),repeat=len(w))]


def controls(exe):
    rng=random.Random(193)
    cases=0
    for k in range(2,13):
        for _ in range(6):
            w=tuple(rng.sample(range(1,k+1),k))
            z=w[0:1]
            r=w[1:]
            sr=subs(r)
            patterns={standard(u) for u in sr}
            t=[u for u in sr if standard((k+1,)+u) in patterns]
            expected=(len({standard(u) for u in t}),len({standard(z+u) for u in t}))
            assert count_ranks(exe,w)==expected
            sw=subs(w)
            assert first(w)==sum(bool(u) and u[0]==max(u) for u in sw)
            assert firsttwo(w)==sum(bool(u) and max(u) in u[:2] for u in sw)
            observed={standard(z+u) for u in sr}
            inverse=transform(w)
            assert len(observed)==len({standard(u) for u in subs(inverse) if k in u})
            cases+=1
    print('direct rank and subset checks',cases)


def replay(exe,data,limit,ram):
    done=0
    for (mode,w),v in data.items():
        if len(w)>limit:
            continue
        bits=max(0,len(w)-34-ram)
        result=sp.check_output([str(exe),mode,str(bits),*map(str,w)],text=True)
        assert int(result)==v,(mode,w,v,result)
        done+=1
        if len(w)>29:
            print('matched',mode,len(w),v,flush=True)
    print('checked',done,'of',len(data),'contributions')


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Re-enable Python assertions.')
    ap=argparse.ArgumentParser()
    ap.add_argument('mode',nargs='?',default='tables',choices=['tables','test','ranks','scores','all'])
    ap.add_argument('--length',type=int,default=38,help='Optional maximum word length for scores only')
    ap.add_argument('--log-memory',default=0,choices=range(-4,5),type=int,
                    help='Base-two logarithm of the largest score bitmap in GiB (default 0)')
    a=ap.parse_args()
    words,counts=indexed()
    tasks=compare(words,counts)
    with TemporaryDirectory() as tmp:
        folder=Path(tmp)
        if a.mode in ('ranks','all','test'):
            exe=build('tails',folder)
            controls(exe)
            if a.mode!='test':
                for m,j,w,t,s in tasks:
                    assert count_ranks(exe,w)==(t,s)
                    print('ranks',m,j,t,s,flush=True)
        if a.mode in ('scores','all','test'):
            exe=build('count',folder)
            sp.run([str(exe)],check=True)
            if a.mode!='test':
                assert 1<=a.length<=38
                replay(exe,counts,a.length,a.log_memory)
