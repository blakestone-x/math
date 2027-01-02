import numpy as np

# All operations in the test and volume count are exact signed int64 or
# Python integers. The initial sqrt only seeds an integer square root;
# its output is certified by exact integer squares before any use.
N=256
b,c=np.meshgrid(np.arange(-N,N,dtype=np.int64),
                np.arange(-N,N,dtype=np.int64),indexing='ij')
bb=np.maximum(abs(b),abs(b+1))
cc=np.maximum(abs(c),abs(c+1))
S=bb*bb+cc*cc
mask=S<N*N
b=b[mask]; c=c[mask]; S=S[mask]
count=0

def cubic_nonnegative(a,b,c,d):
    # Caller uses d>0. Return exact nonnegativity on x>=0.
    # If all a,b,c,d nonnegative, obvious. Otherwise derivative minimum.
    D=c*c-3*b*d
    T=27*a*d*d-9*b*c*d+2*c**3
    return (((b>=0)&(c>=0)) | (D<=0) |
            ((T>=0)&(T*T>=4*np.maximum(D,0)**3)))

for a in range(N):
    R=N*N-(a+1)**2-S
    mask=R>0
    B=b[mask]; C=c[mask]; R=R[mask]
    H=np.sqrt(R).astype(np.int64)
    H-=H*H>R
    H+=(H+1)*(H+1)<=R
    assert np.all((H*H<=R)&(R<(H+1)*(H+1)))
    # hi is a sentinel H+1 or a certified positive integer lower endpoint.
    # Binary search only over positive integer d (conservative at d=0).
    lo=np.zeros_like(H); hi=H+1
    for _ in range((N+2).bit_length()):
        v=hi>lo+1
        md=(lo+hi)//2
        ok=cubic_nonnegative(a,B,C,np.maximum(md,1))
        hi=np.where(v&ok,md,hi)
        lo=np.where(v&~ok,md,lo)
    assert np.all(hi==lo+1)
    ok=(hi<=H)
    if np.any(ok):
        assert np.all(cubic_nonnegative(a,B[ok],C[ok],hi[ok]))
    # d=0 allowed for the coefficientwise positive cells.
    hi=np.where((B>=0)&(C>=0),0,hi)
    count+=int(np.maximum(H-hi,0).sum())

assert count==3944043191
assert count*5607>5137*N**4
print("PASS",N,count,N**4,count*5607-5137*N**4)
