"""Exact branch-and-bound lower separation of genuine reciprocal border means.
Superset recursion from disjoint border or repeated least-period chain. All mean
values scaled by 15^ZMAX. At root compare distinct top compositions only.
Nonzero mean gaps <=Hmax/2^R searched, exact zero ignored by injectivity.
"""
from time import time
from functools import lru_cache
from bisect import bisect_left,bisect_right
from heapq import heappush,heappop
from collections import defaultdict
import sys
assert __debug__
B=int(sys.argv[1]) if len(sys.argv)>1 else 85
R=int(sys.argv[2]) if len(sys.argv)>2 else 40
assert 16**11>2*15**11  # log2(16/15)>1/11, hence z<=11 B
ZMAX=11*B;P15=[15**z for z in range(ZMAX+1)];D=P15[ZMAX]
H={(z,o):(1<<(4*(z+o)))*P15[ZMAX-z] for o in range(B//4+1) for z in range(ZMAX+1) if z+o and 1<<(4*(z+o))<=P15[z]<<B}
H[(0,0)]=D
TOPS=sorted((v,z,o) for (z,o),v in H.items() if z+o);HV=[v for v,z,o in TOPS]
ZMAX=max(z for z,o in H)
# Note D denominator original padded bound, retained in all modular steps.
assert D>=15**ZMAX
DZ=len(P15)-1
POWSTEP=[16*P15[DZ-z] for z in range(DZ+1)]
def pure(z,o):
 if o==0:return 16*(H[z,0]-D)
 if z==0:return 16*(H[0,o]-D)//15
 raise AssertionError
@lru_cache(maxsize=None)
def maxmass(z,o,l):
 z=min(z,l);o=min(o,l)
 if l==0:return 0
 # use composition cap but total length may lower rare/zero counts
 vals=[pure(z,0),pure(0,o)]
 if z and o and l>=2:
  om=min(o,l-1);zm=min(z,l-om)
  # maximum reciprocal weight given caps and length achieved by maximizing ones
  assert (zm,om) in H
  vals.append(2*H[zm,om])
 return max(vals)
def req_valid(req,z,o,l):
 if any(a>z or b>o or a+b>l or not(a+b) for a,b in req):return False
 rr=sorted(req,key=lambda x:x[0]+x[1])
 for (a,b),(c,d) in zip(rr,rr[1:]):
  if a>c or b>d or a+b==c+d:return False
 return True
def bounds(st):
 z,o,l,req=st
 if not req_valid(req,z,o,l):return None
 L=sum(H[a,b] for a,b in req);U=maxmass(z,o,l)
 if L>U:return None
 return L,U
EMPTY=(0,0,0,())
@lru_cache(maxsize=50000)
def desc(z,o,req=()):
 n=z+o
 if not req_valid(req,z,o,n):return ()
 req=tuple((a,b) for a,b in req if (a,b)!=(z,o))
 if any(a+b==n for a,b in req):return ()
 if not z or not o:
  # req_valid implies correct pure letter and lesser length
  return ((pure(z,o),EMPTY,0,0),)
 v=H[z,o];ret=[]
 # disjoint/empty proper border
 st=(z//2,o//2,n//2,req)
 bd=bounds(st)
 if bd is not None:ret.append((v,st,*bd))
 # overlapping, least period block mixed; all long borders determined
 for do in range(1,o//2+1):
  for dz in range(1,z//2+1):
   d=dz+do
   if n<=2*d:continue
   k=n//d
   rz=z-k*dz;ro=o-k*do
   if not (0<=rz<=dz and 0<=ro<=do):continue
   chain=tuple((z-i*dz,o-i*do) for i in range(k))
   if any(a+b>=d and (a,b) not in chain for a,b in req):continue
   rem=tuple((a,b) for a,b in req if a+b<d)
   if rz+ro and (rz,ro) not in rem:rem=tuple(sorted(rem+((rz,ro),)))
   st=(dz,do,d-1,rem)
   bd=bounds(st)
   if bd is None:continue
   p=sum(H[a,b] for a,b in chain)
   ret.append((p,st,*bd))
 # no duplicate descriptors with same prefix mass and child state needed
 return tuple(set(ret))
def bitband(x):
 # floor log2(x/D)
 b=x.bit_length()-D.bit_length()
 if b>=0:
  if x<D<<b:b-=1
 else:
  if (x<<(-b))<D:b-=1
 return b
TOPBANDS=defaultdict(list)
for h,z,o in TOPS:TOPBANDS[bitband(h)].append((h,z,o))
# stats
nodes=modskips=intervalskips=leaves=branches=0
mindiff=None
def expand(st,L,U):
 # enumerate all possible top compositions whose mean interval intersects [L,U]
 z,o,l,req=st
 if U<0:return
 if not req and L<=0:yield (0,EMPTY,0,0)
 L=max(1,L)
 # H<=mu<=16H -> H>=L/16, H<=U
 a=bisect_left(HV,(L+15)//16);b=bisect_right(HV,U)
 for i in range(a,b):
  h,zz,oo=TOPS[i]
  if zz>z or oo>o or zz+oo>l or not req_valid(req,zz,oo,zz+oo):continue
  # shrink top mean interval via C bounds
  if zz and oo and 2*h<L:continue
  for pre,st2,lo,hi in desc(zz,oo,req):
   if pre+hi>=L and pre+lo<=U:
    yield pre,st2,lo,hi
def compare(A,B,tol,trail=None):
 global nodes,modskips,intervalskips,leaves,branches,mindiff
 pa,sa,la,ha=A;pb,sb,lb,hb=B
 nodes+=1
 V=pa-pb
 low=V+la-hb;high=V+ha-lb
 if low>tol or high< -tol:
  intervalskips+=1;return
 # Every unknown tail is multiple of 16/15^zcap in scaled units.
 # Nonzero closest total to lattice, if exact multiple nearest nonzero one step.
 Z=max(sa[0],sb[0]);step=POWSTEP[Z]
 rem=V%step;g=min(rem,step-rem) if rem else step
 if g>tol:
  modskips+=1;return
 if ha==0 and hb==0:
  leaves+=1
  if V==0:return
  if abs(V)<=tol:
   print("NEAR_NONZERO",V,tol,"root",trail,"nodes",nodes,flush=True)
   raise SystemExit(2)
  return
 # branch larger unknown interval width (same width choose larger upper bound)
 if (ha-la,ha)>=(hb-lb,hb) and ha:
  L=pb-pa+lb-tol;U=pb-pa+hb+tol
  for pre,st,lo,hi in expand(sa,L,U):
   branches+=1;compare((pa+pre,st,lo,hi),B,tol,trail)
 else:
  L=pa-pb+la-tol;U=pa-pb+ha+tol
  for pre,st,lo,hi in expand(sb,L,U):
   branches+=1;compare(A,(pb+pre,st,lo,hi),tol,trail)
# all distinct top-comp pair descriptors overlapping using sweep in top-weight bands
# compare root pair once, max top band j.
def dominance(U,T):
 z,o=U;a,b=T
 if o==0 and b==1 and a==z:return True
 if z==0 and a==1 and b==o:return True
 if b==0 and o==1 and z==a:return True
 if a==0 and z==1 and o==b:return True
 if U==(0,1) and T==(1,0) or U==(1,0) and T==(0,1):return True
 return False
def rootband(j):
 global nodes
 # top weight gap >=5 bits => by mu<=16H gap big, so include bands j-5..j
 # Compare interval overlaps within window, requiring max actual top band j.
 rows=[]
 for b in range(max(0,j-5),j+1):
  for h,z,o in TOPBANDS.get(b,()):
   for pre,st,lo,hi in desc(z,o):
    # sort exact lower bound; include id and top comp
    rows.append((pre+lo,pre+hi,h,z,o,b,(pre,st,lo,hi)))
 rows.sort(key=lambda x:x[0]);active={};groups=defaultdict(set);heap=[]
 overlaps=0
 # tolerance upper bound across all row tops in this window
 ub=(max((r[2] for r in rows),default=1)+(1<<R)-1)>>R
 for i,row in enumerate(rows):
  lo,hi,h,z,o,b,d=row;T=(z,o)
  while heap and heap[0][0]<lo-ub:
   _,k=heappop(heap)
   q=active.pop(k)
   U=(q[3],q[4]);groups[U].remove(k)
   if not groups[U]:del groups[U]
  # pair only distinct top comp and max b=j
  for U,ks in groups.items():
   if U==T or dominance(U,T):continue
   if b!=j and bitband(H[U])!=j:continue
   for k in ks:
    old=active[k];t=(max(h,old[2])+(1<<R)-1)>>R
    if old[1]<lo-t:continue
    overlaps+=1
    compare(old[-1],d,t,(U,T,j))
  active[i]=row;groups[T].add(i);heappush(heap,(hi,i))
 print("band",j,"rows",len(rows),"overlaps",overlaps,"nodes",nodes,"mod",modskips,"interval",intervalskips,"leaves",leaves,"branches",branches,"cache",desc.cache_info().currsize,flush=True)
 return overlaps
if __name__=='__main__':
 st=time();total=0
 start=int(sys.argv[3]) if len(sys.argv)>3 else 0
 end=int(sys.argv[4]) if len(sys.argv)>4 else B
 for j in range(start,end+1):
  total+=rootband(j)
 print("PASS",B,R,start,end,"topcomps",len(TOPS),"overlaps",total,"nodes",nodes,"mod",modskips,"leaves",leaves,"elapsed",time()-st,flush=True)
 if B==85 and R==40 and start==0 and end==85:
  assert (len(TOPS),total,nodes,modskips,leaves)==(10171,9383,198587,11752,0)
  print("CERTIFICATE TOTALS PASS",flush=True)
