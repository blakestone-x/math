"""Exact finite exclusion for Riis p=1/16: all full common compositions with >=4 ones, length>=16, full weight<56 bits. Standard Python 3 only. Descriptor recursion and modular pruning search all possible residual rank inversion pairs; every shared parent extension satisfying necessary kernel bound passes strict corrected-rank inequality. See manuscript for proof, source and dependencies."""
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
B=56
R=160 # dyadic upper-bound probability scale
assert 16**11>2*15**11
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
  if a>c or b>d or a+b==c+d or (a>0 and a==c) or (b>0 and b==d):return False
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
  return ((pure(z,o),EMPTY,0,0,tuple((j,0) for j in range(z,0,-1)) if z else tuple((0,j) for j in range(o,0,-1))),)
 v=H[z,o];ret=[]
 # disjoint/empty proper border
 st=(z//2,o//2,n//2,req)
 bd=bounds(st)
 if bd is not None:ret.append((v,st,*bd,((z,o),)))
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
   st=(min(dz,rz+dz-1),min(do,ro+do-1),d-1,rem)
   bd=bounds(st)
   if bd is None:continue
   p=sum(H[a,b] for a,b in chain)
   ret.append((p,st,*bd,chain))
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

from fractions import Fraction as F
from itertools import combinations
from math import comb
NUS=1<<R
def allowedfull(z,o):
 # at least four ones, at least 16 total (known min length), full W<56
 return o>=4 and z>=1 and z+o>=16 and (1<<(4*(z+o))) < P15[z]<<B
@lru_cache(maxsize=None)
def nub(z,o):
 # largest n*u in any mixed full supercomposition with >=4 ones, n>=16, W<B
 O=max(o,4);Z=max(z,1,16-O);n=O+Z
 if Z>=len(P15) or not allowedfull(Z,O):return 0
 return ((NUS*n*P15[Z])+(1<<(4*n))-1)>>(4*n)
# Enumerate necessary overlap parents of each possible residual leader.
# A parent C is the shared largest entry just before distinct residual leaders.
# C itself might have low one count but must admit a valid full supercomposition.
overlap=defaultdict(set)
fulltops=[(z,o) for _,z,o in TOPS if nub(z,o)>0]
for z,o in fulltops:
 if not z or not o:continue
 n=z+o
 for do in range(1,o//2+1):
  for dz in range(1,z//2+1):
   d=dz+do
   if n<=2*d:continue
   k=n//d
   rz=z-k*dz;ro=o-k*do
   if 0<=rz<=dz and 0<=ro<=do:overlap[z-dz,o-do].add((z,o))
print("parents overlap leaders",len(overlap),"edges",sum(map(len,overlap.values())),flush=True)
def can_dis(U,C):return C[0]>=2*U[0] and C[1]>=2*U[1]
@lru_cache(maxsize=None)
def maxnu1(U):
 z,o=U
 return max(nub(2*z,2*o),max((nub(*C) for C in overlap.get(U,())),default=0))
@lru_cache(maxsize=100000)
def maxnu2(U,V):
 q=nub(2*max(U[0],V[0]),2*max(U[1],V[1]))
 OU=overlap.get(U,());OV=overlap.get(V,())
 for C in OU:
  if can_dis(V,C) or C in OV:q=max(q,nub(*C))
 for C in OV:
  if can_dis(U,C):q=max(q,nub(*C))
 return q
# Exact candidate profile extension: necessary and sufficient for our profile superset
# (not necessarily genuine existence). Profile tuple descending length.
def can_extend(P,C):
 U=P[0];z,o=C;uz,uo=U;n=z+o;m=uz+uo
 if n<=m or z<uz or o<uo:return False
 d=n-m
 if d>=m:return z>=2*uz and o>=2*uo
 if z==uz or o==uo:return False
 dz=z-uz;do=o-uo;k=n//d;rz=z-k*dz;ro=o-k*do
 if not(0<=rz<=dz and 0<=ro<=do):return False
 long=tuple((z-i*dz,o-i*do) for i in range(1,k))
 if P[:len(long)]!=long:return False
 if len(P)>len(long) and sum(P[len(long)])>=d:return False
 if rz+ro and (rz,ro) not in P:return False
 return True
def parents_pair(A,BB,absdiff,V):
 U=A[0];T=BB[0]
 # we need all possible common parent C within the error threshold.
 # overlapping parents from either leader, plus all disjoint parent compositions.
 for C in set(overlap.get(U,()))|set(overlap.get(T,())):
  if 2*nub(*C)*absdiff>=V*NUS and can_extend(A,C) and can_extend(BB,C):yield C
 zmin=2*max(U[0],T[0]);omin=2*max(U[1],T[1])
 for o in range(omin,B//4+1):
  for z in range(zmin,11*B+1):
   if not z+o or (z,o) not in H:break
   C=(z,o)
   if 2*nub(z,o)*absdiff<V*NUS: # bound monotone z once n>=16; remains nonincreasing
    break
   if can_extend(A,C) and can_extend(BB,C) and C not in overlap.get(U,()) and C not in overlap.get(T,()):yield C
def dominance(U,T):
 z,o=U;a,b=T
 if o==0 and b==0 or z==0 and a==0:return True # nested pure runs
 if o==0 and b==1 and a==z:return True
 if z==0 and a==1 and b==o:return True
 if b==0 and o==1 and z==a:return True
 if a==0 and z==1 and o==b:return True
 if U==(0,1) and T==(1,0) or U==(1,0) and T==(0,1):return True
 return False
def signed_sums(A,B):
 # both descending, combine at common lengths before suffix-sum check
 dic=defaultdict(int)
 for z,o in A:dic[z+o]-=H[z,o]
 for z,o in B:dic[z+o]+=H[z,o]
 # sum abs actual differences by length
 absdiff=sum(map(abs,dic.values()));s=0;a=b=True
 for i in sorted(dic,reverse=True):
  s+=dic[i];a&=s>=0;b&=s<=0
 return absdiff,s,(a or b)
nodes=modskips=intervalskips=leaves=branches=0
near=0;dom=0;valid=0
seen=set();pairs=[]
def expand(st,L,U):
 z,o,l,req=st
 if U<0:return
 if not req and L<=0:yield (0,EMPTY,0,0,())
 L=max(1,L)
 a=bisect_left(HV,(L+15)//16);b=bisect_right(HV,U)
 for i in range(a,b):
  h,zz,oo=TOPS[i]
  if zz>z or oo>o or zz+oo>l or not req_valid(req,zz,oo,zz+oo):continue
  if zz and oo and 2*h<L:continue
  for pre,st2,lo,hi,chain in desc(zz,oo,req):
   if pre+hi>=L and pre+lo<=U:yield pre,st2,lo,hi,chain
def compare(A,B,tol,Q):
 global nodes,modskips,intervalskips,leaves,branches,near,dom,valid
 pa,sa,la,ha,ea=A;pb,sb,lb,hb,eb=B
 nodes+=1;V=pa-pb
 low=V+la-hb;high=V+ha-lb
 if low>tol or high< -tol:intervalskips+=1;return
 Z=max(sa[0],sb[0]);step=POWSTEP[Z]
 rem=V%step;g=min(rem,step-rem) if rem else step
 if g>tol:modskips+=1;return
 if ha==0 and hb==0:
  leaves+=1
  if V==0:return # genuine means injective
  P,T=(ea,eb) if ea<=eb else (eb,ea)
  if (P,T) in seen:return
  seen.add((P,T))
  absdiff,v,sg=signed_sums(P,T)
  assert abs(v)==abs(V)
  if sg:dom+=1;return
  if abs(v)*NUS>2*Q*absdiff:return
  near+=1
  C=list(parents_pair(P,T,absdiff,abs(v)))
  if C:
   valid+=1;pairs.append((P,T,C));print("CANDIDATE",P,T,"parents",len(C),flush=True)
  return
 if (ha-la,ha)>=(hb-lb,hb) and ha:
  L=pb-pa+lb-tol;U=pb-pa+hb+tol
  for pre,st,lo,hi,chain in expand(sa,L,U):
   branches+=1;compare((pa+pre,st,lo,hi,ea+chain),B,tol,Q)
 else:
  L=pa-pb+la-tol;U=pa-pb+ha+tol
  for pre,st,lo,hi,chain in expand(sb,L,U):
   branches+=1;compare(A,(pb+pre,st,lo,hi,eb+chain),tol,Q)
def rootband(j):
 rows=[]
 for b in range(max(0,j-6),j+1):
  for h,z,o in TOPBANDS.get(b,()):
   Q=maxnu1((z,o))
   if not Q:continue
   for pre,st,lo,hi,chain in desc(z,o):
    # broaden each actual mean interval by individual 2 nu*mean,
    # necessary for an actual reversed mean comparison with any partner.
    u=pre+hi;l=pre+lo;rad=(2*Q*u+NUS-1)//NUS
    rows.append((l-rad,u+rad,h,z,o,b,(pre,st,lo,hi,chain)))
 rows.sort(key=lambda x:x[0]);active={};groups=defaultdict(set);heap=[]
 overlaps=0;rootprunes=0
 for i,row in enumerate(rows):
  lo,hi,h,z,o,b,d=row;T=(z,o)
  while heap and heap[0][0]<lo:
   _,k=heappop(heap);old=active.pop(k);U=(old[3],old[4]);groups[U].remove(k)
   if not groups[U]:del groups[U]
  for U,ks in groups.items():
   if U==T or dominance(U,T):continue
   if b!=j and bitband(H[U])!=j:continue
   Q=maxnu2(U,T)
   if not Q:continue
   for k in ks:
    old=active[k];A=old[-1]
    TOL=(2*Q*(A[0]+A[3]+d[0]+d[3])+NUS-1)//NUS
    if A[0]+A[2]>d[0]+d[3]+TOL or d[0]+d[2]>A[0]+A[3]+TOL:
     rootprunes+=1;continue
    overlaps+=1;compare(A,d,TOL,Q)
  active[i]=row;groups[T].add(i);heappush(heap,(hi,i))
 print("band",j,"rows",len(rows),"overlaps",overlaps,"rootprunes",rootprunes,"nodes",nodes,"mod",modskips,"leaves",leaves,"near",near,"dom",dom,"valid",valid,flush=True)
 return overlaps

# Explore shared common extensions of the catalog residual profiles and test
# every potential backward corrected-rank edge.
def converted(P):return tuple((z+o,o) for z,o in reversed(P))
def rank(P):
 m=sum(H[x] for x in P);J=sum(sum(x)*H[x] for x in P)
 return F(m,D)+F(J,m)
def rkey(P):return (rank(P),P)
def extend_choices(C):
 z,o=C
 # all possible larger common parent compositions, overlap or disjoint
 for F0 in overlap.get(C,()):yield F0
 for O in range(2*o,B//4+1):
  for Z in range(2*z,11*B+1):
   if (Z,O) not in H:break
   if nub(Z,O)>0:yield (Z,O)
extseen=set();extcount=0;prunes=0;fulltests=0;rankskips=0
def extensions(P,T,absdiff,V):
 global extcount,prunes,fulltests,rankskips,meanback
 assert P[0]==T[0]
 if P>T:P,T=T,P
 key=P,T
 if key in extseen:return
 extseen.add(key);extcount+=1
 C=P[0];z,o=C;n=z+o
 if 2*nub(z,o)*absdiff<abs(V)*NUS:
  prunes+=1;return
 if allowedfull(z,o):
  u=F(P15[z],1<<(4*n))
  assert u>0
  # Exact necessary back-rank possibility via mean kernel inequality / rank gap.
  if abs(V)*u.denominator<=2*n*u.numerator*absdiff:
   rp,rt=rank(P),rank(T)
   # |DeltaR| >25 n² u² S guarantees actual sign follows rank
   tol=25*n*n*u*u*F(absdiff,D)
   assert abs(rt-rp)>tol,("RANK GAP FAILURE",C,P,T,rp,rt,tol)
   rankskips+=1
 for F0 in extend_choices(C):
  if 2*nub(*F0)*absdiff<abs(V)*NUS:continue
  if can_extend(P,F0) and can_extend(T,F0):
   extensions((F0,)+P,(F0,)+T,absdiff,V)
def all_extensions(rows):
 global extcount
 for a,b,parents in rows:
  a=tuple(map(tuple,a));b=tuple(map(tuple,b));parents=list(map(tuple,parents))
  absdiff,V,sg=signed_sums(a,b);assert not sg and V
  for C in parents:
   assert can_extend(a,C) and can_extend(b,C)
   extensions((C,)+a,(C,)+b,absdiff,V)
 print("EXTENSIONS PASS","unique",extcount,"prunes",prunes,"rankskips",rankskips,"direct",fulltests,flush=True)
 assert (extcount,prunes,rankskips,fulltests)==(1980,0,594,0)


# Independent sanity check of descriptor coverage on every word of length <=14.
# The mathematical coverage proof, not this small check, certifies all lengths.
@lru_cache(maxsize=None)
def check_profile(P):
 if not P:return True
 z,o=P[0]
 for pre,st,lo,hi,chain in desc(z,o):
  if P[:len(chain)]!=chain:continue
  T=P[len(chain):];tz,to,l,req=st
  if T and (T[0][0]>tz or T[0][1]>to or sum(T[0])>l):continue
  if any(a not in T for a in req):continue
  if check_profile(T):return True
 return False
def coverage():
 seen=set();cnt=0
 # brute exact border profile directly from binary integer word
 for n in range(1,15):
  for w in range(1<<n):
   cnt+=1
   P=tuple((j-(w&((1<<j)-1)).bit_count(),(w&((1<<j)-1)).bit_count()) for j in range(n,0,-1) if w&((1<<j)-1)==w>>(n-j))
   if P[0] not in H:continue
   seen.add(P)
 for P in seen:
  assert check_profile(P),P
  if len(P)>1 and all(P[0]):assert can_extend(P[1:],P[0]),P
 print("SMALL COVERAGE PASS",cnt,len(seen),flush=True)
def constants():
 # kernel/rank constants for every full composition with >=4 ones and n>=16
 assert F(1)+F(1,15)+F(16,16**4)<F(9,8)
 assert F(16,16**4)<F(1,32) and F(1,16**4)<F(1,256)
 x0=(1-F(1,256)-F(81,64)/16)/F(9,4)
 assert (1-F(1,256))*x0-F(1,16)>F(1,3)
 assert (2+4*F(9,8))*3*F(9,8)<22
 assert (1+F(22,32))/(1-F(1,32))<2
 assert 16**434>= (1<<56)*15**430
 assert 16**433 < (1<<56)*15**429
 print("EXACT RANK/KERNEL CONSTANTS PASS",flush=True)
if __name__=='__main__':
 constants();coverage()
 st=time();total=0
 for j in range(B+1):total+=rootband(j)
 print("CATALOG PASS","overlaps",total,"nodes",nodes,"modskips",modskips,"leaves",leaves,"near",near,"dom",dom,"valid",valid,"parents",sum(len(C) for _,_,C in pairs),"seconds",time()-st,flush=True)
 assert len(pairs)==36 and sum(len(C) for _,_,C in pairs)==1980
 assert all(P[0][1]==Q[0][1]==1 for P,Q,C in pairs)
 all_extensions(pairs)
 print("FULL FINITE EXCLUSION PASS",flush=True)
