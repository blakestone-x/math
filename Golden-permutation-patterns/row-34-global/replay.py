"""Reproduce the greedy step from the literal parent. Run --help for modes."""
import argparse
import collections
import concurrent.futures
import csv
import itertools
import math
import os
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
PARENT = (13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,
          30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21)
WIN = (0,20)
SECOND = (28,5)

def rotate(w,c):
    return w[c:]+w[:c]

def insert(w,g):
    return w[:g]+(len(w)+1,)+w[g:]

def read(name,header):
    with (HERE/name).open(newline="") as f:
        r = csv.reader(f,delimiter="\t")
        assert next(r) == header.split()
        yield from r

def standard(x):
    rank = {v:i for i,v in enumerate(sorted(x))}
    return tuple(rank[v] for v in x)

def check_tables():
    assert sorted(PARENT) == list(range(1,34))
    levels, jobs = {}, []
    for row in read("levels.tsv","n first contribution"):
        n,first,amount = map(int,row)
        assert 1 <= first <= n <= 33 and (n,first) not in levels
        w = tuple(x for x in PARENT if x <= n)
        w = rotate(w,w.index(first))
        assert 1 <= amount <= 1<<(n-1)
        levels[n,first] = amount
        jobs.append((w,0,amount))
    assert len(levels) == 561
    def parent_score(w):
        return sum(levels[n,next(x for x in w if x<=n)] for n in range(1,34))
    old = [parent_score(rotate(PARENT,c)) for c in range(33)]
    assert old[0] == max(old) == 6617973188
    entries,how = {},collections.Counter()
    for row in read("children.tsv","cut slot parent method contribution total"):
        c,g,p,amount,total = map(int,row[:3]+row[4:])
        method = row[3]
        assert method in {"20","25","27","28","exact"}
        h = 0 if method=="exact" else int(method)
        assert 0<=c<33 and 0<=g<=33 and (c,g) not in entries
        assert p==old[c] and 1<=amount<=1<<33 and total==p+amount
        w = insert(rotate(PARENT,c),g)
        entries[c,g] = total,h,w
        how[method]+=1
        jobs.append((w,h,amount))
    # Also implement the board's literal order of operations.
    literal = {rotate(insert(PARENT,g),q) for g in range(34) for q in range(34)}
    assert len(entries)==len(literal)==1122
    assert literal=={w for t,h,w in entries.values()}
    assert how=={"20":1094,"25":14,"27":2,"28":4,"exact":8}
    assert entries[WIN][:2] == (13331594081,0)
    assert entries[SECOND][:2] == (13320361848,0)
    assert all(total<entries[SECOND][0] for i,(total,h,w) in entries.items()
               if i not in (WIN,SECOND))
    winner = entries[WIN][2]
    profile = []
    for row in read("profile.tsv","size count"):
        size,count = map(int,row)
        assert size==len(profile)+1 and 0<count<=min(math.comb(34,size),math.factorial(size))
        profile.append(count)
    assert len(profile)==34 and sum(profile)==entries[WIN][0]
    breadth = min(min(i-j,34-i+j)+abs(x-y)
                  for i,x in enumerate(winner) for j,y in enumerate(winner[:i]))
    assert breadth==7
    for r in (1,2,3):
        s = {standard(w) for w in itertools.combinations(winner,34-r)}
        assert len(s)==math.comb(34,r)==profile[33-r]
    assert sum(profile)+1-2*(old[0]+1)==95647704
    print("Tables consistent. Both candidate constructions give 1122 words.")
    print("Winner",WIN,entries[WIN][0],"runner-up",SECOND,entries[SECOND][0])
    print("Circular breadth",breadth,"two-deletion patterns",profile[31],flush=True)
    return jobs,winner,profile

def compile_cpp(name,folder):
    exe = Path(folder)/(name+(".exe" if os.name=="nt" else ""))
    subprocess.run([os.environ.get("CXX","c++"),"-O3","-std=c++20",
                    str(HERE/(name+".cpp")),"-o",str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
    return str(exe)

def run_audit(exe,winner,profile):
    out = subprocess.check_output([exe,*map(str,winner)],text=True)
    total,visits,*counts = map(int,out.split())
    assert counts==profile and total==sum(profile) and visits==6930580970
    print("Independent position-mask count and all 34 entries verified.",flush=True)

def run_table(exe,jobs,nthreads):
    def task(job):
        word,h,expected = job
        cmd = [exe]+(["cap",str(h)] if h else ["exact"])+list(map(str,word))
        value,visits = map(int,subprocess.check_output(cmd,text=True).split())
        assert value==expected and visits>=0,(word,h,expected,value)
    with concurrent.futures.ThreadPoolExecutor(nthreads) as pool:
        for i,_ in enumerate(pool.map(task,jobs),1):
            if i%100==0: print("checked",i,flush=True)
    print("Recomputed all",len(jobs),"table entries.",flush=True)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode",nargs="?",default="tables",
        choices=["tables","test","winner","all"],
        help="tables checks arithmetic and deletions only. test adds small direct checks. "
             "winner adds an independent full score. all also recomputes every entry.")
    parser.add_argument("--jobs",type=int,default=1,help="number of concurrent score processes")
    args = parser.parse_args()
    if args.jobs<1 or not __debug__:
        raise SystemExit("Use a positive job count and enable assertions.")
    jobs,w,profile = check_tables()
    if args.mode=="tables":
        print("No score recomputation in tables mode.")
        return
    with tempfile.TemporaryDirectory() as tmp:
        score = compile_cpp("score",tmp)
        audit = compile_cpp("audit",tmp)
        if args.mode in ("winner","all"):
            run_audit(audit,w,profile)
        if args.mode=="all":
            run_table(score,jobs,args.jobs)

if __name__=="__main__":
    main()
