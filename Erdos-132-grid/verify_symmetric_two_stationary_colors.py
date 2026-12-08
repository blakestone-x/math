import sympy as S,itertools as it,json
t,u,v=S.symbols('t u v')
def primitive(q):
 p=S.Poly(q,t).primitive()[1]
 return -p if p.LC()<0 else p
ranks=[(3,1,0,2),(2,1,0,1),(3,2,0,1),(2,1,0,0),(3,2,1,0)]
data={}
pivots=set()
for side in (-1,1):
 known=([t*t,1] if side==-1 else [1,t*t])+[(1+t)**2,(2+t)**2]
 res={};gen=[];N=0;M=0
 for fx in it.combinations(range(6),4):
  palette=[]
  ii=iter(known);jj=iter([u,v])
  for j in range(6):palette.append(next(ii) if j in fx else next(jj))
  funcs=[]
  for rank in ranks:
   for idx in it.combinations(range(6),max(rank)+1):
    if any(i not in idx for i in range(6) if i not in fx):continue
    a,b,c,d=[palette[idx[i]] for i in rank]
    E=S.Poly(a+d-b-c-2*(1+t),u,v);F=S.Poly(t*(a-d)-(t+2)*(b-c),u,v)
    A,B,C=E.coeff_monomial(u),E.coeff_monomial(v),E.coeff_monomial(1);D,E,G=F.coeff_monomial(u),F.coeff_monomial(v),F.coeff_monomial(1)
    H=S.expand(A*E-B*D);assert H!=0
    pivots.add(H)
    funcs.append(tuple(S.cancel(p/H) for p in (B*G-E*C,C*D-A*G)))
  N+=len(funcs)
  groups={}
  for w in funcs:groups[w]=groups.get(w,0)+1
  for i,(w,cnt) in enumerate(groups.items()):
   if cnt>=3:gen.append((fx,[str(vv) for vv in w],cnt))
   tally={}
   for z,big in list(groups.items())[i+1:]:
    r=S.gcd(*(S.fraction(S.cancel(h-k))[0] for h,k in zip(w,z)))
    assert r!=0
    for q,m in S.factor_list(r,t)[1]:
     p=primitive(q);s=str(p.as_expr())
     if p.degree()==0:continue
     tally[s]=tally.get(s,0)+big
   for q,n in tally.items():
    if cnt+n<3:continue
    p=S.Poly(S.sympify(q),t)
    nn=int(p.count_roots(0,1))-int(p.eval(0)==0)-int(p.eval(1)==0) if side==-1 else int(p.count_roots(1,S.oo))-int(p.eval(1)==0)
    if nn:res[q]=nn
  M+=len(groups)
 data[side]={'tuples':N,'distinct_functions':M,'generic':gen,'polys':res,'roots':sum(res.values())}
for H in pivots:
 p=S.Poly(H,t);assert int(p.count_roots(0,S.oo))-int(p.eval(0)==0)==0
assert data[-1]=={'tuples':390,'distinct_functions':382,'generic':[],'polys':{'t**2 + t - 1':1,'2*t - 1':1},'roots':2}
assert data[1]=={'tuples':390,'distinct_functions':374,'generic':[],'polys':{'t**2 - t - 1':1,'t - 4':1,'t**2 - t - 3':1,'t - 2':1},'roots':4}
print(json.dumps(data))