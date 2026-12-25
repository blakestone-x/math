from fractions import Fraction as F

def transducer(ds):
    ell=len(ds)+sum(ds); start=('W',0)
    S=[start]; ii={start:0}; T=[]
    def step(st,x):
        if st[0]=='W':
            j=st[1]
            return (st,0) if x==1 else (('D',j,0,0),0)
        _,j,h,b=st;d=ds[j]
        if x==-1:return ('D',j,min(h+1,d-1),b),0
        bb=1+max(h,b)
        if bb>=d:
            return ('W',(j+1)%len(ds)), ell if j==len(ds)-1 else 0
        return ('D',j,h,bb),0
    t=0
    while t<len(S):
        row=[]
        for x in [1,-1]:
            v,r=step(S[t],x)
            if v not in ii:ii[v]=len(S);S.append(v)
            row.append((ii[v],F(r)))
        T.append(row);t+=1
    return S,T

def solve(A,b):
    A=[list(map(F,row))+[F(x)] for row,x in zip(A,b)]; n=len(b)
    for i in range(n):
        j=next(j for j in range(i,n) if A[j][i])
        A[i],A[j]=A[j],A[i]
        p=A[i][i];A[i]=[v/p for v in A[i]]
        for j in range(n):
            if j!=i:
                p=A[j][i]; A[j]=[x-p*y for x,y in zip(A[j],A[i])]
    return [row[-1] for row in A]
def constants(ds):
    S,T=transducer(ds); n=len(S);P=[[F(0) for j in S]for i in S];R=[]
    for i,row in enumerate(T):
        for j,r in row:P[i][j]+=F(1,2)
        R.append((row[0][1]+row[1][1])/2)
    A=[[F(i==j)-P[j][i] for j in range(n)]for i in range(n)]
    A[-1]=[F(1)]*n
    pi=solve(A,[F(0)]*(n-1)+[F(1)])
    mu=sum(p*r for p,r in zip(pi,R))
    A=[[F(i==j)-P[i][j] for j in range(n)]for i in range(n)]
    b=[r-mu for r in R];A[-1]=[F(0)]*(n-1)+[F(1)]; b[-1]=F(0)
    g=solve(A,b)
    c=[]
    for i,row in enumerate(T):
        v,r=row[0]; c.append(r-mu+g[v]-g[i])
        v,r=row[1]; assert r-mu+g[v]-g[i]==-c[-1]
    cm=sum(p*v for p,v in zip(pi,c)); var=sum(p*v*v for p,v in zip(pi,c))-cm*cm/2
    return n,mu,cm,var
for ds in [(1,),(2,),(3,),(4,),(1,2),(1,3),(2,3),(1,2,3)]:
    print(ds,*constants(ds))
