"""Independent checks for projection, sparse parity changes, and bit costs.

The first two checks enumerate all bounded edits on specified short words. The
last evaluates the literal conservative parameter formula with exact integers,
without constructing full-length words, fields or catalogues.
"""
from itertools import product

def words(q,n):
    yield from product(range(q),repeat=n)

def records(x,q,b):
    for i in range(len(x)+1):
        for old in range(min(b,len(x)-i)+1):
            for new in range(b+1):
                for z in words(q,new):
                    if x[i:i+old]!=z:
                        yield x[:i]+z+x[i+old:]

def within_one(x,y,b):
    # Independent criterion via maximal common prefix and disjoint common suffix.
    a=0
    while a<min(len(x),len(y)) and x[a]==y[a]:
        a+=1
    j=0
    while j<min(len(x),len(y))-a and x[-1-j]==y[-1-j]:
        j+=1
    return max(len(x),len(y))-a-j<=b

def parity(x,l):
    result=set()
    for i in range(len(x)-l+1):
        result.symmetric_difference_update([x[i:i+l]])
    return result

def check(q,b,n):
    count=0
    cross=0
    for m in range(n+1):
        for x in words(q,m):
            for y in set(records(x,q,b)):
                assert within_one(x,y,b)
                count+=1
                assert within_one(x[1:],y[1:],b)
                assert within_one(x[:-1],y[:-1],b)
                if len(x)==len(y):
                    for i in range(m+1):
                        for j in range(i,m+1):
                            assert within_one(x[i:j],y[i:j],b)
                            cross+=1
                for l in (1,2,3,4,5):
                    assert len(parity(x,l)^parity(y,l))<=2*(l+b)
    print(f'q={q}, b={b}, lengths 0..{n}, ordered neighbor pairs={count}, equal-length interval checks={cross}')

def ceil_log2(x):
    return (x-1).bit_length()

def binary_parameters(h,t=2,b=1):
    # n = 2**h. All logarithms with base 2 in these examples.
    k=2*h+b+2
    L=3*(k+b+1)
    R=1+6*t*h
    w=ceil_log2(64*3**(b+1)*(L+2*t*b+2*t*R+t+2)**2)
    r=(2*t-1)*h+512*(t+1)*w
    W=4*t*(L+b)*R
    S=r*L*W
    M=S+r+2
    def B(j):
        return (2*t+1)*((j+2*t*b+1)*(b+1)*2*2**b)**(2*t)
    e=ceil_log2(3+M*B(M))
    j=1
    while 2**j < 2**(2*e)*B(j):
        j+=1
    own_cost=r+j+4
    assert 2**h-M-j>L
    for rank in (1,2,h,h+1,R):
        if rank==1:
            usage=1+(2*t-1)*h+(10*(t+1)+1)*w
        else:
            usage=1+((2*t-1)*rank+int(rank>h))*h+(3+45*2*t*rank)*w
        assert usage<=rank*r-1
    print(f'log2(n)={h}, t={t}, b={b}, S={S}, r={r}, j={j}, explicit redundancy={own_cost} bits, leading term={(2*t-1)*h}')

if __name__=='__main__':
    for params in ((2,1,7),(2,2,6),(2,3,5),(3,2,4)):
        check(*params)
    for h in (64,128,1024,65536):
        binary_parameters(h)
    binary_parameters(256,2,128)
    print('All boundary and length checks passed.')

