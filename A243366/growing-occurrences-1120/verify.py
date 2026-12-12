"""Exact Dyck automaton, square-root branch, and degree-eight constant checks."""
import itertools
from collections import defaultdict, Counter
from fractions import Fraction as R
import sympy as s

x,u,y=s.symbols('x u y')
b=x*x+x**3
F=(u-1)*x**3*y**3-(x+(u-1)*b)*y**2+(1+(u-1)*b)*y-1
Q=3*x**8+8*x**7+5*x**6+2*x**5+5*x**4-12*x**3+10*x**2+2*x-1
assert s.cancel(s.discriminant(F.subs(u,0),y)+x*x*(1+x*x)*Q)==0
assert s.cancel(s.discriminant(F,y)/x**2).subs(x,0)==1
intervals,boxes=s.Poly(Q,x).intervals(eps=R(1,1000),all=True,sqf=True)
assert len(intervals)==2 and len(boxes)==6
assert intervals[0][1] < -R(3,10)
assert 0 < intervals[1][0] < intervals[1][1] < R(3,10)
for a,z in boxes:
    lo,hi=a.as_real_imag()
    L,H=z.as_real_imag()
    assert min(abs(lo),abs(L))>R(3,10) and lo*L>0 or min(abs(hi),abs(H))>R(3,10) and hi*H>0
assert s.gcd(Q,s.diff(Q,x))==1
r=(R(2575886235,10**10),R(2575886236,10**10))
assert Q.subs(x,r[0])<0<Q.subs(x,r[1])

def scale(A,B):
    a=[v*w for v in A for w in B]; return min(a),max(a)
def summ(A,B):
    return A[0]+B[0],A[1]+B[1]
def division(A,B):
    assert B[0]*B[1]>0
    return scale(A,(1/B[1],1/B[0]))
def bounds(P,variables,boxes):
    S=(R(0),R(0))
    for powers,v in s.Poly(P,*variables).terms():
        T=(R(v),R(v))
        for A,m in zip(boxes,powers):
            for _ in range(m):T=scale(T,A)
        S=summ(S,T)
    return S
a0,a1,a2,a3=s.Poly(F.subs(u,0),y).all_coeffs()
tau=s.cancel((9*a0*a3-a1*a2)/(2*(a1*a1-3*a0*a2)))
num,den=s.fraction(tau)
t=division(bounds(num,(x,),(r,)),bounds(den,(x,),(r,)))
assert R(20268,10000)<t[0]<t[1]<R(20269,10000)
for op in (s.diff(F,x),s.diff(F,y,2),s.diff(F,u)):
    assert bounds(op.subs(u,0),(x,y),(r,t))[1]<0
for op in (F,s.diff(F,y)):
    assert s.rem(s.fraction(s.cancel(op.subs(u,0).subs(y,tau)))[0],Q,x)==0

d=1/x
phuc=(-53215*d**7+156201*d**6+244495*d**5-710022*d**4+
      2291552*d**3-713591*d**2-120576*d+610566)/5339912
c2pi=x*s.diff(F,x).subs(u,0)/(2*s.diff(F,y,2).subs(u,0))
assert s.rem(s.fraction(s.cancel(c2pi.subs(y,tau)-phuc))[0],Q,x)==0
print('PASS rational complex isolation, dominant simple double point, three strict signs, Phuc constant equality')

pat='UDUUDU'
A={}
for i,c in itertools.product(range(len(pat)), 'UD'):
    v=pat[:i]+c
    A[i,c]=(max(j for j in range(len(pat)) if v.endswith(pat[:j])),int(v.endswith(pat)))
def walk(N,cap):
    D={(0,0,0):1}; out={0:{0:1}}
    for t0 in range(1,2*N+1):
        E=defaultdict(int)
        for (h,j,k),v in D.items():
            for c,delta in [('U',1),('D',-1)]:
                H=h+delta
                if not 0<=H<=2*N-t0:continue
                i,k1=A[j,c]
                if k+k1<=cap:E[H,i,k+k1]+=v
        D=E
        if t0%2==0:
            O=Counter()
            for (h,j,k),v in D.items():
                if h==0:O[k]+=v
            out[t0//2]=dict(O)
    return out

# Test the entire exact bivariate cubic via a recursion independent of clusters.
N=48
rows=walk(N,N)
D={(n,k):v for n,row in rows.items() for k,v in row.items()}
def mul(A,B):
    C=defaultdict(int)
    for (a,p),v in A.items():
        for (b,q),w in B.items():
            if a+b<=N:C[a+b,p+q]+=v*w
    return C
S=mul(D,D)
T=mul(S,D)
out=defaultdict(int);out[0,0]=-1
for a,b,c in [(D,0,1),(S,1,-1)]:
    for (n,k),v in a.items():
        if n+b<=N:out[n+b,k]+=c*v
for a,b,c in [(T,3,1),(S,2,-1),(S,3,-1),(D,2,1),(D,3,1)]:
    for (n,k),v in a.items():
        if n+b<=N:out[n+b,k+1]+=c*v;out[n+b,k]-=c*v
assert not any(out.values())
assert rows[10]=={0:12529,1:3585,2:627,3:54,4:1}
literal=0
def dyck(up,down,word=''):
    if not up and not down:
        yield word
        return
    if up:yield from dyck(up-1,down,word+'U')
    if down>up:yield from dyck(up,down-1,word+'D')
for n in range(12):
    C=Counter()
    for w in dyck(n,n):
        C[sum(w.startswith(pat,i) for i in range(len(w)))]+=1
        literal+=1
    assert C==rows[n]
print('PASS cubic through row',N,'coefficients',len(D),'literal words',literal)

rho=s.nsolve(Q,x,R(2576,10000),prec=65)
tr=tau.subs(x,rho).evalf(60)
SUB={x:rho,u:0,y:tr}
def V(p):return p.subs(SUB).evalf(55)
rho1=-V(F.diff(u))/V(F.diff(x))
tau1=-V(F.diff(y,u)+F.diff(x,y)*rho1)/V(F.diff(y,2))
rho2=-V(F.diff(x,2)*rho1**2+F.diff(y,2)*tau1**2+F.diff(u,2)
        +2*F.diff(x,y)*rho1*tau1+2*F.diff(x,u)*rho1+2*F.diff(y,u)*tau1)/V(F.diff(x))
lam=-rho1/rho
h2=(rho1**2/rho**2-rho2/rho)/2
cc=s.sqrt(2*rho*V(F.diff(x))/V(F.diff(y,2)))/(2*s.sqrt(s.pi))
def dot(p):return V(p.diff(u)+p.diff(x)*rho1+p.diff(y)*tau1)
amp=(rho1/rho+dot(F.diff(x))/V(F.diff(x))-dot(F.diff(y,2))/V(F.diff(y,2)))/2
print('C0',cc.evalf(25),'lambda',lam.evalf(25),'h2/lambda^2',(h2/lam**2).evalf(25),'C1/C0',amp.evalf(25))
rows=walk(320,8)
for n in (80,160,320):
    values=[]
    for k in (1,2,3,4):
        v=rows[n][k]/(rows[n][0]*(lam*n)**k/s.factorial(k))
        target=k*amp/lam+k*(k-1)*h2/lam**2
        values.append((float(n*(v-1)),float(target)))
    print('fixed correction samples n=',n,values)
