"""Independent scalar first-dependence codec for the R2 closure fixtures.

Uses the actual fixture factory, analysis and bubble serializer. Does not load
join.py, second/referee_seed_check.py or short/seed.py. All integer masks are
little-endian polynomials, with beta in dual coordinates. No field order table.
"""
from collections import Counter
from functools import reduce
from hashlib import shake_256
from operator import xor
from pathlib import Path
import sys

if not __debug__:
    raise SystemExit("Assertions must be enabled")
sys.dont_write_bytecode = True
base = Path(__file__).resolve().parent
closure = (Path(sys.argv[1]) if len(sys.argv)>1 else base.parent/'r2'/'Moonshot-Research'/'edits'/'closure')
sys.path.insert(0,str(closure))
from test_closure import dependence, large
from extract import analyse
from witness_codec import encode, decode

r=1024
def mask(k): return (1<<k)-1
def parity(v): return v.bit_count()&1
def encode_nat(x,k):
    assert 0<=x<=mask(k)
    return format(x,f'0{k}b') if k else ''
def mul(x,y):
    if y.bit_count()>x.bit_count(): x,y=y,x
    ans=0
    while y:
        low=y&-y
        ans^=x<<(low.bit_length()-1)
        y-=low
    return ans
def eval_poly(coeffs,x):
    v=0
    for c in reversed(coeffs): v=mul(v,x)^c
    return v
def coeffs(f):
    return [(f>>i)&1 for i in range(f.bit_length())]
def high_pivots(rows):
    # Identify a coordinate set injecting the span. Input rows both as integers
    # and as finite sets of grams. The same echelon reduction works on either.
    basis={}
    for y in rows:
        while y:
            p=(y.bit_length()-1 if isinstance(y,int) else max(y))
            if p not in basis:
                basis[p]=y
                break
            y=y^basis[p]
    return basis
def expand(rows,x,a):
    for f in rows:
        poly=eval_poly(coeffs(f),x)
        assert poly.bit_length()+r-1<=a
        for j in range(r): yield poly<<j
def prefix(rows,x,a):
    # Eliminate actual scalar coordinates, tracking the first dependent mask.
    basis={}
    for i,u in enumerate(expand(rows,x,a)):
        rel=1<<i
        while u:
            j=u.bit_length()-1
            if j not in basis:
                basis[j]=(u,rel)
                break
            z,comb=basis[j]
            u^=z
            rel^=comb
        if not u:
            assert len(basis)==i and rel.bit_length()==i+1
            return {k:e[0] for k,e in basis.items()},rel
    return {k:e[0] for k,e in basis.items()},0
def formal_relation(rows,rel,p):
    # Q(X) = sum_i c_i(z) P_i(X) over the polynomial basis.
    cs=[(rel>>(r*i)) & mask(r) for i in range(len(rows))]
    assert rel and rel.bit_length()<=len(rows)*r
    out=[reduce(xor,(c for c,f in zip(cs,rows) if f>>j&1),0) for j in range(p)]
    assert any(out)
    return out
def roots_low(Q):
    # The integrated inputs only use small alpha or the full rank point z^r.
    # For a small root, every preceding field element is also covered.
    assert r+3*(len(Q)-1)<8192
    return [y for y in range(16) if eval_poly(Q,y)==0]
def solve(basis,b):
    for j,row in sorted(basis.items()):
        assert row.bit_length()==j+1
        if parity(row&b): b^=1<<j
    return b
def read_free(basis,a,tail):
    assert len(tail)==a-len(basis)
    arr=['0']*a
    it=iter(tail)
    for j in range(a):
        if j not in basis: arr[j]=next(it)
    return solve(basis,int(''.join(reversed(arr)),2))
def write_free(basis,a,b):
    return ''.join(v for j,v in enumerate(encode_nat(b,a)[::-1]) if j not in basis)

def reconstruct(P,bubbles):
    # Recompute row supports from the actual recovered paths without extract.rule.
    width=2*P.t
    assert len(bubbles)%width==0
    rows=[]
    for off in range(0,len(bubbles),width):
        edges=[]
        for b in bubbles[off:off+width]:
            for path in (b.A+b.U+b.B,b.A+b.V+b.B):
                edges.extend(path[j:j+P.L] for j in range(len(path)-P.L+1))
        assert len(set(edges))==len(edges)
        rows.append(frozenset(edges))
    return rows
def count_components(rows):
    # Connectivity in the unoriented gram support, independent of bubble labels.
    nbr={}
    for row in rows:
        for w in row:
            u,v=w[:-1],w[1:]
            nbr.setdefault(u,set()).add(v)
            nbr.setdefault(v,set()).add(u)
    count=0
    while nbr:
        todo=[next(iter(nbr))]
        while todo: todo.extend(nbr.pop(todo.pop(),()))
        count+=1
    return count

