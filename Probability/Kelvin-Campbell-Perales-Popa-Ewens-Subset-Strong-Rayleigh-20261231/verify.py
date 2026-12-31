import sympy as S,itertools,math
A=S.symbols('A',positive=True)
def cycles(p):
 seen=set();k=0
 for i in range(len(p)):
  if i not in seen:
   k+=1
   while i not in seen:seen.add(i);i=p[i]
 return k
checks=0
for n in range(1,7):
 for k in range(n+1):
  I=set(range(k));counts={}
  for p in itertools.permutations(range(n)):
   J=frozenset(p[i] for i in I);counts.setdefault(J,[0]*(n+1))[cycles(p)]+=1
  for J,poly in counts.items():
   l=len(I-J);lhs=sum(v*A**i for i,v in enumerate(poly))
   rhs=S.prod(A+i for i in range(l,k))*math.factorial(l)*S.prod(A+i for i in range(n-k))
   assert S.expand(lhs-rhs)==0,(n,k,J)
   checks+=1
print('exact all-alpha subset-weight symbolic comparisons',checks)
z=S.symbols('z0:3',real=True);w=S.symbols('w0:3',real=True)
F=S.expand(sum(A**cycles(p)*S.prod(z[i]+w[p[i]] for i in range(3)) for p in itertools.permutations(range(3))))
def rayleigh(i,j):
 P=S.Poly(F,i,j);a,b,c,d=[P.coeff_monomial(m) for m in [1,i,j,i*j]]
 return S.cancel((b*c-a*d)/(A*A*(A+1)**2))
a,b,t=S.symbols('a b t',real=True)
D=rayleigh(w[0],w[1]).subs({z[0]:a,z[1]:b,z[2]:0,w[2]:t})
assert S.expand(D-(a*b+(a+b)*t/2)**2-(A-S.Rational(1,4))*(a-b)**2*t*t)==0
D=rayleigh(z[0],w[1]).subs({z[2]:0,z[1]:a,w[0]:b,w[2]:t})
assert S.expand(D-(a*b+(a+3*b)*t/2)**2-(A-S.Rational(1,4))*(a+b)**2*t*t)==0
D=rayleigh(z[0],w[0]).subs({z[2]:0,z[1]:a,w[1]:b,w[2]:t})
X=t*(a+b);Y=b*(a+t)
assert S.expand(D-(Y+(A-S.Rational(1,2))*X)**2-(A-S.Rational(1,4))*X*X)==0
print('three exact symbolic Rayleigh SOS identities')
r=S.symbols('r',positive=True)
t=(A+r+1)/(A+r);v=1/A
Q=S.Matrix([[0,v,t,1],[v,0,1,t],[t,1,0,v],[1,t,v,0]])
eig=[(v+t+1,[1,1,1,1]),(v-t-1,[1,1,-1,-1]),(-v+t-1,[1,-1,1,-1]),(-v-t+1,[1,-1,-1,1])]
for e,x in eig:assert all(S.simplify(y)==0 for y in Q*S.Matrix(x)-e*S.Matrix(x))
print('four exact symbolic quadratic eigenpairs')
for alpha in [S.Rational(1,10),S.Rational(1,4),S.Rational(49,100),S.Rational(499,1000)]:
 r0=math.floor(alpha/(1-2*alpha)-alpha)+1
 if r0<0:r0=0
 assert S.simplify((v-t-1).subs({A:alpha,r:r0}))>0
 print('exact bad alpha',alpha,'n',2*r0+2)
