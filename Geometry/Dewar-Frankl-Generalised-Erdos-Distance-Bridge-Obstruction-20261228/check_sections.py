"""Exact base-two versions of the section and signature tests. Python 3.10+.

Each pair of axes models a split rational prime at a fixed precision.
The multipliers specify independent local data, not global rotations.
"""
from collections import Counter, defaultdict
from fractions import Fraction as F
from itertools import product
from math import prod
from random import Random


def floor_log2(x):
    if x<1:
        exponent=floor_log2(1/x)
        return -exponent - (2**exponent != 1/x)
    return int(x).bit_length()-1


def labels(mask, mod, stats):
    """Recurse on the projected sets of tails, with each tail used once."""
    weights={}
    def visit(rows, level, prefix):
        if level==len(mod):
            assert rows=={()}
            weights[prefix]=F(1,2**sum(prefix))
            return {():prefix}
        sizes=Counter(row[1:] for row in rows)
        children=defaultdict(set)
        lookup={}
        for tail,n in sizes.items():
            j=(mod[level]//n).bit_length()-1
            assert n*2**j<=mod[level]<n*2**(j+1)
            children[j].add(tail)
        for j,group in children.items():
            lookup.update(visit(group,level+1,prefix+(j,)))
        stats['section_levels']+=1
        return {point:lookup[point[1:]] for point in rows}
    lab=visit(mask,0,())
    counts=Counter(lab.values())
    assert len(counts)==len(weights)
    assert sum(weights.values())<=F((2**len(mod))*len(mask),prod(mod))
    for m,w in weights.items():
        assert w>=F(counts[m],prod(mod))
    stats['occupied_labels']+=len(weights)
    return lab,weights,counts


def coord(p,k,j,u):
    """Local action by p**j times a unit. A zero change may be singular."""
    m=p**k
    den=p**max(-j,0)
    numerator=F(p**max(j,0))*u
    unit=numerator.numerator*pow(numerator.denominator,-1,m)%m
    scale=min(m,den)
    step=m//scale
    if j!=0:
        bpower=F(1,den)
    else:
        bpower=1
        while bpower<m and (1-unit)%(bpower*p)==0:
            bpower*=p
    return (den,scale,step,unit),F(p)**j,F(bpower)


def action(block,changes,units):
    data=[]
    for (p,k),j,u in zip(block,changes,units):
        data.extend([coord(p,k,j,F(u)),coord(p,k,-j,1/F(u))])
    c,a,b=zip(*data)
    q=prod(item[0] for item in c)
    t=1/prod(b)
    assert prod(a)==1 and (q/t).denominator==1
    return c,a,b,q,t


def collect(sets,labs,coords,stats):
    """Count ordered residue triples. Each accepted triple of base
    residues contributes exactly 1/q among the extra free digits."""
    X,Y,Z=sets
    lx,ly,lz=(x[0] for x in labs)
    output=defaultdict(Counter)
    for z in Z:
        output[tuple(c%row[2] for c,row in zip(z,coords))][lz[z]]+=1
    hist=Counter()
    for x in X:
        for y in Y:
            key=[]
            for c,d,(den,scale,step,unit) in zip(x,y,coords):
                if (d-c)%scale:
                    break
                key.append((c+unit*((d-c)//den))%step)
            else:
                for label,n in output.get(tuple(key),{}).items():
                    hist[lx[x],ly[y],label]+=n
    stats['input_residue_pairs']+=len(X)*len(Y)
    stats['accepted_residue_triples']+=sum(hist.values())
    return hist


def brute(sets,labs,mod,coords,hist,stats):
    """Small cases only. Enumerate all higher digits before projection."""
    lx,ly,lz=(x[0] for x in labs)
    X,Y,Z=sets
    check=Counter()
    choices=list(product(*(range(op[0]) for op in coords)))
    for x,y in product(X,Y):
        for extra in choices:
            z=[]
            for i,(den,_,_,unit) in enumerate(coords):
                d=y[i]-x[i]+mod[i]*extra[i]
                if d%den:
                    break
                z.append((x[i]+unit*(d//den))%mod[i])
            else:
                z=tuple(z)
                if z in Z:
                    check[lx[x],ly[y],lz[z]]+=1
    assert check==hist
    stats['enumerated_lifts']+=len(X)*len(Y)*len(choices)


def ratio(size,power):
    x=F(2)**size/power
    return max(x,1/x)


def analyze(block,sets,actions,stats,full=True):
    mod=tuple(p**k for p,k in block for _ in range(2))
    volume=prod(mod)
    l=min(p for p,k in block)
    labs=[labels(S,mod,stats) for S in sets]
    errors=defaultdict(list)
    good_ab,good_bc={},{}
    forward=outer=generic=F(0)
    positive_scales=set()
    seen=set()
    total_weight=[sum(t[1].values()) for t in labs]
    for changes,units in actions:
        assert changes not in seen
        seen.add(changes)
        coords,a,b,q,t=action(block,changes,units)
        changed=any(changes)
        hist=collect(sets,labs,coords,stats)
        if q*len(sets[0])*len(sets[1])<=16000:
            brute(sets,labs,mod,coords,hist,stats)
        if not changed:
            assert all(x==1 for x in a+b)
        retained=Counter()
        for triple,count in hist.items():
            A,B,C=triple
            weights=[m[1][label] for m,label in zip(labs,triple)]
            wA,wB,wC=weights
            bound=F(1)
            worst,decay=F(1),F(1)
            for x,y,z,u,v in zip(A,B,C,a,b):
                terms=(F(1,2**(x+y)),u/2**(x+z),v/2**(y+z))
                bound*=min(terms)
                loss=max(ratio(z-y,u),ratio(z-x,v))
                assert loss<=max(terms)/min(terms)
                worst=max(worst,loss)
                decay*=loss
            raw=F(count,q*volume**2)
            assert raw<=bound
            for exponent in (3,8):
                # Raise the inequality with rho=1/exponent to that power.
                assert bound**exponent*t*decay <= (wA*wB)**(exponent-1)*wC**2
            stats['label_triple_bounds']+=1
            if changed:
                e=tuple(z-y-floor_log2(u) for z,y,u in zip(C,B,a))
                g=tuple(z-x-floor_log2(v) for z,x,v in zip(C,A,b))
                errors[e,g].append((changes,triple,weights))
                assert decay*2**len(mod)>=2**sum(max(abs(i),abs(j)) for i,j in zip(e,g))
            if not full or worst**10>=l:
                continue
            assert all(ratio(x-y,u/v)**5<l for x,y,u,v in zip(A,B,a,b))
            assert all(ratio(z-y,u)**10<l for z,y,u in zip(C,B,a))
            retained[triple]=count
            assert good_ab.setdefault((A,B),changes)==changes
            assert good_bc.setdefault((B,C),changes)==changes
            stats['good_changed' if changed else 'good_generic']+=1
        if full:
            counts=labs[0][2]
            by_ab,by_bc=Counter(),Counter()
            for (A,B,C),cnt in retained.items():
                by_ab[A,B]+=cnt
                by_bc[B,C]+=cnt
            for (A,B),cnt in by_ab.items():
                assert F(cnt,q)<=counts[A]*counts[B]
            for (B,C),cnt in by_bc.items():
                assert t*F(cnt,q)<=counts[B]*counts[C]
            mass=F(sum(retained.values()),q)
            if changed:
                forward+=mass
                outer+=t*mass
                if mass:
                    positive_scales.add(t)
            else:
                generic+=mass
    for group in errors.values():
        for i,j in ((0,1),(1,2),(0,2)):
            assert len({(m[i],m[j]) for _,m,_ in group})==len(group)
            assert sum(w[i]*w[j] for _,_,w in group)<=total_weight[i]*total_weight[j]
            stats['fixed_error_pair_checks']+=1
            stats['nontrivial_fixed_error_groups']+=len(group)>1
    if full:
        for (A,B),change in good_ab.items():
            if any(change):
                assert (B,A) not in good_ab
                stats['reversal_exclusions']+=1
        s2=len(sets[0])**2
        assert 2*forward+generic<=s2
        assert outer+generic<=s2
        assert (forward>0)==(outer>0)
        # Cubed Holder bound for rho=1/3, using the two unused masses.
        assert 4*forward**2*outer<=(s2-generic)**3
        if len(positive_scales)>1:
            stats['multiple_positive_scales']+=1
        if forward>0 and generic>0:
            stats['positive_competition_masks']+=1
        return forward/s2,outer/s2,generic/s2


def cases(block,rng):
    mod=tuple(p**k for p,k in block for _ in range(2))
    zero=(0,)*len(mod)
    axes={tuple(t if i==j else 0 for i in range(len(mod)))
          for j,m in enumerate(mod) for t in [0,1,m-1,m//block[j//2][0]]}
    box=set(product(*[range(3) for _ in mod]))
    for _ in range(2):
        dense=set(rng.sample(sorted(box),min(len(box),53)))
        sparse={tuple(rng.randrange(m) for m in mod) for _ in range(13)}
        yield axes|dense|sparse|{zero}
    yield axes


def cross(p,r):
    # The order of the coordinates is essential for this example.
    # A generic nonzero r-tail has just the p-origin above it.
    # The zero r-tail has two long perpendicular arms in the p-plane.
    S={(0,0,i,j) for i in range(10) for j in range(9)}
    S|={(i,0,0,0) for i in range(p//2+1)}
    S|={(0,i,0,0) for i in range(p//2+2)}
    return S


def main():
    rng=Random(273820)
    stats=Counter()
    for block in [((5,1),),((5,2),),((13,1),(5,1)),((5,2),(13,1)),
                  ((5,2),(13,2)),((5,1),(13,1),(17,2))]:
        directions=list(product((-1,0,1),repeat=len(block)))
        if len(block)==1:
            directions+=[(2,),(-2,),(3,),(-3,)]
        actions=[]
        for changes in directions:
            units=tuple(-1 if not any(changes) else
                        (2 if j else rng.choice([1,1+p,-1])) for (p,k),j in zip(block,changes))
            actions.append((changes,units))
        for S in cases(block,rng):
            analyze(block,[S]*3,actions,stats)
            subsets=[set(rng.sample(sorted(S),max(1,len(S)//d))) for d in (2,3,4)]
            analyze(block,subsets,actions,stats,False)
    # Both sides of t=1 in the narrow window, with two changed signs and
    # one generic action. The partner is singular in the changed actions.
    for p in (281,293):
        r=17
        assert p**100*r>=r**200 and p**100<=r**201
        S=cross(p,r)
        acts=[((1,0),(1,1)),((-1,0),(1,1)),((0,0),(-1,-1))]
        A,B,C=analyze(((p,1),(r,1)),[S]*3,acts,stats)
        assert A>F(1,20) and C>0 and B==A*F(p,r*r)
        print('Cross at',p,r,'AB changed, BC changed, generic',A,B,C)
    # Two eligible changes on distinct split primes sharing a singular
    # partner. All four changed actions and the generic one compete on a
    # single mask. This tests the signatures with unequal Jacobian weights.
    p,q,r=281,293,17
    S={(0,0,0,0,i,j) for i in range(10) for j in range(9)}
    S|={(i,0,0,0,0,0) for i in range(p//2+1)}
    S|={(0,i,0,0,0,0) for i in range(p//2+2)}
    S|={(0,0,i,0,0,0) for i in range(q//2+2)}
    S|={(0,0,0,i,0,0) for i in range(q//2+2)}
    acts=[((sign,0,0),(1,-1,1)) for sign in (-1,1)]
    acts+=[((0,sign,0),(-1,1,1)) for sign in (-1,1)]
    acts.append(((0,0,0),(-1,-1,-1)))
    before=stats['good_changed']
    A,B,C=analyze(((p,1),(q,1),(r,1)),[S]*3,acts,stats)
    assert stats['good_changed']>=before+4 and stats['multiple_positive_scales']>0
    print('Cross at',p,q,r,'AB changed, BC changed, generic',A,B,C)
    for key in ['good_changed','nontrivial_fixed_error_groups','positive_competition_masks',
                'reversal_exclusions','enumerated_lifts']:
        assert stats[key]>0
    for key,val in sorted(stats.items()):
        print(key,val)
    print('All exact section and signature checks passed.')


if __name__=='__main__':
    assert __debug__
    main()
