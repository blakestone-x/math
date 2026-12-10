from input import *
for m in range(4,10):
 hist=Counter()
 for U in solve(m):
  vertices={v for e in U for v in e}
  if len(vertices)<8:continue
  p={v:v for v in vertices}
  def find(a):
   while p[a]!=a:a=p[a]
   return a
  cyc=False
  for a,b in U:
   a,b=find(a),find(b)
   if a==b:cyc=True
   else:p[a]=b
  if cyc:continue
  k=len(vertices)-m
  deg=max(sum(v in e for e in U) for v in vertices)
  assert deg<=7,'ear proof requires three retained extreme sites'
  c=profilecaps(U)
  hist[k,c//7,deg,len(vertices)]+=1
 print(m,sorted(hist.items()),flush=True)
