#!/usr/bin/env python3
"""Exact finite certificates for bounded-degree periodic matching schedules.
No external dependencies; literal masks use the low P bits for days modulo P.
Run python3 poly-tree-certificate.py. The exact antichain recursion is demonstrated
at period 12; positive families are checked directly, without trusting discovery.
"""
from fractions import Fraction
from itertools import combinations_with_replacement, product
from functools import lru_cache

# P, max degree, density, strict comparison, literal pattern orbit representatives
CASES = [
    (12, 4, "3/4", False, {
        2: (0x555, 0x55b, 0x56b,),
        3: (0x249, 0x253, 0x255, 0x265, 0x295,),
        4: (0x111, 0x125, 0x129, 0x145, 0x149,),
        5: (0x85, 0x89, 0x91, 0x111,),
        6: (0x41, 0x85, 0x89, 0x91, 0x111,),
        7: (0x21, 0x41,),
        8: (0x11, 0x21, 0x41,),
        9: (0x9, 0x11, 0x21, 0x41,),
        10: (0x5, 0x9, 0x11, 0x21, 0x41,),
        11: (0x5, 0x9, 0x11, 0x21, 0x41,),
        12: (0x1,),
    }),
    (18, 5, "3/4", False, {
        2: (0x15555, 0x1555b, 0x1556b, 0x155ab, 0x156ab,),
        3: (0x9249, 0x9253, 0x9255, 0x9265, 0x9293, 0x9295, 0x92a5, 0x9325, 0x9495, 0xa653,),
        4: (0x4445, 0x4449, 0x4489, 0x44a5, 0x4525, 0x4529, 0x48a5, 0x4945, 0x4a25, 0x4a29, 0x4a45, 0x5145, 0x5149, 0x5229,),
        5: (0x2111, 0x2211, 0x2245, 0x2289, 0x2445, 0x2451, 0x2889, 0x2891, 0x4445,),
        6: (0x1041, 0x1085, 0x1089, 0x1091, 0x10a1, 0x1105, 0x1109, 0x1111, 0x1121, 0x1209, 0x1211, 0x1221, 0x1421, 0x2111, 0x2211,),
        7: (0x811, 0x821, 0x841, 0x905, 0xa05, 0xa09, 0x1041, 0x1105, 0x1109, 0x1209, 0x1211, 0x2111, 0x2211,),
        8: (0x405, 0x409, 0x411, 0x421, 0x441, 0x481, 0x811, 0x821, 0x841, 0x1041,),
        9: (0x201, 0x405, 0x409, 0x411, 0x421, 0x441, 0x481, 0x811, 0x821, 0x841, 0x1041,),
        10: (0x101, 0x201, 0x821, 0x841, 0x1041,),
        11: (0x81, 0x101, 0x201, 0x1041,),
        12: (0x41, 0x81, 0x101, 0x201,),
        13: (0x21, 0x41, 0x81, 0x101, 0x201,),
        14: (0x11, 0x21, 0x41, 0x81, 0x101, 0x201,),
        15: (0x11, 0x21, 0x41, 0x81, 0x101, 0x201,),
        16: (0x11, 0x21, 0x41, 0x81, 0x101, 0x201,),
        17: (0x11, 0x21, 0x41, 0x81, 0x101, 0x201,),
        18: (0x1,),
    }),
    (24, 4, "4/5", False, {
        2: (0x55555b, 0x55556b, 0x5555ab, 0x5556ab, 0x555aab, 0x556adb, 0x556d5b, 0x556dab,),
        3: (0x249249, 0x249253, 0x249255, 0x249265, 0x249293, 0x249295, 0x2492a5, 0x249325, 0x249493, 0x249495, 0x2494a5, 0x249525, 0x249925, 0x24a495, 0x24a4a5, 0x24a525, 0x24a553, 0x24a653, 0x24a655, 0x24aa53, 0x24aa65, 0x24c953, 0x24ca55, 0x24ca65, 0x24ca93, 0x24caa5, 0x252553, 0x252653, 0x252655, 0x252953, 0x252995, 0x252a53, 0x252a93, 0x253253, 0x253255, 0x253293, 0x253295, 0x254953, 0x254995, 0x254a65, 0x254ca5, 0x255265, 0x255293, 0x265265, 0x2652a5, 0x2654a5,),
        4: (0x111125, 0x111129, 0x111149, 0x111225, 0x111229, 0x111245, 0x111289, 0x111449, 0x111489, 0x112225, 0x112229, 0x112245, 0x112249, 0x112289, 0x112445, 0x112449, 0x112489, 0x1128a5, 0x112945, 0x114489, 0x1144a5, 0x114525, 0x114529, 0x1148a5, 0x114945, 0x114a25, 0x114a29, 0x114a45, 0x1228a5, 0x122945, 0x125145, 0x128945, 0x128a29, 0x128a45, 0x145149, 0x145229,),
        5: (0x84211, 0x84245, 0x84289, 0x84445, 0x84451, 0x84509, 0x84511, 0x84851, 0x85111, 0x88445, 0x88451, 0x88485, 0x88489, 0x88509, 0x88511, 0x88845, 0x88851, 0x88889, 0x88891, 0x88911, 0x89111, 0x8a289, 0x91111, 0x91451,),
        6: (0x41041, 0x41085, 0x41089, 0x41091, 0x410a1, 0x41105, 0x41109, 0x41111, 0x41121, 0x41211, 0x41221, 0x41411, 0x41421, 0x42085, 0x42089, 0x42091, 0x420a1, 0x42105, 0x42109, 0x42111, 0x42209, 0x42211, 0x42221, 0x42411, 0x44111, 0x44121, 0x44209, 0x44211, 0x44221, 0x44421, 0x48421, 0x48505, 0x50509, 0x84211,),
        7: (0x20411, 0x20421, 0x20441, 0x20505, 0x20811, 0x20821, 0x20841, 0x20a09, 0x21041, 0x21105, 0x22105, 0x22111, 0x22205, 0x22209, 0x22211, 0x24105, 0x24111, 0x24141, 0x28209, 0x28211, 0x28221, 0x41041, 0x41105, 0x41109, 0x41211, 0x41411, 0x42105, 0x42111, 0x42209, 0x42211, 0x42221, 0x42411, 0x44111, 0x44121, 0x44209, 0x44211, 0x44221, 0x44421,),
        8: (0x10101, 0x10211, 0x10221, 0x10411, 0x10421, 0x10441, 0x10811, 0x10821, 0x10841, 0x10881, 0x11011, 0x11021, 0x11041, 0x11081, 0x20411, 0x20421, 0x20441, 0x20811, 0x20821, 0x20841, 0x21041, 0x41041, 0x42211, 0x44211, 0x44221,),
        9: (0x8041, 0x8081, 0x8101, 0x8411, 0x8811, 0x8821, 0x10101, 0x10411, 0x10421, 0x10441, 0x10811, 0x10821, 0x10841, 0x11011, 0x11021, 0x11041, 0x20411, 0x20441, 0x20811, 0x20821, 0x20841, 0x21041, 0x41041,),
        10: (0x4011, 0x4021, 0x4041, 0x4101, 0x4201, 0x8041, 0x8081, 0x8101, 0x10101, 0x10811, 0x10821, 0x11021, 0x20821, 0x21041,),
        11: (0x2011, 0x2021, 0x2041, 0x2081, 0x2101, 0x2201, 0x4011, 0x4021, 0x4041, 0x4101, 0x4201, 0x8041, 0x8081, 0x8101, 0x10101,),
        12: (0x1001, 0x2011, 0x2021, 0x2041, 0x2081, 0x2101, 0x2201, 0x4011, 0x4021, 0x4041, 0x4101, 0x4201, 0x8041, 0x8081, 0x8101, 0x10101,),
        13: (0x801, 0x1001, 0x4011, 0x4021, 0x4041, 0x4101, 0x4201, 0x8041, 0x8081, 0x8101, 0x10101,),
        14: (0x401, 0x801, 0x1001, 0x8041, 0x8081, 0x8101, 0x10101,),
        15: (0x201, 0x401, 0x801, 0x1001, 0x10101,),
        16: (0x101, 0x201, 0x401, 0x801, 0x1001,),
        17: (0x81, 0x101, 0x201, 0x401, 0x801, 0x1001,),
        18: (0x41, 0x81, 0x101, 0x201, 0x401, 0x801, 0x1001,),
        19: (0x21, 0x41, 0x81, 0x101, 0x201, 0x401, 0x801, 0x1001,),
        20: (0x41, 0x81, 0x101, 0x201, 0x401, 0x801, 0x1001,),
        21: (0x41, 0x81, 0x101, 0x201, 0x401, 0x801, 0x1001,),
        22: (0x41, 0x81, 0x101, 0x201, 0x401, 0x801, 0x1001,),
        23: (0x41, 0x81, 0x101, 0x201, 0x401, 0x801, 0x1001,),
        24: (0x1,),
    }),
]
def rotate(a, i, P):
    return ((a << i) | (a >> (P-i))) & ((1 << P)-1)

