import math
def mullinear(p,c):
    q=[0]*(len(p)+1)
    for i,x in enumerate(p):
        q[i]+=c*x
        q[i+1]+=x
    return q

def B(k,r):
    j=2*k-2
    s,u,v=2*k-1,2*k+1,2*k-3
    p=[(-1)**r*math.comb(j,r)]
    for l in range(j-r):
        p=mullinear(p,s-r-l)
        p=mullinear(p,s-2*r-l)
    for l in range(r):
        p=mullinear(p,u-2*l)
        p=mullinear(p,v-2*l)
    return p

count=0
for k in range(3,64):
    j=2*k-2
    D=[-x for x in B(k,1)]
    for r in range(2,j+1):
        if r!=k:
            D=[x-y for x,y in zip(D,B(k,r))]
    N=2*j
    assert len(D)==N+1
    for m in range(N+1):
        c=sum(D[i]*math.comb(N-i,m-i) for i in range(m+1))
        assert c>=0,(k,m)
        count+=1
print("PASS",61,count,"integer Bernstein coefficients")
