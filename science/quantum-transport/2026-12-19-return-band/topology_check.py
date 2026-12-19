from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent.parent/"2026-12-19-matched-heat"))
from heat_intervals import F, benchmark, moments, weights

P0,Q0 = benchmark()
v,a,b,d,e = map(F,("1.51406771","1.19472883",".87075601","1.65638981",".52779851"))
states = {"H":(v,F(1,2)), "A":(a,b), "B":(d,e), "C":(v,F(1))}
z,l,r,R,S = map(F,(".18118577","1.34612","5.14032054","16.83","16.835"))


def primal():
    assert 0 < z < l < r < R < S
    t = F(".999999")
    m,n = [t*x for x in moments(states,"BA",l,r)]
    for pair,h0,h1 in (("HB","-5.22332418","-5.12224148"),
                       ("AC","-2.69484831","-2.47083078")):
        assert -42 < F(h0) < F(h1) < 0
        low = moments(states,pair,-42,h0)
        core = moments(states,pair,h1,z)
        tail = moments(states,pair,S,42)
        high = tuple(x+y for x,y in zip(core,tail))
        u,w = weights(low,high,(m,n))
        print(pair,u.brief(),w.brief())
    i,x = moments(states,"HC",z,R)
    j,y = moments(states,"HC",R,S)
    trim = (Q0-2*v*(m+i)-n-x)/(2*v*j+y)
    trim.inside(0,1)
    P = v*(m+i+trim*j)
    Q = 2*P+n+x+trim*y
    assert Q.lo <= Q0.hi and Q0.lo <= Q.hi
    P.inside(".37038071",".37038072")
    (P/P0-1).inside(".17080628",".17080629")
    print("trim P Q gain", trim.brief(),P.brief(),Q.brief(),(P/P0-1).brief())
    return P

if __name__ == "__main__":
    primal()
