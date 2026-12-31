import sympy as S, itertools as I
r=S.sqrt(2); ii=S.I
roots=[1,-1,ii,-ii]+[(e+ii*f)/r for e in [1,-1] for f in [1,-1]]
def eq(x,y=0): return S.simplify(S.expand(x-y))==0
counts={}
checks=0
for d in [1,2]:
 n=2**d; ss=S.sqrt(n)
 for vals in I.product([0,1],repeat=d*(d+1)//2):
  M=[[0]*d for _ in range(d)]
  for (i,j),v in zip(((i,j) for i in range(d) for j in range(i,d)),vals): M[i][j]=M[j][i]=v
  def B(x,y): return (-1)**sum(((x>>i)&1)*M[i][j]*((y>>j)&1) for i in range(d) for j in range(d))
  nondeg=all(any(B(x,y)==-1 for y in range(n)) for x in range(1,n))
  nonalt=any(B(x,x)==-1 for x in range(n))
  for g in range(1,n):
   for a in [(ss+S.sqrt(n+4))/2,(ss-S.sqrt(n+4))/2]:
    solutions=[]
    for V in roots:
     if nondeg and not eq(V**4,B(g,g)):continue
     if not nondeg and not eq(V**2,1):continue
     others=[pair for pair in range(n) if pair< pair^g and pair not in (0,g)]
     for choices in I.product([1,-1,ii,-ii],repeat=len(others)):
      X=[None]*n;X[0]=a/V;X[g]=a*V
      for z,Q in zip(others,choices):X[z]=Q/V;X[z^g]=1/X[z]
      checks+=1
      if all(eq(sum(B(t,z)*X[t] for t in range(n))/ss,X[z^g]/V) for z in range(n)):
       solutions.append(X)
    expected=2 if nondeg and (d==1 or nonalt) else 0
    assert len(solutions)==expected,(d,vals,g,a,solutions,expected)
    counts[d,nondeg,nonalt]=counts.get((d,nondeg,nonalt),0)+1
print('PASS',checks,counts)

