import sympy as S,itertools,json,time
x=S.symbols('x');Q=lambda a:S.Poly(a,x,domain=S.QQ)
z=Q(0);one=Q(1);v=Q(x);u=one+v-v*v*S.Rational(1,2)
V=[(one,u),(one,-u),(-v*S.Rational(1,2),-3*v*S.Rational(1,2))]
def rot(p):a,b=p;return (-(a+b)*S.Rational(1,2),(3*a-b)*S.Rational(1,2))
V=V+[rot(p) for p in V]+[rot(rot(p)) for p in V]
def norm(p):a,b=p;return a*a+b*b*S.Rational(1,3)
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def dist(a,b):return norm(sub(a,b))
C=json.load(open('words.json'));word=C['343']
E=list(itertools.combinations(range(9),2));I={e:i for i,e in enumerate(E)}
for w in C.values():
 assert all(w[k]==w[I[tuple(sorted(((i+3)%9,(j+3)%9)))]] for k,(i,j) in enumerate(E))
 assert all(w[k]==w[I[tuple(sorted(((1-i)%9,(1-j)%9)))]] for k,(i,j) in enumerate(E))
assert C['344']==[5 if a==4 else 4 if a==5 else a for a in C['343']]
for w in C.values():
 assert w[I[(0,4)]]==w[I[(0,5)]]==7
 blocks=[]
 for a,b,c,d in itertools.combinations(range(9),4):
  edge=lambda i,j:w[I[tuple(sorted((i,j)))]]
  if edge(a,c)==edge(b,d) and (edge(a,b)==edge(c,d) or edge(a,d)==edge(b,c)):
   H={a,b,c,d};k=0
   while k<len(blocks):
    if len(H&blocks[k])>=3:H|=blocks.pop(k);k=0
    else:k+=1
   blocks.append(H)
 assert {0,1,3,4,6,7} in blocks
L={}
for (a,b),r in zip(itertools.combinations(range(9),2),word):
 d=dist(V[a],V[b]);assert r not in L or L[r]==d;L[r]=d
L=[L[i] for i in range(1,8)];assert len(set(map(str,L)))==7
L2={}
for (a,b),r in zip(itertools.combinations(range(9),2),C['344']):
 d=dist(V[a],V[b]);assert r not in L2 or L2[r]==d;L2[r]=d
assert set(map(str,L))==set(map(str,L2.values()))
assert all(norm(V[i])==norm(V[0]) for i in [0,1,3,4,6,7])
# Preserve polynomial raw coefficients, highest first.
def ser(p):return [str(a) for a in p.all_coeffs()]
json.dump(dict(V=[[ser(a) for a in p] for p in V],L=[ser(p) for p in L]),open('model.json','w'))
seen=set();cand=[];start=time.time()
for inds in itertools.combinations([0,1,3,4,6],3):
 a,b,c=[V[i] for i in inds];uu=sub(b,a);vv=sub(c,a);uu=(2*uu[0],uu[1]*S.Rational(2,3));vv=(2*vv[0],vv[1]*S.Rational(2,3));D=uu[0]*vv[1]-uu[1]*vv[0];assert not D.is_zero
 for rs in [None]+list(itertools.product(range(7),repeat=3)):
  r,s,q=[z]*3 if rs is None else [L[i] for i in rs];h=norm(b)-norm(a)+r-s;l=norm(c)-norm(a)+r-q
  X=h*vv[1]-l*uu[1];Y=uu[0]*l-vv[0]*h;g=S.gcd(S.gcd(X,Y),D);X=X.exquo(g);Y=Y.exquo(g);DD=D.exquo(g);lc=DD.LC();X=X.mul_ground(1/lc);Y=Y.mul_ground(1/lc);DD=DD.mul_ground(1/lc)
  F=z if rs is None else norm((X-a[0]*DD,Y-a[1]*DD))-r*DD*DD
  key=(tuple(X.all_coeffs()),tuple(Y.all_coeffs()),tuple(DD.all_coeffs()),tuple(F.monic().all_coeffs()) if not F.is_zero else ())
  if key in seen:continue
  seen.add(key);F=z if rs is None else norm((X-a[0]*DD,Y-a[1]*DD))-r*DD*DD
  cand.append(dict(X=ser(X),Y=ser(Y),D=ser(DD),F=ser(F),inds=inds,rs=rs))
 print('triple',inds,'unique',len(cand),'elapsed',time.time()-start,flush=True)
json.dump(cand,open('candidates.json','w'));print('unique candidates',len(cand),'zero F',sum(r['F']==['0'] for r in cand),flush=True)

assert len(cand)==2948 and sum(r['F']==['0'] for r in cand)==25
