#!/usr/bin/env python3
"""Exact independent all-pair direct-circle certificate replay.
This intentionally does not use the Lean interval sweep. Every representative
pair is considered and screened by the mathematically proved CF filter.
A PASS is integer arithmetic only, not a Lean proof or real-log bridge.
"""
from pathlib import Path
import ast,re,sys
D=1<<60

def const(source,name):
 return int(re.search(r'^def '+name+r'\s*:\s*Nat\s*:=\s*(\d+)\s*$',source,re.M).group(1))
def values(T):
 s=Path(f'RiisDirectCatalogT{T}GroupedFormal.lean').read_text()
 return ast.literal_eval(re.search(r'^def values\s*:\s*List Int\s*:=\s*(\[[^\n]+\])\s*$',s,re.M).group(1))
def check(stage):
 t1,t2=(25,33) if stage==3763 else (26,35)
 s=Path(f'RiisDirectStage{stage}FullData.lean').read_text()
 a,b=values(t1),values(t2);AF,M=const(s,'AF'),const(s,'M')
 assert len(set(a))==len(a) and len(set(b))==len(b) and all(0<=x<D for x in a+b)
 for mode,bs,P,Q,U,T,g in [('ONE',[0],832526,19379,5404,232157,const(s,'gOne')),('TWO',b,9389943,218573,199194,8557417,const(s,'gTwo'))]:
  E=Q*AF-P*D;H=Q*g+M*abs(E)
  assert H<D and Q>2*M and P*U==1+T*Q
  near=0;valid=0;minimum=D;argmin=None
  for x in a:
   for y in bs:
    q,r=divmod(Q*(x-y),D)
    if r>H and D-r>H:continue
    near+=1
    for h in (q,q+1):
     res=(-h*U)%Q
     for m in (res,res-Q):
      if not -M<=m<=M or (m==0 and x==y):continue
      valid+=1
      rr=(m*AF+x-y)%D;gap=min(rr,D-rr)
      assert gap>=g,(stage,mode,x,y,m,gap,g)
      if gap<minimum:minimum,argmin=gap,(x,y,m)
  print(stage,mode,'representatives',len(a),len(bs),'near pairs',near,'signed checks',valid,'minimum screened',minimum,'required',g,'margin',minimum-g,'at',argmin,'PASS',flush=True)
if __name__=='__main__':check(int(sys.argv[1]) if len(sys.argv)>1 else 3763)
