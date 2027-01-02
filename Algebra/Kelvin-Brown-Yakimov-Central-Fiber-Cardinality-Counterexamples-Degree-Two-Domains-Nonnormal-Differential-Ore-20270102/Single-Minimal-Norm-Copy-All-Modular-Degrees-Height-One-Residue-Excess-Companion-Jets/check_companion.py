"""Exact modular diagnostic for the coefficient separator, not a proof of field independence.

Tests the independent component of the one-y word identity at c in F_p^*.
For each n divisible by p, matrices x(c+u) and x(c)+tQ are expanded in dual
numbers u^2=t^2=0 separately. Compare the prescribed off-diagonal functional
with the independent cyclic trace derivative on x^(a+b).
"""
import json

def mul(A,B,p):
    n=len(A); out=[[0]*n for _ in range(n)]
    for i in range(n):
        for k in range(n):
            if A[i][k]:
                for j in range(n):
                    out[i][j]=(out[i][j]+A[i][k]*B[k][j])%p
    return out

def add(A,B,p):
    return [[(x+y)%p for x,y in zip(a,b)] for a,b in zip(A,B)]

def zero(n): return [[0]*n for _ in range(n)]

def powers(n,c,p,derivative):
    X=zero(n)
    for j in range(n-1): X[j+1][j]=1
    X[0][n-1]=c
    D=zero(n)
    if derivative=='u': D[0][n-1]=1
    else: D[n-1][n-1]=1
    I=zero(n)
    for j in range(n): I[j][j]=1
    out=[(I,zero(n))]
    for k in range(6*n):
        A,B=out[-1];out.append((mul(A,X,p),add(mul(B,X,p),mul(A,D,p),p)))
    return out

def check(n,p,c):
    u=powers(n,c,p,'u'); t=powers(n,c,p,'t')
    P=zero(n);P[0][0]=1
    pairs=[(r,(-s)%n,int(s>0)-(r+s)//n) for r in range(n) for s in range(n) if (r+s)%n==1]
    tests=0
    for a in range(3*n+1):
        A,DA=u[a]
        AP=mul(A,P,p); DAP=mul(DA,P,p)
        for b in range(3*n+1):
            B,DB=u[b]
            W=mul(AP,B,p)
            DU=add(mul(DAP,B,p),mul(AP,DB,p),p)
            psi=sum(pow(c,1-d,p)*DU[r][j]-d*pow(c,-d,p)*W[r][j] for r,j,d in pairs)%p
            expected=t[a+b][1][0][0]
            assert psi==expected,(p,n,c,a,b,psi,expected)
            tests+=1
    return tests

if __name__=='__main__':
    results=[]
    for p,n in [(2,2),(2,4),(2,6),(2,8),(3,3),(3,6),(3,9),(5,5),(5,10),(7,7)]:
        for c in range(1,p):
            results.append({'p':p,'n':n,'c':c,'pairs':check(n,p,c)})
    print(json.dumps({'status':'PASS','scope':'finite modular derivative identities, not irreducibility or field-residue proof','fixtures':len(results),'word_pairs':sum(r['pairs'] for r in results),'results':results},indent=2))
