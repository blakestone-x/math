'''Exact necessary-angle exclusion of the symmetric r72 hull. Fixed-point intervals are outward rounded.'''
from itertools import combinations
S=1<<42
Z=(0,0); O=(S,S)
def ad(x,y):return (x[0]+y[0],x[1]+y[1])
def ne(x):return (-x[1],-x[0])
def su(x,y):return ad(x,ne(y))
def mu(x,y):
 q=[a*b for a in x for b in y]
 return min(q)//S,-((-max(q))//S)
def sq(x):
 u,v=x
 return (0 if u<=0<=v else min(u*u,v*v)//S), -((-max(u*u,v*v))//S)
def dv(x,y):
 assert y[0]>0
 g=[((a*S)//b,-((-a*S)//b)) for a in x for b in y]
 return min(i for i,j in g),max(j for i,j in g)
def at(t):
 r=sq(t); den=ad(O,r)
 return (dv(su(O,r),den),dv(ad(t,t),den))
def conj(z):return (z[0],ne(z[1]))
def cm(u,v):
 a,b=u;c,d=v
 return (su(mu(a,c),mu(b,d)),ad(mu(a,d),mu(b,c)))
def ap(u,v):return ad(u[0],v[0]),ad(u[1],v[1])
def sp(u,v):return su(u[0],v[0]),su(u[1],v[1])
def abs2(z):return ad(sq(z[0]),sq(z[1]))
def overlaps(u,v):return max(u[0],v[0])<=min(u[1],v[1])
# Path 4,0,5,1,6,2,7,3,8 with the r68 high-distance marking.
marked_d=[(0,8),(1,4),(1,7),(2,5)]
marked_t=[(0,3),(0,6),(2,8),(3,6),(4,7),(5,8)]
low=[e for e in combinations(range(9),2) if e[1]-e[0]>=2 and e not in marked_d+marked_t]
pat=[0,1,2,1,0,1,0]
def screen(box):
 if box[2][0]>box[0][1]:return 0
 X=[at(t) for t in box]
 z=[X[j] for j in pat]
 lens={}
 def l(i,j):
  key=tuple(pat[i:j-1]);key=min(key,key[::-1])
  if key not in lens:
   if j-i==2:lens[key]=ad(su(O,z[i][0]),su(O,z[i][0]))
   else:
    w=(O,Z)
    for k in reversed(key):w=sp((O,Z),cm(X[k],w))
    lens[key]=abs2(w)
  return lens[key]
 d=[l(*e) for e in marked_d];t=[l(*e) for e in marked_t]
 D=(max([x[0] for x in d]+[S//4]),min([x[1] for x in d]+[S]))
 T=(max([x[0] for x in t]+[S//4]),min([x[1] for x in t]+[S]))
 if D[0]>D[1] or T[0]>T[1] or D[1]<T[0]:return 0
 row=sorted((l(*e) for e in low),key=lambda q:q[1]);k=0;u=-1
 for lo,hi in row:
  if lo>T[1]:return 0
  if lo>u:k+=1;u=hi
 if k>=6:return 1
 return 2
B=[(*([(0,(3*S+4)//5)]*(max(pat)+1)),0)]
counts=[0,0,0];mx=0
while B:
 *c,depth=B.pop();mx=max(mx,depth)
 a=screen(c);counts[a]+=1
 if a==2:
  assert depth<92,(c,depth,counts)
  j=max(range(len(c)),key=lambda i:c[i][1]-c[i][0])
  q,w=c[j];m=(q+w)//2;assert q<m<w
  for z in ((q,m),(m,w)):
   p=c[:];p[j]=z;B.append((*p,depth+1))
print(counts,mx,flush=True)
