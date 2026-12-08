import sympy as S,itertools as it, json
t,u=S.symbols("t u")
old=[1,t*t,(1+t)**2,(2+t)**2,u]
R=[[3,1,0,2],[2,1,0,1],[3,2,0,1],[2,1,0,0],[3,2,1,0]]
out={}
for side in [0,1]:
  order=[1,0,2,3] if side==0 else [0,1,2,3]
  P={};G=[]
  for rank in R:
    for idx in it.permutations(range(5),max(rank)+1):
      k=[z for z in idx if z!=4]
      if k!=sorted(k,key=order.index):continue
      a,b,c,d=r=[old[idx[i]] for i in rank]
      E=S.Poly(a+d-b-c-2-2*t,u);F=S.Poly(t*(a-d)-(t+2)*(b-c),u)
      e0,e1=E.nth(0),E.nth(1);f0,f1=F.nth(0),F.nth(1)
      if e1==0 and f1==0:
        eq=S.gcd(e0,f0);x0=None
      else:
        eq=S.expand(e1*f0-f1*e0)
        x0=S.cancel(-e0/e1 if e1!=0 else -f0/f1)
      if eq==0:
        if x0 is not None:r=[S.cancel(S.sympify(v).subs(u,x0)) for v in r]
        a,b,c,d=r;x=S.cancel((a-b+1)/2);h=S.factor(a-x*x)
        G.append([rank,idx,str(x0),str(x),str(h),[str(q) for q in r]])
        continue
      for p,m in S.factor_list(eq,t)[1]:
        q=S.Poly(p,t).primitive()[1]
        if q.LC()<0:q=-q
        nn=int(q.count_roots(0,1))-int(q.eval(0)==0)-int(q.eval(1)==0) if side==0 else int(q.count_roots(1,S.oo))-int(q.eval(1)==0)
        if nn:P[str(q.as_expr())]=nn
  assert all(row[2]=="0" and row[4]=="0" for row in G)
  out[side]={'P':P,'G':G,'roots':sum(P.values())}
Q0={"t**3 + 2*t**2 - t - 1","t**2 + 3*t - 1","t**2 + t - 1","2*t - 1","t**3 + 4*t**2 + 3*t - 1"}
Q1={"t**3 + t**2 - 2*t - 3","t**2 - t - 1","t - 3","t**2 - 2","t**2 - t - 3","t - 4","t - 2","t**3 + t**2 - 2*t - 1","t**2 + t - 3"}
assert set(out[0]["P"])==Q0 and set(out[1]["P"])==Q1
assert out[0]["roots"]==5 and out[1]["roots"]==9
print(json.dumps(out))