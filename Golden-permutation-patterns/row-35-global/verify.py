"""Reproduce a greedy comparison. See --help. Uses the row-34 counter sources."""
from pathlib import Path
from itertools import combinations
import argparse
import collections
import csv
import json
import math
import subprocess
import sys
import tempfile

BASE=Path(__file__).resolve().parent
sys.path.insert(0,str(BASE.parent/"row-34-global"))
from replay import rotate,insert,compile_cpp,run_table

def check(folder,check_more=False):
    def table(name,fields):
        with (folder/name).open(newline="") as stream:
            it=csv.reader(stream,delimiter="\t")
            assert next(it)==fields.split()
            yield from it
    data=json.loads((folder/"result.json").read_bytes())
    w=tuple(data["parent"])
    n=len(w)+1
    assert sorted(w)==list(range(1,n)) and 3<=n<=36
    tasks=[]
    u={}
    for row in table("levels.tsv","n first contribution"):
        m,x,z=map(int,row)
        assert 1<=x<=m<n and (m,x) not in u
        r=tuple(y for y in w if y<=m)
        r=rotate(r,r.index(x))
        assert 0<z<=1<<(m-1)
        u[m,x]=z
        tasks.append((r,0,z))
    assert len(u)==math.comb(n,2)
    def parent(r):
        return sum(u[m,next(y for y in r if y<=m)] for m in range(1,n))
    prev=[parent(rotate(w,i)) for i in range(n-1)]
    assert prev[0]==data["parent_score"]==max(prev)
    totals={}
    methods=collections.Counter()
    for row in table("children.tsv","cut slot parent method contribution total"):
        c,g,p,z,t=map(int,row[:3]+row[4:])
        h=0 if row[3]=="exact" else int(row[3])
        assert row[3]=="exact" or 1<=h<=n-1
        assert 0<=c<n-1 and 0<=g<n and (c,g) not in totals
        assert p==prev[c] and 0<z<=1<<(n-1) and p+z==t
        r=insert(rotate(w,c),g)
        totals[c,g]=t,h,r
        methods[row[3]]+=1
        tasks.append((r,h,z))
    literal={rotate(insert(w,g),j) for g in range(n) for j in range(n)}
    assert len(totals)==len(literal)==n*(n-1)
    assert {r for t,h,r in totals.values()}==literal
    placements=sorted(totals,key=lambda i:-totals[i][0])
    for rank,(c,g,t) in enumerate([data["winner"],data["second"]]):
        assert (c,g)==placements[rank] and totals[c,g][:2]==(t,0)
        assert t>totals[placements[rank+1]][0]
    winner=totals[placements[0]][2]
    assert winner==tuple(data["word"])
    prof=[]
    for line in table("profile.tsv","size count"):
        m,s=map(int,line)
        assert m==len(prof)+1 and 1<=s<=min(math.comb(n,m),math.factorial(m))
        prof.append(s)
    assert len(prof)==n and sum(prof)==data["winner"][2]
    assert sum(prof)+1-2*(prev[0]+1)==data["inclusive_gain"]>0
    distance=[(i-j,abs(x-y)) for i,x in enumerate(winner)
              for j,y in enumerate(winner[:i])]
    assert min(min(a,n-a)+b for a,b in distance)==data["circular_breadth"]
    assert min(a+b for a,b in distance)==data["breadth"]
    for k in range(1,(6 if check_more else 3)+1):
        # Deduplicate byte strings of the standardized subsequences.
        # bytes.translate takes a 256-entry table.
        seen=set()
        for cut in combinations(range(1,n+1),k):
            omitted=set(cut)
            kept=[y for y in range(1,n+1) if y not in omitted]
            ranks=bytes.maketrans(bytes(kept),bytes(range(n-k)))
            seen.add(bytes(winner).translate(ranks,bytes(cut)))
        assert len(seen)==prof[n-k-1]
        print("Deleted",k,"distinct",len(seen),"shortfall",math.comb(n,k)-len(seen))
    if n==35:
        pairs=[((3,4,5,6,7,29),(4,5,6,7,8,29)),
               ((9,22,30,31,32,33),(9,22,31,32,33,34)),
               ((1,2,3,4,5,27),(2,3,4,5,6,27))]
        def after(cut):
            seq=[z for z in winner if z not in cut]
            assert len(seq)==29
            return tuple(sorted(seq).index(z) for z in seq)
        assert all(after(a)==after(b) and a!=b for a,b in pairs)
        assert len({after(a) for a,b in pairs})==math.comb(n,6)-prof[28]==3
    print("All",len(totals),"candidates checked. Methods",dict(methods))
    print("Winner",data["winner"],"second",data["second"],"gain",data["inclusive_gain"],flush=True)
    return tasks,winner,prof,data["audit_visits"]

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("mode",choices=("tables","deletions","test","winner","all"),nargs="?",default="tables")
    ap.add_argument("--folder",type=Path,default=BASE,help="directory holding the four certificate files")
    ap.add_argument("--jobs",type=int,default=1,help="number of concurrent score processes")
    args=ap.parse_args()
    if not __debug__ or args.jobs<1:
        raise SystemExit("Use a positive job count with assertions enabled")
    tasks,winner,prof,visits=check(args.folder,args.mode in ("deletions","all"))
    if args.mode in ("tables","deletions"):
        print("Table and deletion checks only. No C++ counter invoked.")
        return
    with tempfile.TemporaryDirectory() as tmp:
        score=compile_cpp("score",tmp)
        audit=compile_cpp("audit",tmp)
        if args.mode in ("winner","all"):
            answer=subprocess.check_output([audit,*map(str,winner)],text=True)
            value,count,*profile=map(int,answer.split())
            assert value==sum(prof) and count==visits and profile==prof
            print("Winning profile independently verified",value,count,flush=True)
        if args.mode=="all":
            run_table(score,tasks,args.jobs)

if __name__=="__main__":
    main()
