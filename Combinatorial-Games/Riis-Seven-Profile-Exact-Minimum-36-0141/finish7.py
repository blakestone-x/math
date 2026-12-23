# Derived from Soren Riis, version 1.0.0, Apache-2.0; modified December 2026 by Blake Stone's research project to extend this exact census to lengths 34 and 35 and seven distinct profiles.
from crossing import *
from itertools import combinations
def record(n):
 W=list(alltypes(n))
 rows=[tuple(map(int,z.split())) for z in Path(f'fine{n}.txt').read_text().splitlines()]
 parts=list(components(rows,7))
 print('components',len(parts),flush=True)
 def scc(V,arcs):
  A={i:{i}|{v for u,v in arcs if u==i} for i in V}
  for j in V:
   for i in V:
    if j in A[i]:A[i]|=A[j]
  return max((sorted(j for j in V if j in A[i] and i in A[j]) for i in V),key=len)
 def cycle(V,arcs):
  def rec(a):
   if len(a)==7:return a if (a[-1],a[0]) in arcs else None
   for j in V:
    if j not in a and (a[-1],j) in arcs:
     z=rec(a+[j])
     if z:return z
   return None
  for v in V:
   z=rec([v])
   if z:return z
 def apply(V,l,r):
  arcs=set();event=[]
  for i,j in combinations(V,2):
   X,Y=W[i],W[j]
   d,g=slope(X,Y,l,r)
   if not d:raise ArithmeticError(('slope',i,j))
   if d<0:X,Y,i,j,g=Y,X,j,i,-g
   a,b=sign(X,Y,l),sign(X,Y,r)
   assert a<=b
   arcs.add((i,j) if a>0 else (j,i))
   if a<b:
    fl,fh=value(X,Y,l),value(X,Y,r)
    t=l-fl*(r-l)//(fh-fl)
    event.append([t,i,j,(X,Y,g)])
  for it in range(30):
   event.sort(key=lambda e:e[:3]);good=True
   for left,right in zip(event,event[1:]):
    t=(left[0]+right[0])//2
    try:
     if sign(*left[3][:2],t)<0 or sign(*right[3][:2],t)>0:good=False;break
    except AssertionError:good=False;break
   if good:break
   for e in event:e[0]=max(l,min(r,point(e[3],e[0])))
  else:raise ArithmeticError('root order')
  splits=[l]+[(u[0]+v[0])//2 for u,v in zip(event,event[1:])]+[r]
  best=0
  for i in range(len(event)+1):
   if i:
    _,x,y,_=event[i-1];arcs.remove((y,x));arcs.add((x,y))
   A=scc(V,arcs);best=max(best,len(A))
   if len(A)>=7:
    p=splits[i];z=cycle(A,arcs);assert z
    assert all(sign(W[a],W[b],p)>0 for a,b in zip(z,z[1:]+z[:1]))
    print('WIN',p,G,z,[W[j] for j in z],flush=True);return best
  return best
 fail=[];largest=0
 for k,v in enumerate(parts):
  V=sorted({i for x in v for i in x[:3]});l=min(z[3] for z in v)<<36;r=max(z[4] for z in v)<<36
  try:best=apply(V,l,r);largest=max(largest,best);print('COMPONENT',k,len(V),len(v),'max SCC',best,flush=True)
  except (AssertionError,ArithmeticError) as e:fail.append((V,l,r,str(e)));print('FAIL',k,len(V),e,flush=True)
 print('FAILURES',len(fail),fail,flush=True)
 assert not fail and largest<7, ('exclusion failed',largest,fail)
 print('EXCLUSION PASS',n,'largest SCC',largest,flush=True)
if __name__=='__main__':record(int(sys.argv[1]))

