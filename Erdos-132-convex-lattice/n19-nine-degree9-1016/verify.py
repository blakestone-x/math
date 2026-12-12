import sympy as S,itertools,json,time
x=S.symbols('x');Q=lambda a:S.Poly(a,x,domain=S.QQ);z=Q(0);o=Q(1);t=Q(x)
V=[(o,z),(z,o)]
for i in range(2,9):a,b=V[-1];V.append((-b,a+t*b))
V.append((z,z))
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def norm(p):a,b=p;return a*a+t*a*b+b*b
def dist(a,b):return norm(sub(a,b))
L=[dist(V[0],V[i]) for i in range(1,9)]+[o];assert len(set(map(str,L)))==9
A,B,C=V[:3];u=sub(B,A);v=sub(C,A);u=(2*u[0]+t*u[1],t*u[0]+2*u[1]);v=(2*v[0]+t*v[1],t*v[0]+2*v[1]);det=u[0]*v[1]-u[1]*v[0]
bad=[*L]+[a-b for a,b in itertools.combinations(L,2)];BF=set()
for p in bad:
 for f,e in p.factor_list()[1]:BF.add(tuple(f.monic().all_coeffs()))
BF=[S.Poly.from_list(a,x,domain=S.QQ) for a in BF]
def ser(p):return [str(a) for a in p.all_coeffs()]
out=[];generic=[];start=time.time();seen=set()
for idx,rs in enumerate(itertools.product(range(9),repeat=3)):
 r,s,q=[L[i] for i in rs];h=norm(B)-norm(A)+r-s;l=norm(C)-norm(A)+r-q;X=h*v[1]-l*u[1];Y=u[0]*l-v[0]*h;g=S.gcd(S.gcd(X,Y),det);X=X.exquo(g);Y=Y.exquo(g);D=det.exquo(g);lc=D.LC();X=X.mul_ground(1/lc);Y=Y.mul_ground(1/lc);D=D.mul_ground(1/lc)
 if any(X==a*D and Y==b*D for a,b in V):continue
 N=[norm((X-a*D,Y-b*D)) for a,b in V];G=N[0]-r*D*D
 if not G.is_zero:
  G=G.sqf_part()
  for f in BF+[D]:G=G.exquo(S.gcd(G,f))
  if G.degree()==0:continue
 for a in N[3:]:
  P=o
  for d in L:
   P=P*(a-d*D*D)
   if not G.is_zero:P=P.rem(G)
  G=S.gcd(G,P)
  if G.degree()==0:break
 if G.is_zero:generic.append(dict(row=idx,rs=rs,X=ser(X),Y=ser(Y),D=ser(D)))
 elif G.degree()>0:
  G=G.sqf_part()
  for f in BF+[D]:G=G.exquo(S.gcd(G,f))
  fs=[]
  for f,e in G.factor_list()[1]:
   f=f.monic();count=f.count_roots(S.Rational(99,50),2)
   if count:fs.append(dict(poly=ser(f),roots_in_interval=int(count)))
  if fs:out.append(dict(row=idx,rs=rs,X=ser(X),Y=ser(Y),D=ser(D),factors=fs))
 if idx%50==0:print('row',idx,'exceptions',len(out),'generic',len(generic),'elapsed',time.time()-start,flush=True)
 json.dump(dict(generic=generic,exceptional=out),open('result.json','w'))
print('DONE','rows729','exceptions',len(out),'generic',len(generic),'elapsed',time.time()-start,flush=True)

assert not generic and [r['row'] for r in out]==[11,717]
F=Q(x**9-9*x**7+27*x**5-30*x**3+9*x-1);assert F.is_irreducible and F.count_roots(S.Rational(99,50),2)==1
assert all(r['factors']==[dict(poly=ser(F),roots_in_interval=1)] for r in out)
print('PASS at most2 added sites throughout the strict-span AP family; total at most12.')
