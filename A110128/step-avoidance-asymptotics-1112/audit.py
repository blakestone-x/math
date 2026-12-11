"""Independent tests of stable chain counts, distribution moments and directed integrality."""
from check import *
from collections import Counter

def direct_list(lengths,n,r):
    caps=[len(range(i,n,r)) for i in range(r)]
    def place(k,used):
        if k==len(lengths):return 1
        w=lengths[k]+1
        ans=0
        for row,L in enumerate(caps):
            for start in range(L-w+1):
                X={(row,t) for t in range(start,start+w)}
                if used.isdisjoint(X): ans+=place(k+1,used|X)
        return ans
    return place(0,set())

def rods(ell,n,r):
    E=[1]
    for v in ell:
        E=[a+v*b for a,b in zip(E+[0],[0]+E)]
    return sum(x*falling(1-r,j)*falling(n-sum(ell)-j,len(ell)-j)
               for j,x in enumerate(E))
def compositions(k):
    if k==0:yield ();return
    for j in range(1,k+1):
        for tail in compositions(k-j): yield (j,)+tail

def mixed(n,r,s,k,w):
    return sum(Q(w**len(e)*rods(e,n,r)*rods(e,n,s),
                 factorial(len(e))*falling(n,len(e)+k)) for e in compositions(k))

def directed(M,r,s):
    # Expand equation (6) at distinct integer offsets and sum Poisson moments
    # by finite differences. All arithmetic after conversion is integral.
    out=[0]*(M+1)
    for i in range(M+1):
        for j in range(M+1-i):
            for c in range(min(i,j)+1):
                m=i+j-c
                den=factorial(i-c)*factorial(j-c)*factorial(c)
                v=falling(1-r,i)*falling(1-s,j)
                assert v%den==0
                for p in range(c+1):
                    d=i+j+p
                    if d>M or not v: continue
                    pref=(v//den)*comb(c,p)*(-1)**(m+p)
                    values=[]
                    for t in range(M-d+2):
                        k=m+p+t
                        f=[1]+[0]*(M-d)
                        for l in range(m):f=one_minus(f,k+l)
                        for l in range(i):f=divide(f,k+l)
                        for l in range(j):f=divide(f,k+l)
                        if c-p==0:f=divide(f,0)
                        else:
                            for l in range(1,c-p):f=one_minus(f,-l)
                        if i+j==0:f=one_minus(f,k)
                        else:
                            for l in range(1,i+j):f=divide(f,k-l)
                        values.append(f)
                    for a in range(M-d+1):
                        for b,x in enumerate(values[0]):
                            assert x%factorial(a)==0
                            out[b+d]+=pref*(-1)**a*(x//factorial(a))
                        values=[[y-x for x,y in zip(u,v)] for u,v in zip(values,values[1:])]
                    assert not any(values[0])
    return out

if __name__=='__main__':
    ct=0
    for r in range(1,5):
        for n in range(r,17):
            for k in range(1,5):
                for ell in compositions(k):
                    if sum(ell)+len(ell)>n//r: continue
                    assert rods(ell,n,r)==direct_list(ell,n,r)
                    ct+=1
    print(ct,'labeled rod placement checks')
    eqs=0
    for n in range(2,9):
        for r in range(1, min(4,n//2)+1):
            for s in range(1,min(4,n//2)+1):
                for w in (1,2):
                    X=Counter(sum(p[i+r]-p[i]==s or (w==2 and p[i+r]-p[i]==-s)
                                  for i in range(n-r)) for p in permutations(range(n)))
                    for k in range(0,n//(2*max(r,s))+1):
                        assert mixed(n,r,s,k,w)==Q(sum(a*comb(x,k)for x,a in X.items()),factorial(n))
                        eqs+=1
    print(eqs,'exact factorial-moment checks via literal permutations')
    for r,s in [(1,1),(1,2),(2,2),(2,3),(4,2),(5,6),(6,6)]:
        assert directed(10,r,s)==expand(10,r,s,1)
    print('7 independent directed transforms through order 10')
    assert expand(10,2,2,2)==[1,4,8,Q(68,3),Q(242,3),Q(1692,5),Q(72802,45),Q(2725708,315),Q(16083826,315),Q(186091480,567),Q(32213578294,14175)]
    assert expand(10,2,2,1)==[1,3,2,1,0,3,26,101,124,-1409,-13266]
    print('All A110128 and A189281 displayed expansions through n^-10 agree')