def check(data,seed,small,label,counts):
    P,x,rules=data
    g=(P.h-1).bit_length()
    K=(P.h+g-1)//g if small else P.h
    basis=high_pivots(row.row for row in rules)
    p=len(basis)+3
    coords={w:(1<<(i+1))|(3<<(p-2)) for i,w in enumerate(sorted(basis))}
    def project(row):return reduce(xor,(coords.get(w,0) for w in row),0)
    all_rows=sorted({project(g.row) for g in rules})
    assert len(high_pivots(all_rows))==len(basis)
    B=r*p
    ell=(B-1).bit_length()
    d=(p-1).bit_length()
    a=1<<(B+ell+d-1).bit_length()
    assert a>=B+ell+d
    def unpack(packet):
        assert len(packet)==2*a-1
        pos=0
        def take(k):
            nonlocal pos
            assert 0<=k<=len(packet)-pos
            pos+=k
            return packet[pos-k:pos]
        def number(k):return int(take(k) or '0',2)
        R=number(P.w)
        assert 1<=R<=p
        D=r*R
        m=number(32)
        payload=take(m)
        assert '1' not in take(D-2-pos)
        rows=reconstruct(P,decode(P,x,payload))
        assert len(rows)==R
        fs=[project(row) for row in rows]
        assert len(high_pivots(fs))==R
        dep=number(1)
        if dep:
            s=number(ell)
            assert s<D
            relation=(1<<s)|number(s)
            Q=formal_relation(fs,relation,p)
            order=number(d)
            roots=roots_low(Q)
            assert order<len(roots)
            alpha=roots[order]
        else:
            s,relation,alpha=D,0,number(a)
        piv,cert=prefix(fs,alpha,a)
        assert len(piv)==s and cert==relation
        beta=read_free(piv,a,take(a-s))
        assert '1' not in packet[pos:]
        assert all(not parity(u&beta) for u in expand(fs,alpha,a))
        return alpha,beta,rows
    def test(alpha,beta):
        # This is the actual hash column on projected coordinates.
        cache={0:0}
        def column(w):
            v=coords.get(w,0)
            if v not in cache:
                cache[v]=sum(parity(beta&z)<<j for j,z in enumerate(expand([v],alpha,a)))
            return cache[v]
        seen,strict,order,ones,odd,w=analyse(P,x,rules,column,K)
        # Compute least closure in parallel rounds and test odd dependency.
        live=[i for i,g in enumerate(rules) if reduce(xor,map(column,g.row),0)==0]
        state={x[i:i+P.L] for i in range(len(x)-P.L+1)}
        while True:
            ids={i for i in live if rules[i].neg<=state}
            extended=state.union(*(rules[i].pos for i in ids))
            if extended==state:break
            state=extended
        assert (seen,set(order))==(state,ids)
        if not w:
            assert not odd and all(len(ones & rules[i].row) % 2 for i in ids)
            return None
        assert odd<=ids and len(odd)%2 and not reduce(xor,(rules[i].row for i in odd))
        bubbles=[b for i in w.indices for b in rules[i].bubbles]
        code,_=encode(P,x,bubbles)
        rows=reconstruct(P,bubbles)
        assert rows==[rules[i].row for i in w.indices]
        fs=[project(row) for row in rows]
        R=len(rows)
        D=r*R
        assert len(high_pivots(fs))==R and 2<=R<=1+6*P.t*K
        assert count_components(rows)==w.components<=(2*P.t-1)*R+(R>K)
        assert all(not parity(beta&u) for u in expand(fs,alpha,a))
        piv,rel=prefix(fs,alpha,a)
        s=len(piv)
        header=encode_nat(R,P.w)+encode_nat(len(code),32)+code
        assert len(header)<=D-2
        msg=header.ljust(D-2,'0')
        if rel:
            Q=formal_relation(fs,rel,p)
            assert eval_poly(Q,alpha)==0
            idx=roots_low(Q).index(alpha)
            msg+='1'+encode_nat(s,ell)+encode_nat(rel^(1<<s),s)+encode_nat(idx,d)
        else:
            assert s==D
            idx=-1
            msg+='0'+encode_nat(alpha,a)
        msg+=write_free(piv,a,beta)
        assert len(msg)==(a+D+ell+d-1 if rel else 2*a-1)
        packet=msg.ljust(2*a-1,'0')
        assert unpack(packet)==(alpha,beta,rows)
        return R,s,idx,packet
    random=int.from_bytes(shake_256(f'{seed}-{label}'.encode()).digest(a//8),'little')
    assert test(1<<r,random) is None
    groups=[]
    packets=set()
    for alpha in (0,1,2,3,5,9,15,1<<r):
        beta=solve(high_pivots(expand(all_rows,alpha,a)),random)
        assert beta and (not alpha or beta!=random)
        R,s,idx,packet=test(alpha,beta)
        assert packet not in packets
        packets.add(packet)
        assert R==(3 if label=='dep' else K+1)
        if alpha in (0,1,1<<r):
            assert s=={0:0,1:r,1<<r:r*R}[alpha]
        else:
            assert s%r and 0<=idx<p
        groups.append(f'{s}/{idx}')
        counts['round trips']+=1
        counts['non-block first dependence']+=int(bool(s%r))
        counts['nonzero root index']+=int(idx>0)
        counts['full rank']+=int(idx<0)
    counts['ordinary acceptance']+=1
    print(f'{label:5} seed={seed} K={K:2} R={R:2} a={a:5}  '+', '.join(groups))

def main():
    counts=Counter()
    print('Scalar first dependence s/root-index at alpha=0,1,z,z+1,z^2+1,z^3+1,z^3+z^2+z+1,z^1024. Index -1 means full rank.')
    for seed in [71,101,281]:
        for data,label in [(dependence(seed),'dep'),(large(seed),'large'),(large(seed,True),'both')]:
            for small in [False,True]: check(data,seed,small,label,counts)
    print(dict(counts))
    assert counts['round trips']==144 and counts['non-block first dependence']==90
    print('PASS finite integrated fixture checks')
if __name__=='__main__': main()
