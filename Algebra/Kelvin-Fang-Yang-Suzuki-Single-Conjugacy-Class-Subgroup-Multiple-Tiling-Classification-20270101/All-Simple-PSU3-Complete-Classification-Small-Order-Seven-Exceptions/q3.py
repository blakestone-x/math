from itertools import product
from collections import deque, Counter
p=3; q=3; Q=q*q
# F9: i^2=-1=2
A=[[((a%3+b%3)%3)+3*((a//3+b//3)%3) for b in range(Q)] for a in range(Q)]
M=[[((a%3*b%3+2*(a//3)*(b//3))%3)+3*((a%3*(b//3)+(a//3)*b%3)%3) for b in range(Q)] for a in range(Q)]
def powf(a,k):
 r=1
 while k:
  if k&1:r=M[r][a]
  a=M[a][a];k//=2
 return r
N=[(-a%3)%3 +3*((- (a//3))%3) for a in range(Q)] # negative a mod3 agrees
I=(1,0,0,0,1,0,0,0,1)
J=(0,0,1,0,1,0,1,0,0)
W=(0,0,1,0,2,0,1,0,0)
def mm(x,y):
 return tuple(A[A[M[x[3*i]][y[j]]][M[x[3*i+1]][y[3+j]]]][M[x[3*i+2]][y[6+j]]] for i in range(3) for j in range(3))
def mv(x,y):
 return tuple(A[A[M[x[3*i]][y[0]]][M[x[3*i+1]][y[1]]]][M[x[3*i+2]][y[2]]] for i in range(3))
def tr(x):return tuple(x[3*j+i] for i in range(3) for j in range(3))
def inv(x):return mm(mm(J,tr(tuple(powf(a,q) for a in x))),J)
def P(u,v):return (1,N[powf(u,q)],v,0,1,u,0,0,1)
def D(a):return (a,0,0,0,powf(a,q-1),0,0,0,powf(a,Q-1-q))
Ps=[P(u,v) for u in range(Q) for v in range(Q) if A[A[v][powf(v,q)]][powf(u,q+1)]==0]
Cs=[D(a) for a in range(1,Q)]
Bs=[mm(x,y) for x in Ps for y in Cs]
Bset=set(Bs)
G=Bset|{mm(mm(p,W),b) for p in Ps for b in Bs}
assert len(G)==6048
assert all(mm(mm(J,tr(tuple(powf(a,q) for a in x))),mm(J,x))==I for x in G)
Z=[x for x in Ps if x[5]==0]
B1={mm(x,y) for x in Z for y in Cs}
# nonisotropic line e2; self-polar triangle find mutually orthogonal nonsingular projective points

def canon(v):
 a=next(a for a in v if a);return tuple(M[powf(a,Q-2)][b] for b in v)
pts={canon(v) for v in product(range(Q),repeat=3) if any(v)}
def h(v,w):return A[A[M[powf(v[0],q)][w[2]]][M[powf(v[1],q)][w[1]]]][M[powf(v[2],q)][w[0]]]
O={v for v in pts if h(v,v)==0};U=pts-O
assert len(O)==28
l=(0,1,0)
other=[v for v in U if v!=l and h(v,l)==0]
r=other[0];s=next(v for v in other if v!=r and h(v,r)==0)
T={l,r,s}
M2={g for g in G if canon(mv(g,l))==l}
M3={g for g in G if {canon(mv(g,v)) for v in T}==T}
assert len(M2)==len(M3)==96
assert len(B1)==24
# complete classes by conjugation with all group elements (only 14 *6048)
classes=[]; unseen=set(G)
while unseen:
 x=min(unseen);X={mm(mm(g,x),inv(g)) for g in G};assert X<=G;unseen-=X
 o=1;z=x
 while z!=I:z=mm(z,x);o+=1
 fixed=sum(canon(mv(x,v))==v for v in O)
 classes.append((o,fixed,len(G)//len(X),X))
assert len(classes)==14
print("all classes (order,fixed,centralizer,size)", sorted((o,f,c,len(X)) for o,f,c,X in classes))
for o,f,c,X in sorted(classes,key=lambda a:a[:3]):
 if f!=1:continue
 print('class',o,f,c,'size',len(X))
 for name,H in [('B',Bset),('B1',B1),('M2',M2),('M3',M3)]:
  if len(H)%c:print(name,'not divis');continue
  # class sum counts over coset reps, exact
  unseen=set(G);counts=[]
  while unseen:
   g=min(unseen);cos={mm(g,h) for h in H};assert cos<=unseen;unseen-=cos;counts.append(len(X&cos))
  print(name,'r',len(H)//c,'counts',sorted(Counter(counts).items()))

C2=next(X for o,f,c,X in classes if o==2);C3=set.union(*(X for o,f,c,X in classes if o==3)); C7=set.union(*(X for o,f,c,X in classes if o==7)); C4=set.union(*(X for o,f,c,X in classes if o==4));
# Literal witnesses obtained in deterministic search.
a=(0,0,1,0,2,0,1,0,0);b=(1,0,0,4,1,0,5,5,1)
assert a in C2 and b in C3 and mm(a,b) in C7
L={I};stack=[I]
while stack and len(L)<=168:
 x=stack.pop()
 for gen in (a,b):
  y=mm(x,gen)
  if y not in L:L.add(y);stack.append(y)
assert len(L)==168 and L<=G
print('Lgens',a,b,'n',len(L))
for o,f,c,X in sorted(classes,key=lambda a:a[:3]):
 if len(L)%c or not L&X:
  print('L excluded',o,f,c,'intersection',len(L&X),'divides',len(L)%c==0);continue
 unseen=set(G);counts=[]
 while unseen:
  g=min(unseen);cos={mm(g,h) for h in L};assert cos<=unseen;unseen-=cos;counts.append(len(X&cos))
 print('class',o,f,c,'counts',sorted(Counter(counts).items()),'intersection',len(L&X))
x7=min(C7 & L);S={I}; y=I
for j in range(6):y=mm(y,x7);S.add(y)
assert len(S)==7
N7={g for g in L if mm(mm(g,x7),inv(g)) in S};assert len(N7)==21
for o,f,c,X in classes:
 if o!=7:continue
 for nm,H in [('N7',N7),('S7',S)]:
  unseen=set(G);counts=[]
  while unseen:
   g=min(unseen);cos={mm(g,h) for h in H};assert cos<=unseen;unseen-=cos;counts.append(len(X&cos))
  print('class7',nm,'counts',sorted(Counter(counts).items()))
