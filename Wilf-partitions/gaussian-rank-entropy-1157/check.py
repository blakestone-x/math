"""Finite checks for the three Wilf counts, directed Euler bound and exact fillers."""
from collections import Counter
from itertools import permutations
from math import factorial,prod

# OEIS published prefixes (offset zero)
W=[1,1,2,2,4,5,7,10,13,15,21,28,31,45,55,62,82,105,116,153,172,208,251,
   312,341,431,492,588,676,826,905,1120,1249,1475,1676,2003,2187,2625,
   2922,3409,3810,4481,4910,5792,6382,7407,8186,9527,10434]
P=[1,1,0,0,2,1,1,0,1,1,3,2,3,3,5,0,4,5,2,3,8,6,5,10,9,9,16,14,12,16,17,
   10,17,15,16,19,35,17,34,37,40,31,54,36,60,61,58,63,88,58,88,87,91,84,
   115,93,116,108,115,130,190,143,165,214,219,200,255,240]
C=[1,1,0,0,2,0,1,0,1,1,1,2,2,0,3,0,3,2,1,2,4,2,1,4,7,3,5,6,4,4,8,4,6,6,
   3,8,18,2,9,12,17,8,20,8,18,24,11,18,32,17,25,22,24,18,38,36,35,26,23,
   30,64,42,35,66,52,48,74,56,66,76,98,74,114,94,73,112,118,116,124,130,140,145,143]
N=len(C)-1
def cost(seq):
    return sum(i*j for i,j in zip(seq,seq[1:]+seq[:1]))
def single(pi):
    v=0
    for _ in range(len(pi)-1):
        v=pi[v]
        if v==0:return False
    return True

def all_wilf(n):
    # Increasing part sizes; reject already-used multiplicities.
    ans=Counter()
    def go(cost0,lo,used,k):
        ans[cost0,k]+=1
        for part in range(lo,n-cost0+1):
            for count in range(1,(n-cost0)//part+1):
                if not used>>count&1:
                    go(cost0+part*count,part+1,used|1<<count,k+1)
    go(0,1,0,0)
    return ans
w=all_wilf(len(W)-1)
assert [sum(w[n,i] for i in range(n+1)) for n in range(len(W))]==W

# Enumerate supports by the gap bound. Test oriented cycles independently
# by fixing the minimum as starting vertex and never quotienting by reversal.
pp=Counter({(0,0):1}); cc=pp.copy(); direct=pp.copy()
checks=0
for k in range(1,N+1):
    base=k*(k+1)*(k+2)//6
    if base>N:break
    def supports(S,left):
        r=k-len(S)
        if not r:
            yield S
            return
        for g in range(left//(r*(r+1))+1):
            yield from supports(S+((S[-1] if S else 0)+1+g,),left-g*r*(r+1))
    for S in supports((),N-base):
        for pi in permutations(range(k)):
            n=sum(S[i]*S[pi[i]] for i in range(k))
            rank=sum((i+pi[i]+1-k)**2 for i in range(k))
            gap=2*sum((S[i]-i-1)*(k-i) for i in range(k))
            assert 2*(n-base-gap)>=rank
            checks+=1
            if n<=N:
                pp[n,k]+=1
                if single(pi):cc[n,k]+=1
        for p in permutations(S[1:]):
            n=cost(S[:1]+p)
            if n<=N:direct[n,k]+=1
assert cc==direct
assert [sum(pp[n,i] for i in range(n+1)) for n in range(len(P))]==P
assert [sum(cc[n,i] for i in range(n+1)) for n in range(len(C))]==C
print('PASS: A098859, A114640, A403230 prefixes:',len(W),len(P),len(C))
print('PASS: directed cycle costs by exact support size up to',N,'; rank/gap inequalities:',checks)

def transition(q,L,pi):
    T=[0]*(q*q)
    for i,j in enumerate(pi): T[q*(i//L)+j//L]+=1
    return tuple(T)
def strong(q,T):
    seen={0}
    for _ in range(q):
        seen |= {j for i in seen for j in range(q) if T[q*i+j]}
    # Eulerian directed graph: reachability from root implies strong connectivity.
    return len(seen)==q
nt=0
for q,L in [(2,2),(2,3),(2,4),(3,2),(3,3),(4,2)]:
    A=Counter(); B=Counter()
    for pi in permutations(range(q*L)):
        T=transition(q,L,pi)
        A[T]+=1
        if single(pi): B[T]+=1
    for T,num in A.items():
        mult=prod(factorial(v) for v in T)
        assert num*mult==factorial(L)**(2*q)
        if strong(q,T):
            assert B[T]*mult>=(factorial(L)*factorial(L-1))**q
            nt+=1
        else:
            assert not B[T]
print('PASS: directed single-cycle lower bound for',nt,'strong transition tables')

nf=0
for k in range(7,108):
    tail=tuple(range(5,k-1))
    old=(1,2,3,4)+tail
    for slack in range(10*k+60,10*k+160):
        w0=next(w for w in range(k+1,k+4) if (slack+14-7*w)%3==0)
        v=(slack+14-7*w0)//3
        new=(1,v,2,3,w0,4)+tail
        assert v>w0>k and len(set(new))==k and cost(new)-cost(old)==slack
        nf+=1
print('PASS: exact two-label filler cases:',nf)
