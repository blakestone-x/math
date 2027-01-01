"""Verify the row-37 score bounds, first two ranks and deletion counts with C++20 and Python."""
from pathlib import Path
import argparse
import csv
import collections
import itertools
import json
import math
import os
import subprocess
import tempfile

HERE=Path(__file__).resolve().parent
AUDIT={
    (25,11):((27126623381,5113857104),(28536296482,3564779979)),
    (19,17):((27033546634,5728427068),(28638892966,3056699221))
}
def rotate(w,c):return w[c:]+w[:c]
def insert(w,g):return w[:g]+(len(w)+1,)+w[g:]

def table(name,head):
    with (HERE/name).open(newline='') as f:
        it=csv.reader(f,delimiter='\t')
        assert next(it)==head.split()
        yield from it

def check(more=False):
    d=json.loads((HERE/'result.json').read_bytes())
    w=tuple(d['parent'])
    assert sorted(w)==list(range(1,37))
    old=HERE.parent/'row-36-global'/'result.json'
    if old.exists():
        prev=json.loads(old.read_bytes())
        assert d['parent']==prev['word'] and d['parent_score']==prev['winner'][2]
    jobs=[]
    def add(v,method,z):
        h=0 if method=='exact' else int(method)
        assert (method=='exact' or 1<=h<len(v)) and 0<z<=1<<(len(v)-1)
        jobs.append((v,h,z))
        return z,h
    levels={}
    for m,x,h,z in table('levels.tsv','n first width contribution'):
        m,x,z=map(int,(m,x,z))
        assert 1<=x<=m<=36 and (m,x) not in levels
        a=tuple(i for i in w if i<=m)
        levels[m,x]=add(rotate(a,a.index(x)),h,z)
    assert len(levels)==666
    def parent(v):
        parts=[levels[m,next(i for i in v if i<=m)] for m in range(1,37)]
        return sum(z for z,h in parts),any(h for z,h in parts)
    parents=[parent(rotate(w,c)) for c in range(36)]
    assert parents[0]==(d['parent_score'],False)
    assert all(p<parents[0][0] for p,h in parents[1:])
    totals={}
    for c,g,p,h,z,t in table('children.tsv','cut slot parent width contribution total'):
        c,g,p,z,t=map(int,(c,g,p,z,t))
        assert 0<=c<36 and 0<=g<=36 and (c,g) not in totals
        assert p==parents[c][0] and p+z==t
        word=insert(rotate(w,c),g)
        _,width=add(word,h,z)
        totals[c,g]=t,parents[c][1] or width!=0,word
    literal={rotate(insert(w,g),c) for c in range(37) for g in range(37)}
    assert len(totals)==len(literal)==1332
    assert literal=={v for t,h,v in totals.values()}
    order=sorted(totals,key=lambda p:-totals[p][0])
    assert max(v[0] for (c,g),v in totals.items()if (c+g)%36)==109953215833
    assert totals[5,31][0]==109988338123==totals[order[2]][0]
    best=[]
    for rank,key in enumerate(('winner','second')):
        c,g,t=d[key]
        assert order[rank]==(c,g) and totals[c,g][:2]==(t,False)
        assert t>totals[order[rank+1]][0]
        assert t-parents[c][0]==sum(s for s,n in AUDIT[c,g])
        best.append(totals[c,g][2])
    winner=best[0]
    assert winner==tuple(d['word'])
    assert d['winner'][2]-d['second'][2]==d['margin']
    assert d['winner'][2]+1-2*(d['parent_score']+1)==d['inclusive_gain']>0
    print('Levels',collections.Counter(h for v,h,z in jobs if len(v)<37))
    print('Children',collections.Counter(h for v,h,z in jobs if len(v)==37))
    print('First',d['winner'],'second',d['second'],'remaining upper bound',totals[order[2]][0])
    dist=[(i-j,abs(x-y)) for i,x in enumerate(winner) for j,y in enumerate(winner[:i])]
    assert d['breadth']==min(a+b for a,b in dist)
    assert d['circular_breadth']==min(min(a,37-a)+b for a,b in dist)
    profiles=[[],[]]
    for k,x,y in table('profile.tsv','length winner second'):
        k=int(k)
        for s,q in zip((x,y),profiles):
            assert len(q)+1==k and 0<int(s)<=min(math.comb(37,k),math.factorial(k))
            q.append(int(s))
    for j,k in enumerate(('winner','second')):
        assert len(profiles[j])==37 and sum(profiles[j])==d[k][2]
    def pattern(cut):
        keep=bytes(i for i in range(1,38) if i not in cut)
        return bytes(winner).translate(bytes.maketrans(keep,bytes(range(len(keep)))),bytes(cut))
    for k in range(1,7 if more else 4):
        seen={pattern(c)for c in itertools.combinations(range(1,38),k)}
        assert len(seen)==profiles[0][36-k]
        print('Deleted',k,'distinct',len(seen),'shortfall',math.comb(37,k)-len(seen))
    pairs=[((1,2,3,4,5,27),(2,3,4,5,6,27)),((3,4,5,6,7,29),(4,5,6,7,8,29))]
    assert all(pattern(a)==pattern(b) and a!=b for a,b in pairs)
    assert len({pattern(a)for a,b in pairs})==math.comb(37,6)-profiles[0][30]==2
    return jobs,best,profiles,[d['audit_visits'],d['second_visits']]

