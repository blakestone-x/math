import sys,json,sympy as S
t=S.symbols('t')
for l in sys.stdin:
 d=json.loads(l)
 if d.get('kind')=='progress':continue
 K=d['K'];R={};H={}
 for a in K:
  q=S.Poly.from_list(list(map(int,a))[::-1],t)
  for f,m in S.factor_list(q)[1]:
   k=f.degree();H[k]=H.get(k,0)+m
   if k==3:
    n=int(f.count_roots(1,14)) if d['ord']==1 else int(f.count_roots(S.Rational(1,43),1))
    if n:R[str(f.as_expr())]=n
 assert H=={3:(28 if d['ord']==1 else 16)} and sum(R.values())==sum(H.values())
 print(json.dumps({**d,'K':len(K),'hist':H,'cubic':R}),flush=True)