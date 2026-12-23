#!/usr/bin/env python3
"""Exact integer proposals for six small tight lattice gates. Every literal
must subsequently pass Lean kernel, including coverage and finite shift proof."""
from pathlib import Path
from math import gcd
from functools import lru_cache
import re
D=2**768;DD=2**60;DA=D//DD;AF=49529755329949340511
src=Path('../riis-src/RiisDyadicNumericFormal.lean').read_text()
LB=tuple(map(int,re.search(r'def logBeta:Nat×Nat:=\((\d+),(\d+)\)',src).groups()))
LT=tuple(map(int,re.search(r'def logTwo:Nat×Nat:=\((\d+),(\d+)\)',src).groups()))
def cd(a,b):return (a+b-1)//b
@lru_cache(None)
def rep(z,o):
 p=15**z;q=16**(z+o);lo=D*p//q;hi=cd(D*p,q);r=768//(4*o+z//11)+2
 pl,ph,sl,sh=lo,hi,0,0
 for k in range(1,r+1):
  sl+=pl//k;sh+=cd(ph,k);pl=pl*lo//D;ph=cd(ph*hi,D)
 U=sh+cd(16*ph,15);L=sl
 a=L*D//LB[1];b=cd(U*D,LB[0]);v=a//DA
 assert b<=(v+1)*DA and 0<v<DD
 return v
