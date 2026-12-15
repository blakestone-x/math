from dataclasses import dataclass
from math import isqrt
from itertools import combinations, product

S=1<<44
def ceildiv(a,b): return -((-a)//b)
@dataclass(frozen=True)
class I:
    a:int
    b:int
    def __add__(x,y):return I(x.a+y.a,x.b+y.b)
    def __neg__(x):return I(-x.b,-x.a)
    def __sub__(x,y):return x+-y
    def __mul__(x,y):
        z=[x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b]
        return I(min(z)//S,ceildiv(max(z),S))
    def __truediv__(x,y):
        if y.a<=0:raise ArithmeticError
        hit=[(z*S,w) for z in (x.a,x.b) for w in (y.a,y.b)]
        return I(min(v//w for v,w in hit),max(ceildiv(v,w) for v,w in hit))
    def sq(x):
        a=0 if x.a<=0<=x.b else min(abs(x.a),abs(x.b))
        b=max(abs(x.a),abs(x.b))
        return I(a*a//S,ceildiv(b*b,S))
    def rt(x):
        if x.b<0:raise ValueError
        return I(isqrt(max(0,x.a)*S),isqrt(x.b*S)+1)
def V(a,b=1):return I(a*S//b,ceildiv(a*S,b))
one,two,three,four=map(V,range(1,5))
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def sub(a,b):return (a[0]-b[0],a[1]-b[1])
def scale(a,s):return (a[0]*s,a[1]*s)
def cmul(a,b):return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def d2(a,b):
    x,y=sub(a,b);return x.sq()+y.sq()
def ints(a,b):
    h=sub(b,a);l=d2(a,b)
    z=((one-l/four).rt()/l.rt())
    m=scale(add(a,b),V(1,2)); k=scale((-h[1],h[0]),z)
    return add(m,k),sub(m,k)

def distinct(ds):
    # Greedy maximum disjoint interval subset by smallest right endpoint.
    n=0; top=-1
    for u in sorted(ds,key=lambda x:x.b):
        if u.a>top:
            n+=1;top=u.b
    return n


MLO=V(1,10).a
MHI=V(2,13).b
DHI=V(1143,1000).b
def rosters():
    for word in product((0,1,2),repeat=6):
        board=[]
        for j,mark in enumerate(word,1):
            if not mark:continue
            v=j-1 if mark==1 else j+1
            if not 1<=v<=6 or word[v-1]!=0:break
            board.append((j,mark-1))
        else:
            if board:yield tuple(board)
boards=list(rosters())
counts=[0,0]
def test(x,live):
    try:
        s=(one-x.sq()).rt()
        c=two*x.sq()-one
        w=two*x*s
        g3=(four*c.sq()-one)*w
        R=one/(two*g3)
        D=two*R*x
        D2=D.sq()
        a=s+(D2-one)/(four*D2*s)
        s3=s*(three-four*s.sq())
        if a.b<=s.a or a.a>=s3.b:return []
        h=(one-a.sq()).rt()
        cp=h*x+a*s
        sp=a*x-h*s
        turns=[(cp,sp),cmul((c,w),(cp,-sp))]
        X=(one-R.sq()*w.sq()).rt()-R*c
        m=R-X
        if D.b<=S or D.a>=DHI or m.b<=MLO or m.a>=MHI:return []
        U=[(one,V(0))]
        for _ in range(7):U.append(cmul(U[-1],(c,w)))
        A=[scale(v,R if j%2==0 else -R) for j,v in enumerate(U)]
        Y=[scale(U[j],X if j%2==0 else -X) for j in range(1,7)]
        O={(j,t):add(A[j],cmul(sub(A[j-1],A[j]),turns[t]))
           for j in range(1,7) for t in range(2)}
    except ArithmeticError:return live
    except ValueError:return []
    keep=[]
    m2=m.sq()
    for board in live:
        P=A+[O[key] for key in board]+Y
        N=8+len(board)
        ds=[];bad=False
        for i,j in combinations(range(len(P)),2):
            q=d2(P[i],P[j])
            dm=(j<=7 and j-i==1) or (8<=j<N and i==board[j-8][0])
            if q.b<m2.a or (not dm and q.a>S) or q.a>D2.b:
                bad=True;break
            ds.append(q)
        if bad:counts[0]+=1
        elif distinct(ds)>=13:counts[1]+=1
        else:keep.append(board)
    return keep
stack=[(I(V(965,1000).a,V(991,1000).b),0,boards)]
n=dep=0
while stack:
    z,k,live=stack.pop();n+=1;dep=max(dep,k)
    live=test(z,live)
    if not live:continue
    if k>=30 or z.b-z.a<2:
        print("OPEN",(z.a/S,z.b/S),live,"nodes",n,"depth",dep,counts)
        raise SystemExit(1)
    m=(z.a+z.b)//2
    stack.append((I(z.a,m),k+1,live))
    stack.append((I(m,z.b),k+1,live))
print("CLOSED",len(boards),n,dep,counts)
