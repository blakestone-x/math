"""Independent finite checks of the binary open-path moments.

The initial probabilities at 0 and 2 are 4/5 and 1/5. At generation j
store f_i=P(X_j=i), u_i=E[W;X_j=i], v_i=E[W^2;X_j=i], where
W=N_j/2^j is the open fraction. Also store A=E W and B=E W^2.
All input leaves are counted at height zero, so W starts at one.
For child values summing to zero, the new W is 0. Otherwise it is the
average of the two old W's. Thus at positive child sum k+1, the updated
u_k is the convolution (f*u)_{k+1} and v_k is (f*v+u*u)_{k+1}/2.
In f the all-zero event additionally contributes to output zero.
The total updates are A' = A - f_0 u_0 and
2B' = B + A^2 - f_0 v_0 - u_0^2. No limit theorem enters this check.

Input truncation to labels 0,...,n-j preserves the required updates.
Each stored number is rounded down to a multiple of 1/D. The error E is
the maximum of the three vector l1 errors and two absolute scalar errors.
All exact and computed vector norms and scalars are at most one, checked
for the computed ones. Convolution errors are bounded by 2E. The first
and second total updates have errors at most 3E and 7E/2 before rounding,
including errors in the zero entries. Thus E' <= 4E + (n+1)/D, E_0=0.
Multiplying back by 2^n and 4^n gives the explicit enclosures used below.
Only the finite columns are certified. Run with python3 check-tree-count.py.
"""

def trial(n):
    D=5 << (4*n+48)
    width=((2*D*D).bit_length()+7)//8
    def pack(w):
        return int.from_bytes(b''.join(x.to_bytes(width,'little') for x in w),'little')
    def unpack(integer,length):
        # A coefficient is <= 2D^2, so adjacent terms have no carries.
        raw=integer.to_bytes((2*length-1)*width,'little')
        return [int.from_bytes(raw[i*width:(i+1)*width],'little') for i in range(length)]
    f=u=v=[4*D//5,0,D//5]+[0]*(n-2)
    A=B=D
    err=0
    for j in range(n):
        assert len(f)==len(u)==len(v)==n+1-j
        assert all(0<=sum(a)<=D for a in (f,u,v)) and 0<=A<=D and 0<=B<=D
        A,B=(D*A-f[0]*u[0])//D,(D*B+A*A-f[0]*v[0]-u[0]*u[0])//(2*D)
        F,U,V=map(pack,(f,u,v))
        p=unpack(F*F,len(f))
        p[1]+=p[0]
        u=[x//D for x in unpack(F*U,len(f))[1:]]
        v=[x//(2*D) for x in unpack(F*V+U*U,len(f))[1:]]
        f=[x//D for x in p[1:]]
        err=4*err+n+1
    def decimal(x,factor,divisor):
        den=D*divisor
        def rnd(t):
            return ((t*factor)*10**9+den//2)//den
        a=rnd(x-err)
        assert rnd(x+err)==a
        return f'{a//10**9}.{a%10**9:09d}'
    print(n,decimal(A,2**n,1),decimal(B,4**n,n*n),flush=True)

if __name__=='__main__':
    print('n E[N_n] E[N_n^2]/n^2')
    for n in [8,16,32,64,128,256]: trial(n)
