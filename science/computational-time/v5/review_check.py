"""Finite alphabet mixer checks. Uses standard library and NumPy only."""
import numpy as np
from itertools import combinations
rng = np.random.default_rng(202612209)
pairs = np.array(list(combinations(range(4),2)))
phase = np.array([1,-1,1j,-1j])

def batch(n, steps):
    """A0 times independent SU(4) words, two rows in parallel."""
    a = np.broadcast_to(np.eye(4,dtype=complex)[:2],(n,2,4)).copy()
    words = rng.integers(64,size=(steps,n),dtype=np.uint8)
    for step, r in enumerate(words,1):
        k = np.where(r<24)[0]
        i,j = pairs[r[k]//4].T
        s = phase[r[k]%4,None]
        x,y = a[k,:,i],a[k,:,j]
        a[k,:,i]=(x-s.conj()*y)*np.sqrt(.5)
        a[k,:,j]=(s*x+y)*np.sqrt(.5)
        if step in (4,16,64,steps):
            h = a[:,:,:2] @ a[:,:,:2].conj().transpose(0,2,1)
            t = h.trace(axis1=1,axis2=2).real/2
            e = np.linalg.eigvalsh(h)
            # Uniform site iff folded time has fourth-power CDF AND
            # the spatial law is uniform in its section, with equal halves.
            u = np.sort((2*np.minimum(t,1-t))**4)
            ks = np.max(np.abs(u-(np.arange(n)+.5)/n))+.5/n
            print('letters',step,'sites',n,'folded time CDF distance %.6g'%ks,
                  'near singular endpoints',int(((e[:,0]<1e-11)|(e[:,1]>1-1e-11)).sum()))
    err = np.max(np.abs(a @ a.conj().transpose(0,2,1)-np.eye(2)))
    assert err<1e-11
    assert ks<.035 and abs((t<.5).mean()-.5)<.04
    pair = np.linalg.eigvalsh(h[::2]-h[1::2])
    cmp = np.sum((pair[:,0]>1e-10)|(pair[:,1]<-1e-10))
    print('comparable independent pairs',int(cmp),'of',n//2,
          'empirical %.6f'%(2*cmp/n),'uniform prediction 0.1')
    assert abs(2*cmp/n-.1)<.025
    return words,h

# Integer coefficients of a + b sqrt(2) + i(c + d sqrt(2)).
Z=(0,0,0,0)
I=(1,0,0,0)
SQ=(0,1,0,0)
sigma=[I,(-1,0,0,0),(0,0,1,0),(0,0,-1,0)]
def add(x,y):
    return tuple(a+b for a,b in zip(x,y))
def scale(x,c):
    return tuple(a*c for a in x)
def conj(x):
    a,b,c,d=x
    return (a,b,-c,-d)
def mul(x,y):
    a,b,c,d=x
    e,f,g,h=y
    return (a*e+2*b*f-c*g-2*d*h,a*f+b*e-c*h-d*g,
            a*g+2*b*h+c*e+2*d*f,a*h+b*g+c*f+d*e)
def sign(x):
    a,b,c,d=x
    assert c==0 and d==0
    if a==b==0:return 0
    if a*a>=2*b*b:return 1 if a>0 else -1
    return 1 if b>0 else -1

def exact(word):
    rows=[[I,Z,Z,Z],[Z,I,Z,Z]]
    for letter in word:
        # Use denominator 2**steps even for holding steps.
        t=int(letter)
        for row in rows:
            if t<24:
                i,j=pairs[t//4]
                s=sigma[t%4]
                x,y=row[i],row[j]
            row[:]=[scale(q,2) for q in row]
            if t<24:
                row[i]=mul(SQ,add(x,scale(mul(conj(s),y),-1)))
                row[j]=mul(SQ,add(mul(s,x),y))
    def dot(x,y):
        return add(mul(x[0],conj(y[0])),mul(x[1],conj(y[1])))
    x,y=rows
    return dot(x,x),dot(x,y),dot(y,y)
def ordered(x,y):
    a,b,c=[add(q,scale(r,-1)) for q,r in zip(x,y)]
    det=add(mul(a,c),scale(mul(b,conj(b)),-1))
    return sign(det)>0 and sign(add(a,c))>0
def verify(words,sites):
    n=50
    items=[exact(words[:,i]) for i in range(n)]
    max_bits=max(abs(coeff).bit_length() for item in items for entry in item for coeff in entry)
    assert max_bits<=3*len(words)+2
    errors=0
    for i,j in combinations(range(n),2):
        e=np.linalg.eigvalsh(sites[i]-sites[j])
        if min(abs(e))<1e-9:continue
        errors+=int(ordered(items[i],items[j]) != (e[0]>0))
        errors+=int(ordered(items[j],items[i]) != (e[1]<0))
    print('exact comparisons on',n,'sites, maximum Gram numerator length',max_bits,
          'bits, discrepancies away from boundary',errors)
    assert errors==0

if __name__=='__main__':
    words,sites=batch(16000,256)
    verify(words,sites)
    print('Finite checks passed. No estimate of the SU(4) spectral gap or asymptotic constant.')
