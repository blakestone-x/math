"""Terminal N17 five-deficit C7 proof: exact intervals + distance ratio."""
RES=[["0012343","5:HX4432"],["0101432","3:H3XX0"],["0101432","3:H4XX0"],["0120343","4:H4XX2"],["0120343","5:HX442"],["0121234","3:H33X1"],["0121234","3:H43X1"],["0121243","3:H34X0"],["0121243","3:H34X1"],["0121243","3:H44X1"],["0121343","4:H44X2"],["0123431","4:H4X32"],["0134202","3:H43X0"],["0134202","3:H43X1"],["0141023","4:H4X32"],["0141023","4:H4X33"],["0141023","5:HX432"],["0141023","5:HX433"],["0143202","3:H3XX0"],["0143202","3:H4XX0"]]

from functools import lru_cache
from fractions import Fraction as Q
from math import factorial
from collections import Counter
import json,hashlib
import math
D=15*(1<<24); T=1<<52; U=D//3; ONE=(T,T)
def fl(x):return x.numerator//x.denominator
def ce(x):return -fl(-x)
# Fix exact pi bracket by Machin and alternating sums. Use 32 and 16 terms.
def atan(u,n):
    s=sum(((-1)**k)*u**(2*k+1)/(2*k+1) for k in range(n))
    return s,s+u**(2*n+1)/(2*n+1)
