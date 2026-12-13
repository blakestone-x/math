"""Independent 1849 checks: Taylor-leading angular derivatives,
Dirichlet continuants and exact kernel-pairing supports on cyclic words.
Run python3 -IB; no imports from the author.
"""
from fractions import Fraction as F
from itertools import product
from collections import Counter

def angular(a,b):
    # D=(1-az)(1-bz), N=1-(a+b)z. Differentiate sqrt(3) arccos(N/(2sqrt(D))).
    # derivative=(N D' - 2N'D)/(2D sqrt((4D-N^2)/3))
    q=a+b
    s=[1,F(-2*q,3), F(4*a*b-q*q,3)]
    h=[F(1)]   # h=s^-1/2: 2s h' + s'h=0
    g=[]
    for n in range(6):
        if n:
            h.append(-sum((2*n-j)*s[j]*h[n-j] for j in range(1,min(2,n)+1))/(2*n))
        r=(q*h[n]+((2*a*b-q*q)*h[n-1] if n else 0))/2
        g.append(r+(q*g[-1] if n else 0)-(a*b*g[-2] if n>=2 else 0))
    return [x/(j+1) for j,x in enumerate(g)]
u=(2,-2,-1,1,-1,1)
for i,eps in product(range(6),(1,-1)):
    t=[u[(i+eps*k)%6] for k in range(6)]
    pp=[angular(t[k-1],t[k]) for k in range(6)]
    assert list(map(sum,zip(*pp)))==[0]*5+[F(-7,3)]
print("Highest D-degree coefficients checked for 12 ring orders: M6=-7/3")

def valid(word):
    if not 3 in word and not ((0 not in word and 2 in word) or '22' in ''.join(map(str,word+word[:1]))):
        return False
    for i in range(len(word)):
        a,b,c=word[i-2],word[i-1],word[i]
        if b==0==c:return False
        if b==1 and 0 in (a,c) and 3 not in (a,c):return False
    return True

def det(path):
    d0,d1=0,1
    for x in path:
        d0,d1=d1,(1,2,4)[x]*d1-d0
    return d1

def analyse(word):
    if 3 not in word:
        # Cyclic determinant by wrap-around transposition and the two full cycles.
        assert det(word)-det(word[1:-1])-2>0
        assert det(word[:-1])>0
        return 0
    k=word.index(3)
    paths=''.join(map(str,word[k+1:]+word[:k])).split('3')
    nullity=word.count(3)
    for w in paths:
        vals=tuple(map(int,w))
        d=det(vals)
        assert d>=0
        if not d:
            assert det(vals[:-1])>0
            assert w=='10'+'20'*((len(w)-3)//2)+'1'
            # Positive null coordinate beginning with a D next to an S:
            # its independent endpoint cross term scaled by -sqrt(3)/2 is 2.
            assert vals[0]==1 and vals[-1]==1
            nullity+=1
    return nullity
cnt=Counter()
for m in range(3,9):
    for w in product(range(4),repeat=m):
        if valid(w):cnt[analyse(w)]+=1
print(sum(cnt.values()),"admissible words through 8; kernel on restricted trial:",sorted(cnt.items()))

# Draw the exposed word directly from two end blocks and repeated joining runs.
for r,t in product(range(2,67),range(5)):
    l=('2222','13122','131131')[min(2,t)]
    # A single addition on both first allocated sides can be reflected;
    # if exactly three additions both ends have at least one shortened arc.
    z=('2222','13122','131131')[max(0,t-2)]
    side='0'+'20'*(r-2)
    word=tuple(map(int,l+side+z+side))
    assert len(word)==4*r+2+t and sum(word)==len(word)+6
    assert valid(word) and analyse(word)==t+max(0,t-2)
for t,w in enumerate(('222222','1312222','13113122','131131131','1303113031')):
    word=tuple(map(int,w))
    assert len(word)==6+t and sum(word)==len(word)+6 and valid(word)
    assert analyse(word)==t
print("All five terminal counts, 1..66 fans, including double S-Z-S at N=11")

# Adjacent hidden faces: 2 central sites each with a unit-weight six-neighbor
# star, grounded exposed labels. The shared edge contributes t_i-t_j to flux.
for t,s in product(range(-8,9),repeat=2):
    assert t*(6*t-s)+s*(6*s-t)==5*(t*t+s*s)+(t-s)**2
    assert (6*t-s==6*s-t==0)==(t==s==0)
print("Adjacent hidden-center test: Dirichlet block determinant 35")
