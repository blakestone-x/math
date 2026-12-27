"""Demonstrate polynomial moment recovery without searching binary sequences.

Rounds F(2), F(-2) to dyadic approximations before rational recovery.
The exact inputs come from scaled physical matrices. The decoder never sees the
unknown word, only a callback giving one scalar per parameter setting.
Python 3.10+, standard library, run from this directory.
"""
from fractions import Fraction as Q
from math import comb, factorial
from itertools import combinations, product
from argparse import ArgumentParser
from verify import bareiss, check


def physical(word,m,k,j,r,tag,phase):
    # Matrix multiplied by n. m,k are n times physical values.
    n=len(word)
    masses=[m+j*x for x in word]
    masses[0] += tag*n
    a=[[0]*n for _ in range(n)]
    b=1
    for i in range(n):
        a[i][i]-=masses[i]
        b*=masses[i]
        for step,c in ((1,k+r*j*(word[i]+word[(i+1)%n])),(2,n)):
            l=(i+step)%n
            coeff=phase if i+step>=n else 1
            a[i][i]+=c
            a[l][l]+=c
            a[i][l]-=coeff*c
            a[l][i]-=coeff*c
    return bareiss(a),b


def observation(word):
    n=len(word)
    bound=(6*n)**n
    grid=1<<((4*bound*bound).bit_length())
    def read(*args):
        a,b=physical(word,*args)
        exact=Q(a,b)
        rounded=Q(round(exact*grid),grid)
        recovered=rounded.limit_denominator(bound)
        check(exact==recovered,'rational recovery')
        return recovered
    return read


def leading_value(seq):
    n=len(seq)-1
    return sum((-1)**(n-i)*comb(n,i)*x for i,x in enumerate(seq))/factorial(n)


def coefficients(n):
    # Weights that extract the linear and quadratic coefficients at integer nodes.
    res=[]
    for j in range(n+1):
        a,b,c=1,0,0
        den=1
        for i in range(n+1):
            if i!=j:
                a,b,c=-i*a,a-i*b,b-i*c
                den*=j-i
        res.append((Q(b,den),Q(c,den)))
    return tuple(zip(*res))


def extract(n,read,m,r,tag,weights):
    # Data from the unknown profile, including normalization recovery in k.
    data=[]
    for j in range(n+1):
        vals=[read(m,k,j,r,tag,h) for h in (-1,1) for k in range(n,2*n+1)]
        den=4/leading_value(vals[:n+1])   # det(unit antiperiodic Laplacian) = 4
        check(den.denominator==1 and den>0,'mass recovery')
        data.append([v*den for v in vals])
    return [tuple(sum(a*b for a,b in zip(row,w)) for w in weights)
            for row in zip(*data)]


def model(word,m,k,r,tag,h,weights):
    vals=[physical(word,m,k,j,r,tag,h)[0] for j in range(len(word)+1)]
    return tuple(sum(a*b for a,b in zip(vals,w)) for w in weights)


class Linear:
    def __init__(self,n):
        self.n=n
        self.rows={}
    def add(self,row,rhs):
        row=list(map(Q,row))+[Q(rhs)]
        for i in sorted(self.rows):
            if row[i]:
                row=[x-row[i]*b for x,b in zip(row,self.rows[i])]
        lead=next((i for i,x in enumerate(row[:-1]) if x),None)
        if lead is None:
            check(row[-1]==0,'inconsistent observations')
            return
        row=[x/row[lead] for x in row]
        for i,b in self.rows.items():
            if b[lead]:
                self.rows[i]=[x-b[lead]*y for x,y in zip(b,row)]
        self.rows[lead]=row
    def full(self):
        return len(self.rows)==self.n
    def get(self):
        check(self.full(),'incomplete rank')
        return [self.rows[i][-1] for i in range(self.n)]


def recover(n,read):
    # For binary u, C_ii=a_i. The corresponding entry is reused directly.
    def var(i,l):
        return min(tuple(sorted((i,l))),tuple(sorted((-i%n,-l%n))))
    keys=sorted({var(i,l) for i in range(n) for l in range(n)})
    index={x:i for i,x in enumerate(keys)}
    def pos(i,l):
        return index[var(i,l)]
    def vec():
        return [Q(0)]*len(keys)
    weights=coefficients(n)
    sys=Linear(len(keys))
    constrained=False
    tests=0
    for m,r,tag in product(range(n,2*n+1),range(3),range(2)):
        values=extract(n,read,m,r,tag,weights)
        tests+=2*(n+1)**2
        for (h,k),target in zip(product((-1,1),range(n,2*n+1)),values):
            def pair(i,l):
                w=tuple(int(t==i or t==l) for t in range(n))
                return model(w,m,k,r,tag,h,weights)
            basis=[pair(i,i) for i in range(n)]
            linear,quad=vec(),vec()
            for i,(x,y) in enumerate(basis):
                linear[pos(i,i)]+=x
                quad[pos(i,i)]+=y
            for i,l in combinations(range(n),2):
                quad[pos(i,l)]+=pair(i,l)[1]-basis[i][1]-basis[l][1]
            sys.add(linear,target[0])
            sys.add(quad,target[1])
            # The very first measurement fixes sum(u) by rotational symmetry
            # in the untagged matrix. If this response is zero, wait.
            if not constrained and not tag and basis[0][0]!=0:
                check(all(x==basis[0][0] for x,_ in basis),'cyclic invariance')
                total=target[0]/basis[0][0]
                for i in range(n):
                    row=vec()
                    for l in range(n):
                        row[pos(i,l)]+=1
                    row[pos(i,i)]-=total
                    sys.add(row,0)
                constrained=True
            if sys.full():
                vals=sys.get()
                a=[vals[pos(i,i)] for i in range(n)]
                b=[[vals[pos(i,l)]-a[i]*a[l] for l in range(n)] for i in range(n)]
                mark=next((i for i in range(n) if b[i][i]),None)
                w=a if mark is None else [x+2*y for x,y in zip(a,b[mark])]
                check(all(u in (0,1) for u in w),'binary reconstruction')
                return tuple(map(int,w)),tests,len(keys)
    raise AssertionError('grid exhausted')


if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('words',nargs='*',default=['101','0110','10100','001011','1101001','10010110'])
    for word in p.parse_args().words:
        w=tuple(map(int,word))
        check(len(w)>=3 and all(x in (0,1) for x in w),'need binary length >=3')
        got,count,rank=recover(len(w),observation(w))
        check(got in (w,w[:1]+w[:0:-1]),'orientation')
        print(word,'->',''.join(map(str,got)), 'rank',rank,'scalar tests',count,flush=True)
