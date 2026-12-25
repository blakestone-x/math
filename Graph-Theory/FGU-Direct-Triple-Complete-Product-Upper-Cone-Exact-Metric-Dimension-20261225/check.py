from itertools import product
def pairs(a,b):
 out=[]
 if a%2==0:
  for i in range(0,a,2):
   for j in range(b):out.append(((i,j),(i+1,(j+1)%b)))
 elif b%2==0:
  for j in range(0,b,2):
   for i in range(a):out.append(((i,j),((i+1)%a,j+1)))
 else:
  for i in range(0,a-3,2):
   for j in range(b):out.append(((i,j),(i+1,(j+1)%b)))
  for j in range(0,b-3,2):
   for i in range(3):out.append(((a-3+i,j),(a-3+(i+1)%3,j+1)))
  for x,y in [((0,0),(1,1)),((0,1),(1,2)),((0,2),(2,0)),((1,0),(2,2))]:
   out.append(((a-3+x[0],b-3+x[1]),(a-3+y[0],b-3+y[1])))
 return out
def big(a,b,c):
 Q=pairs(a,b); assert len(Q)==a*b//2
 W=[]
 for k,((i,j),(i2,j2)) in enumerate(Q):W += [(i,j2,k),(i2,j,k)]
 for k in range(len(Q),c):W += [(i,i,k) for i in range(3)]
 assert len(W)==3*c-a*b//2
 return W
def small(a,c):
 W=[];D=[]
 if c<=2*a:
  assert c>=2*a-1
  W=[(0,0,0)]
  for i in range(1,a):
   D.extend([(i,1),(i,2)])
  if c==2*a:D.append((0,0))
  start=1
 else:
  D=[(i,j) for i in range(a) for j in (1,2)]+[(i,0) for i in range(a)]
  D=D[:min(c,3*a)]
  start=0
 for k,(i,j) in enumerate(D,start):
  W.extend((i,jj,k) for jj in range(3) if j!=jj)
 for k in range(start+len(D),c):W.extend((i,i,k) for i in range(3))
 assert len(W)==(2*c-1 if c<=2*a else max(2*c,3*c-3*a))
 return W
def check(a,b,c,W):
 assert len(set(W))==len(W)
 S=set(W); masks=[[0]*a,[0]*b,[0]*c]
 for q,v in enumerate(W):
  for axis,x in enumerate(v):masks[axis][x] |= 1<<q
 seen=set()
 for v in product(range(a),range(b),range(c)):
  if v in S:continue
  mask=masks[0][v[0]]|masks[1][v[1]]|masks[2][v[2]]
  assert mask not in seen,(a,b,c,v)
  seen.add(mask)
count=0
for a in range(4,9):
 for b in range(4,9):
  for c in range(a*b//2,a*b//2+3):
   check(a,b,c,big(a,b,c))
   count+=1
for a in range(3,13):
 for c in range(2*a-1,3*a+3):
  check(a,3,c,small(a,c));count+=1
print('PASS',count,'exact constructions')
