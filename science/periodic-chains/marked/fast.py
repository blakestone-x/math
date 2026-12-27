#!/usr/bin/env python3
"""Accelerated reconstruction from rounded tagged spectra, Python 3.10+.

The solver sees only rounded scalar observations. Its parameter design and
coefficient systems depend only on the period. Run python3 -B fast.py.
For an additional length-18 profile run python3 -B fast.py 000110100110101101.
"""
from argparse import ArgumentParser
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, factorial, prod
from random import Random

# Exact arithmetic for coefficient selection and the compressed decoder.
P = 2147483647  # prime 2^31 - 1
HALF = (P+1)//2


def check(ok, detail):
    if not ok:
        raise ValueError(detail)


def scaled_matrix(masses, springs, h):
    """n(K-M), where h is the Bloch multiplier +1 or -1."""
    n = len(masses)
    a = [[0]*n for _ in range(n)]
    for i,mi in enumerate(masses):
        a[i][i] -= mi
        for step,k in ((1,springs[i]),(2,n)):
            t = (i+step)%n
            sign = h if i+step >= n else 1
            a[i][i] += k
            a[t][t] += k
            a[i][t] -= sign*k
            a[t][i] -= sign*k
    return a


def inverse_det(mat):
    """Exact inverse and determinant in F_P or None if singular."""
    n=len(mat)
    rows=[row[:] + [int(i==j) for j in range(n)] for i,row in enumerate(mat)]
    det = 1
    for i in range(n):
        nz=next((l for l in range(i,n) if rows[l][i]%P),None)
        if nz is None:
            return None
        if i!=nz:
            rows[i],rows[nz]=rows[nz],rows[i]
            det=-det
        det = det*rows[i][i]%P
        inv = pow(rows[i][i],-1,P)
        row = rows[i] = [v*inv%P for v in rows[i]]
        for l in range(n):
            t=rows[l][i]
            if i!=l and t:
                rows[l]=[(x-t*y)%P for x,y in zip(rows[l],row)]
    return [row[n:] for row in rows],det


def dot(x,y):
    return sum(a*b for a,b in zip(x,y))%P


def mv(a,x):
    return [dot(row,x) for row in a]


def quadratic(mat,x):
    return dot(x,mv(mat,x))


