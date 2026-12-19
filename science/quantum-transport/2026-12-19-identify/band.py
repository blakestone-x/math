from grid import *
def band(H,eps,kind):
    high=0
    b=eps/16
    A=eps+b
    V=eps**2+(1+eps)*b
    for U,W in combinations(H,2):
        val=0
        for i,r in enumerate(R):
            a=U[i]-W[i];d=U[i+n]-W[i+n]
            if kind==2:
                val+=ceil(A*abs(a+2*r*d)+(2*r*A+4*V)*abs(d))
            else:
                m=sqrt(A*(1-s+A))
                p=V+2*sqrt((r+eps)*(s-r+eps))*m+2*sqrt((s+1+eps)*b*((1-s)*A+V))+(1-s)*A+V
                val+=ceil(A*(abs(a/2+(r-s/2)*d)+abs(-a/2-(s/2+r)*d))+p*abs(d))
        high=max(high,val)
    return high

BAND={2:F(".000035"),3:F(".000085")}
WIDTH=F(".0007")
def proof():
    angle=F(".005")
    j=sum(1/abs(b) for _,b,_ in nom["poles"])
    curvature=2*j*j+sum(1/(b*b) for _,b,_ in nom["poles"])
    assert 2*j*WIDTH<angle and curvature<33
    assert curvature*WIDTH**2/2<F(".000009")
    assert (1+2*angle*F("1.42"))/(1-9*angle)<F(17,16)
    print("slope and curvature",float(2*j),float(curvature))
    H=kernel()
    for idx,e in BAND.items():
        bound=band(H,e,idx)
        assert bound<F(".5")
        effective=e*(1+1/(16*(1-bound)))
        print("row",idx,"spread and point error below",float(bound),float(effective))
        assert effective<EPS[idx]

if __name__=="__main__":proof()
