"""Second verifier for the finite-budget results. Python 3.10+ and NumPy.
Only exact Python integers and fractions are used. No import from the first checker.
Dual basis: Hermite endpoint functions and raw monomial bubbles. The two parity
subspaces at the center are tested by the two diagonal entries of the end block.
"""
import json
from math import lcm
from fractions import Fraction as Q
from pathlib import Path
import numpy as np

if not __debug__:
    raise RuntimeError("Assertions must be enabled")

def reset(p):
    global DEG,LEN,D,W,P,HERMITE,LIFT,RND
    DEG = p
    LEN = 3 * DEG + 1
    D = lcm(*range(1, 2 * LEN))
    # Inner product of all monomials needed in the degree 36 tail calculation.
    W = np.array([[D // (i+j+1) for i in range(LEN)] for j in range(LEN)], dtype=object)
    P = np.zeros((DEG+1, LEN), dtype=object)
    P[0,0] = 1
    P[1,:2] = [-1,2]
    for n in range(1,DEG):
        tmp = (2*n+1)*(2*np.roll(P[n],1)-P[n])-n*P[n-1]
        assert all(x%(n+1)==0 for x in tmp)
        P[n+1] = tmp//(n+1)
    assert all(type(v) is int for v in W.flat)
    assert all(type(v) is int for v in P.flat)
    HERMITE = ([1,0,-3,2],[0,1,-2,1],[0,0,3,-2],[0,0,-1,1])
    LIFT = lcm(*range(1,DEG+1))**2
    RND = 10**52
    

def derivative(row):
    return np.array([i*row[i] for i in range(1,LEN)]+[0],dtype=object)

def multiply(a,b):
    prod = np.convolve(a,b)
    assert not any(prod[LEN:])
    return prod[:LEN]

def product(a,b):
    return Q(a @ W @ b,D)

def projected(m,n):
    # D^2 times the Gram matrix projected through degree n.
    q = m @ W @ P[:n+1].T
    return (q * [2*i+1 for i in range(n+1)]) @ q.T

def gram(m):
    return (m @ W @ m.T)*D

def endpoint_functions(num,den):
    H = np.zeros((4,LEN),dtype=object)
    for i,row in enumerate(HERMITE):
        H[i,:len(row)] = row
        H[i] *= num if i%2 else den
    return H

def prepare(name):
    raw = json.loads(Path(__file__).with_name(name+'.json').read_text())
    def require_int(item):
        if type(item) is list:
            for sub in item:
                require_int(sub)
        else:
            assert type(item) is int
    for item in raw.values():
        require_int(item)
    reset(raw['p'])
    mesh = raw['mesh']
    size = raw['scale']
    count = len(mesh)-1
    assert raw['p']==DEG and mesh[0]==0 and size>0 and count==len(raw['h'])
    Hmax = max(sum(abs(c) for c in row) for row in raw['h'])
    means = norm2 = energy = Q(0)
    forms = []
    primals = []
    for i in range(count):
        width = Q(mesh[i+1]-mesh[i],2*mesh[-1])
        assert width>0
        den = width.denominator
        H = np.array(raw['h'][i],dtype=object) @ P
        means += 2*width*Q(raw['h'][i][0],size)
        norm2 += 2*width*sum(Q(x*x,(2*j+1)*size**2) for j,x in enumerate(raw['h'][i]))
        B = endpoint_functions(width.numerator,den)
        # Dual bubbles span the zero-value, zero-slope subspace.
        bubbles = np.zeros((DEG-3,LEN),dtype=object)
        for j,row in enumerate(bubbles):
            row[2+j:5+j] = [den,-2*den,den]
        V = np.vstack((B[:2],bubbles,B[2:]))
        V1 = np.array([derivative(v) for v in V])
        V2 = np.array([derivative(v) for v in V1])
        HV = np.array([multiply(H,v) for v in V])
        H2V = np.array([multiply(H,v) for v in HV])
        forms.append((width,Q(sum(abs(c) for c in raw['h'][i]),size)**2,
                      [gram(V2),projected(V1,DEG-3),projected(V,DEG-4),
                       gram(HV),gram(H2V)-projected(H2V,DEG-4)]))
        if name not in ('main','D3','D4'):
            continue
        assert len(raw['ks'])==len(raw['u'])
        q = np.zeros(LEN,dtype=object)
        fden = den*LIFT*size
        for k,row in zip(raw['ks'],raw['u']):
            assert len(row)==count*(DEG-1)-1
            nd = [0,0]+row[:2*count-1]+[0]
            f = np.array(nd[2*i:2*i+4],dtype=object) @ B * LIFT
            ix = 2*count-1+i*(DEG-3)
            curv = np.array(row[ix:ix+DEG-3],dtype=object) @ P[2:DEG-1]
            for j in range(DEG-1):
                f[j+2] += curv[j]*den*(LIFT//((j+1)*(j+2)))
            fp = derivative(f)
            fpp = derivative(fp)
            assert f[0]==nd[2*i]*den*LIFT and sum(f)==nd[2*i+2]*den*LIFT
            assert fp[0]==nd[2*i+1]*width.numerator*LIFT
            assert sum(fp)==nd[2*i+3]*width.numerator*LIFT
            # Cross-check the energy by integrating the square of w''/k-kw.
            m = k*k if name=='main' else k
            g = fpp*den**2 - m*width.numerator**2*f
            energy += 2*width*product(g,g)/(m*(width.numerator**2*fden)**2)
            q += multiply(f,f)
        primals.append((width,H,q,fden))
    assert means>0 and raw['l']>0
    if name in ('main','D3','D4'):
        R = Q(0)
        for width,H,q,fden in primals:
            scalar = 5000/(energy*fden**2)
            hq = multiply(q,H)*scalar.numerator
            assert all(type(x) is int for x in hq)
            residual = -hq - scalar.denominator*H
            residual[0] += size*scalar.denominator
            # 2H-DH^2+(1-DH)^2 = H + H(1-DH)+(1-DH)^2
            R += 2*width*(product(H,P[0])/size + product(H,residual)/(size**2*scalar.denominator)
                          + product(residual,residual)/(size*scalar.denominator)**2)
        assert R>0
        lower = 1/R
    else:
        lower = None
    return forms,means,norm2,Q(raw['l'],size),size,Q(Hmax,size),lower

def check(data,k,lam,span=0):
    forms,_,_,_,scale,_,_ = data
    # Sharper version of the two Legendre inequalities.
    c = Q(1,16*(DEG-3)*(DEG-2)**2*(DEG-1))
    carry = None
    for s,M,grams in forms:
        x = k*s*s
        y = x*s*s/lam
        if y*c*M>=1: return False
        factor = Q(RND,(s.denominator*D)**2)/s**3
        weights = [factor,2*x*factor,(x*x-Q(span**2,4)*s**4)*factor,-y*factor/scale**2,
                   -y*y*c*factor/((1-y*M*c)*scale**4)]
        common = lcm(*(a.denominator for a in weights))
        form = sum(G*(common//a.denominator*a.numerator) for G,a in zip(grams,weights))
        # Nearest rounding, with an explicit diagonal reserve against either sign.
        form = (form+common//2)//common
        form.flat[::len(form)+1] -= len(form)
        if carry is None:
            form = form[2:,2:]
        else:
            form[:2,:2] += carry
        # Eliminate left traces BEFORE the local basis, never using the
        # integrated-Legendre dual basis of the primary implementation.
        while len(form)>2:
            pivot = form[0,0]
            assert type(pivot) is int
            if pivot<=0: return False
            column = form[1:,0]
            form = form[1:,1:] - (np.outer(column,column)+pivot//2)//pivot
            form.flat[::len(form)+1] -= len(form)
        carry = form
    return carry[0,0]>0 and carry[1,1]>0

def main():
    data = prepare('main')
    _,I,J,nom,_,sup,L = data
    chosen = {6,22,50,51}
    lam = nom*(1+Q(5,10**14))
    small = lam*(1-Q(2,10**5))
    assert small*306**2>sup**2
    for k in range(1,306):
        assert check(data,k*k,lam if k in chosen else small)
    U = (J+5000*lam)/I**2
    assert Q('11.0501864080701')<L<=U<Q('11.0501864080704')
    gap = U-L
    assert gap<Q(22,10**14) and J<9*I**2
    assert (L-J/I**2-Q(35,10**7))/5000 > (1+Q(1,100000))*small/I**2+100001*gap/8
    print('Independent rational replay passed the flux bracket and excluded all other frequencies.')
    for missing in sorted(chosen):
        alt = prepare(str(missing))
        _,I,J,nom,*_ = alt
        lam = nom*(1+Q(1,10**11))
        for k in chosen-{missing}:
            assert check(alt,k*k,lam)
        assert (J+5000*lam)/I**2 < L
        print('Deletion contradicted:',missing)
    assert len({i+j for i in chosen for j in chosen if i<=j})==10
    print('Four necessary radii. All ten unordered sums distinct.')


def higher(dim):
    # Work in squared radii. Use a common fixed cutoff and an explicit
    # grid of sums of two squares, independently of the main checker.
    name='D'+str(dim)
    data = prepare(name)
    _,I,J,nom,_,sup,L = data
    chosen=json.loads(Path(__file__).with_name(name+'.json').read_text())['ks']
    if dim==3:
        assert chosen==[32,433,2458,2465]
        lo=1105628760266521301
        rel,eps=Q(1,10**19),Q(2,10**9)
        levels=[(1,1599,Q(1,10**7)),(1600,99999,Q(15,10**9))]
    else:
        assert chosen==[32,33,441,2466,2467]
        lo=1105637611378641977
        rel,eps=Q(6,10**20),Q(64,10**11)
        levels=[(1,399,Q(2,10**8)),(400,1599,Q(1,10**8)),(1600,99999,Q(45,10**10))]
    lam=nom*(1+rel)
    U=(J+5000*lam)/I**2
    assert Q(lo,10**17)<L<=U<Q(lo+1,10**17)
    g=U-L
    assert g<eps**2 and J<9*I**2
    plane={i*i+j*j for i in range(317) for j in range(i+1)}
    for k in chosen:
        assert any(k-z*z in plane for z in range(1 if dim==3 else 51))
        assert check(data,k,lam)
    for left,right,delta in levels:
        inactive=lam*(1-delta)
        assert inactive*100000>sup**2
        C={1:Q(1,8),400:Q(1,50),1600:Q(1,100)}[left]
        assert C==Q(1,8) or 8*left*C**2>=1
        assert (L-J/I**2-7*eps)/5000 > (1+delta/2)*inactive/I**2+(1+2/delta)*C*g
        missing=[m for m in range(left,right+1) if m not in chosen and (dim==4 or m in plane)]
        # Recursively divide by midpoint in m, not by number of indices.
        def cover(seq):
            if not seq: return
            a,b=seq[0],seq[-1]
            width=b-a
            if width<2*a and check(data,a,inactive,width) and check(data,b,inactive,width):
                return
            assert width>0, ('single failure',a)
            from bisect import bisect_right
            cut=bisect_right(seq,(a+b)//2)
            cover(seq[:cut])
            cover(seq[cut:])
        cover(missing)
    for drop in chosen:
        alt = prepare(name+'omit'+str(drop))
        _,I,J,nom,*_ = alt
        lam = nom*(1+Q(1,10**11))
        for k in set(chosen)-{drop}:
            assert check(alt,k,lam)
        assert (J+5000*lam)/I**2<L
    print('Verified dimension',dim,'and its complete squared support',chosen,flush=True)

if __name__=='__main__':
    main()
    higher(3)
    higher(4)
