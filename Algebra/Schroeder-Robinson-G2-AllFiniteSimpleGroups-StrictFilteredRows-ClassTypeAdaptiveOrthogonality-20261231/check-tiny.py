# Source GAP CTblLib 1.3.11-1 ctounit2.tbl MOT("U3(3).2").
# Immutable Debian package source https://sources.debian.org/data/main/g/gap-ctbllib/1.3.11-1/data/ctounit2.tbl .
# ALN identifies alias G2(2). Only cyclotomic entries E(3)-E(3)^2 and opposite,
# whose normalized trace is zero. All tensor partners use real rational sign row2.
from math import lcm
maps={2:[1,1,3,4,2,2,3,8,5,7,1,2,4,6,7,7],3:[1,2,1,1,5,6,2,8,9,5,11,12,11,14,12,12],7:[1,2,3,4,5,6,7,1,9,10,11,12,13,14,15,16]}
A=[1]*16
B=[1]*9+[-1]*7
rows=[A,B,[6,-2,-3,0,-2,2,1,-1,0,1,0,0,0,0,0,0],[7,-1,-2,1,3,-1,2,0,-1,0,1,-3,1,-1,0,0],[14,6,-4,2,-2,2,0,0,0,-2,0,0,0,0,0,0],[14,-2,5,-1,2,2,1,0,0,-1,2,-2,-1,0,1,1],[21,5,3,0,1,1,-1,0,-1,1,3,-1,0,1,-1,-1],[42,2,6,0,-6,-2,2,0,0,0,0,0,0,0,0,0],[27,3,0,0,3,-1,0,-1,1,0,3,3,0,-1,0,0],[56,-8,2,2,0,0,-2,0,0,0,0,0,0,0,0,0],[64,0,-8,-2,0,0,0,1,0,0,0,0,0,0,0,0]]
rr=[]
for i,r in enumerate(rows):
 rr.append(r)
 if i in [2,3,5,6,8]:rr.append([x*y for x,y in zip(r,B)])
assert len(rr)==16 and all(len(r)==16 for r in rr)
orders=[]
for i in range(1,17):
 o=1
 for p,m in maps.items():
  seen={}; j=i
  while j not in seen:
   seen[j]=len(seen);j=m[j-1]
  o*=p**seen[j]
 orders.append(o)
exponent=lcm(*orders)
assert exponent==168 and orders==[1,2,3,3,4,4,6,7,8,12,2,4,6,8,12,12]
ds=[d for d in range(1,exponent+1) if exponent%d==0]
counts=[[sum(x for x,o in zip(r,orders) if d%o==0) for d in ds] for r in rr]
mins=list(map(min,counts))
zeros=[(i+1,d) for i,c in enumerate(counts) for d,v in zip(ds,c) if v==0]
assert mins==[1,1,1,0,4,5,12,14,10,21,21,36,26,25,48,54]
assert zeros==[(4,84),(4,168)] and min(mins)>=0
print('G2(2): orders',orders,'exponent',exponent,'divisors',len(ds),'minima',mins,'zeros',zeros,'PASS')

