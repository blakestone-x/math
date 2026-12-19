"""Independent verification of the supplied matched-heat cases.
Python 3.11+, standard library. No dependency on the original checker.
"""
from heat_intervals import F, benchmark, moments, weights

P0,Q0 = benchmark()
print("elastic", *(x.brief() for x in (P0,Q0,P0/Q0)))


def audit(high):
    if high:
        v = F("1.32")
        A,B = (F(".945"),F(".840")),(F("1.485"),F(".535"))
        ac,hb,ba = (-15,"-2.35",0),(-17,"-4.70",0),("1.80","6.15")
        leak = F(".01")
    else:
        v = F("1.30")
        A,B = (F("1.010"),F(".770")),(F("1.425"),F(".550"))
        ac,hb,ba = (-12,"-1.26",0),(-15,"-2.50",0),("1.90","4.07")
        leak = F(".05")
        for a,b in (A,B):
            assert 0 < 2*v-a/b < v
    states = dict(H=(v,F(1,2)),C=(v,F(1)),A=A,B=B)
    ta,tb = 1/A[1],1/B[1]
    assert 1 < ta < tb < 2
    m,n = moments(states,"BA",*ba)
    for pair,edges,corr in (("AC",ac,tb-2*ta+1),("HB",hb,2*tb-ta-2)):
        lo = moments(states,pair,*edges[:2])
        hi = moments(states,pair,*edges[1:])
        for k in [0,leak]:
            w = weights(lo,hi,(m,n+k*corr))
            print("contact",v,pair,k,*(x.brief() for x in w))

    def row(mode,edge,k=0):
        d = F(edge,100)
        i,j = moments(states,"HC",0,d)
        p = v*(m+i)
        q = 2*p+j+n+k*(tb-ta)
        if mode != "full":
            di,dj = moments(states,"HC",d,d+F(1,100))
            dp = v*di
            dq = 2*dp+dj
            assert dp.lo>0 and dq.lo>0
            t = {"heat":(Q0-q)/dq, "power":(P0-p)/dp,
                 "both":(2-p/P0-q/Q0)/(dp/P0+dq/Q0)}[mode]
            t.inside(0,1)
            if high and not k:
                t.inside(*{755:(".6979",".6980"),502:(".1090",".1091"),
                           616:(".7138",".7139")}[edge])
            p += t*dp
            q += t*dq
        gain,saving,eta = p/P0-1,1-q/Q0,p/q
        eta.inside(0,F(1,2))
        if mode != "full":
            zero = {"heat":saving,"power":gain,"both":gain-saving}[mode]
            assert zero.lo <= 0 <= zero.hi
        print(mode,edge,k,*(x.brief() for x in (p,q,gain,saving,eta)))
        return gain,saving,eta

    if high:
        row("heat",755)[0].inside(".1215715",".1215716")
        _,s,e = row("power",502)
        s.inside(".1663494",".1663496")
        e.inside(".24950",".24951")
        for result in row("both",616)[:2]:
            result.inside(".0726538",".0726540")
        row("heat",744,leak)[0].inside(".11877",".11879")
        row("power",502,leak)[1].inside(".16188",".16190")
    else:
        g,s,_ = row("full",4800)
        g.inside(".05979",".05980")
        s.inside(".01914",".01916")
        row("power",721)[1].inside(".13231",".13233")
        g,s,_ = row("full",4800,leak)
        g.inside(".05979",".05980")
        s.inside(".00206",".00208")


audit(True)
audit(False)
print("PASS both probe designs and all eight benchmark comparisons.")