def build(name,tmp):
    exe=Path(tmp)/(name+('.exe' if os.name=='nt' else ''))
    subprocess.run([os.environ.get('CXX','c++'),'-O3','-std=c++20',str(HERE/(name+'.cpp')),'-o',str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
    return str(exe)

def replay(score,slices,job):
    w,h,z=job
    if len(w)==37 and (not h or h>=32):
        args=[slices]+(['cap',str(h)]if h else [])+list(map(str,w))
        a,b,t=[line.split()for line in subprocess.check_output(args,text=True).splitlines()]
        assert [a[0],b[0],t[0]]==['0','1','total']
        assert all(int(a[i])+int(b[i])==int(t[i]) for i in (1,2))
        if not h:
            g=w.index(37)
            c=(36-g)%36
            if (c,g) in AUDIT and g<36 and w[g+1]==16 and w[g-1]==24:
                assert tuple(tuple(map(int,x[1:])) for x in (a,b))==AUDIT[c,g]
        actual=int(t[1])
    else:
        cmd=[score]+(['cap',str(h)] if h else ['exact'])+list(map(str,w))
        actual,visits=map(int,subprocess.check_output(cmd,text=True).split())
        assert visits>=0
    assert actual==z,(w,h,z,actual)

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('mode',nargs='?',default='tables',choices=['tables','deletions','test','scores','profiles','all'])
    args=ap.parse_args()
    if not __debug__:raise SystemExit('Use assertions')
    jobs,words,profiles,visits=check(args.mode in ('deletions','all'))
    if args.mode in ('tables','deletions'):return
    with tempfile.TemporaryDirectory()as tmp:
        score=build('score',tmp)
        slices=build('slice',tmp)
        prefix=build('prefix',tmp)
        if args.mode in ('profiles','all'):
            for j,w in enumerate(words):
                raw=subprocess.check_output([prefix,str(2+j),*map(str,w)],text=True)
                n,v,*p=map(int,raw.split())
                assert n==sum(p) and v==visits[j] and p==profiles[j]
                print('Profile checked',j+1,n,v,flush=True)
        if args.mode in ('scores','all'):
            for i,job in enumerate(jobs,1):
                replay(score,slices,job)
                if i%100==0:print('Checked',i,flush=True)
            print('Verified all',len(jobs),'contributions')

if __name__=='__main__':main()