def gap(a, P):
    days = [i for i in range(P) if a >> i & 1]
    assert days
    return max([days[j+1]-days[j] for j in range(len(days)-1)]
               + [P-days[-1]+days[0]])

def local_types(P, degree, density, strict):
    # Truncated type P means any deadline >=P; its reciprocal is omitted
    # in the finite mass, but actual rates are strictly positive.
    for k in range(1, degree+1):
        for v in combinations_with_replacement(range(2,P+1),k):
            mass=sum((Fraction(1,f) for f in v if f<P),Fraction(0))
            if (mass < density if strict or P in v else mass <= density):
                yield v

def verify_positive(P, degree, density, strict, masks):
    assert set(masks)==set(range(2,P+1))
    assert all(v and len(set(v))==len(v) and
               all(0<a<1<<P and gap(a,P)<=f for a in v)
               for f,v in masks.items())
    family={f:tuple(sorted({rotate(a,j,P) for a in v for j in range(P)}))
            for f,v in masks.items()}
    @lru_cache(maxsize=2_000_000)
    def supports(v,a):
        if not v:
            return True
        return any(not (a&b) and supports(v[1:],a|b)
                   for b in family[v[0]])
    nt=nc=0
    for v in local_types(P,degree,Fraction(density),strict):
        nt+=1
        for j,f in enumerate(v):
            if j and f==v[j-1]:  # identical designated-parent choices
                continue
            child=tuple(sorted(v[:j]+v[j+1:],key=lambda x:len(family[x])))
            for a in masks[f]:
                nc+=1
                assert supports(child,a),(v,j,a)
    supports.cache_clear()
    return sum(map(len,masks.values())),nt,nc

