"""Exact threshold/inverse and scaling checks for Cloitre's rounding process."""
from math import gamma,ceil

def backward(k,a,b=1):
    y=1
    for i in range(k,1,-1):
        if b==1:
            num=i**a*y; den=(i-1)**a
            y=(num+den-1)//den
        else:
            num=i**a*y**b; den=(i-1)**a
            lo=y;hi=max(y+1,ceil((i/(i-1))**(a/b)*y))
            while hi**b*den<num:hi=2*hi
            while lo+1<hi:
                c=(lo+hi)//2
                if c**b*den>=num:hi=c
                else:lo=c
            y=hi
    return y

def forward(N,a,b=1):
    y=N;k=1
    while y:
        k+=1
        if b==1:
            y=y*(k-1)**a//k**a
        else:
            num=y**b*(k-1)**a;den=k**a
            lo=0;hi=y+1
            while lo+1<hi:
                c=(lo+hi)//2
                if c**b*den<=num:lo=c
                else:hi=c
            y=lo
    return k

assert [backward(k,3) for k in range(1,6)]==[1,8,32,88,136]
printed=[1]+[2]*7+[3]*24+[4]*56+[5]*17
assert len(printed)==105 and [forward(n,3) for n in range(105)]==printed
for a,b in [(1,2),(1,1),(3,2),(2,1),(3,1),(5,1)]:
    for k in range(1,81):
        t=backward(k,a,b)
        assert forward(t-1,a,b)==k
        assert forward(t,a,b)==k+1
    p=a/b
    expected=1/(p*gamma(p/(p+1))**(p+1))
    values=[backward(k,a,b)/k**(p+1) for k in [100,1000,10000,100000]]
    assert abs(values[-1]/expected-1)<0.003,(p,values,expected)
    print(f'p={a}/{b}  scaled thresholds={values}  limit={expected:.12g}  c={1/expected:.12g}')
print('PASS 105 canonical terms, 960 exact inverse boundary checks, 24 scaled thresholds.')
# A non-power grid: w_i=i^p(2−1/i), w_1=1.
for p in (1,2,3):
    k=100000
    weight=lambda i: i**(p-1)*(2*i-1)
    y=1
    for i in range(k,1,-1):
        w=weight(i-1)
        y=(weight(i)*y+w-1)//w
    expect=1/(p*gamma(p/(p+1))**(p+1))
    got=y/(k*weight(k))
    assert abs(got/expect-1)<0.003
    print(f'PASS perturbed p={p}: scaled threshold {got:.12g}, predicted limit {expect:.12g}')
