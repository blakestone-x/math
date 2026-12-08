import json,sys,sympy as S
t=S.symbols('t')
Rank,Pair,Seven=[json.load(open(path)) for path in sys.argv[1:]]
assert Rank['roots']==460 and Rank['factors']==450
norm=lambda p: (-1 if p.LC()<0 else 1)*p.primitive()[1]
R={str(norm(S.Poly(S.sympify(a['t_polynomial']),t)).as_expr()):a['positive_roots'] for a in Rank['list'].values()}
assert sum(R.values())==460
def factor(A,ord):
 result={}
 for a in A:
  P=S.Poly.from_list([int(x) for x in a][::-1],t)
  for p,k in S.factor_list(P)[1]:
   p=norm(p); x=str(p.as_expr())
   if x in result: continue
   n=int(p.count_roots(1,S.oo))-int(p.eval(1)==0) if ord==1 else int(p.count_roots(0,1))-int(p.eval(0)==0)-int(p.eval(1)==0)
   if n: result[x]=n
 return result
q=[factor(a['P'],a['ord']) for a in Pair]
z=[factor(a['polys'],a['ord']) for a in Seven]
assert [sum(x.values()) for x in q]==[294,260]
assert [sum(n for x,n in y.items() if x not in R) for y in q]==[244,237]
assert [sum(x.values()) for x in z]==[12,10]
assert all(set(k)<=set(y)|set(R) for k,y in zip(z,q))
single={-1:{"t**3 + 2*t**2 - t - 1","t**2 + 3*t - 1","t**2 + t - 1","2*t - 1","t**3 + 4*t**2 + 3*t - 1"},1:{"t**3 + t**2 - 2*t - 3","t**2 - t - 1","t - 3","t**2 - 2","t**2 - t - 3","t - 4","t - 2","t**3 + t**2 - 2*t - 1","t**2 + t - 3"}}
assert all(single[ord]<=set(R)|set(p) for ord,p in zip([1,-1],q))
assert 't - 1' in R
print(json.dumps({'rank_positive_roots':460,'new_pair_roots':481,'union_positive_roots':941,'rank':R,'pair_above_one':q[0],'pair_below_one':q[1],'seven_above_one':z[0],'seven_below_one':z[1]},indent=2))
