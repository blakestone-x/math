from fractions import Fraction as F
def positive_path(t,L):
    a,b=F(1),t
    if b<=0: return False
    for _ in range(2,L+1):
        a,b=b,t*b-a/4
        if b<=0:return False
    return True
def parameter(L):
    lo,hi=F(0),F(1)
    for _ in range(10):
        mid=(lo+hi)/2
        if positive_path(mid,L):hi=mid
        else:lo=mid
    assert positive_path(hi,L) and not positive_path(lo,L)
    return hi
def chain(t,length):
    a=[None]*length
    mid=(length-1)//2
    a[mid]=F(1) if length%2 else t
    for i in range(mid-1,-1,-1):a[i]=2*t-1/a[i+1]
    for i in range(mid+1,length):a[i]=1/a[length-1-i]
    assert all(x>0 for x in a)
    assert all(a[i]+1/a[i+1]==2*t for i in range(length-1))
    return a
def zero(d):return [[F(0) for _ in range(d)] for _ in range(d)]
def add(A,B):return [[a+b for a,b in zip(r,s)] for r,s in zip(A,B)]
def transpose(A):return [list(r) for r in zip(*A)]
def mul(A,B):return [[sum(a*b for a,b in zip(r,c)) for c in transpose(B)] for r in A]
def diag(a):return [[v if i==j else F(0) for j,v in enumerate(a)] for i in range(len(a))]
cases=checks=0
for d in range(2,13):
  for r in range(1,d):
    L=(d+r-1)//r;t=parameter(L);Q=[None]*d;perm=[None]*d
    X=[zero(d),zero(d)];P=[zero(d),zero(d)];R=[zero(d),zero(d)]
    for start in range(r):
      ids=list(range(start,d,r));aa=chain(t,len(ids))
      for j,i in enumerate(ids):Q[i]=aa[j];perm[i]=ids[(j-1)%len(ids)]
      for j in range((len(ids)+1)//2):
        i,k=ids[j],ids[-1-j];a=aa[j]
        if i==k:
          X[0][i][i]=P[0][i][i]=R[0][i][i]=1
          continue
        for u,sgn in enumerate([1,-1]):
          X[u][i][i]=X[u][k][k]=F(1,2)
          X[u][i][k]=sgn/(2*a);X[u][k][i]=sgn*a/2
          P[u][i][i]=a/2;P[u][k][k]=1/(2*a);P[u][i][k]=P[u][k][i]=F(sgn,2)
          R[u][i][i]=1/(2*a);R[u][k][k]=a/2;R[u][i][k]=R[u][k][i]=F(sgn,2)
          assert P[u][i][i]*P[u][k][k]-P[u][i][k]**2==0
          assert R[u][i][i]*R[u][k][k]-R[u][i][k]**2==0
    assert add(X[0],X[1])==diag([F(1)]*d)
    assert add(P[0],P[1])==diag(Q)
    assert add(R[0],R[1])==diag([1/a for a in Q])
    for u in range(2):
      assert mul(transpose(X[u]),X[u])==mul(P[u],P[u])
      assert mul(X[u],transpose(X[u]))==mul(R[u],R[u])
    s=[None]*d
    for i in range(d):s[perm[i]]=(Q[perm[i]]+1/Q[i])/2
    assert sum(v>t for v in s)<=r
    cases+=1;checks+=4*d*d
print(f"{cases} exact rational witness cases, {checks} Gram matrix entries checked; all passed.")
