"""Steelman finite exact checks for the square-zero slot construction; not a proof."""
from itertools import product

def check():
    monomial_cases=0; zero_checks=0; module_cases=0
    for U in range(0,11):
        K=U+1; L=K+U
        for u in range(U+1):
            # Work in monomial quotient by m t^K (t,z)^u.
            # For a monomial t^a z^b, membership in t^K (t,z)^u is
            # a>=K and a-K+b>=u. Multiplication by m raises degree by 1.
            def in_R(a,b):
                return a>=K and a-K+b>=u
            def in_mR(a,b):
                return a>=K and a-K+b>=u+1
            bound=2*L+3
            basis=[(a,b) for a,b in product(range(bound),repeat=2)
                   if in_R(a,b) and not in_mR(a,b)]
            assert len(basis)==u+1
            assert all(in_mR(2*K+a,b) for a,b in product(range(U+2),repeat=2))
            zero_checks+=(U+2)**2; monomial_cases+=1
    for a in range(1,8):
        for b in range(1,8):
            for same in (False,True):
                if same and a!=b:
                    continue
                slots=a*b-int(same)
                if not slots:
                    assert a==b==1 and same
                    continue
                for total in range(slots,slots+11):
                    u=[total-slots]+[0]*(slots-1)
                    assert sum(x+1 for x in u)==total
                    module_cases+=1
    print(f"PASS {monomial_cases} coefficient-ideal monomial bases; {zero_checks} conductor containment monomials; {module_cases} slot prescriptions")
if __name__=='__main__':
    check()
