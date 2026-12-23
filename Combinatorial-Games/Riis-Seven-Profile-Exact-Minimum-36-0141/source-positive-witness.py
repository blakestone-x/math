from functools import lru_cache
BITS=224;D=1<<BITS
A0=1176570412860383;B0=3080301331154124-A0;DEN=A0+B0
@lru_cache(maxsize=10000)
def polynomial(P):
 m,o=P[-1];z=m-o;f=[0]*(m+1)
 for j,r in P:
  add=D*A0**(o-r)*B0**(z-j+r)//DEN**(m-j)
  f[m-j]+=add;f[m-j+1]-=add
 f[m]+=D*A0**o*B0**z//DEN**m
 assert f[0]==D
 return tuple(f)
def prof(n,t,s):
 return tuple((j,0) for j in range(1,t+1))+(((s+1,1),) if s>=0 else ())+((n,2),)
def propose(P,Q):
    # Riis's dyadic approximate polynomial Bezout recursion, only used as proposal.
    m,n=len(P)-1,len(Q)-1;assert m<=n
    p=list(P)+[0]*(n-m);q=list(Q);steps=[]
    for i in range(n,0,-1):
        a,b=q[0],p[i];h=D*D-a*b;assert h
        q=[((D*q[j]-a*p[j])*D)//h for j in range(1,i+1)]
        p=[D]+[p[j]-((b*q[j-1])>>BITS) for j in range(1,i)]
        steps.append((a,b,h))
    r,t=[D],[]
    for a,b,h in reversed(steps):
        zt=[0]+t
        r=[(D*(x*D-b*y))//h for x,y in zip(r+[0],zt)]
        t=[y-((a*x)>>BITS) for x,y in zip(r,zt)]
    for _ in range(n-m):
        c=r[0]
        r=[x-((c*y)>>BITS) for x,y in zip(r[1:],P[1:])]+r[m+1:]
        t=[x+((c*y)>>BITS) for x,y in zip(t[1:]+[0],Q[1:])]
    return r,t
def certified(A,B):
    # Exact residual: uv z^m/(P Q) is the difference-wait Laurent series.
    # True inverse factor uv/(P Q) has nonnegative coefficients sum 1.
    if A[-1][0]>B[-1][0]:
        f,e=certified(B,A);return -f,e
    m,n=A[-1][0],B[-1][0]
    P,Q=polynomial(A),polynomial(B)[::-1]
    u=D*A0**A[-1][1]*B0**(m-A[-1][1])//DEN**m;v=D*A0**B[-1][1]*B0**(n-B[-1][1])//DEN**n
    R,T=propose(P,Q)
    assert len(R)==m and len(T)==n
    err=[0]*(m+n);err[m]=D*D
    for poly,coef in ((P,T),(Q,R)):
        for i,x in enumerate(poly):
            if x:
                for j,y in enumerate(coef):err[i+j]-=x*y
    norm=sum(map(abs,err))+(2*len(A)+1)*sum(map(abs,T))+(2*len(B)+1)*sum(map(abs,R))
    s,t=sum(R),sum(T);f=(u*t-v*s)*D+u*v*R[0]
    e=(norm+abs(s)+abs(t)+2*abs(R[0]))*D
    return f,e


def makeprof(w):
 return tuple((j,w[:j].count("1")) for j in range(1,len(w)+1) if w[:j]==w[-j:])

# Riis Appendix P, m=7 row. Sort by increasing long length, then short length.
profiles=[]
for a,short,ys in [(3,"011",range(4,7)),(4,"0001",range(2,6))]:
 for y in ys:
  x=2*(8-y)
  c=short+"0"*(x-2*short.count("0"))+"1"*(y-2*short.count("1"))+short
  U=c+"0"*(4*(y-2))+"1"*(2*(6-y))+c
  assert len(U)==36 and U.count("1")==12
  assert makeprof(U)==((a,short.count("1")),(len(c),y),(36,12))
  profiles.append((len(c),a,U))
profiles.sort()
words=[profiles[0][2]]+[v[2] for v in profiles[:0:-1]]
for i in range(7):
 A=makeprof(words[i]);B=makeprof(words[(i+1)%7]);f,e=certified(A,B)
 assert f>e,(A,B,f,e)
 print(words[i], "profile",A,"signed margin lower dyadic 2^-160",((f-e)<<160)//D**3)
print("RIIS SOURCE SEVEN-PROFILE 36-BIT WITNESS PASS")

