"""2848: exact finite diagnostics. Python standard library."""
from collections import Counter
from itertools import combinations_with_replacement as pairs

def anchored(q):
    return [tuple(i for i in range(q) if m>>i&1) for m in range(1,1<<q,2)]

def full():
    counts=Counter()
    for p in (2,3,5,7):
        for X,Y in pairs(anchored(p),2):
            a,b=len(X),len(Y)
            r=[sum((k-i)%p in Y for i in X) for k in range(p)]
            for h in range(2,9):
                for t in range(1,h*min(a,b)+1):
                    s,w=divmod(t-1,h)
                    u=w+1
                    assert s+1<=min(a,b)
                    if min(r)>=s+1:
                        continue
                    assert a+b<=p+s
                    counts['proper-including-empty']+=1
                    counts['proper-nonempty']+=int(max(r)>=s+1)
                    def excess(j):
                        return sum(min(j,n) for n in r)-j*(a+b-j)
                    e,f=excess(s),excess(s+1)
                    assert min(e,f)>=0
                    D=t*(h*(a+b)-t)-h*sum(min(t,h*n) for n in r)
                    assert D==u*(h-u)-h*(h-u)*e-h*u*f
                    assert (D>0)==(u<h and e==f==0)
                    if D>0:
                        assert max(r)>=s+1 and D==u*(h-u)
                        counts['positive']+=1
                        counts['lower-full']+=int(min(r)>0)
    print('prime full cosets',sorted(counts.items()))

def inspect(A,B,n,*,xor=False):
    def add(x,y):
        return x^y if xor else (x+y)%n
    def sub(x,y):
        return x^y if xor else (x-y)%n
    def conv(C,E):
        return Counter(add(x,y) for x in C for y in E)
    def stab(S):
        return {i for i in range(n) if all(add(i,x) in S for x in S)}
    def free(S):
        # S is the H-saturated lift of the quotient set. A coset in
        # the quotient contains a translate of a nontrivial cyclic subgroup.
        for d in set(range(n))-H:
            for z in S:
                x=add(z,d)
                while x in S and x!=z:
                    x=add(x,d)
                if x==z:
                    return False
        return True
    hits=Counter()
    c=conv(A,B)
    for t in range(1,min(len(A),len(B))+1):
        D=t*(len(A)+len(B)-t)-sum(min(t,j) for j in c.values())
        if D<=0:
            continue
        Z={x for x in c if c[x]>=t}
        assert Z
        H=stab(Z)
        h=len(H)
        s,w=divmod(t-1,h)
        u=w+1
        q=n//h
        prime=q>=2 and all(q%d for d in range(2,q))
        no1=free({add(i,x) for i in H for x in c})
        no2=free({sub(x,z) for x in A for z in Z})
        no3=free({sub(x,z) for x in B for z in Z})
        if not (prime or no1 or no2 or no3):
            continue
        hits['positive']+=1
        hits['prime']+=int(prime)
        hits['dual-only']+=int(not(prime or no1))
        assert D<=u*(h-u) and t not in c.values()
        def trim(C):
            m={x:sum(add(x,i) in C for i in H) for x in C}
            assert u not in m.values()
            F={x for x in C if m[x]>u}
            return F,{add(x,i) for x in F for i in H}
        E,W=trim(A)
        F,V=trim(B)
        L=len(A)+len(B)-len(E)-len(F)
        R=len(W)+len(V)-len(E)-len(F)
        assert L<u and R<h-u and D<=(u-L)*(h-u-R)
        assert (D==u*(h-u))==(R==L==0)
        d=conv(E,F)
        P=conv(W,V)
        assert set(d)=={z for z in d if d[z]>=u}=={z for z in c if c[z]>=u}
        assert Z=={z for z in P if P[z]>=h*(s+1)}
        if prime:
            assert (stab(set(d))==H)==(len(d)<n)
        if no1:
            assert stab(set(d))==H
        hits['holes']+=int(R>0)
        hits['discard']+=int(L>0)
        hits['both']+=int(L>0 and R>0)
        hits['mixed-sharp']+=int(L>0 and R>0 and D==(u-L)*(h-u-R))
        hits['period-failure']+=int(stab(set(d))!=H)
    return hits

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    full()
    hits=Counter()
    trials=0
    for n,xor in [(i,False) for i in range(2,10)]+[(4,True),(8,True)]:
        for A,B in pairs(anchored(n),2):
            hits.update(inspect(A,B,n,xor=xor))
            trials+=1
    print('small inputs',trials,sorted(hits.items()))
    # C30 with six-point cosets indexed by residues mod 5. Remove
    # one from the first input and add one to the second.
    A={i for i in range(30) if i%5 in {0,1}}
    test=inspect(A-{0},A|{2},30)
    assert test['mixed-sharp']>0
    print('mixed example',sorted(test.items()))