a,b=atan(Q(1,5),32);c,d=atan(Q(1,239),16)
P0=16*a-4*d; P1=16*b-4*c
P=fl(T*P0); PP=ce(T*P1)
assert PP-P<=2 and P<4*T
@lru_cache(maxsize=250000)
def trig(k,q):
    # q=0 cosine, q=1 sine. Horner coefficients exact scaled by T.
    assert 0<=k<=D
    xlo=P*k//D; xhi=(PP*k+D-1)//D
    # Interleaved power recurrence; sum through exponent <= 41.
    lo=hi=0; zlo=zhi=T
    for m in range(42):
        if m%2==q:
            fact=FF[m]; tl=zlo//fact; th=(zhi+fact-1)//fact
            if (m//2)%2==0:lo+=tl;hi+=th
            else:lo-=th;hi-=tl
        zlo=zlo*xlo//T;zhi=(zhi*xhi+T-1)//T
    return lo-1,hi+1
FF=[factorial(m) for m in range(42)]
assert Q(4**42,factorial(42))<Q(1,T)
def sides(k):
    a,b=trig(k,0);return 2*(T-b),2*(T-a)
def three(a,b):
    x,y=trig(a,0);z,w=trig(b,0);c,d=trig(a+b,0)
    return 3*T-2*(y+w-c),3*T-2*(x+z-d)
def closure(w,L,H):
    for i in range(7):
        x0=x1=T;y0=y1=0; m=[0]*5
        for j in range(1,7):
            m[w[(i+j-1)%7]]+=1
            r0=max(sum(k*a for k,a in zip(m,L)),D-sum((v-k)*b for v,k,b in zip(W,m,H)))
            r1=min(sum(k*b for k,b in zip(m,H)),D-sum((v-k)*a for v,k,a in zip(W,m,L)))
            if r0>r1:return False
            c=trig(r1,0)[0]; d=trig(r0,0)[1]
            s0=trig(r0,1); s1=trig(r1,1)
            a=min(s0[0],s1[0]);b=T if 2*r0<=D<=2*r1 else max(s0[1],s1[1])
            if j&1: x0-=d;x1-=c;y0+=a;y1+=b
            else:x0+=c;x1+=d;y0-=b;y1-=a
        if not (x0<=0<=x1 and y0<=0<=y1):return False
    return True

def vF(y,z):
    a=math.pi*y/D;b=math.pi*z/D
    return 3-2*math.cos(a)-2*math.cos(b)+2*math.cos(a+b)
def vs(y):return 2-2*math.cos(math.pi*y/D)
def ic(x):return math.acos(min(1,max(-1,x)))*D/math.pi
def ift(y):return ic(1-y/2)
def iv(b,t,diag):
    if diag:return ic((1+math.sqrt(max(0,vs(t))))/2)
    s=math.sin(math.pi*b/(2*D))
    if s==0:return 0
    return math.asin(max(-1,min(1,(1+4*s*s-vs(t))/(4*s))))*D/math.pi-b/2
def row(w, sig, budget=1000, depth=28):
    global W
    W=[w.count(i) for i in range(5)]
    gap,letters=sig.split(':')
    E=sorted({tuple(sorted((w[i],w[(i+1)%7]))) for i in range(7)})
    lev=[0,1,2,3,4,6] # H=6, X=5. Unit no coordinate.
    if gap!='none':lev.insert(int(gap),5)
    Rel=[(a,b,int(t) if t.isdigit() else 5 if t=='X' else 6) for (a,b),t in zip(E,letters)]
    selfeq=[a for a,b,c in Rel if a==b==c]
    todo=[([0]*7,[U]*7,0)]
    c=0; dep=0
    def process(L,H):
        L[4]=max(L[4],D//5)
        for k in selfeq:
            L[k]=max(L[k],D//5);H[k]=min(H[k],D//5)
        for rp in range(7):
            old=(tuple(L),tuple(H))
            for i,j in zip(lev,lev[1:]):L[j]=max(L[j],L[i])
            for i,j in reversed(list(zip(lev,lev[1:]))):H[i]=min(H[i],H[j])
            sl=sum(wt*l for wt,l in zip(W,L));sh=sum(wt*h for wt,h in zip(W,H))
            if sl>D or sh<D:return False
            for j,wt in enumerate(W):
                lj,hj=L[j],H[j]
                L[j]=max(lj,hj+(D-sh)//wt)
                H[j]=min(hj,lj-((sl-D)//wt))
            if any(l>h for l,h in zip(L,H)):return False
            for i,j,t in Rel:
                flo,fhi=three(H[i],H[j])[0],three(L[i],L[j])[1]
                slo,shi=sides(L[t])[0],sides(H[t])[1]
                if fhi<slo or shi<flo:return False
                # Revise the target from the two known extreme chord values.
                def cut(k,upper,q,F):
                    x=math.ceil(q)+8 if upper else math.floor(q)-8
                    if L[k]<x<H[k] and F(x):
                        if upper:H[k]=x
                        else:L[k]=x
                cut(t,True,ift(vF(L[i],L[j])),lambda x:sides(x)[0]>fhi)
                cut(t,False,ift(vF(H[i],H[j])),lambda x:sides(x)[1]<flo)
                for a,b in [(i,j),(j,i)][:1 if i==j else 2]:
                    slo,shi=sides(L[t])[0],sides(H[t])[1]
                    cut(a,True,iv(L[b],L[t],a==b),lambda x:three(x,x if a==b else L[b])[1]<slo)
                    cut(a,False,iv(H[b],H[t],a==b),lambda x:three(x,x if a==b else H[b])[0]>shi)
            if (tuple(L),tuple(H))==old:break
        for j in range(7):
            cap=sides(H[lev[j]])[1]
            low=sides(L[lev[j+1]])[0] if j+1<7 else T
            if 4*cap<low:return False
        a=sides(H[0])[1]
        if a*16384<T:return False
        return closure(w,L,H)
    while todo:
        L,H,d=todo.pop();c+=1;dep=max(dep,d)
        if not process(L,H):continue
        if d>=depth or c>=budget:return c,dep,L,H
        j=max(range(5),key=lambda j:H[j]-L[j]); m=(L[j]+H[j])//2
        if not L[j]<m<H[j]:return c,dep,L,H
        LH=H.copy();LH[j]=m;HL=L.copy();HL[j]=m
        todo.extend(((L.copy(),LH,d+1),(HL,H.copy(),d+1)))
    return c,dep,None,None

def main():
    source=json.dumps(RES,separators=(",",":")).encode()
    assert len(RES)==20 and hashlib.sha256(source).hexdigest()=="df09f7626d7401b5a6b9d1e3f4f08fcf3088791053449eb65e29a0228fc2843f"
    F=0; counts=[]
    for w,sig in RES:
        r,p,l,h=row([int(i) for i in w],sig,1500,44)
        F+=r
        assert l is None,(w,sig,r,p,l,h)
        counts.append((w,sig,r,p))
    print("input residual digest:",hashlib.sha256(source).hexdigest())
    print("profiles / eliminated / remaining:",len(RES),len(RES),0)
    print("exact additional work boxes:",F)
    print("maximum row depth:",max(x[3] for x in counts))
    print("per-profile boxes and depths:")
    for w,s,r,p in counts:print(w,s,r,p)
main()
