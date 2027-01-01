"""Second interval implementation. Python only, without any C++ outputs.
Run 'python -B replay.py' with the same folder layout as constants.py.
"""
from constants import I,Box,S,a,h,l,W,dec,upper,lower,smallest,largest,gram,ref
from functools import lru_cache
from collections import Counter
if not __debug__:raise SystemExit('Assertions required.')

def unit(i):return I(i)/10**9
def segment(l,h):return Box(l*S//10**6,h*S//10**6)
def pos(t):return Box(max(0,t.a),max(0,t.b))
def maxabs(t):return Box(0,max(-t.a,t.b))
def bound(t,p,q):
    # Returns a valid upper bound on min(t,p/q).
    return smallest(t,p/q) if q.a>0 else upper(t)
def sqnorm(xs):return sum(x*x for x in xs)
def zero(t):return I(0) if t.b<0 else upper(t)
def sq(t):
    if t.a<0<t.b:t=maxabs(t)
    return t*t
def ratio(n,d):return I(n)/d
def reference(j):return a(6*j)

N=24
block=range(1,N+1)
js=range(1,6)
ls=range(1,5)
w=[I(0)]+[a(j) for j in range(1,6*N+6)]
hw=dec(22952)
lw=dec(11516)
tail=2*w[6]**2/(3*N**3)
C=list(map(unit,[0,805500000,510800000,79710000,5926000,261250]))
beta=[segment(i*1000,j*1000) for i,j in zip(
    [0,499,2649,3932,5066,6144],[0,502,2654,3942,5082,6169])]
gamma=[I(n)/1000 for n in (0,2114,4910,11252,18588,27137)]
four=[0,8,7,28,60,106]
ceiling=list(map(dec,(0,500,2000,3000,5000,10600)))
hats=[I(0),unit(24500),dec(102),dec(148),dec(197),dec(66000)/99]
reg=Box(ratio(19676,10000).a,ratio(19677,10000).b)
lam=unit(114)

@lru_cache(None)
def weight(r,i):
    # Use 256 terms, independently of N.
    y=sum(reference(k)*a(6*(k+r)+i)for k in range(1,257))
    return 6*Box(y.a,(y+reference(1)**2/(3*256**3)).b)/reference(r)

class Strip:
    def __init__(self,D,t,q):
        self.D,self.t,self.q=D,t,q
        self.d=d=D*D
        y=(1-d).sqrt()
        self.u=u=Box(max(y.a,dec(860000).a),min(S,y.b))
        self.e=1/(1+u)
        self.z=2*q*u*u
        self.v=smallest(I(1),pos(1-d*self.z).sqrt())
        self.r=[None]+[reference(i) for i in block]
        self.r[1]*=upper(u)
        self.r[2]*=self.v
        self.Q=Q=[I(0),I(1)]
        for i in range(2,N+1):
            # max 2v-d v^2 at v=min(Y,1/d).
            Y=upper((i*i//4)*q+(i%2)*self.e)
            # Keep the stationary value as an interval before rounding
            # the maximum. A rounded-up argument could pass the vertex.
            a0=lower(d)
            top=1/a0 if (a0*Y).b>=S else Y*(2-a0*Y)
            Q.append(smallest(I(i*i),top))
        self.defect=smallest(dec(161),sum(2*reference(i)**2*Q[i]for i in block)
                          +bound(2*reference(1)**2/N,tail,d))
        self.height=upper(hw-2*w[6]*(1-upper(u))-2*w[12]*(1-self.v))
        odd=w[6]**2
        self.loss4=lower(I(689)/100*(
            6*odd**2*(1+u**2)+24*odd*w[12]**2*(1+u*u*self.z)
            +8*odd*w[6]*w[18]*(1+u+u*u)/(1+u)+24*odd*w[18]**2))
        self.x=[I(0)]+[bound(ceiling[j],hats[j],D)for j in ls]+[bound(t/99,hats[5],D)]
        self.S=dec(200)

    def cubic(self):
        x,D,d=self.x,self.D,self.d
        m=[I(0)]+[upper(x[j]/w[j])for j in js]
        def row(m,k):return largest(*(sum(m[abs(i-j)]for i in range(k))for j in range(k)))
        g=row(m,5)
        A=smallest(I(102)/100,1+D*g)
        B=smallest(I(1086)/1000,1+D*row(m,6))
        L=sqnorm(m)
        self.m=m
        R=L+g*g/4
        power=2*sqnorm(x)
        self.vec=vec=[x]
        drop=I(0)
        for r in block:
            p=6*r
            z=w[p]
            a=w[p+1]
            v=(self.Q[r]).sqrt()
            b1=[I(0)]
            for i in js:
                a1=m[i]+v
                a2=(r+1)*m[i]+r*m[6-i]+r*(r+1)*D*self.e
                b1.append(upper(w[p+i]*bound(smallest(a1,a2),I(1),D)))
            cap=sqnorm([w[p+i]*m[i]for i in js]).sqrt()+a*(A*self.Q[r]).sqrt()
            b=bound(smallest(cap,sqnorm(b1).sqrt()),a*A.sqrt(),D)
            vec.append([smallest(t,b)for t in b1])
            power+=2*b*b
            term=smallest(sum(m[i]*vec[r][i]for i in js),L.sqrt()*b)
            saving=(I(1)if r==1 else self.z if r==2 else I(0))
            direct=weight(r,0)*z*z*saving-2*weight(r,1)*self.r[r]*term-weight(r,2)*A*b*b
            # The two bounds for the augmented eigenvalue.
            e=bound(R*(3*r+I(3)/4),sum(w[p+i]*m[i]**2 for i in js),z-a*A)
            E=bound(e*(1+B),B*B-1,d)
            eig=-weight(r,0)*z*z*E
            drop+=Box(max(direct.a,eig.a),max(direct.b,eig.b))
        self.drop=lower(drop-3*(1+B)*R*w[6]**2*hw*(I(3)/(2*N**2)+I(1)/(4*N**3)))
        self.tail=bound(2*w[6]**2*(A.sqrt()+L.sqrt()/(N+1))**2/N,tail*A,d)
        self.R=smallest(dec(700),power+self.tail)

    def tests(self):
        D,d,u=self.D,self.d,self.u
        b,v=self.R,self.height
        refcost=largest(dec(2112)*self.defect-dec(1946)*b,
                        dec(938)*self.defect-dec(936)*b)
        comp=refcost+unit(84)+dec(163)*b+I(752)/100*(h*h+2*h*v+3*v*v)*b
        yield reg,upper(comp-self.loss4-reg*self.drop)
        if d.a<=0:return
        y=self.m
        def err(row):return sum(I(row[j-1])*y[j]for j in js)*D/10**5
        L=smallest(l,lw-dec(1870)*(1-u)+err([64955,11958,4518,2038,827]))
        H=smallest(h,hw-dec(3770)*(1-u)+err([69928,15543,7015,3623,1598]))
        assert H.a>=L.b
        v=smallest(W,ref[2]+d*(b-2*(w[6]**2+self.z*w[12]**2)))
        k=-dec(2600)
        C0=I(7264)/1000
        coeff=I(19712)/10000+C0*(H-L-2*k)
        lin=I(97)/10**7+C0*(H*L+2*k*(H-L)-k*k)
        vertex=lin*100/1742
        penalty=lin**2*100/3484
        if v.b<vertex.a:penalty=lin*v-I(871)/100*v*v
        top=-I(13188)/10**10+penalty+C0*k*k*H*L+coeff*(ref[3]-self.drop*d)
        b6=2*w[6]*w[12]*u*(1-self.q*d)-I(386)/10**8-b*d
        amplitude=w[6]*u+segment(7195000,7228000)*b6-I(36964)/1000*(W*I(4225)/10**11).sqrt()-I(168)*4225/10**11
        assert amplitude.a>0
        yield coeff,upper((top-2*unit(7659)*amplitude+I(1)/10**12)/d)

    def compare(self):
        D,d,t,x,B=self.D,self.d,self.t,self.x,self.R
        V=self.vec
        eta=unit(392)*V[1][1]+unit(112)*B.sqrt()
        self.S=bound(smallest(self.S,I(17)/100*B+unit(500)),unit(341),d)
        def harmonic(j):
            s=self.S
            g=2 if j<=3 else 1
            # Minimize the quadratic constraint, including the clipped case.
            k=upper(lam*g*g)
            v=upper(D)*(4 if g==2 else 1)
            P=s*v/2+k/(2*v)
            if (s*v*v).b<=k.a:P=(s*k).sqrt()
            return bound(P+g*eta,unit(341 if j<=3 else 172),D)
        def q2(j):
            v=2*sum(self.r[i]*(V[i][j]+V[i-1][6-j])for i in block)
            rem=2*(tail*(self.tail+2*sqnorm(V[N]))).sqrt()
            return smallest(2*(W*B).sqrt(),v+rem+D*B)
        Z=[None]+[q2(j)for j in js]
        r=[None]+[upper((gamma[j]*dec(540)+4*four[j]*h*dec(206))*B.sqrt()) for j in js]
        s=[None]+[upper(r[j]+harmonic(j)/C[j])for j in js]
        y=t/99
        if (y-s[5]-beta[5]*Z[5]).a>0:return 'harmonic'
        # Unscaled coefficients and the signed correction.
        high=[D*r for r in x]+[self.r[1]]+[D*V[1][i]for i in js]
        CR=sum(D*x[j]*x[5-j]+2*x[j]*high[5+j]for j in ls)
        pen=6*largest(*(sum(high[i+j]*(2 if i+j<=4 else 1)for i in ls)for j in ls))
        cost=I(0)
        for j in ls:
            wj=6/beta[j]
            L=upper(wj*s[j])
            Q=lower(wj-pen)
            assert Q.a>0
            if (2*Q*x[j]).b<L.a:cost+=L*x[j]-Q*x[j]*x[j]
            else:cost+=L*L/(4*Q)
        qH=bound(Z[5],I(361)/10**7,D)
        adj=6*y*(smallest(qH,(s[5]-y)/beta[5]+CR)+y*high[10])
        for i,(c,base)in enumerate(self.tests()):
            self.S=smallest(self.S,base+c*(cost+adj))
            if self.S.b<0:return ('relative','absolute')[i]+' mean'
            # Split at the threshold that brings the auxiliary test to alpha=1.
            K=3*c/(C[5]*beta[5])
            g=2*C[5]-lam*K
            f=2*C[5]-6*c*smallest(I(361)/10**7,D*qH)
            assert g.a>0 and f.a>0
            y0=smallest(lower(y),lower(1/(K*upper(D))))
            tailcost=I(0)if D.a<=0 else f*pos(y-1/(K*D))/D
            a0=bound(K*y,I(1),D)
            total=base+c*(cost+6*y*y*high[10])-K*g*y0*y0-tailcost+2*a0*(C[5]*(r[5]+beta[5]*CR)+eta)
            if total.b<0:return ('relative','absolute')[i]+' angle'
        self.x[1:5]=[smallest(x[j],s[j]+beta[j]*Z[j])for j in ls]
        return None

    def solve(self,passes):
        for step in range(passes):
            self.cubic()
            name=self.compare()
            if name:return name
        return None

def run():
    visits=Counter()
    def divide(D,t,q,depth):
        if D[0]*t[0]>66000*10**6 or D[0]**2>260400*10**6:
            visits['domain']+=1
            return
        s=Strip(*[segment(*z)for z in (D,t,q)])
        name=s.solve(2 if depth<10 else 5 if depth<21 else 12)
        if name:
            visits[name]+=1
            return
        assert depth<60,(D,t,q)
        boxes=[D,t,q]
        k=max(range(3),key=lambda j:(boxes[j][1]-boxes[j][0])*[12,20,1][j])
        lo,hi=boxes[k]
        mid=(lo+hi)//2
        assert lo<mid<hi
        for child in [(lo,mid),(mid,hi)]:
            boxes[k]=child
            divide(*boxes,depth+1)
    # Different initial cuts and splitting order from cover.cpp.
    endpoints=[0,75000,150000,220000,300000,355000,410000,465000,511000]
    for left,right in zip(endpoints,endpoints[1:]):
        divide((left,right),(0,1050000),(0,2000000),0)
        print('D up to',right,'cumulative leaves',sum(visits.values()),flush=True)
    print('N =',N,dict(sorted(visits.items())))
    print('PASS')
if __name__=='__main__':run()
