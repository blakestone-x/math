from fractions import Fraction

def inv(g):
    h=[None]*len(g)
    for i,j in enumerate(g): h[j]=i
    return h

def mul(*gs):
    h=list(range(len(gs[0])))
    for g in reversed(gs): h=[g[i] for i in h]
    return h

def comm(a,b): return mul(a,b,inv(a),inv(b))

def shuffle(n,k):
    keys=[(Fraction(2*i+1,2*k),i) for i in range(k)]
    keys += [(Fraction(2*j+1,2*(n-k)),k+j) for j in range(n-k)]
    assert len(set(x for x,_ in keys))==n
    return inv([i for _,i in sorted(keys)])

count=0
for n in range(3,402,2):
    m=n//2
    rot=lambda s:[(i+s)%n for i in range(n)]
    A,B,D=shuffle(n,m),shuffle(n,m+1),shuffle(n,m-1)
    assert mul(inv(A),B)==rot(m)
    C=mul(inv(A),D)
    parity=sum(C[i]>C[j] for i in range(n) for j in range(i+1,n))%2
    assert parity==1
    if n>=13:
        a=(n+5)//6;b=(2*n-3+5)//6;s=b+1-a
        CC=[i if i<a else i+m+1 if i<b else i+1 if i<m+a else i-m if i<m+b+1 else i for i in range(1,n+1)]
        assert C==[i-1 for i in CC],(n,a,b)
        H=comm(C,rot(1));Hp=mul(rot(s),H,rot(-s));Q=comm(H,Hp)
        active={i for i,j in enumerate(Q) if i!=j}
        expect={(b+d)%n for d in (0,m,-m)}
        assert active==expect and mul(Q,Q,Q)==list(range(n)), (n,active,expect)
    count+=1
print("Independent rational permutation, parity and commutator checks:",count)