@lru_cache(None)
def cat(T):
 R=sorted((rep(z,o),z,o) for o in range(1,T//4+1) for z in range(1,11*T+1) if 16**(z+o)<=2**T*15**z)
 assert len(set(v for v,_,_ in R))==len(R)
 return R
P=Path('numeric-tight49');P.mkdir(exist_ok=True)
def L(it):return '['+','.join(it)+']'
def write(p,s):
 if p.exists() and p.read_text()!=s:raise RuntimeError(f'changed {p}')
 p.write_text(s)
order=[]
for T in [11,18,19]:
 R=cat(T);base=f'RiisTight49Catalog{T}';groups=[R[i:i+32] for i in range(0,len(R),32)]
 for i,G in enumerate(groups):
  ns=f'{base}G{i}';s=f'''import RiisDirectCatalogGroupKernelFormal
open RiisDirectNumeric RiisDyadicNumeric
namespace {ns}
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000
def R:List RepRow:={L(f'⟨{z},{o},{v}⟩' for v,z,o in G)}
theorem allValid:R.all (repValid {T})=true:=by decide +kernel
theorem maskR:repMask {T} R={sum(1<<(o*(11*T+1)+z) for _,z,o in G)}:=by decide +kernel
#print axioms allValid
#print axioms maskR
end {ns}
''';write(P/f'{ns}.lean',s);order.append(ns)
 s='\n'.join(f'import {base}G{i}' for i in range(len(groups)))+f'''
open RiisDirectNumeric RiisDyadicNumeric
namespace {base}
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000
def R:List RepRow:={"++".join([f'{base}G{i}.R' for i in range(len(groups))]+['[]'])}
theorem allValid:R.all (repValid {T})=true:=by simp only [R,List.all_append,List.all_nil,{','.join(f'{base}G{i}.allValid' for i in range(len(groups)))},Bool.true_and]
theorem masks_eq:repMask {T} R=expectedMask {T}:=by
  simp only [R,repMask_append,{','.join(f'{base}G{i}.maskR' for i in range(len(groups)))}]
  decide +kernel
theorem strict:adjacentStrict (R.map RepRow.rep)=true:=by decide +kernel
theorem catalog:RepCatalog {T} R:=⟨fun r hr=>List.all_eq_true.mp allValid r hr,masks_eq,strict⟩
def values:List Int:={L(map(str,[0]+[v for v,z,o in R]))}
theorem values_eq:values=reps R:=rfl
#print axioms catalog
#print axioms values_eq
end {base}
''';write(P/f'{base}.lean',s);order.append(base);print('catalog',T,len(R),flush=True)
# Exact direct hom check by all m (actual inverse residues), not CF approximation.
# One/two compressed checker use a valid convergent P/Q=7561/176 with inverse.
p,q=7561,176;u=pow(p,-1,q);t=(p*u-1)//q
for B,E2,T2 in [(85,13,19),(50,12,18)]:
 M=B//4+2;g0=DD//2**5+M+2;g1=DD//2**E2+M+2;g2=DD//2**22+M+2
 A=[0]+[a for a,z,o in cat(11)];C=[0]+[a for a,z,o in cat(T2)]
 def dist(a,b,m):r=(m*AF+a-b)%DD;return min(r,DD-r)
 for g,a,b in [(g0,[0],[0]),(g1,A,[0]),(g2,A,C)]:
  v=min(dist(x,y,m) for x in a for y in b for m in range(-M,M+1) if m or x!=y);assert v>=g;print('B',B,'gap',g,'min',v,flush=True)
 ns=f'RiisTight49Direct{B}';s=f'''import RiisTight49Catalog11
import RiisTight49Catalog{T2}
import RiisDirectCFCompactFormal
import RiisDirectCircleWitnessFormal
open RiisDirectCFSweep RiisDirectCFFilter RiisDirectNumeric RiisDyadicNumeric
namespace {ns}
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000
def M:Nat:={M}
def AF:Nat:={AF}
def gHom:Nat:={g0}
def gOne:Nat:={g1}
def gTwo:Nat:={g2}
def A:List Int:=RiisTight49Catalog11.values
def Bv:List Int:=RiisTight49Catalog{T2}.values
def P:Int:={p}
def Q:Int:={q}
def U:Int:={u}
def T:Int:={t}
theorem alphaExact:alphaRepCheck AF=true:=by decide +kernel
theorem homCheck:(mValues M).all (fun m=>decide (m=0∨(gHom:Int)≤min ((m*(AF:Int))%(DD:Int)) ((DD:Int)-(m*(AF:Int))%(DD:Int))))=true:=by decide +kernel
theorem circleHom:DirectCircleWitness M 5 gHom AF [0] [0]:=by
  refine ⟨alphaExact,by decide,?_⟩
  intro a b m ha hb hm _ _ hne
  have Ea:a=0:=by simpa using ha
  have Eb:b=0:=by simpa using hb
  subst a;subst b
  have E:=of_decide_eq_true (List.all_eq_true.mp homCheck m (mValues_coverage M m hm))
  rcases E with E|E
  · exact False.elim (hne.elim (fun H=>H E) (fun H=>H rfl))
  · simpa using E
-- Exact compressed circular theorem, not native evaluation.
theorem oneCheck:compactBlockCheck (DD:Int) Q P U (AF:Int) (M:Int) (gOne:Int) A [0]=true:=by decide +kernel
theorem twoCheck:compactBlockCheck (DD:Int) Q P U (AF:Int) (M:Int) (gTwo:Int) A Bv=true:=by decide +kernel
theorem circleOne:DirectCircleWitness M {E2} gOne AF A [0]:=by
  refine ⟨alphaExact,by decide,?_⟩
  intro a b m ha hb hm _ _ hne
  exact filtered_circle_compact_sound _ Q P U T _ _ _ A [0] (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) oneCheck a b m ha hb (by omega) hne
theorem circleTwo:DirectCircleWitness M 22 gTwo AF A Bv:=by
  refine ⟨alphaExact,by decide,?_⟩
  intro a b m ha hb hm _ _ hne
  exact filtered_circle_compact_sound _ Q P U T _ _ _ A Bv (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) twoCheck a b m ha hb (by omega) hne
#print axioms circleHom
#print axioms circleOne
#print axioms circleTwo
end {ns}
''';write(P/f'{ns}.lean',s);order.append(ns)
(P/'order.txt').write_text('\n'.join(order)+'\n')
