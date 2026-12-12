"""Direct first-round recursion against all opposing picks. Assertions required."""
def fixed(A,L):
    if not A:return L>=0
    D=sum(y-x for x,y in zip(A[::2],A[1::2]))
    return D<=L<=A[1]-D
def good(A,L,p,q):
    if p==q or L>A[p] or A[p]-L>A[q]:return False
    B=A[:min(p,q)]+A[min(p,q)+1:max(p,q)]+A[max(p,q)+1:]
    return fixed(B,L-A[p]+A[q])
def test(A,L):
    return all(any(good(A,L,p,q) for q in range(len(A))) for p in range(len(A)))
def reply(p,s):
    if s<=1:return p^1
    if p==0:return 1
    if p<s:return 0
    return p-s+(s%2)
assert __debug__
tested=success=0
for k in range(1,13):
    for x in range(1,4*k+5):
        A=tuple(range(x,x+2*k))
        for L in range(x+3):
            s=L-k
            predicted=s>=0 and x>=max(L,2*k+s-3,2*k-1+s%2)
            actual=test(A,L)
            assert predicted==actual,(k,x,L,predicted,actual)
            if predicted:
                assert all(good(A,L,p,reply(p,s)) for p in range(2*k)),(k,x,L)
                success+=1
            tested+=1
print('PASS:',tested,'triples;',success,'feasible; all constructive first replies valid.')
