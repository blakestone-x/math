"""Exact rational fundamental-strip verifier for small moduli.
No proof depends on this diagnostic. Python standard library only.
"""
from fractions import Fraction as F
from math import gcd,lcm
from itertools import product

def phi(v):return sum(gcd(u,v)==1 for u in range(1,v+1))
def A(j):return sum((F(phi(v),v)*(1-F(v,j)) for v in range(1,j)),F(0))
def jmin(D,c,a,b,s):
    for j in range(1,D+1):
        if any(gcd(u,j)==1 and (a*u+s*b*j-c)%D==0 for u in range(D*j)):
            return j
    raise AssertionError

def sides(D,c,a,b):
    return jmin(D,c,a,b,1),jmin(D,c,a,b,-1)

def types(D,c,a,b):
    j,k=sides(D,c,a,b)
    return [(1,A(j)),(-1,A(k))] if a==c else [(0,A(j)+A(k))]

def pairs(D):return [(a,b) for a,b in product(range(D),repeat=2) if gcd(gcd(a,b),D)==1]
def countB(D,c):return sum(gcd(gcd(c,b),D)==1 for b in range(D))
def constant(D,c):return sum((be*be for a,b in pairs(D) for _,be in types(D,c,a,b)),F(0))/countB(D,c)

def floor(x):return x.numerator//x.denominator
def coprime_count(lo,hi,v):
    lo,hi=floor(lo),floor(hi)
    assert hi>=lo
    return sum((hi-i)//v-(lo-i)//v for i in range(v) if gcd(i,v)==1)
def H(D,c,a,b,s,j,w,z):
    h=floor(w-s*j*z)
    U=next(u for u in range(h,h-D*j,-1) if gcd(u,j)==1 and (a*u+s*b*j-c)%D==0)
    return sum(coprime_count(F(v*U,j),w-s*v*z,v) for v in range(1,j+1))

def ranks(D,c,a,b,w,z):
    j,k=sides(D,c,a,b)
    left=H(D,c,a,b,1,j,w,z)
    right=H(D,c,a,b,-1,k,w,z)
    return {1:left,-1:right} if a==c else {0:left+right+1}

def clip(poly, line, sign):
    a,b,c=line
    f=lambda p:sign*(a*p[0]+b*p[1]-c)
    result=[]
    for p,q in zip(poly,poly[1:]+poly[:1]):
        fp,fq=f(p),f(q)
        if fp>=0:result.append(p)
        if fp*fq<0:
            t=fp/(fp-fq)
            result.append((p[0]+t*(q[0]-p[0]),p[1]+t*(q[1]-p[1])))
    # remove duplications
    res=[]
    for p in result:
        if not res or res[-1]!=p:res.append(p)
    if len(res)>1 and res[0]==res[-1]:res.pop()
    return res if len(res)>=3 else []

def area(P):return abs(sum(p[0]*q[1]-p[1]*q[0] for p,q in zip(P,P[1:]+P[:1])))/2
def strip_cells(D,w0,L):
    # Every line is w - sigma*v*z = integer. Enumerate per unit w slice.
    for W in range(w0,w0+L):
        cells=[[(F(W),F(0)),(F(W+1),F(0)),(F(W+1),F(1)),(F(W),F(1))]]
        for v in range(1,D+1):
            for s in (-1,1):
                for n in range(W-D,W+D+2):
                    line=(1,-s*v,n)
                    # skip non-crossing (avoid duplicated collinear cells)
                    new=[]
                    for p in cells:
                        vals=[x-s*v*z-n for x,z in p]
                        if min(vals)<0<max(vals):
                            new.extend(q for sign in (-1,1) if (q:=clip(p,line,sign)))
                        else:new.append(p)
                    cells=new
        assert sum(map(area,cells))==1
        yield from cells

def centroid(P):return tuple(sum(p[i] for p in P)/len(P) for i in range(2))
def integrate(P,shift):
    # Polygon vertical thickness affine on vertex-delimited slabs.
    xs=sorted({p[0] for p in P})
    ans=F(0)
    for s,t in zip(xs,xs[1:]):
        mid=(s+t)/2
        lines=[]
        for p,q in zip(P,P[1:]+P[:1]):
            if min(p[0],q[0])<mid<max(p[0],q[0]):
                a=(q[1]-p[1])/(q[0]-p[0]);b=p[1]-a*p[0]
                lines.append((a,b))
        assert len(lines)==2
        lines.sort(key=lambda l:l[0]*mid+l[1])
        a=lines[1][0]-lines[0][0]; b=lines[1][1]-lines[0][1]
        ant=lambda w:-a/(w+shift)-(b-a*shift)/(2*(w+shift)**2)
        ans+=ant(t)-ant(s)
    return ans

def diagnostic(D,c):
    L=D*lcm(*range(1,D+1));w0=100*100*D**4
    cells=list(strip_cells(D,w0,L)); table=[]
    for a,b in pairs(D):
        for p in cells:
            w,z=centroid(p)
            rr=ranks(D,c,a,b,w,z); tt=ranks(D,c,a,b,w+L,z)
            for typ,be in types(D,c,a,b):
                assert tt[typ]-rr[typ]==L*be
                if be:table.append((typ,be,rr[typ],p))
    if not table:return len(cells),0,None
    start=max(r for _,_,r,_ in table)+1
    for r in range(start,start+8):
        ans=F(0)
        for typ,be,r0,p in table:
            B=int(L*be)
            if (r-r0)%B==0:
                ans+=integrate(p,L*((r-r0)//B))
        ans*=F(2,countB(D,c))
        if D==2 and c==0:
            expected=F(8,(2*r-3)*(2*r-1)*(2*r+1))
        elif D==3 and c==0:
            m,i=divmod(r,5)
            if i==0:expected=F(6*(8*m-1),(3*m-1)*(6*m-1)*(12*m-1)*(12*m+1))+F(2,(6*m-1)*(6*m+1)*(12*m-1))
            elif i==1:expected=F(6*(8*m+1),(3*m+1)*(6*m+1)*(12*m-1)*(12*m+1))+F(2,(6*m-1)*(6*m+1)*(12*m+1))
            elif i==2:expected=F(6*(4*m+1),(3*m+1)*(6*m+1)*(12*m+1)*(12*m+5))+F(2*(9*m+4),3*(2*m+1)*(3*m+1)*(6*m+1)*(12*m+7))
            elif i==3:expected=F(6*(2*m+1),(3*m+1)*(3*m+2)*(12*m+5)*(12*m+7))+F(2,3*(2*m+1)*(6*m+1)*(12*m+5))+F(2,3*(2*m+1)*(6*m+5)*(12*m+7))
            else:expected=F(6*(4*m+3),(3*m+2)*(6*m+5)*(12*m+7)*(12*m+11))+F(2*(9*m+5),3*(2*m+1)*(3*m+2)*(6*m+5)*(12*m+5))
        elif D==3 and c in (1,2):
            expected=F(8,3*(2*r-5)*(2*r-3)*(2*r-1))
        else:continue
        assert ans==expected,(D,c,r,ans,expected)
    return len(cells),len(table),start

if __name__=='__main__':
    for D in range(2,11):
        print('D',D,'tail constants',','.join(str(constant(D,c)) for c in range(D)))
    for D,c in [(2,0),(2,1),(3,0),(3,1),(3,2)]:
        print('exact source comparison D,c',D,c,diagnostic(D,c))
    print('PASS')
