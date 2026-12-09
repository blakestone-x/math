#!/usr/bin/env python3
"""Equal-gap full-palette anchor multiplicity outside Laurent faces."""
from collections import Counter
from contextlib import redirect_stdout
from importlib.util import module_from_spec, spec_from_file_location
from itertools import combinations, product
from pathlib import Path
import io
import sympy as S

base_path=Path(__file__).resolve().parents[1]/"diameter-forest-five-edges-eight-endpoints-two-label-three-support-phase"/"verify.py"
spec=spec_from_file_location("p4_three_support_phase_base",base_path)
base=module_from_spec(spec)
spec.loader.exec_module(base)
build,mon,kc=base.build,base.mon,base.kc

from functools import lru_cache
z=S.symbols("z")
@lru_cache(None)
def qnorm(f):
    small=min(i for i,j in f.d)
    cs=tuple(S.Poly.from_dict({(i-small,):a for (i,k),a in f.d.items() if k==j},z,domain=S.QQ) for j in (0,1))
    A,B=cs
    return (A*A+A*B+B*B).sqf_part().monic()
def incident(pal,D):
    exc=qnorm(D)
    for A,B in combinations(pal,2):exc=exc.lcm(qnorm(A-B))
    if exc.eval(0)==0:exc=exc.exquo(S.Poly(z,z,domain=S.QQ))
    special=2-mon(3)-mon(-3); t=special*(4-special)
    rows=[]; ident=0
    for A,B in product(pal,repeat=2):
        Q=A-B+D
        K0=2*A+2*special*D-special*Q
        H0=t*(4*A*D-Q*Q)
        for C in pal:
            v=K0-2*C; f=v*v-H0
            if not f:ident+=1;continue
            r=qnorm(f);r=r.exquo(r.gcd(exc))
            if r.degree()>0:rows.append(r)
    assert (exc.degree(),ident,len(rows),len(set(rows)))==(130,6,318,174)
    print("face degree / identities / triple polynomials / distinct:",exc.degree(),ident,len(rows),len(set(rows)),flush=True)
    packs=[]
    for v,k in Counter(rows).items():
        dest=[]
        for w,n in packs:
            g=v.gcd(w)
            if g.degree()==0:dest.append((w,n));continue
            u=w.exquo(g);v=v.exquo(g)
            if u.degree()>0:dest.append((u,n))
            dest.append((g,n+k))
        if v.degree()>0:dest.append((v,k))
        packs=dest
    counts=sorted(Counter({k:sum(q.degree() for q,n in packs if n==k) for k in set(n for q,n in packs)}).items())
    assert sum(q.degree()*n for q,n in packs)==sum(q.degree() for q in rows)
    assert counts==[(1,1286),(2,4988),(3,32),(4,128),(6,32)]
    print("common-factor incidence / total degrees:",counts,flush=True)

def main():
    for case in (1,2):
        pal=[]
        def capture(eq,D,out):
            a=[kc(v).a for v in eq]
            assert all(not kc(v).b for v in eq)
            if not any({v*D for v in w}=={v*d for v in a} for w,d in pal):
                pal.append((a,D))
            # The original final anchor union is superseded by the exact
            # incidence calculation below; all earlier witnesses remain.
            return 0
        orig=base.anchor_constraints
        base.anchor_constraints=capture
        try:
            with redirect_stdout(io.StringIO()):
                out=build(case,"equal")
        finally:
            base.anchor_constraints=orig
        deg=max(max(j for j,k in P.d) for P in out)
        assert len(pal)==1 and len(out)==218 and deg==88
        print("affine chart / actual full palettes / structural witnesses / max degree:",case,len(pal),len(out),deg)
        P,D=pal[0]
        incident(P,D)
    print("outside the recorded exceptions: at most 12 anchor triples, versus required 13")

if __name__=="__main__":main()
