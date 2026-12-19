"""Numerical verification of the branch split without maximizing the free widths."""
from mpmath import mp
import cubic as model

if __name__=='__main__':
    f,r=model.f,model.r
    print('TH/TC    delta    branch difference divided by h eta')
    for H in map(mp.mpf,('1.25','2','4')):
        for d in map(mp.mpf,('1e-16','1e-20','1e-24')):
            model.f,model.r=f,r
            plus=model.engine(H,d,True)
            model.f,model.r=-f,-r
            minus=model.engine(H,d,True)
            scaled=(minus-plus)*(1-d)/(3*model.v*d/2)
            print(mp.nstr(H,4),mp.nstr(d,4),mp.nstr(scaled,14))
        assert abs(scaled-mp.mpf('2.58413860'))<mp.mpf('0.001')
