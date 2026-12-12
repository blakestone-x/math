import json,sys,sympy as S
s,t=S.symbols('s t')
D=json.load(sys.stdin)
assert [D['W2'],D['W3'],D['W4'],D['orbit'],len(D['F'])]==[17,1784,19565,219,1828]
P={}
for a in D['F']:
 for q,j in S.factor_list(S.Poly.from_list(a[::-1],s))[1]:
  Q=q.primitive()[1]
  P[str(Q.as_expr())]=Q
R={}
for Q in P.values():
 n=int(Q.count_roots(0,1))-int(Q.eval(0)==0)-int(Q.eval(1)==0)
 if not n:continue
 d=Q.degree()
 T=S.Poly(S.expand(sum(c*t**k[0]*(t+2)**(d-k[0]) for k,c in Q.terms())),t).primitive()[1]
 if T.LC()<0:T=-T
 R[str(Q.as_expr())]={'positive_roots':n,'t_polynomial':str(T.as_expr()),'degree':d}
h={j:sum(q['degree']==j for q in R.values()) for j in range(1,5)}
assert len(P)==1370 and h=={1:21,2:104,3:198,4:127}
assert sum(q['positive_roots'] for q in R.values())==460
print(json.dumps({'factors':len(R),'roots':460,'histogram':h,'list':R},indent=2))