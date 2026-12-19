"""Higher-heat witnesses for the corner proof. Reuse the quadrature in transition.py."""
from transition import D,whole,band,sample
up=whole('.197')[1]
down=whole('-.282')[1]
print('Slope tests',up,down,flush=True)
assert up<D('.2663') and down>D('-.692')
def trial(Q,P,lo,hi,prices,voltages,bounds,R0):
    Q,P,lo,hi=map(D,[Q,P,lo,hi])
    T=[(2-k,D(t),D(d)) for k,(t,d) in enumerate(prices)]
    moments=[whole(t,d) for _,t,d in T]
    for v in map(D,voltages):
        def direct(y):
            j=1/(1+(v+y).exp())-1/(1+(v+2*y).exp())
            return 2*j,4*(v+y)*j,2*y*j
        i0,q0,c0=band(lo,hi,direct)
        R=Q/2-P-c0
        for k,(lead,t,d) in enumerate(T):
            lower,upper=v+2*lo/lead,v+2*hi/lead
            cut=band(lower,upper,lambda x:sample(x,t,d))
            n,h,c,_=[x-y for x,y in zip(moments[k],cut)]
            a=n-((P/v-i0)/2 if k==0 else -P/v+i0)
            b=h-((Q-q0)/4 if k==0 else P-Q+q0-v*i0)
            print('Heat',Q,'bias',v,'lead temperature',lead,'errors',a,b)
            assert abs(a)<D(bounds[2*k])
            assert abs(b)<D(bounds[2*k+1])
            R+=lead*(d*a+t*b-c)
        print('Adjusted reserve',R,flush=True)
        assert R>D(R0)
trial('1.11','.38028','.35447371118488','4.07483550295997',
      [('.167999970215960','.115273560490159'),('-.270718339400927','-.181050610490000')],
      ['3.095','3.125'],['.00014','.00064','.00034','.00174'],'.00046')
trial('1.075','.374423','.33968004284977','3.70315918466970',
      [('.160526770190223','.112374216573310'),('-.261957079361669','-.178515602121608')],
      ['3.106','3.114'],['.000034','.000169','.000087','.000451'],'.0000243')
