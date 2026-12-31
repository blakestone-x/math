#!/usr/bin/env python3
"""Deterministic canonical-row conversion from original immutable LP JSON.
No optimization or numerical solver. Each sparse rational vector is scaled
to its own common positive integer denominator. Lean checks all resulting
inequalities against independently defined canonical integer rows."""
from pathlib import Path
import itertools, math, json, sys
W=[(0,)+s for s in itertools.product(range(2),repeat=7)]
J=[s for s in W if s.count(0)==4]
def mask(w): return sum(b<<(7-i) for i,b in enumerate(w))
def canonical_rows(j,minimum):
    rows=list(range(7)); counts=[0,0]
    for i,r in enumerate(j):
        if counts[r]>=counts[1-r]: rows.append(15+i)
        counts[r]+=1
    return rows+list(range(7,15))+[23,24]+([25] if minimum else [])
def convert(j,y,minimum):
    rows=canonical_rows(j,minimum)
    assert all(0<=e<len(rows) and nu>=0 and de>0 for e,nu,de in y)
    assert len({e for e,_,_ in y})==len(y)
    den=math.lcm(*(e[2] for e in y))
    return den,[(rows[e],nu*(den//de)) for e,nu,de in y]
def row(i,minimum):
    if i<7:return f'Sum.inl (Sum.inl {i})'
    if i<15:return f'Sum.inl (Sum.inr (Sum.inl {i-7}))'
    if i<23:return f'Sum.inl (Sum.inr (Sum.inr {i-15}))'
    b='false' if i==23 else 'true'
    if not minimum:return f'Sum.inr {b}'
    if i<25:return f'Sum.inr (Sum.inl {b})'
    return 'Sum.inr (Sum.inr ())'
def encode(c,minimum):
    den,ent=c
    return '⟨'+str(den)+', ['+', '.join('('+row(i,minimum)+', '+str(v)+')' for i,v in ent)+']⟩'
check='--check' in sys.argv
for minimum in (False,True):
    mode='Min' if minimum else 'Make'
    source='minload-certificates.json' if minimum else 'makespan-certificates.json'
    d=json.loads(Path(source).read_text())
    assert len(W)==128 and len(J)==35 and len(d)==4480 and all(len(b)==2 for b in d)
    ty='MinloadRow' if minimum else 'MakespanRow'
    for jidx,j in enumerate(J):
        name=f'Arslan{mode}{jidx:02d}'
        data=[convert(j,y,minimum) for b in d[jidx*128:(jidx+1)*128] for y in b]
        assert len(data)==256
        s=f'''import ArslanCert
open ArslanDualRows
namespace ArslanCert
def data{mode}{jidx:02d} : List (Cert {ty}) := [\n  '''+',\n  '.join(encode(c,minimum) for c in data)+f''']
set_option maxRecDepth 30000 in
set_option maxHeartbeats 0 in
theorem checked{mode}{jidx:02d} : ∀ (i:Fin 128) (p:Bool), Check{mode} (word i.val) (word {mask(j)}) p (getCert data{mode}{jidx:02d} i p) := by decide
#print axioms checked{mode}{jidx:02d}
end ArslanCert
'''
        p=Path(name+'.lean')
        if check: assert p.read_text()==s,p
        else: p.write_text(s)
print("PASS deterministic original JSON -> 70 Lean modules, 17920 certificate vectors")