def coefficients(n,setting):
    """Linear form and symmetric quadratic matrix by determinant derivatives."""
    m,k,r,h=setting
    baseline=scaled_matrix([m+n]+[m]*(n-1),[k]*n,h)
    answer=inverse_det(baseline)
    if answer is None:
        return None
    inv,det=answer
    # First n vectors are site directions. Last n are signed bond differences.
    vec=[[(i,1)] for i in range(n)]
    vec.extend([[(i,1),((i+1)%n,-h if i==n-1 else -1)] for i in range(n)])
    gram=[[sum(a*b*inv[i][j] for i,a in u for j,b in v)%P for v in vec] for u in vec]
    parts=[((i,-1),(n+i,r),(n+(i-1)%n,r)) for i in range(n)]
    tr=[sum(t*gram[i][i] for i,t in pieces)%P for pieces in parts]
    Q=[[0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i+1):
            mix=sum(a*b*gram[u][v]**2 for u,a in parts[i] for v,b in parts[j])
            Q[i][j]=Q[j][i]=det*HALF*(tr[i]*tr[j]-mix)%P
    lin=[x*det%P for x in tr]
    check(all(lin[i]==lin[-i] and all(Q[i][j]==Q[-i][-j] for j in range(n))
              for i in range(n)), 'reflection')
    return lin,Q


class Select:
    """Greedy row selection for an exact full-rank minor, independent of data."""
    def __init__(self,n):
        self.n=n
        self.elim={}
        self.original=[]
        self.settings=[]

    def add(self,row,setting):
        if self.full():
            return
        x=row[:]
        for j,v in sorted(self.elim.items()):
            if x[j]:
                x=[(a-x[j]*b)%P for a,b in zip(x,v)]
        j=next((i for i,a in enumerate(x) if a%P),None)
        if j is not None:
            scale=pow(x[j],-1,P)
            self.elim[j]=[t*scale%P for t in x]
            self.original.append(row[:])
            self.settings.append(setting)

    def full(self):
        return len(self.elim)==self.n

    def finish(self):
        check(self.full(),'grid did not reach full rank')
        self.inverse,self.det=inverse_det(self.original)


# Greedy full-rank selection, using only the period and coefficient rows.
SETTINGS_18 = (
    (29, 24, 2, -1), (19, 29, 1, -1), (34, 28, 2, 1),
    (31, 34, 0, -1), (36, 25, 1, -1), (30, 34, 1, 1),
    (24, 20, 0, 1), (32, 19, 0, -1), (28, 22, 0, 1),
    (36, 27, 1, 1), (28, 24, 2, -1), (23, 25, 1, -1),
    (30, 35, 1, 1), (25, 31, 2, 1), (18, 35, 0, 1),
    (34, 35, 1, 1), (26, 26, 1, 1), (34, 32, 2, -1),
    (33, 33, 2, -1), (26, 21, 1, -1), (23, 32, 1, 1),
    (21, 23, 0, 1), (28, 36, 1, -1), (35, 23, 0, 1),
    (29, 33, 1, 1), (36, 25, 2, -1), (31, 23, 0, -1),
    (25, 18, 0, 1),
)


class Design:
    def __init__(self,n):
        check(n>=5,'period at least 5')
        self.n=n
        self.rep=list(range(n//2+1))
        self.odd=list(range(1,(n+1)//2))
        self.pairs=list(combinations(self.odd,2))
        self.even=Select(len(self.rep))
        self.cross=Select(len(self.pairs))
        self.model={}
        settings=list(product(range(n,2*n+1),range(n,2*n+1),range(3),(-1,1)))
        Random(20261227).shuffle(settings)
        if n==18:
            settings=SETTINGS_18
        for s in settings:
            coeff=coefficients(n,s)
            if coeff is None:
                continue
            lin,Q=coeff
            A=[(lin[i] if i==(-i)%n else lin[i]+lin[-i])%P for i in self.rep]
            B=[2*(Q[i][j]-Q[-i][j]-Q[i][-j]+Q[-i][-j])%P for i,j in self.pairs]
            self.even.add(A,s)
            self.cross.add(B,s)
            if s in self.cross.settings or s in self.even.settings:
                self.model[s]=coeff
            if self.even.full() and self.cross.full():
                break
        self.even.finish()
        self.cross.finish()

        # Lagrange coefficient extractors for degree 1 and 2 at nodes 0..n.
        weights=[]
        for j in range(n+1):
            d,x,y,z=1,1,0,0
            for i in range(n+1):
                if i!=j:
                    d,x,y,z=d*(j-i),-x*i,x-i*y,y-i*z
            weights.append((y*pow(d,-1,P)%P,z*pow(d,-1,P)%P))
        self.W=tuple(zip(*weights))

    def decode(self,read):
        n=self.n
        bound=(6*n)**n
        cache={}
        def recover(m,k,j,r,h):
            key=(m,k,j,r,h)
            if key not in cache:
                rounded=read(*key)
                check(type(rounded) is F,'expected a rounded dyadic Fraction')
                exact=rounded.limit_denominator(bound)
                check(abs(exact-rounded)<F(1,4*bound**2),'rounding tolerance')
                cache[key]=exact
            return cache[key]

        # Obtain the full scaled mass product from one antiperiodic k sweep.
        # Coefficient of k^n in det n(K-M) is det of unit antiperiodic Laplacian = 4.
        top=sum((-1)**(n-j)*comb(n,j)*recover(n,n+j,1,0,-1)
                for j in range(n+1))/factorial(n)
        den=4/top
        check(den.denominator==1,'normalization')
        residual=den.numerator
        count=0
        while residual%(n+1)==0:
            residual//=n+1
            count+=1
        check(0<=count<=n-1,'mass factor count')
        anchor=residual//(n**(n-1-count))-2*n
        check(anchor in (0,1) and residual==(2*n+anchor)*n**(n-1-count),
              'marker mass factor')

        measurements={}
        for s in self.model:
            m,k,r,h=s
            vals=[]
            for j in range(n+1):
                product_masses=(m+j)**count * m**(n-1-count)*(m+n+j*anchor)
                d=recover(m,k,j,r,h)*product_masses
                check(d.denominator==1,'scaled determinant')
                vals.append(d.numerator%P)
            measurements[s]=mv(self.W,vals)

        # a_i=(u_i+u_{-i})/2. The compressed unknowns are on reflection orbits.
        even=mv(self.even.inverse,[measurements[s][0] for s in self.even.settings])
        a=[even[min(i,n-i)] for i in range(n)]
        check(all(x in (0,HALF,1) for x in a) and a[0]==anchor,'even part')
        # b_i=(u_i-u_{-i})/2. Binary entries force b_i^2=a_i-a_i^2.
        diag=[(x-x*x)%P for x in a]
        rhs=[]
        for s in self.cross.settings:
            Q=self.model[s][1]
            diagonal=sum(diag[i]*(Q[i][i]+Q[-i][-i]-2*Q[i][-i]) for i in self.odd)
            rhs.append((measurements[s][1]-quadratic(Q,a)-diagonal)%P)
        pairs=dict(zip(self.pairs,mv(self.cross.inverse,rhs)))
        b=[0]*n
        t=next((i for i in self.odd if diag[i]),None)
        if t is not None:
            b[t]=HALF
            for i in self.odd:
                if i!=t:
                    b[i]=2*pairs[tuple(sorted((i,t)))]%P
                b[-i]=(-b[i])%P
        check(all(b[i]*b[j]%P==z for (i,j),z in pairs.items()),'outer product')
        check(all(x*x%P==y for x,y in zip(b,diag)),'odd diagonal')
        result=tuple((x+y)%P for x,y in zip(a,b))
        check(set(result)<= {0,1} and sum(result)==count+anchor,'binary recovery')
        for s,(lin,Q) in self.model.items():
            check([dot(lin,result),quadratic(Q,result)]==measurements[s],
                  'measurement consistency')
        return result,len(cache)


# Separate forward model. The decoder above has no access to labels, possible
# answers, direct eigenvectors, unnormalized determinants or site information.
def transfer(masses,springs,h):
    """Scaled determinant using the fourth-order cell transfer at omega^2=1."""
    n=len(masses)
    a,b,c,d=(1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1)
    for i,mi in enumerate(masses):
        left,right=springs[i-1],springs[i]
        mid=left+right+2*n-mi
        a,b,c,d=(tuple(-right*u+mid*v-left*w-n*y for u,v,w,y in zip(a,b,c,d)),
                 tuple(n*t for t in a),tuple(n*t for t in b),tuple(n*t for t in c))
    tr=a[0]+b[1]+c[2]+d[3]
    pair=(a[0]*(b[1]+c[2]+d[3])+b[1]*(c[2]+d[3])+c[2]*d[3]
          -a[1]*b[0]-a[2]*c[0]-a[3]*d[0]-b[2]*c[1]-b[3]*d[1]-c[3]*d[2])
    N=n**n
    check(pair%N==0,'transfer scaling')
    return (-1)**n*(2*N-2*h*tr+pair//N)


def direct_det(matrix):
    """Independent fraction-free determinant, for forward-model comparisons."""
    n=len(matrix)
    sign,last=1,1
    for j in range(n-1):
        k=next((i for i in range(j,n) if matrix[i][j]),None)
        if k is None:
            return 0
        if k!=j:
            sign=-sign
            matrix[j],matrix[k]=matrix[k],matrix[j]
        p=matrix[j][j]
        for i in range(j+1,n):
            m=matrix[i][j]
            for l in range(j+1,n):
                matrix[i][l]=(p*matrix[i][l]-m*matrix[j][l])//last
        last=p
    return sign*matrix[-1][-1]


def sensor(word,fullcheck):
    n=len(word)
    bound=(6*n)**n
    grid=1<<((4*bound**2).bit_length())
    def read(m,k,j,r,h):
        masses=[m+j*x for x in word]
        masses[0]+=n
        springs=[k+j*r*(word[i]+word[(i+1)%n]) for i in range(n)]
        d=transfer(masses,springs,h)
        if fullcheck:
            check(d==direct_det(scaled_matrix(masses,springs,h)),'transfer and direct')
        exact=F(d,prod(masses))
        return F(round(exact*grid),grid)
    return read


def check_basis(design):
    # All basis vectors and sums of distinct pairs suffice to determine
    # independently every homogeneous linear and quadratic coefficient.
    n=design.n
    count=0
    for (m,k,r,h),(lin,Q) in design.model.items():
        for a in range(n):
            for b in range(a,n):
                word=[int(i==a or i==b) for i in range(n)]
                readings=[]
                for j in range(n+1):
                    masses=[m+j*x for x in word]
                    masses[0]+=n
                    spr=[k+j*r*(word[i]+word[(i+1)%n]) for i in range(n)]
                    readings.append(transfer(masses,spr,h)%P)
                model=[dot(lin,word),quadratic(Q,word)]
                check(model==mv(design.W,readings),'basis coefficients')
                count+=1
    print(count,'linear/quadratic basis checks passed.')


def inputs():
    for x,y in [('0','01101'),('1','10010'),('01','0011'),
                ('001','010'),('001','011'),('101','110')]:
        yield x+x+y+x+y+y
        yield y+y+x+y+x+x


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('--basis',action='store_true',help='test all coefficient rows by polarization')
    parser.add_argument('--direct',action='store_true',help='check each transfer by direct determinant')
    parser.add_argument('words',nargs='*',help='binary profiles, all of the same length')
    args=parser.parse_args()
    n=len(args.words[0]) if args.words else 18
    design=Design(n)
    print('Length',n,'prime',P)
    print('Even rank',len(design.rep),'det mod prime',design.even.det)
    print('Odd cross-product rank',len(design.pairs),'det mod prime',design.cross.det)
    print('Selected settings',len(design.model),'fractional bits',(4*(6*n)**(2*n)).bit_length())
    if args.basis:
        check_basis(design)
    reads=success=0
    for i,word in enumerate(args.words or inputs()):
        check(len(word)==n and set(word)<=set('01'),'length/labels')
        w=tuple(map(int,word))
        got,count=design.decode(sensor(w,args.direct))
        check(got in (w,w[:1]+w[:0:-1]),'reconstruction failure')
        reads+=count
        success+=1
        print(f'{i+1:2}  {word} -> {"".join(map(str,got))}  {count} readings',
              'as given' if got==w else 'reflected',flush=True)
    print('All',success,'recoveries verified using',reads,'scalar readings.')
    if args.direct:
        print('Every transfer numerator independently matched its direct determinant.')


if __name__=='__main__':
    main()
