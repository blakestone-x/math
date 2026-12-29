from math import comb
from itertools import permutations
P=1000003
def binom(a,b):
    if b<0:return 0
    if a<0:return (-1)**b*comb(-a+b-1,b)
    return comb(a,b) if a>=b else 0
def parts(n,b=None):
    if n==0:yield ();return
    if b is None:b=n
    for x in range(min(b,n),1-1,-1):
        for q in parts(n-x,x):yield (x,)+q
def conjugate(p):return [sum(x>=i for x in p) for i in range(1,p[0]+1)]
def Mmatrix(lam,alpha,C):
    rs=conjugate(lam);w=len(rs);M=[]
    for i,r in enumerate(rs,1):
        row=[]
        for j in range(1,w+1):
            # t*M entries as coeff degree 0,1,2.
            v=[0,((-1)**(j-i)*binom(r+j-i-1,j-i) if j>=i else 0),0]
            for l in range(j):
                hn=0 if l==0 else alpha[l]
                hh=[1,0] if l==0 else [0,hn] # h_n as power 0,-1
                for s in range(r):
                    a=(-1)**(i-j+r-1-s)*binom(l+i-j,r-1-s)
                    a=int(a)
                    if s==0:
                        pwr=1;cv=-1
                    else:
                        pwr=0;cv=C[s]
                    for hi,hv in enumerate(hh):
                        v[1+pwr-hi]=(v[1+pwr-hi]+a*cv*hv)%P
            row.append(v)
        M.append(row)
    return M
def det(A):
    n=len(A);A=[x[:] for x in A];v=1
    for j in range(n):
        i=next((i for i in range(j,n) if A[i][j]%P),None)
        if i is None:return 0
        if i!=j:A[i],A[j]=A[j],A[i];v=-v
        c=A[j][j]%P;v=v*c%P
        r=pow(c,-1,P)
        for i in range(j+1,n):
            q=A[i][j]*r%P
            for k in range(j+1,n):A[i][k]=(A[i][k]-q*A[j][k])%P
    return v%P
def detpol(M):
    w=len(M)
    y=[det([[sum(a[k]*pow(x,k,P) for k in range(3))%P for a in row]for row in M]) for x in range(2*w+1)]
    # Newton interpolation via forward diff
    p=[0]*(2*w+1);b=[1];f=1
    for i in range(2*w+1):
        c=y[0]*pow(f,-1,P)%P
        for j,x in enumerate(b):p[j]=(p[j]+c*x)%P
        y=[(y[j+1]-y[j])%P for j in range(len(y)-1)]
        b=[((-i*b[j] if j<len(b) else 0)+(b[j-1] if j else 0))%P for j in range(len(b)+1)]
        f=f*(i+1)%P
    return p
alpha=[0]+[pow(17,i,P) for i in range(1,30)]
C=[0]+[pow(13,i*i,P) for i in range(1,30)]
counts={}
examples=[]
for n in range(1,23):
    for lam in parts(n):
        w=len(conjugate(lam));d=sum(j<=x for j,x in enumerate(lam,1))
        p=detpol(Mmatrix(lam,alpha,C))
        if any(p):
            val=w-next(i for i,x in enumerate(p) if x)
            counts[(d,val)]=counts.get((d,val),0)+1
            pred=max((q for q in range(1,min(len(lam),lam[0])) if len(lam)>=q+1 and all(lam[i]>= q+1 if i==0 else lam[i]>=q+2-i for i in range(q+1))),default=0)
            if val!=pred:examples.append((lam,d,val,pred))
print(counts)
print(examples[:100])


assert sum(counts.values())==4507 and not examples
print('PASS 4507 modular pole diagnostics')
