from itertools import permutations, combinations
E=list(combinations(range(8),2))
def dot(a,x):return (a&x).bit_count()%2
A=list(range(1,8))
options={}
examples={}
for a in A:
 for v in A:
  if dot(a,v):continue
  op=[]
  for z in permutations(range(1,8)):
   p=(0,)+z
   if p>tuple((-i)%8 for i in p):continue
   if any((p[x]%2)!=dot(a,x) for x in range(8)):continue
   if any((p[x^v]-p[x])%8!=4 for x in range(8)):continue
   mask=sum((1<<j) for j,(x,y) in enumerate(E) if (p[x]-p[y])%8 in (1,7))
   op.append(mask); examples[(a,v,mask)]=p
  assert len(op)==8 and len(set(op))==8,(a,v,len(op))
  options[a,v]=op
matches=[v for v in permutations(A) if all(not dot(a,b) for a,b in zip(A,v))]
print('Fano perfect matchings:',len(matches),'options per pair',len(next(iter(options.values()))))
visits=0
solutions=[]
for vs in matches:
 # recurse each col; ones and twos disjoint bitsets
 def rec(k,ones,twos,chosen):
  global visits
  visits+=1
  if k==7:
   assert twos==(1<<28)-1
   solutions.append((vs,chosen)); return
  a=A[k]; v=vs[k]
  for mask in options[a,v]:
   if mask&twos:continue
   newtwo=twos|(ones&mask)
   newone=ones^mask
   # all edge pairs have four potential columns, require two
   rec(k+1,newone,newtwo,chosen+[mask])
 rec(0,0,0,[])
print('nodes',visits,'solutions',len(solutions))
if solutions:
 vs,chosen=solutions[0]
 mat=[examples[a,v,m] for a,v,m in zip(A,vs,chosen)]
 print('witness',mat)
 for x,y in E:
  d=sorted(min((p[x]-p[y])%8,(p[y]-p[x])%8) for p in mat); assert d==[1,1,2,2,3,3,4],(x,y,d)
