"""Two further global support lines. Run with 'matched' or 'free'."""
from pathlib import Path
from fractions import Fraction as F
from continuation import P,S,E,PAD,samples,try_shift,neg,occ,scaled,exp_hi,ceil,Panel,shortcut
from sys import argv
if not __debug__:raise RuntimeError("Run with assertions enabled")
def up(t):return F(ceil(t.numerator*P,t.denominator),P)

def whole_high(t,d):
    # Same stationarity residual check as continuation.whole.
    assert abs(t)*10<=4*P and abs(d)*2<=P
    val=0
    for i in range(-3200,3201):
        x=abs(i)*S//50
        b=t*x+(d if i>=0 else -d)*S
        f,h=samples(x)
        z=try_shift(x/S,b/(S*P),h/E)
        assert abs(z)<=27*S
        low=neg(abs(z))
        high=low+PAD
        l,r=low,high
        a,c=E*E//high,ceil(E*E,low)
        if z<0:l,r,a,c=a,c,l,r
        ml=(E-h-PAD)*a-(h+PAD)*r+(2*h-E)*E
        mh=(E-h)*c-h*l+(2*(h+PAD)-E)*E
        resid=(z*P-b)*E*E//S
        assert max(abs(resid+P*ml),abs(resid+P*mh))*10**11 < E*E*P
        j=f-occ(x+z)
        val+=j*(b-P*z)
    return F(val,50*S*S*P)+F('1e-10')

class Truncated(Panel):
    def __init__(self,p):
        self.p=p
        self.ints=tuple(scaled(x,P) for x in p)
        t,d,s,e=self.ints
        assert 0<t<=3*P//10 and 0<=d<=P//2 and -4*P//10<=s<0 and -P//2<=e<=0
        self.stored={}
        self.samples=0

    def nodes(self,v,level):
        if level in self.stored:return self.stored[level]
        dx=S//(20*2**level)
        assert 20*2**level*dx==S
        t,d,s,e=self.ints
        end=26*S
        assert P-t+2*s>=0
        if P-t+2*s>0:
            end=min(end,ceil((t-s)*v+(d-e)*S,P-t+2*s))
        total=0 if level==0 else self.nodes(v,level-1)
        grid=range(dx,end,dx if level==0 else 2*dx)
        self.samples+=len(grid)
        total+=sum(shortcut(v,y,t,d,s,e) for y in grid)
        self.stored[level]=total
        return total

class Sweep:
    def __init__(self,L,U,h,k,s):
        self.L,self.U,self.h,self.k,self.s=L,U,h,k,s
        self.beta=1+s+h+k
        t=self.t=up(1+2*s-2*lam*self.beta)
        assert 0<t<=F('.3') and F('-.4')<=s<0 and s-k>=-1
        assert 0<h and 0<k and h*U<=F('.5') and k*U<=F('.5')
        assert 0<self.beta and 0<=(1-t+2*s)/2<=lam*self.beta
        def base(v):
            return 2*whole_high(scaled(t,P),scaled(h*v,P))+whole_high(scaled(s,P),scaled(-k*v,P))
        self.b0=base(L)
        self.b1=base(U)
        self.samples=0
        self.store={}

    def gap(self,v,level):
        if v not in self.store:
            self.store[v]=Truncated((self.t,up(self.h*v),self.s,up(-self.k*v)))
        p=self.store[v]
        before=p.samples
        z=p.extra(scaled(v,S),level)+F('2e-10')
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
        M=(3*j+3*W/2+(t+h)*(1+t+h)+t*(U+1)+h*U+max(F(0),-1-2*(s-k))/2)*exp_hi(L)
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
    s=F('-.33') if lam else F('-.355')
    t=up(1+2*s-2*lam*(1+s))
    assert 0<t<F('.3') and 0<=1-t+2*s
    assert (2*whole_high(scaled(t,P),0)+whole_high(scaled(s,P),0)+6*(t-s)*exp_hi(F(6)))/(1+s)<target
    left=F(0)
    total=points=0
    top=-1
    for line in Path(__file__).with_name(task+'_prices.txt').read_text().splitlines():
        L,U,h,k,s=map(F,line.split())
        assert left==L<U<=6
        panel=Sweep(L,U,h,k,s)
        leaves,score=panel.verify(L,U)
        print('Panel',float(L),float(U),leaves,panel.samples,float(score),flush=True)
        total+=leaves
        points+=panel.samples
        left=U
        top=max(top,score)
    assert left==6
    print('Verified cells, samples, maximum',total,points,float(top))
    print('Global bound at reference heat',float(target+lam*F('1.52092508')))
if __name__=='__main__':
    task=argv[1]
    assert task in ('matched','free')
    lam,target=([F('.06474287333'),F('.33315394')] if task=='matched' else [F(0),F('.43854186')])
    main()
