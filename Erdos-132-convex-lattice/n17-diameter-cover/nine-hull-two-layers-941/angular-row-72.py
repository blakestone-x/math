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
marked_d=[(0,8),(1,7),(2,5),(3,6)]
marked_t=[(0,3),(0,6),(1,4),(2,8),(4,7),(5,8)]
selection=[(3,5),(0,2),(1,3),(0,4),(1,5),(0,5)]
def screen(box):
 a,b,c=box
 if dv(ad(c,c),su(O,sq(c)))[0]>b[1]:return 0
 a,b,c=at(a),at(b),at(c)
 ca=cm(a,c);cab=cm(ca,b);caab=cm(cab,a)
 z=[caab,cab,ca,c]
 lens={}
 def l(i,j):
  if (i,j) not in lens:
   xx=Z;yy=Z
   for k,(x,y) in enumerate(z):
    u=(-1)**k if i<=k<j else 0
    v=(-1)**(7-k) if i<=7-k<j else 0
    for f in range(abs(u+v)):xx=ad(xx,x if u+v>0 else ne(x))
    for f in range(abs(v-u)):yy=ad(yy,y if v-u>0 else ne(y))
   lens[i,j]=abs2((xx,yy))
  return lens[i,j]
 d=[l(*e) for e in marked_d];t=[l(*e) for e in marked_t]
 D=(max([x[0] for x in d]+[S//4]),min([x[1] for x in d]+[S]))
 T=(max([x[0] for x in t]+[S//4]),min([x[1] for x in t]+[S]))
 if D[0]>D[1] or T[0]>T[1] or D[1]<T[0]:return 0
 row=[l(*e) for e in selection]
 if all(x[1]<y[0] for x,y in zip(row,row[1:])):return 1
 if any(x[0]>T[1] for x in row):return 0
 return 2
B=[((0,(3*S+4)//5),(0,(3*S+4)//5),(0,(27*S+99)//100),0)]
counts=[0,0,0];mx=0
while B:
 *c,depth=B.pop();mx=max(mx,depth)
 a=screen(c);counts[a]+=1
 if a==2:
  assert depth<92,(c,depth,counts)
  j=max(range(3),key=lambda i:c[i][1]-c[i][0])
  q,w=c[j];m=(q+w)//2;assert q<m<w
  for z in ((q,m),(m,w)):
   p=c[:];p[j]=z;B.append((*p,depth+1))
print(counts,mx,flush=True)
