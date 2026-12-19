"""Optional NumPy diagnostic. Does not enter the proof."""
import numpy as np

rng = np.random.default_rng(52192026)


def trial(a,s,A,t,outer=None):
    b=1/a
    R=1/(1-a)
    N=1/(b-1)
    ell=1/(1+b)
    r=1/(1+a)
    M1=1+(b-1)*t
    M2=1+(a-1)*t
    W=np.where(t<ell,np.maximum(M1,0)**2/(4*b),
               np.where(t>r,np.maximum(M2,0)**2/(4*a),t*(1-t)))
    if outer is not None:
        W=np.minimum(W,outer)
    # Work in the reflected chart with A >= 0.
    s=np.where(A<0,1-s,s)
    A=abs(A)
    with np.errstate(divide="ignore",invalid="ignore"):
        k=1/np.maximum.reduce((A,(1-s)*R,s*N))
        special=(s<0)&(A<(1-s)*R)
        gamma=np.minimum(b,np.maximum(a,(-s)/A-1))
        k=np.where(special,(1-gamma)/(1-s),k)
    h=1-(1-s)*k
    l=1+s*k
    lam=np.where(s<0,0,np.where(s>1,1-k*A,
                 np.where(s<=r,np.maximum(0,s-A/N),
                          1-k*A-np.maximum(0,1-s-A/R))))
    nu=1-k*A-lam
    u=s*t+A
    d=t-u
    w=lam-h*u
    z=nu-l*d
    central=(s>0)&(s<1)&(A<=np.minimum(s*N,(1-s)*R))
    e=(1-a)*(b-1)
    w=np.where(central,s*(1-t)-(1+e*(1-t))*A,w)
    z=np.where(central,1-t-w,z)
    assert np.max(abs(z+w-(1-t)))<1e-10
    assert np.min(np.minimum(h,l)-a)>-1e-13
    assert np.max(np.maximum(h,l)-b)<1e-13
    D=t*(1-t)/2
    values=np.stack((w*u,z*d,D-z*u,D-w*d,D))
    err=values-W
    if err.max()>1e-10:
        i,j=np.unravel_index(np.argmax(err),err.shape)
        raise AssertionError((i,err[i,j],a[j],s[j],A[j],t[j],w[j],z[j],W[j]))
    return float(err.max())


def sample(minimum):
    n=100000
    worst=-np.inf
    for j in range(36):
        a=rng.choice([minimum,.53452,.555,.60,.85,.97],n)
        if j%3==2: a=rng.uniform(minimum,.98,n)
        r=1/(1+a)
        s=rng.uniform(-4,5,n) if j%2 else rng.uniform(0,1,n)
        if j%6==0: s=rng.choice([0.,1.,-1.,2.],n)
        if j%6==1: s=r
        R=1/(1-a)
        N=a/(1-a)
        A=rng.random(n)*np.maximum(s*N,(1-s)*R)*1.2
        if j//6==0: A=np.zeros(n)
        if j//6==1: A=np.maximum(s*N,(1-s)*R)
        if j//6==2: A=np.maximum(0,np.minimum(s*N,(1-s)*R))
        if j//6==3: A=np.abs(s)*rng.random(n)
        if j//6==5: A=-A
        t=rng.uniform(-1,1,n)*R*1.5 if j%4<2 else rng.uniform(-2,3,n)
        worst=max(worst,trial(a,s,A,t))
    print(f"{36*n} diagnostic samples, a >= {minimum}, maximum signed excess {worst:.4g}")


def sample_slopes():
    n=100000
    worst=-np.inf
    lo,hi=.534,.846
    for j in range(18):
        a=rng.choice(np.arange(536,567,2)/1000,n)
        small=np.maximum(.5001,a-.04)
        t=rng.uniform(-.70,.34,n) if j%2 else rng.uniform(.66,2,n)
        s=(rng.uniform(-1,2,n) if j%3==0 else
           rng.choice([lo,hi,lo-1e-10,hi+1e-10],n) if j%3==1 else rng.uniform(lo,hi,n))
        price=np.where((lo<=s)&(s<=hi),a,small)
        R=1/(1-price)
        N=price*R
        A=rng.random(n)*np.maximum(s*N,(1-s)*R)*1.1
        if j//3==1: A=np.maximum(0,np.minimum(s*N,(1-s)*R))
        if j//3==2: A=np.maximum(s*N,(1-s)*R)
        if j//3==3: A=np.zeros(n)
        if j//3==5:
            # Recompute the price using the same reflection as trial().
            A=-A
            price=np.where((lo<=1-s)&(1-s<=hi),a,small)
        p=1-t
        D=t*p/2
        e=(1-a)**2/a
        Z=1+e*p
        B=1+e*t*p
        baseline=np.where(t<small/(1+small),small*np.maximum(p+t/small,0)**2/4,
                 np.where(t>1/(1+small),np.maximum(p+small*t,0)**2/(4*small),t*p))
        if j%2:
            q=(1-hi)*(1/(1-a)-t)
            M=p+t/a
            J=a*M**2/4-np.maximum(0,t+q-a*M/2)**2/a
            K=D+a*p**2/4-np.maximum(0,q-a*p/2)**2/a
            swap=hi**2*B**2/(4*Z)
        else:
            m=np.maximum(0,(1-lo)*t-lo*a/(1-a))
            M=p+a*t
            J=M**2/(4*a)-a*np.maximum(0,M/(2*a)-m)**2
            K=D+a*t**2/4-a*np.maximum(0,t/2-m)**2
            swap=(1-lo)**2*B**2/(4*Z)
        path=D+np.maximum(((1-hi)*B-p)**2,((1-lo)*B-p)**2)/(4*Z)
        cap=np.maximum.reduce((J,K,swap,path,baseline))
        worst=max(worst,trial(price,s,A,t,cap))
    print(f"{18*n} slope-dependent samples, maximum signed excess {worst:.4g}")


if __name__=='__main__':
    sample(.5001)
    sample(.41422)

    sample_slopes()
