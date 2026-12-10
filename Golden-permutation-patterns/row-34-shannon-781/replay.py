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
 "row-34-triple-interior/pair-frontier.out":"a49a43d3aedb9d9c9b553385fcd88ddcbed06e5f",
 "row-34-triple-interior/triple-frontier-22m.out":"5f4a7f49595a745ffdd78641317f595419c1aa08",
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
 ap.add_argument("--count",type=int,default=25)
 ap.add_argument("--edge",type=int,default=None)
 ap.add_argument("--frontier",action="store_true")
 ap.add_argument("--address",type=int,nargs=2,action="append")
 ap.add_argument("--budget",type=int,default=40000000)
 ap.add_argument("--cpp",type=Path,default=Path(__file__).resolve().with_name("shannon.cpp"))
 ap.add_argument("--cc",default="g++")
 ap.add_argument("--from-raw",type=Path)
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
 for src in data[7:]:
  for ln in src.splitlines():
   if not ln or not ln[0].isdigit():continue
   c,g,e,_,u,_=map(int,ln.split())
   assert e==(c+g)%N
   W[c,g]=min(W[c,g],u)
 assert sum(u<S for u in W.values())==771
 print("prior empty circles",*[e for e in range(N) if all(u<S for (c,g),u in W.items() if (c+g)%N==e)])
 chosen=sorted(((c,g) for (c,g),u in W.items() if u>=S and (c,g)!=(0,0) and (a.edge is None or (c+g)%N==a.edge)),key=lambda z:(W[z],*z))[:a.count]
 if a.frontier:
  ranked=sorted((a for a in W if W[a]>=S and a!=(0,0)),key=lambda a:(W[a],*a))
  circles=[[x for x in ranked if (x[0]+x[1])%N==e] for e in range(N)]
  chosen=sorted(set(ranked[:60])|{a for e,group in enumerate(circles) if e and len(group)<=2 for a in group})
 if a.address is not None: chosen=[tuple(t) for t in a.address]
 assert chosen
 stream=" ".join(str(old[c]) for c in range(N))+"\n"+"".join(f"{c} {g}\n" for c,g in chosen)
 DD={}
 with TemporaryDirectory() as d:
  exe=Path(d)/"paired"
  if a.from_raw is None: run([a.cc,"-O3","-std=c++20",a.cpp,"-o",exe],check=True)
  for w in (18,):
   R={}
   result=a.from_raw.read_text() if a.from_raw else check_output([exe,str(w),str(a.budget)],input=stream,text=True)
   for c,g,p,*v in rows(result):
    assert (c,g) not in R and p==old[c] and len(v)==34 and all(0<=x<=comb(N,j) for j,x in enumerate(v))
    R[c,g]=v
   assert set(R)==set(chosen)
   DD[w]=R
 for c,g in chosen:
  u=cap(old[c],g,[T[c,g],*(x[c,g] for x in DD.values())])
  u=min(u,W[c,g])
  print(c,g,(c+g)%N,W[c,g],u,int(u<S))
  W[c,g]=u
 print("checked",len(chosen),"excluded",sum(u<S for u in W.values()),"retained",sum(u>=S for u in W.values()))
 print("empty circles",*[e for e in range(N) if all(u<S for (c,g),u in W.items() if (c+g)%N==e)])

if __name__=="__main__":main()
