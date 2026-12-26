"""Exact recurrence branch and finite challenges to the perturbation identity.
Requires Python 3 and SymPy. This does not implement the additive LP branch.
Use Gaussian rational inputs, never floats. Data are indexed from -f to f.
"""
from sympy import I, Rational as Q, Matrix, S, cancel, symbols, Poly, expand
from math import comb

def pair_norm(z):
    a,b=expand(z).as_real_imag()
    return abs(a)+abs(b)

def annihilator(roots):
    X=symbols('X')
    p=Poly(1,X)
    for z in roots:
        p=p*Poly(X-z,X)
    return p.all_coeffs()[::-1]

def mul(a,b):
    p=[S.Zero]*(len(a)+len(b)-1)
    for i,u in enumerate(a):
        for j,v in enumerate(b):
            p[i+j]+=u*v
    return [expand(z) for z in p]

def extend(p, initial, lo, hi):
    """Extend from any consecutive seed, checking surplus samples."""
    k=len(p)-1
    assert p[0] and p[k]
    if k==0:
        assert all(z==0 for z in initial.values())
        return {j:S.Zero for j in range(lo,hi+1)}
    start=min(initial)
    v={j:initial[j] for j in range(start,start+k)}
    for j in range(start+k,hi+1):
        v[j]=expand(cancel(-sum(p[i]*v[j-k+i] for i in range(k))/p[k]))
    for j in range(start-1,lo-1,-1):
        v[j]=expand(cancel(-sum(p[i]*v[j+i] for i in range(1,k+1))/p[0]))
    assert all(expand(v[j]-z)==0 for j,z in initial.items())
    return v

def search(y,f,H):
    """Return monic recurrence and extrapolation, or None if none exists."""
    assert set(y)==set(range(-f,f+1)) and H>=f
    for k in range(f+1):
        M=Matrix([[y[i+l] for l in range(k+1)] for i in range(-f,f-k+1)])
        basis=M.nullspace()
        a=next((v for v in basis if v[0]!=0),None)
        b=next((v for v in basis if v[k]!=0),None)
        if a is None or b is None:
            continue
        c=next(v for v in (a,b,a+b) if v[0]!=0 and v[k]!=0)
        p=[expand(cancel(v/c[k])) for v in c]
        return p,extend(p,y,-H,H)
    return None

def unit(t):
    return expand(cancel((1+I*t)/(1-I*t)))

def moments(roots, amps,H):
    return {j:expand(cancel(sum(a*z**j for a,z in zip(amps,roots))))
            for j in range(-H,H+1)}

def restrict(y,f):
    return {j:y[j] for j in range(-f,f+1)}

def check():
    f,H=4,11
    zero={j:S.Zero for j in range(-f,f+1)}
    assert search(zero,f,H)[0]==[S.One]
    assert search({**zero,0:S.One},f,H) is None
    print("Passed zero and inconsistent inputs")
    for k in (1,2,3,4):
        roots=[unit(Q(i+1,2**14)) for i in range(k)]
        amps=[(-1)**i*comb(k-1,i)*(S(2)**(14*(k-1)))*(1+I)
              for i in range(k)]
        y=moments(roots,amps,H)
        p,v=search(restrict(y,f),f,H)
        assert p==annihilator(roots)
        assert v==y
        print("Exact extrapolation of order",k,"in both directions")
    z=unit(Q(3,7))
    jets={j:expand(cancel((1+I*j+j**2)*z**j)) for j in range(-H,H+1)}
    p,v=search(restrict(jets,f),f,H)
    assert p==annihilator([z]*3) and v==jets
    print("Passed confluent order-three example")

    roots=[unit(Q(2,5)),unit(Q(3,7))]
    amps=[1+I,-2*I]
    truth=moments(roots,amps,H)
    a=annihilator(roots)
    for n in [8,16,32,64]:
        # Move one root off the unit circle. Test both recurrences exactly.
        step=Q(1,2**n)
        data=moments([roots[0]+step,roots[1]],amps,H)
        b,ext=search(restrict(data,f),f,H)
        err={j:expand(ext[j]-truth[j]) for j in ext}
        seed={j:err[j] for j in range(-f,-f+4)}
        assert extend(mul(a,b),seed,-H,H)==err
        doubled=extend(mul(a,a),seed,-H,H)
        defect=max(pair_norm(doubled[j]-err[j]) for j in err)
        assert 0<defect<10**8*step**2
        print("bits=%2d, defect/step^2 rounded for display %.5f"%(n,float(defect/step**2)))
    print("All finite assertions used exact arithmetic.")

if __name__=="__main__":
    check()