def verify_obstruction():
    # All masks, without the minimal-mask reduction. Two identical arms
    # of deadline 5--2, with fork deadlines 4,M,M (M>=12).
    P=12; whole=(1<<P)-1
    D={f:[a for a in range(1,1<<P) if gap(a,P)<=f] for f in (2,3,4,5)}
    twos=[a for a in D[2] if any(not a&b and
            (whole^(a|b)).bit_count()>=2 for b in D[4])]
    fives=[a for a in D[5] if any(not a&b for b in twos)]
    mins=[a for a in fives if not any(b!=a and b&a==b for b in fives)]
    orbit={min(rotate(a,j,P) for j in range(P)) for a in mins}
    assert orbit=={0x111,0x145}
    checks=0
    for a in mins:
        for b in mins:
            if a&b:
                continue
            for c in D[3]:
                checks+=1
                assert (a|b)&c or not (whole^(a|b|c))
    return len(twos),len(fives),len(mins),checks

def exact_universality(P, degree, density, strict):
    # All inclusion-minimal valid masks, modulo simultaneous rotation.
    # Then all possible rooted-tree domain states, keeping only their
    # inclusion-minimal representatives. This is exact, not just a
    # sufficient family of local patterns.
    types=tuple(range(2,P+1))
    reps={}
    for f in types:
        allm=[a for a in range(1,1<<P) if gap(a,P)<=f]
        valid=set(allm)
        mins=[a for a in allm if not any(a^(1<<j) in valid
                for j in range(P) if a>>j&1)]
        reps[f]=tuple(sorted({min(rotate(a,j,P) for j in range(P))
                             for a in mins}))
    full={f:(1<<len(reps[f]))-1 for f in types}
    dom={f:{full[f]} for f in types}
    wit={f:{full[f]:(f,())} for f in types}
    spec=tuple(local_types(P,degree,Fraction(density),strict))
    @lru_cache(None)
    def rotations(f,d):
        return tuple(sorted({rotate(a,j,P) for i,a in enumerate(reps[f])
                             if d>>i&1 for j in range(P)}))
    @lru_cache(None)
    def support(child,a):
        if not child:
            return True
        f,d=child[0]
        return any(not a&b and support(child[1:],a|b)
                   for b in rotations(f,d))
    @lru_cache(None)
    def parent(f,child):
        return sum(1<<i for i,a in enumerate(reps[f]) if support(child,a))
    iterations=0
    while True:
        new={f:set(v) for f,v in dom.items()}
        new_wit={f:dict(v) for f,v in wit.items()}
        for v in spec:
            for j,f in enumerate(v):
                if j and v[j-1]==f:
                    continue
                others=v[:j]+v[j+1:]
                for ds in product(*(sorted(dom[t]) for t in others)):
                    a=parent(f,tuple(sorted(zip(others,ds))))
                    if any(b&a==b for b in new[f]):
                        continue
                    new[f]={b for b in new[f] if b&a!=a}
                    new[f].add(a)
                    new_wit[f][a]=(f,tuple(wit[t][z] for t,z in zip(others,ds)))
                    if not a:
                        return False,iterations+1,new_wit[f][0]
        if new==dom:
            return True,iterations,None
        dom,wit=new,new_wit
        iterations+=1

if __name__=="__main__":
    for P,degree,density,strict,masks in CASES:
        count=verify_positive(P,degree,density,strict,masks)
        print("PASS family",P,degree,density,"strict",strict,
              "orbits/local-tuples/extensions",*count,flush=True)
    print("PASS period-12 obstruction all masks (fork2/arm5/minimal5/central checks)",
          *verify_obstruction(),flush=True)
    ok,k,wit=exact_universality(12,4,"3/4",False)
    assert ok
    print("PASS exact antichain universality 12,4,<=3/4",k,"iterations",flush=True)
    ok,k,wit=exact_universality(12,4,"750001/1000000",False)
    assert not ok
    print("PASS exact antichain obstruction 12,4,<=750001/1000000",k,
          "iterations; rooted typed witness",wit,flush=True)
