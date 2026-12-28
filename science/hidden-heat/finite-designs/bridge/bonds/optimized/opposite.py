"""Disprove a universal peak increase at a larger cap using two uniform choices."""
from prove import F, P, integrate, high, gap, build, check_constant
from certify import S

def split(A):
    # de Casteljau subdivision of each row at its midpoint
    l,r=[],[]
    for row in A:
        a,b=[],[]
        while row:
            a.append(row[0]);b.append(row[-1])
            row=[(u+v)*F(1,2) for u,v in zip(row,row[1:])]
        l.append(a);r.append(b[::-1])
    return l,r

def patch(A,width,height,limit):
    if width*height<=F(1,512) or max(map(max,A))<=limit:return False
    if min(map(min,A))>limit:return True
    if height>width:return patch(list(zip(*A)),height,width,limit)
    return any(patch(z,width/2,height,limit) for z in split(A))

for h,r,old,new in [(0,F('.07'),F('3.956'),F('3.956')),(10,F('.09'),F('6.055'),F('6.055'))]:
    for a in [0,1]:
        s=F(0) if a else r
        pair=build(5,5,a,h,str(float(s)))
        x,y,U,W=pair
        E=gap(integrate(pair,a,h),s)
        c=F(6 if h else 5) if not a else F("4.3" if h else "3.1")
        check_constant(s,h,c)
        tol=F(".0016") if not a else F(".003")
        assert 0<=E<tol**2,(a,h,float(E)**.5)
        if a:
            assert high(pair)+F(1,512)+c*tol<new,float(high(pair))
        else:
            assert any(patch(U[j][i],x[i+1]-w,y[j+1]-v,(old+c*tol)*S)
                       for i,w in enumerate(x[:-1]) for j,v in enumerate(y[:-1]))
    print("Resistance",r,"before and perfect after, exchange code",h,
          "old peak >",old,"> new peak")
