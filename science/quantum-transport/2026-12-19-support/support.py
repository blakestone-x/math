"""Global support of the time-sharing frontier. Requires the sibling continuation.py."""
from pathlib import Path
from fractions import Fraction as F
from continuation import P,S,whole,scaled,exp_hi,ceil,Panel
if not __debug__:raise RuntimeError("Run with assertions enabled")

lam=F('.18078200944')
target=F('.180287420')
def up(t):
    return F(ceil(t.numerator*P,t.denominator),P)

def outer():
    assert (1-2*lam)**2*F('.6')**2/(6*lam)<target
    s=F('-.27418971239')
    t=up(1+2*s-2*lam*(1+s))
    assert 0<t<F('.2') and F('-.3')<s<0 and t>2*lam*F('.25')/121
    bound=(2*whole(scaled(t,P),0)[1]+whole(scaled(s,P),0)[1])/(1+s)
    print('Upper intercept at infinity',float(bound),flush=True)
    assert bound<target
    assert F('.1')**2+F('.15')**2/F('1.4')+121*(F('5.5')+F('.25')/11)*exp_hi(F(11)) < F('.25')*target

class Sweep:
    def __init__(self,L,U,h,k,s):
        self.L,self.U,self.h,self.k,self.s=L,U,h,k,s
        self.beta=1+s+h+k
        t=self.t=up(1+2*s-2*lam*self.beta)
        assert 0<t<=F('.2') and F('-.3')<=s<0 and s-k>=-F('.5')
        assert 0<h and 0<k and h*U<=F('.2') and k*U<=F('.2')
        assert (h+k)*L>=F('.1') and 1-t+2*s>=F('.2')
        assert 0<self.beta and (1-t+2*s)/2<=lam*self.beta
        def base(v):
            return 2*whole(scaled(t,P),scaled(h*v,P))[1]+whole(scaled(s,P),scaled(-k*v,P))[1]
        self.b0=base(L)
        self.b1=base(U)
        self.samples=0
        self.store={}

    def gap(self,v,level):
        if v not in self.store:
            p=Panel.__new__(Panel)
            p.p=self.t,up(self.h*v),self.s,up(-self.k*v)
            p.ints=tuple(scaled(z,P) for z in p.p)
            t,d,s,e=p.ints
            assert 0<t<=P//5 and 0<d<=P//5 and -3*P//10<=s<0 and -P//5<=e<0
            assert d-e>=P//10
            assert (self.t-self.s+self.h+self.k)*v/(1-self.t+2*self.s)<40
            p.samples=0
            p.stored={}
            self.store[v]=p
        p=self.store[v]
        before=p.samples
        z=p.extra(scaled(v,S),level)+F('1e-10')
        self.samples+=p.samples-before
        return z

    def upper(self,v,level):
        u=(v-self.L)/(self.U-self.L)
        return (1-u)*self.b0+u*self.b1+self.gap(v,level)-self.beta*target

    def verify(self,L,U,depth=0):
        assert depth<=9
        t,s,h,k=self.t,self.s,self.h,self.k
        j=t+h-s+k
        W=j*U
        M=(3*j+3*W/2+(t+h)*(1+t+h)+t*(U+1)+h*U)*exp_hi(L)
        M+=(1+s-k)*exp_hi((1+s)*L-k*U)/(2*(1+s))
        width=U-L
        level=0
        while F(1,20*2**level)>width/2:level+=1
        assert level<=14
        bound=max(self.upper(v,level) for v in (L,U))+width**2*M/4
        assert type(bound) is F
        if bound<0:return 1,bound
        assert depth<9, (float(L),float(U),float(bound))
        m=(L+U)/2
        a,b=self.verify(L,m,depth+1)
        c,d=self.verify(m,U,depth+1)
        return a+c,max(b,d)

def main():
    outer()
    left=F('.6')
    total=points=0
    top=-1
    for line in Path(__file__).with_name('support_prices.txt').read_text().splitlines():
        L,U,h,k,s=map(F,line.split())
        assert left==L<U<=11
        panel=Sweep(L,U,h,k,s)
        leaves,score=panel.verify(L,U)
        print('Panel',float(L),float(U),leaves,panel.samples,float(score),flush=True)
        total+=leaves
        points+=panel.samples
        left=U
        top=max(top,score)
    assert left==11
    print('Verified cells, samples, maximum',total,points,float(top))
    print('Mixed upper bound at heat 1.066',float(target+lam*F('1.066')))
if __name__=='__main__':main()
