"""Temperature of a unit square on either broad face. Run with -B."""
from verify import generate
from robust import P,S,check,thresholds,rows
from fractions import Fraction as Q

def test(row,before,after):
    h,U,L,V,E0,E1,G,D0,D1=thresholds(row)
    # Integral on the unit corner cell equals the mean of its Bernstein array.
    for changed in [False,True]:
        x,y,A,W=generate(changed,h)
        gap,_,high,local,_=check(x,y,A,W,changed,h)
        if changed:assert gap<E1**2 and high<V and local<G**2
        else:assert gap<E0**2 and high<U
        assert x[:2]==[0,1] and y[-2:]==[15,16]
        m=Q(sum(sum(z[:P+1]) for z in A[-P-1:]),S*(P+1)**2)
        if changed:assert m>after
        else:assert m<before
    c=Q(17,4) if h else Q(3)
    B=Q(123,100)
    assert B**2>Q(14,200)+1+Q(1,3)+(Q(1,h) if h else 0)
    window0=before+B*E0
    peak0=U+c*E0+Q(1,512)
    for d,b,eta in [(Q(0),Q(0),Q(0)),(Q(4,100),Q(5,1000),Q(5,1000))]:
        error=(E1+d*G)/(1-d)
        # The actual bridge has conductivity >=192. The global minimum stays 1.
        H=V+c*error+Q(1,512)
        assert H*2*b<1
        win=(1-eta)*((1-2*b*H)*(after-B*error)-b*H/6)
        print("h",h,"bridge error",d)
        for name,v in [('window',window0),('peak',peak0)]:
            margin=5*(win-(1+eta)*v)
            print("above old",name,"by >",int(margin*100)/100,"K")
            assert margin>0
if __name__=='__main__':
    test(rows[-1],Q(295633,100000),Q(377638,100000))
    test(rows[0],Q(511091,100000),Q(587020,100000))
