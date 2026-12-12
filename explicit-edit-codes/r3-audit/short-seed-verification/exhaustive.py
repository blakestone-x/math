"""Independent exhaustive positive and negative checks, no R2 imports.

Two public modes over the field defined by X^8 + X^4 + X^3 + X^2 + 1.
The complete inverse is compared with the forward image on every 15-bit word.
"""
from functools import cache,reduce
from collections import Counter
from operator import xor
from itertools import product
if not __debug__: raise SystemExit('Assertions must be enabled')
a=8
p=4
B=4
d=ell=2
assert a==B+d+ell

# Primitive polynomial certification by a complete multiplicative cycle.
powers=[1]
for _ in range(255):
    z=powers[-1]
    powers.append((z<<1)^(0x11d if z&128 else 0))
assert powers[-1]==1 and set(powers[:-1])==set(range(1,256))
log={v:i for i,v in enumerate(powers[:-1])}
def mul(x,y):
    return powers[(log[x]+log[y])%255] if x and y else 0
def evalq(Q,x):
    val=0
    for c in reversed(Q): val=mul(val,x)^c
    return val
@cache
def roots(Q):
    assert any(Q)
    ans=[v for v in range(256) if not evalq(Q,v)]
    assert len(ans)<=max(i for i,v in enumerate(Q) if v)
    return ans
def bits(k,w):
    assert 0<=k<1<<w
    return f'{k:0{w}b}' if w else ''
def relation(Q,mask):
    return tuple(reduce(xor,(row[j] for i,row in enumerate(Q) if mask>>i&1),0) for j in range(p))
def system(rows,r):
    Q=tuple(tuple(((v>>k)&1)<<j for k in range(p)) for v in rows for j in range(r))
    # Every nonempty combination of the formal polynomials is nonzero.
    assert all(any(relation(Q,c)) for c in range(1,1<<len(Q)))
    return Q
def check(b,e):
    if not b: raise ValueError(e)

@cache
def echelon(Q,rhs,x):
    mat={}
    for i,row in enumerate(Q):
        q=evalq(row,x)
        form=sum((mul(q,1<<k)&1)<<k for k in range(a))
        used=1<<i
        val=(rhs>>i)&1
        while form:
            j=(form&-form).bit_length()-1
            if j not in mat:
                mat[j]=(form,used,val)
                break
            other,his,bit=mat[j]
            form^=other
            used^=his
            val^=bit
        if not form:
            assert len(mat)==i
            return mat,used
    return mat,0
@cache
def evaluation(Q,x):
    return tuple(evalq(f,x) for f in Q)
def hits(Q,rhs,x,b):
    # Membership checked by direct field multiplication, independent of pivots.
    return all((mul(y,b)&1)==((rhs>>j)&1) for j,y in enumerate(evaluation(Q,x)))

