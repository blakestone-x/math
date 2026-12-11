"""Independent integer replay of the color formula and marked counts."""
from collections import Counter
M=100000
c=[0]*(M+1)
def u(k):return k*(3*k-1)//2-1
def v(k):return k*(3*k+1)//2-1
k=1
while u(k)<=M:
    for j in (u(k),v(k)):
        if j<=M:c[j]=(-1)**(k+j+1)
    k+=1
s=[]; p=0; residue=[0]*4; W=[]
for j,x in enumerate(c):
    p+=x; s.append(p); residue[j%4]+=p; W.append(int(j==0)-residue[j%4])
assert W[:7]==[0,0,0,0,0,1,2] and min(W)==0
blocks=0
for t in range(1,k,4):
    if u(t+4)>M+1: break
    lo,hi=u(t),u(t+4)
    assert hi-lo==12*t+22 and sum(s[lo:hi])==-12*t-26
    for r in range(4):
        val=sum(s[i] for i in range(lo,hi) if i%4==r)
        assert abs(4*val+(hi-lo))<=48
    blocks+=1
print(f'PASS {M+1} color counts and {blocks} prefix blocks in every residue.')
E=[1]+[0]*300
for k in range(1,301):
    for i in range(300,k-1,-1):
        E[i]+=(-1)**(k+1)*E[i-k]
assert E[1:]==c[:300]
print('PASS 300 literal Euler product coefficients.')
# Enumerate the actual uncolored words of exact combined length up to 35,
# with a product of color multiplicities per word. Aggregate over counters.
nmax=35
cutoffs=list(range(0,nmax+1,2))
tables={l:[Counter() for _ in range(nmax+1)] for l in cutoffs}
words=0
def visit(seq,total,ways):
    global words
    words+=1
    for l in cutoffs:
        ex=sum(part>l for part in seq)
        for N in range(total,nmax+1):
            tables[l][N][ex]+=ways*((N-total)//4+1)
    for size in range(5,nmax-total+1):
        if W[size]: visit(seq+[size],total+size,ways*W[size])
visit([],0,1)
comparisons=0
for l in cutoffs:
    dp=[]
    for n in range(nmax+1):
        q=Counter({0:n//4+1})
        for m in range(5,n+1):
            if W[m]:
                for j,x in dp[n-m].items():q[j+(m>l)]+=W[m]*x
        dp.append(q)
        for j in range(nmax//5+1):
            assert tables[l][n][j]==q[j]
            comparisons+=1
print(f'PASS {comparisons} exact marked coefficients from {words} uncolored words.')
