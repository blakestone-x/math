from sympy import factorint, divisors, isprime
import itertools
def trim(f):
    while len(f)>1 and f[-1]==0:f.pop()
    return f
def add(f,g,q,sign=1):
    h=[0]*max(len(f),len(g))
    for i,a in enumerate(f): h[i]=a
    for i,a in enumerate(g): h[i]=(h[i]+sign*a)%q
    return trim(h)
def mul(f,g,q):
    h=[0]*(len(f)+len(g)-1)
    for i,a in enumerate(f):
      for j,b in enumerate(g):h[i+j]=(h[i+j]+a*b)%q
    return trim(h)
def rem(f,g,q):
    f=f[:];g=trim(g[:]);inv=pow(g[-1],-1,q)
    while len(f)>=len(g) and f!=[0]:
      a=f[-1]*inv%q;k=len(f)-len(g)
      for i,b in enumerate(g): f[k+i]=(f[k+i]-a*b)%q
      trim(f)
    return f
def gcd(f,g,q):
    while g!=[0]:f,g=g,rem(f,g,q)
    return f
def mpow(f,a,m,q):
    r=[1]
    while a:
      if a&1:r=rem(mul(r,f,q),m,q)
      a//=2
      if a:f=rem(mul(f,f,q),m,q)
    return r
def dickson(n,a,c,q):
    D,E=[2%q],[-c%q,1];X=E
    for i in range(1,n):
      D,E=E,add(mul(X,E,q),[a*x%q for x in D],q,-1)
    return E
def char_ratio_order(n,a,c,q):
    t=(c*c*pow(a,-1,q)-2)%q
    prev,cur=2%q,t
    for d in range(1,n+1):
      if n%d==0 and cur==2%q:return d
      prev,cur=cur,(t*cur-prev)%q
    return 0
def admiss(n,q):
    if n%q==0:return 0
    for e in (1,-1):
      A=e*q
      if all((A-1)%p==0 for p in factorint(n)) and (n%4 or A%4==1):return e
    return 0
ct=[0]*5; ex=[0]*5; irredchecks=0
for n in (4,6,8,9,12):
 for q in (2,3,5,7,11,13):
  e=admiss(n,q); Q=q**n-1; fac=factorint(Q); nf=factorint(n); phi=n
  for p in nf:phi=phi//p*(p-1)
  for a in range(1,q):
   for c in range(q):
    m=char_ratio_order(n,a,c,q)
    phase=0 if not e else 1 if n%2 or not m else 2 if m%2 and (e*q)%4==1 else 3 if m%2 else 4
    ct[phase]+=1
    irr=pr=0
    # count in all a,c, b; if source no sign test one a,c only? Keep full moderate.
    D=dickson(n,a,c,q)
    for b in range(q):
      f=D[:];f[0]=(f[0]-b)%q
      if not f[0]:continue
      if any(len(gcd(f,add(mpow([0,1],q**(n//p),f,q),[0,1],q,-1),q))>1 for p in nf):continue
      if mpow([0,1],q**n,f,q)!=[0,1]:continue
      irr+=1
      if phase in (2,3): assert (mpow([0,1],Q//2,f,q)==[1])==(phase==3),(n,q,a,c,m,e,b,phase)
      if any(mpow([0,1],Q//p,f,q)==[1] for p in fac):continue
      pr+=1
      assert phase in (1,2),(n,q,a,c,m,e,b,phase)
    assert irr==(phi*(q-e)//(2*n) if e else 0),(n,q,a,c,m,e,irr)
    if pr:ex[phase]+=1
    irredchecks+=1
  print(n,q,e,ct,ex,flush=True)
print('PASS',irredchecks,ct,ex)