def run(name,mode):
    headers=list(mode)
    for h,(Q,rhs) in mode.items():
        assert len(h)==len(Q)-2 and 2<=len(Q)<=B
        assert all(not k.startswith(h) for k in headers if k!=h)
        assert 0<=rhs<1<<len(Q)
    def key(h,x,b):
        # Choose among *all* valid systems using the seed. Failure test is
        # deterministic for a fixed seed despite variable-length headers.
        return ((x*17+b*5+headers.index(h))%len(headers),h)
    @cache
    def choices(x,b):
        return sorted((h for h,(Q,rhs) in mode.items() if hits(Q,rhs,x,b)),key=lambda h:key(h,x,b))
    def pack(h,x,b):
        Q,rhs=mode[h]
        piv,rel=echelon(Q,rhs,x)
        s=len(piv)
        if rel:
            assert s<len(Q) and rel.bit_length()==s+1
            poly=relation(Q,rel)
            assert any(poly) and not evalq(poly,x)
            msg=h+'1'+bits(s,ell)+bits(rel^(1<<s),s)+bits(roots(poly).index(x),d)
        else:
            assert s==len(Q)
            msg=h+'0'+bits(x,a)
        msg+=''.join(str((b>>j)&1) for j in range(a) if j not in piv)
        assert len(msg)==(a+len(Q)+ell+d-1 if rel else 2*a-1)
        return msg.ljust(2*a-1,'0')
    def unpack(msg,canonical=True):
        check(len(msg)==2*a-1 and set(msg)<={'0','1'},'format')
        candidates=[h for h in headers if msg.startswith(h)]
        check(len(candidates)==1,'header')
        h=candidates[0]
        Q,rhs=mode[h]
        pos=len(h)
        def take(n):
            nonlocal pos
            check(0<=n<=len(msg)-pos,'truncated field')
            pos+=n
            return int(msg[pos-n:pos] or '0',2)
        if take(1):
            s=take(ell)
            check(s<len(Q),'rank')
            rel=(1<<s)|take(s)
            poly=relation(Q,rel)
            check(any(poly),'zero polynomial')
            i=take(d)
            rs=roots(poly)
            check(i<len(rs),'root index')
            x=rs[i]
        else:
            s,rel,x=len(Q),0,take(a)
        piv,used=echelon(Q,rhs,x)
        check(used==rel and len(piv)==s,'first dependence')
        b=sum(take(1)<<j for j in range(a) if j not in piv)
        check('1' not in msg[pos:],'padding')
        for j in sorted(piv,reverse=True):
            row,_,value=piv[j]
            assert (row&-row)==1<<j and not (b>>j&1)
            if ((row&b).bit_count()&1)^value: b|=1<<j
        check(hits(Q,rhs,x,b),'equations')
        if canonical:
            options=choices(x,b)
            check(bool(options) and pack(options[0],x,b)==msg,'recompression')
        return x,b,h

    triples={}
    seeds={}
    failures=Counter()
    branches=Counter()
    for x,b in product(range(256),repeat=2):
        options=choices(x,b)
        for h in options:
            msg=pack(h,x,b)
            assert msg not in triples
            triples[msg]=(x,b,h)
            if h==options[0]:
                assert msg not in seeds
                seeds[msg]=(x,b,h)
                branches[(len(mode[h][0]),msg[len(h)])]+=1
    for j in range(1<<(2*a-1)):
        z=bits(j,2*a-1)
        for canonical,expected in [(False,triples),(True,seeds)]:
            try: decoded=unpack(z,canonical)
            except ValueError as e:
                assert z not in expected
                if canonical: failures[str(e)]+=1
            else:
                assert expected.get(z)==decoded
    for z in ['', '0'*14,'1'*16,'0'*14+'a']:
        try: unpack(z)
        except ValueError as e: assert str(e)=='format'
        else: raise AssertionError('invalid format')
    assert len(seeds)+sum(failures.values())==32768
    assert failures['root index'] and failures['first dependence'] and failures['recompression']
    print(name,'tested 65536 seeds, 32768 packets in each of two parsing modes')
    print('triples',len(triples),'adaptive failures',len(seeds),'collision count 0')
    print('adaptive (D, branch) histogram',dict(sorted(branches.items())))
    print('nonimage packets',sum(failures.values()),'rejections',dict(sorted(failures.items())))
    print('extra malformed length or alphabet rejections 4')
    if name=='affine':
        assert set(branches)=={(3,'0'),(3,'1'),(4,'0'),(4,'1')}
        assert failures['rank'] and failures['padding'] and failures['equations']

# The first mode has the same binary witnesses as Short-Seeds with a different
# irreducible polynomial. The second is inhomogeneous and has two packet sizes
# before padding, including a nonempty padding branch.
run('two-row',{bits(i,2):(system(v,2),0) for i,v in enumerate([(5,11),(10,15),(4,2),(7,8)])})
run('affine',{'0':(system([1,2,4],1),1),
              '10':(system([1,2,4,8],1),1),
              '11':(system([1,3,5,9],1),15)})
print('PASS complete seed and packet enumeration for both modes')
