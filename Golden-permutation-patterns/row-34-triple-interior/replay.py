#!/usr/bin/env python3
from hashlib import sha1
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run, check_output
from math import comb,factorial
from collections import Counter
import argparse,json

S=13184901083
N=33
FILES={
 "row-34-static-lowbreadth/one-swap-tails.txt":"ab9adecc126a875d65fa46eb9f15b828e1458d1d",
 "row-34-static-complete/tails-g0.tsv":"3f05dd77eaae63f743f8a9c5ab3a47f6b24d919e",
 "row-34-static-complete/tails-g1.tsv":"9fb613248dafb808365b84869a0122f9e4ccdfce",
 "row-34-static-complete/tails-g2.tsv":"4edf3e8b22ce51f05387616c0e462395257bf6ad",
 "row-34-three-seams/old-rotation-caps.tsv":"cf8706d0d5a6513c3a7263282ebbda8169215c9b",
 "row-34-static-complete/all-1122-uppers.tsv":"5896bb88c483369bb504b0ca5b4e0ad02ac620e9",
 "row-34-endpoint-overlap-bulk/verify.js":"3d8fd164ce14bbda306e92b4c41d93444fcb520a",
}
def rows(s):
 return [tuple(map(int,l.split())) for l in s.splitlines()]
def lock(root,p):
 b=(root/p).read_bytes()
 assert sha1(f"blob {len(b)}\0".encode()+b).hexdigest()==FILES[p],p
 return b.decode()
def cap(p,g,T):
 return p+sum(min((min(j,g)-max(0,j-(N-g))+1)*factorial(j),*(v[j] for v in T)) for j in range(N+1))

def main():
 assert __debug__
 ap=argparse.ArgumentParser()
 ap.add_argument("data_root",type=Path,help="Golden-permutation-patterns directory")
 ap.add_argument("--count",type=int,default=30)
 ap.add_argument("--edge",type=int,default=None)
 ap.add_argument("--frontier",action="store_true")
 ap.add_argument("--address",type=int,nargs=2,action="append")
 ap.add_argument("--budget",type=int,default=2200000)
 ap.add_argument("--cpp",type=Path,default=Path(__file__).resolve().with_name("triple.cpp"))
 ap.add_argument("--cc",default="g++")
 a=ap.parse_args()
 data=[lock(a.data_root,p) for p in FILES]
 old={c:r for c,_,_,r in rows(data[4])}
 assert sorted(old)==list(range(N))
 full={(c,g):u for c,g,e,u in rows(data[5]) if e==(c+g)%N}
 assert len(full)==1122
 T={}
 for src in data[:4]:
  for c,g,p,*v in rows(src):
   assert (c,g) not in T and len(v)==34 and p>=old[c]
   assert all(0<=x<=comb(N,j) for j,x in enumerate(v))
   assert cap(old[c],g,[v])==full[c,g]
   T[c,g]=v
 assert len(T)==1122
 W=dict(full)
 old_corrections={(13,3):13153148869,(13,0):13014986611,(12,33):13014986611,(0,33):13184577937}
 for r in json.loads(data[6].split("const rows=",1)[1].split(";\n",1)[0]):
  old_corrections[r["c"],r["s"]]=r["upper"]
 for address,u in old_corrections.items():W[address]=min(W[address],u)
 assert sum(u<S for u in W.values())==733
 chosen=sorted(((c,g) for (c,g),u in W.items() if u>=S and (c,g)!=(0,0) and (a.edge is None or (c+g)%N==a.edge)),key=lambda z:(W[z],*z))[:a.count]
 if a.frontier:
  EDGES={3,4,5,6,9,10,11,14,15,18,23,24,25,26,27,29}
  chosen=sorted(set(chosen)|{(c,g) for (c,g),u in W.items() if u>=S and (c,g)!=(0,0) and (c+g)%N in EDGES})
 if a.address is not None: chosen=[tuple(t) for t in a.address]
 assert chosen
 stream=" ".join(str(old[c]) for c in range(N))+"\n"+"".join(f"{c} {g}\n" for c,g in chosen)
 DD={}
 with TemporaryDirectory() as d:
  exe=Path(d)/"paired"
  run([a.cc,"-O3","-std=c++20",a.cpp,"-o",exe],check=True)
  for w in (12,15,18):
   R={}
   for c,g,p,*v in rows(check_output([exe,str(w),str(a.budget)],input=stream,text=True)):
    assert (c,g) not in R and p==old[c] and len(v)==34 and all(0<=x<=comb(N,j) for j,x in enumerate(v))
    R[c,g]=v
   assert set(R)==set(chosen)
   DD[w]=R
 for c,g in chosen:
  u=cap(old[c],g,[T[c,g],*(x[c,g] for x in DD.values())])
  assert u<=W[c,g]
  print(c,g,(c+g)%N,W[c,g],u,int(u<S))
  W[c,g]=u
 print("checked",len(chosen),"excluded",sum(u<S for u in W.values()),"retained",sum(u>=S for u in W.values()))
 print("empty circles",*[e for e in range(N) if all(u<S for (c,g),u in W.items() if (c+g)%N==e)])

if __name__=="__main__":main()
