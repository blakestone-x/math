from itertools import product,combinations
from collections import Counter
ct=Counter(); maxes=Counter()
def walk(s,t,path=((1,1),)):
 i,j=path[-1]
 if (i,j)==(s,t):
  yield path
 else:
  for a,b in ((1,0),(0,1),(1,1)):
   if i+a<=s and j+b<=t and ((a,b)!=(1,1) or all(q[0]==p[0] or q[1]==p[1] for p,q in zip(path,path[1:]))):
    yield from walk(s,t,path+((i+a,j+b),))
def E(x,y):return frozenset((x,y))
for s,t in product(range(1,6),repeat=2):
 X=list(range(1,s+1));Y=list(range(-1,-t-1,-1))
 H=['P']+X+['R','Q']+Y+['V','T']
 for path in walk(s,t):
  g=1+sum(i!=a and j!=b for (i,j),(a,b) in zip(path,path[1:]))
  for ar in list(product(range(2),repeat=4)):
   if ar.count(0)>2-g:continue
   for old in product(range(2),repeat=2):
    high=set(E(a,b)for a,b in ['PQ','QT','TR','RV'])|set(E(i,-j)for i,j in path)
    arms=[('Q',1),('V',s),('P',-1),('R',-t)]
    high.update(E(*e) for e,l in zip(arms+['PR','VQ'],ar+old)if l)
    def flank(a,b):return any(E(a,H[(H.index(b)+i)%len(H)]) in high for i in (-1,1))
    cand=set(E(a,b) for a,b in combinations(H,2)if flank(a,b)and flank(b,a))-high
    for (a,b),e in zip([('T',-1),('T',s),('Q',-t),('R',1)],[2,1,3,0]):
     if E(a,b)in cand:assert ar[e]
     cand.discard(E(a,b))
    for x,y in arms+['PR','VQ']:cand.discard(E(x,y))
    if s==t==1:assert cand<={E('P','V'),E('Q','R')}
    else:
     assert not cand&{E('P','V'),E('Q','R')}
     assert len(cand)<=s+t-g,(s,t,g,cand)
    ct['words']+=1
for ks in product(range(4),repeat=3):
 k=sum(ks)
 if not 1<=k<=3:continue
 for J in product(range(2),repeat=5):
  j=sum(J);m=sum(J[3:]);loaded=[k0>0 for k0 in ks]
  sel=[b for b,l in zip(J,loaded)if l]
  for i,e in product(range(4),range(5)):
   if e+j<6+k+i:continue
   if all(sel):
    a=5-e+k;b=10+2*i+k;c=1 if m==2 else 3-m+i
   elif any(sel):
    assert (k,e,j,i,m)==(2,4,4,0,2)
    a,b,c=5,13,1
   elif m==2 and i==0:a,b,c=6,12,1
   else:
    assert (j,m,i) in [(4,2,1),(3,1,0)]and k==1 and e==4
    a,b,c=2,12+4*i,1 if m==2 else 5
   assert a+b+c<=19
   ct['no-cut']+=1
  if m:continue
  for i,f,g in product(range(2),range(2),range(1,3)):
   if g+i+k+f>j:continue
   if not all(sel):assert (k,j,g,i,f)==(1,2,1,0,0)
   z=f+k+2*(k==2)+4*i if all(sel)else 4
   assert 2+10+z<=19 and -1+5+z<=5+k+j+i
   ct['cut']+=1
print(dict(ct))
