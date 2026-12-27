"""Computer-assisted separation proof using only integer checks.
NumPy's eigh provides witnesses. No floating-point comparisons certify gaps.
Use Python 3.10+, NumPy. Running with one BLAS thread is usually faster.
"""
from math import gcd
import numpy as np
from argparse import ArgumentParser

S = 100_000_000

def require(ok, context):
    if not ok:
        raise ArithmeticError(context)

def representatives(n, tagged):
    if tagged:
        # Bit 0 is fixed by reflection. All other positions reverse.
        from itertools import product
        words = [a for a in product((0,1),repeat=n) if a[1:]<=a[:0:-1]]
        count = (2**n+2**(1+n//2))//2
    else:
        # Enumerate necklaces, then check both directions for canonicity.
        def generate(a, p):
            i=len(a)
            if i==n:
                if n%p==0: yield a
                return
            x=a[i-p] if i else 0
            yield from generate(a+(x,),p)
            if x==0: yield from generate(a+(1,),i+1)
        words=[]
        for a in generate((),1):
            b=a[::-1]
            require(all(a<=a[i:]+a[:i] for i in range(n)), 'rotation')
            if all(a<=b[i:]+b[:i] for i in range(n)):
                words.append(a)
        fixed = sum(2**gcd(i,n) for i in range(n))
        fixed += n*2**((n+1)//2) if n%2 else n//2*(2**(n//2)+2**(n//2+1))
        count=fixed//(2*n)
    require(len(words)==len(set(words))==count,'orbit count')
    return np.array(words,dtype=np.int64)

def matrices(words,tagged):
    n=words.shape[1]
    k,v,c,q,z = (19,8,14,9,15) if tagged else (5,24,26,24,0)
    m=13+v*words
    m[:,0]+=z
    K=np.zeros((len(m),n,n),dtype=np.int64)
    i=np.arange(n)
    for step,bond in ((1,k+c*(words+np.roll(words,-1,axis=1))),(2,q)):
        j=(i+step)%n
        K[:,i,i]+=bond
        K[:,j,j]+=bond
        K[:,i,j]=K[:,j,i]=np.where(i+step>=n,1,-1)*bond
    return m,K

def witnesses(m,K):
    # Float computations propose scaled generalized eigenpairs.
    L,Q=np.linalg.eigh(K/np.sqrt(m[:,:,None]*m[:,None,:]))
    D=np.rint(S*L).astype(np.int64)
    U=np.rint(S*Q/np.sqrt(m[:,:,None])).astype(np.int64)
    return D,U

def check(m,K,D,U):
    n=m.shape[1]
    require(5<=n<=24 and 13<=m.min() and m.max()<=40,'mass bounds')
    require(np.abs(K).sum(axis=2).max()<=400,'stiffness bounds')
    require(0<=D.min() and D.max()<=20*S and (np.diff(D)>=0).all(),'band bounds')
    require(-28_000_000<=U.min() and U.max()<=28_000_000,'vector bounds')
    # Intermediate int64 bounds, including absolute sums, are proved in gap.md.
    MU=m[:,:,None]*U
    G=U.transpose(0,2,1)@MU - S*S*np.eye(n,dtype=np.int64)
    R=(K@U)*S - MU*D[:,None,:]
    require(np.abs(G).max()<=10**13,'orthogonality')
    require(np.abs(R).max()<=25_000_000_000,'residual')

def separate(X):
    # Integer divide and conquer. Cap at 0.1. After splitting, a closer
    # cross pair must lie in the central strip and is checked recursively.
    best=10_000_000
    def visit(Y):
        nonlocal best
        if len(Y)<2: return
        if len(Y)>36:
            lo=Y.min(axis=0)
            hi=Y.max(axis=0)
            j=int(np.argmax(hi-lo))
            if hi[j]-lo[j]>4*best:
                mid=(hi[j]+lo[j])//2
                a=Y[:,j]<=mid
                visit(Y[a])
                visit(Y[~a])
                z=np.abs(Y[:,j]-mid)<best
                if z.any() and a[z].any() and not a[z].all(): visit(Y[z])
                return
        for i in range(0,len(Y),48):
            # Rows indexed i to i+47 compare with all rows from i onward.
            D=np.abs(Y[i:i+48,None,:]-Y[None,i:,:]).max(axis=2)
            np.fill_diagonal(D,10_000_000)
            best=min(best,int(D.min()))
    visit(X)
    return best

def certify(n,tagged):
    w=representatives(n,tagged)
    ds=[]
    for i in range(0,len(w),512):
        m,K=matrices(w[i:i+512],tagged)
        D,U=witnesses(m,K)
        check(m,K,D,U)
        ds.append(D)
    gap=separate(np.vstack(ds))
    print(('tagged  ' if tagged else 'untagged'),n,len(w),gap,gap-4000, flush=True)
    # Thresholds below cover the rounded headline statements. gap.txt
    # gives the tighter values from the reference run.
    floor=2_152_000 if tagged else (5_644_000 if n==18 else 1_009_000)
    require(gap-4000>floor,'separation not proved')

if __name__=='__main__':
    cli=ArgumentParser(description=__doc__)
    cli.add_argument('--max-length',type=int,default=24)
    cli.add_argument('--skip-tag',action='store_true')
    args=cli.parse_args()
    print('model / n / classes / rounded gap (capped) / certified lower gap, units 1e-8')
    for n in range(5,args.max_length+1): certify(n,False)
    if not args.skip_tag: certify(18,True)

