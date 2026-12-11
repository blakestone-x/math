import sympy as S,itertools,json,time
x=S.symbols('x');Q=lambda a:S.Poly(a,x,domain=S.QQ);z=Q(0);one=Q(1)
def de(a):return S.Poly.from_list([S.Rational(v) for v in a],x,domain=S.QQ)
def ser(p):return [str(a) for a in p.all_coeffs()]
M=json.load(open('model.json'));V=[[de(a) for a in v] for v in M['V']];L=[de(a) for a in M['L']]
bad=[*L]+[a-b for a,b in itertools.combinations(L,2)];BF=set()
for p in bad:
 for f,e in p.factor_list()[1]:BF.add(tuple(f.monic().all_coeffs()))
BF=[S.Poly.from_list(a,x,domain=S.QQ) for a in BF]
C=json.load(open('candidates.json'));out=[];generic=[];start=time.time()
for idx,row in enumerate(C):
 X,Y,D,F=map(de,[row[k] for k in ['X','Y','D','F']]);G=F.sqf_part() if not F.is_zero else z
 if not G.is_zero:
  for b in BF+[D]:G=G.exquo(S.gcd(G,b))
  if G.degree()<=0:continue
 if any(X==a*D and Y==b*D for a,b in V):continue
 N=[(X-a*D)**2+(Y-b*D)**2*S.Rational(1,3) for a,b in V];D2=D*D
 if not G.is_zero:
  N=[a.rem(G) for a in N];DD=D2.rem(G);P=[]
  for a in N:
   p=one
   for d in L:p=(p*(a-d*DD)).rem(G)
   P.append(p)
 else:
  P=[]
  for a in N:
   p=one
   for d in L:p*=a-d*D2
   P.append(p)
 base=G;parts=[];is_generic=False
 for j in range(9):
  G=base
  for i in range(9):
   if i==j or P[i].is_zero or N[i]==N[j]:continue
   H=P[i]*(N[i]-N[j]) if G.is_zero else (P[i].rem(G)*(N[i]-N[j]).rem(G)).rem(G)
   G=S.gcd(G,H)
   if G.degree()==0:break
  if G.is_zero:is_generic=True;break
  if G.degree()>0:parts.append(G)
 G=z if is_generic else one
 if not is_generic:
  for h in parts:G=S.lcm(G,h)
 if G.is_zero:generic.append(idx)
 elif G.degree()>0:
  G=G.sqf_part()
  for b in BF+[D]:G=G.exquo(S.gcd(G,b))
  if G.degree()>0:out.append(dict(index=idx,factors=[ser(f.monic()) for f,e in G.factor_list()[1]]))
 if idx%100==0:print(idx,'exceptions',len(out),'generic',generic,'elapsed',time.time()-start,flush=True)
 json.dump(dict(exceptional=out,generic=generic),open('branch-filtered.json','w'))
print('DONE','candidates',len(C),'exceptional',len(out),'generic',generic,'elapsed',time.time()-start,flush=True)
