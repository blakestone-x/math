#!/usr/bin/env python3
"""Integer lower and upper certificates for T0. See log-check.md."""

from fractions import Fraction


def ceil_div(a, b):
    assert b > 0
    return -((-a)//b)


def harmonic_table(n, scale):
    h = [0]
    for i in range(1, n+1):
        h.append(h[-1]+scale//i)
    return h


def check(nterms, nrows, guess, scale, steps, lower, upper):
    assert nrows >= nterms and lower < upper
    h = harmonic_table(4*nrows+4, scale)
    modes = list(range(1, 2*nrows+2, 2))
    abscissa = [n*(n+1) for n in modes]
    diag = [2*h[2*n]-h[n]+scale//(2*n+1) for n in modes]
    # Produce the trial. Only the resulting list of integers matters.
    a = [scale]+[0]*(nterms-1)
    def row(i):
        x = abscissa[i]
        return (sum(a[j]//(x-abscissa[j]) for j in range(min(i,nterms)))
                +sum(a[j]//(abscissa[j]-x) for j in range(i+1,nterms)))
    for _ in range(steps):
        for i in range(1,nterms):
            a[i] = -row(i)*(2*modes[i]+1)*scale//(diag[i]-guess)
    assert max(map(abs,a)) <= scale

    # Directed integer bounds for the form and its cross terms.
    qlo = qhi = loss = 0
    err = nterms+5
    for i,n in enumerate(modes[:nrows]):
        z = row(i)
        if i < nterms:
            rlo = z + ((diag[i]-lower)*a[i])//(scale*(2*n+1))
            rhi = z + ((diag[i]-upper)*a[i])//(scale*(2*n+1))
            qlo += a[i]*rlo-abs(a[i])*err
            qhi += a[i]*rhi+abs(a[i])*err
        else:
            rlo = z
        if i >= 1:
            margin = h[n]+(2*scale)//3-lower
            loss += ceil_div((2*n+1)*(abs(rlo)+err)**2*scale,margin)
    cutoff = modes[nrows]
    tail_const = abs(sum(a))+ceil_div(
        sum(abs(c)*x for c,x in zip(a,abscissa)),
        abscissa[nrows]-abscissa[nterms-1])
    tail = ceil_div(tail_const**2*scale,
                    cutoff**2*(h[cutoff]+(2*scale)//3-lower))
    print("q(lower) lower bound", qlo)
    print("q(upper) upper bound", qhi)
    print("cross term bound before tail", loss)
    print("tail bound", tail)
    assert qhi < 0 and qlo > loss+tail
    return Fraction(lower,scale),Fraction(upper,scale)


def exp_bounds(x):
    assert 0 < x < 2
    term = total = Fraction(1)
    for i in range(1, 41):
        term *= x/i
        total += term
    return total,total+2*term*x/41


def display(lo,hi,places):
    def decimal(n):
        return f"{n//10**places}.{n%10**places:0{places}d}"
    a = (lo*10**places)//1
    b = -((-hi*10**places)//1)
    return f"[{decimal(a)}, {decimal(b)}]"


if __name__ == "__main__":
    unit = 10**10
    lo,hi = check(1024,3072,213682298100*unit,10**11*unit,14,
                  213682297970*unit,213682298110*unit)
    print("log T0 + 1 in",display(lo,hi,11))
    print("T0 in",display(exp_bounds(lo-1)[0],exp_bounds(hi-1)[1],11))
