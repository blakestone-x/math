"""One counterexample to an enlarged acceptance region."""
from local import *
def case(a,b):
    # Cold absorption a or pure reflection b.
    assert 0<=a<=1 and 0<=b<=1 and a*b==0
    y=center(a,b)
    shift=[(-round(y[i]*M),-round(y[i+1]*M)) for i in (0,2)]
    r=100
    d=ideal_jacobian(r,a,b,shift)
    assert max(d[:4])<F(".1")
    assert max(abs(x) for z in shift for x in z)<=M//100
    O=[]
    for i,(t,k,row) in enumerate(zip(center(a,b,shift),d,Y)):
        e=sum(map(abs,row))*F(".000005")/M+k*F(r,M)
        if i<4:assert abs(t)+e<F(r,M)
        O.append((t-e,t+e))
    assert O[5][0]>0 and O[5][1]<F("1.52")
    print("absorption",float(a),"reflection",float(b),"power",*[float(x) for x in O[4]],"heat",*[float(x) for x in O[5]])
    return O

if __name__=='__main__':
    a=F(".0049")
    assert case(a,0)[4][1]<F(".31614")
    assert case(0,a)[4][0]>F(".34181")
