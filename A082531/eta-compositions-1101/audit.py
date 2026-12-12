"""Independent product expansion; the proof is not inferred from these checks."""
N=241
E=[1]+[0]*(N+1)
for k in range(1,N+2):
    sign=-1 if k%2==0 else 1
    for j in range(N+1,k-1,-1):
        E[j]+=sign*E[j-k]
G=E[1:]
H=[n//4+1 for n in range(N+1)]
J=[]
for n in range(N+1):
    J.append(sum(H[n-j]*G[j] for j in range(n+1)))
assert J[:7]==[1,0,0,0,0,-1,-2] and max(J[1:])==0
f=[1]
for n in range(1,N+1):
    f.append(H[n]-sum(J[j]*f[n-j] for j in range(1,n+1)))
for n in range(N+1):
    assert sum(G[j]*f[n-j] for j in range(n+1))==(n==0)
print(f'PASS {N+1} literal product coefficients and inverse identity checks.')
# Independently enumerate the prefix signs and verify the actual matching.
idx={0:4}
m=20480
c={}
for k in range(1,150):
    for e in [k*(3*k-1)//2,k*(3*k+1)//2]:
        c[e-1]=(-1)**(k+e)
prefix=[]; s=0
for n in range(m):
    s+=c.get(n,0)
    prefix.append(s)
def a(k):return k*(3*k-1)//2-1
def b(k):return k*(3*k+1)//2-1
for j in range(1,150):
    lo=a(4*j+1)
    if lo>=m:break
    start=b(4*j-1)+(lo-b(4*j-1))%4
    for n in range(lo,min(m,b(4*j+1))):
        idx[n]=start+n-lo
assert set(idx)=={n for n,s in enumerate(prefix) if s>0}
assert len(set(idx.values()))==len(idx)
assert all(prefix[n]==1 and prefix[k]<=-1 and n%4==k%4 and (n>k or n==0) for n,k in idx.items())
print(f'PASS {len(idx)} residue-preserving pairings in {m} signs.')
