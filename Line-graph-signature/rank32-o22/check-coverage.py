#!/usr/bin/env python3
"""Reconcile exact scope receipts; independent literal witness checks have their own programs."""
from collections import Counter
from csv import DictReader
from hashlib import sha256
from pathlib import Path

def read(n,sep):
    with open(n) as f:return list(DictReader(f,delimiter=sep))
def pin(n,s): assert sha256(Path(n).read_bytes()).hexdigest()==s
pin("mitm.tsv","c7cd0b095bdd2f0069ab69fe287b4df555b37a8c43fb559e40835b86392e0fb6")
pin("full-coverage.tsv","531a95e4fac0c45244d080a95d4eb7df47d4f3a005bfa8ca5620627904a4d136")
pin("full-stream-manifest.tsv","9151d68461468197d4324da0dfed460dcbd511957e58bd0745ff96b1876e6933")
C=[tuple(map(int,s.split())) for s in Path("mitm.tsv").read_text().splitlines()]
assert len(C)==385 and [x[0] for x in C]==list(range(385)) and all(x[2]==0 for x in C)
assert sum(x[1] for x in C)==4665
r=read("full-coverage.tsv","\t")
assert [(int(x["seed"]),int(x["admissible_hexagons"]),0,int(x["residual"])) for x in r]==C
assert all(x["residual"]==x["witnessed"] for x in r)
want=Counter({i:n for i,h,b,n in C if n});seen=Counter()
small=[]
for f in ["seed5-audit.txt","small-audit.txt"]:
    for s in Path(f).read_text().splitlines():
        seed,mask,t,v,e,c,m=s.split()
        assert int(mask,16).bit_count()==13 and (int(t),int(v),int(m))==(15,30,15) and int(e)+int(c)==30
        small.append((int(seed),mask))
assert len(small)==len(set(small))==479 and len({x[0] for x in small})==49
for i,_ in small:seen[i]+=1
assert Path("moderate11-audit.txt").read_text().strip()=="seed 11 high17 [0,131072) hex 11 exact_masks 7128 verified_pairs 106920"
seen[11]+=7128
shards=[]
m=read("full-stream-manifest.tsv","\t")
assert len(m)==415
scopes=set()
for line in m:
    i,a,b,h,n=(int(line[k]) for k in ("seed","lo","hi","hex","count"))
    assert (i,a,b) not in scopes and h==C[i][1] and n>0
    scopes.add((i,a,b))
    assert all(len(line[k])==64 and not set(line[k])-set("abcdef0123456789") for k in ("scope_sha256","certificate_sha256"))
    if i==384:shards.append((a//512,a,b,n))
    else:assert (a,b,n)==(0,131072,want[i])
    seen[i]+=n
p=Path("shard384-mitm.tsv").read_text().splitlines()
assert Path("shard384-bnb.tsv").read_text().splitlines()==p
assert sorted(shards)==[tuple(map(int,x.split())) for x in p]==[(j,j*512,(j+1)*512,n) for j,_,_,n in sorted(shards)]
assert len(shards)==256 and seen==want and sum(seen.values())==20486351
print("385 ordinary seeds; 20,486,351 residual masks; all scopes disjoint and reconciled.")
