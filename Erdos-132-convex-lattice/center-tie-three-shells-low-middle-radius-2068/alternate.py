"""Alternative exact interval audit; standard-library Python 3."""
from math import factorial
from bisect import bisect_left,bisect_right
from itertools import product
from functools import lru_cache

# Degrees 12 and 14 on an angle grid twice as coarse. Build directly.
G=5000
den=2*G**14*factorial(14)
low=[];hi=[]
for j in range(13001):
    y=sum((-1)**(i+1)*(factorial(14)//factorial(2*i))*j**(2*i)*G**(14-2*i) for i in range(1,7))
    low.append(y);hi.append(y+j**14)
assert all(x<y for tab in (low,hi) for x,y in zip(tab,tab[1:]))
@lru_cache(None)
def small(d,u,v,len_):
    n=len_**2-(u-v)**2
    i=bisect_right(hi,n*den//(4*(d+u)*(d+v)))-1
    assert i>0
    return i
@lru_cache(None)
def big(d,u,v,len_):
    s=min(abs(a-b) for a in u for b in v) if max(u)<min(v) or max(v)<min(u) else 0
    q=(len_**2-s*s)*den
    p=4*(d+min(u))*(d+min(v))
    i=bisect_left(low,(q+p-1)//p)
    assert 0<i<len(low)
    return i
I=range(3);B=1000
mins=[99999]*7
def gap(i,x):
    assert x>0
    mins[i]=min(mins[i],x)
count=0
for l,a,t in product(range(1060,1932,20),range(0,400,20),range(740,867,20)):
    h,b,w=min(l+20,1932),a+20,min(t+20,867)
    if (l+a)**2>l**2+B**2 or (l+w-866)**2<l**2-500**2:continue
    count+=1
    pts=[(0,),(a,b),(t,w)]
    def lower(d,side):
        return {(i,j):min(small(d,x,y,side) for x,y in product(pts[i],pts[j])) for i,j in product(I,repeat=2)}
    P=lower(h,B);D=lower(l,l);T=lower(h,l+t)
    E={(i,j):big(l,pts[i],pts[j],h+b) for i,j in product(I,repeat=2)}
    for i,j,k in product(I,repeat=3):gap(0,P[i,j]+T[j,k]-E[i,k])
    LL=list(product((0,1),repeat=2))
    gap(1,3*min(P[x] for x in LL)-max(E[x] for x in LL))
    if h>1420:gap(6,min(P.values())+min(D.values())-big(l,(0,),(0,),B))
    for i,j,k,m in product(I,repeat=4):
        # recurse with separate values for each of the two gaps that could be skips
        x,y,z=P[i,j],P[j,k],P[k,m]
        left=[False,True] if i<2 and j==2 and k<2 else [False]
        right=[False,True] if j<2 and k==2 and m<2 else [False]
        wr=tuple(q==2 for q in (i,j,k,m))
        for skipL,skipR in product(left,right):
            base1=(P if skipL else D)[i,k]
            base2=(P if skipR else D)[j,m]
            def test(x,y,z):
                return max(x+y+z,x+base2,base1+z)-E[i,m]
            if wr not in [(0,1,1,0),(0,1,0,0),(0,0,1,0)]:gap(2,test(x,y,z))
            if wr==(0,1,0,0):
                if not skipL:gap(3,test(x,y,z))
                else:
                    if l<1420 and x+y<=big(l,pts[i],pts[k],B):gap(4,test(x,y,z))
                    gap(5,test(x,y,D[k,m]))
            if wr==(0,0,1,0):
                if not skipR:gap(3,test(x,y,z))
                else:
                    if l<1420 and y+z<=big(l,pts[j],pts[m],B):gap(4,test(x,y,z))
                    gap(5,test(D[i,j],y,z))
print('alternative integer guard:',count,mins)
