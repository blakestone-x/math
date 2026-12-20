"""Numerical replay of one readout for eight budget pairs.
The target disk rotates by t over time t. The clock is uniform.
This tests the joint sampling lemma only, with extreme artificial scales.
"""
import mpmath as mp

mp.mp.dps=500
K=10**225
rho=mp.mpf('1e-55')
lam=rho**3
M=3
L=64
eps=mp.mpf(1)/(100*K*L**M)
P=19
beta=2*mp.pi/P
tick=beta/K
rot=mp.expj(mp.pi/4)
gain=-3
offset=mp.mpf('-1e120')
one=mp.mpf(1)

# The target readout is F. Its uncalibrated current is F-offset.
# The fifth point is one adjacent winding at fixed w.
states=[(1,1,1),(1,1,-1),(1,1,1j),(-1,1,1),
        (mp.expj(2*mp.pi/K),1,1),(mp.expj(one/K**2),mp.expj(one/K),1),
        (mp.expj(2*mp.pi/7),mp.expj(2*mp.pi*(K%7)/7),-1j)]

def dist(x,y):
    return abs(x[0]-y[0])+abs(x[1]-y[1])+eps*abs(x[2]-y[2])

def choice(m,b):
    if b and m:return 1
    order=m+b
    ref=rho**(one/(order-one/2)) if order else rho**2
    stride=1+P*int(mp.nint((ref/tick-1)/P))
    assert ref/2<=stride*tick<=2*ref and stride%P==1
    return stride

def values(x,t,j):
    v,u,w=x
    z=u*mp.expj(j*beta)
    p=v*mp.expj(t*j)+eps*w*mp.expj((L+1)*t*j)
    return (1+rho*p.real)*z.real+(rot*p).imag+lam*((2+p)*z*z).real

def columns(j,m,b):
    z=mp.expj(j*beta)
    poly=[j**l for l in range(m+b if not m else m)]
    if b and m:
        return poly+[z.real,-z.imag,(z*z).real,-(z*z).imag]
    return poly+[z.real,-z.imag,one*j**(m+b)/mp.factorial(m+b)]

def extract(x,m,b,t,idx,inv):
    ys=[]
    for j in idx:
        signal=values(x,t,j)
        drift=sum(((-1)**k)*(k+1)*j**k for k in range(m))
        # If m>0 a constant calibration offset is absorbed in the drift.
        if b:signal=gain*(signal if m else signal-offset)
        ys.append(signal+drift)
    a=list(inv*mp.matrix(ys))
    if b and m:
        A=a[-4]+1j*a[-3]
        B=(a[-2]+1j*a[-1])/lam
        s=A/abs(A)
        v=B/abs(A)*s.conjugate()**2
        sign=mp.sign(v.real)
        return sign*s,sign*v-2
    scale=-offset/a[0] if b else 1
    return scale*(a[-3]+1j*a[-2])/rho,scale*a[-1]/t**(m+b)

def ideal(x,m,b):
    v,u,w=x
    p=v+eps*w
    if m and b:
        return u,p
    order=m+b
    q=(rot*(1j**order)*(v+eps*(L+1)**order*w)).imag
    return (one/rho+p.real)*u,q

def run(m,b):
    # Full record and two punctured subsets of the same length.
    count=3+m+b
    stride=choice(m,b)
    t=stride*tick
    low,high=mp.inf,0
    for idx in [range(count),range(2,count+2),[0]+list(range(2,count))+[count+1]]:
        assert len(idx)==count
        inv=mp.inverse(mp.matrix([columns(j,m,b) for j in idx]))
        found=[extract(x,m,b,t,idx,inv) for x in states]
        target=[ideal(x,m,b) for x in states]
        for k,x in enumerate(states):
            for j,y in enumerate(states[:k]):
                d=dist(x,y)
                a=[p-q for p,q in zip(found[k],found[j])]
                c0=[p-q for p,q in zip(target[k],target[j])]
                low=min(low,max(map(abs,a))/d)
                high=max(high,max(abs(p-q) for p,q in zip(a,c0))/d)
    assert low>one/10 and high<one/1000
    print('m',m,'unknown',b,'count',count,'stride digits',len(str(stride)),
          'min separation/D',mp.nstr(low,5),'max error/D',mp.nstr(high,5))

if __name__=='__main__':
    for m in range(M+1):
        for b in range(2):
            run(m,b)
