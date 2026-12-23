#!/usr/bin/env python3
"""Deterministic integer generator. All generated statements subsequently kernel checked.
No outputs constitute theorem evidence without actual Lean compilation.
"""
from pathlib import Path
from functools import lru_cache
import re, json
S=Path('../riis-src');D=Path('numeric-lower');D.mkdir(exist_ok=True)
cap=429; NUS=2**160
@lru_cache(None)
def w(c): return 16**sum(c)*15**(cap-c[0])
@lru_cache(None)
def band(c): return (16**sum(c)//15**c[0]).bit_length()-1
@lru_cache(None)
def nub(c):
    o=max(c[1],4);z=max(c[0],1,16-o);n=z+o;de=16**n
    return (NUS*n*15**z+de-1)//de if de<2**56*15**z else 0
@lru_cache(None)
def upper(s):
    z,o,l,_=s
    zo=16*(w((min(z,l),0))-15**cap)
    oo=16*15**(cap-1)*(16**min(o,l)-1)
    mo=min(o,max(l-1,0));mz=min(z,l-mo)
    mi=2*w((mz,mo)) if z>0 and o>0 and l>=2 else 0
    return max(zo,oo,mi)
def lower(s):return sum(w(c) for c in set(s[3]))
def desc(c):
    z,o=c;n=z+o
    if z==0 or o==0:
        yield tuple((a,0) if o==0 else (0,a) for a in range(n,0,-1)),(0,0,0,());return
    yield (c,), (z//2,o//2,n//2,())
    for dz in range(1,z//2+1):
        for dy in range(1,o//2+1):
            d=dz+dy;k=n//d;rz=z-k*dz;ry=o-k*dy
            if 2*d<n and 0<=rz<=dz and 0<=ry<=dy and rz+ry==n%d:
                B=tuple((z-i*dz,o-i*dy) for i in range(k));s=(min(dz,dz+rz-1),min(dy,dy+ry-1),d-1,((rz,ry),) if rz+ry else ())
                yield B,s
@lru_cache(None)
def rows_for(c):
    R=[];q=nub((c[0]+1,c[1]+1))
    for B,s in desc(c):
        lo=sum(w(t) for t in B)+lower(s);hi=sum(w(t) for t in B)+upper(s)
        if lo<=hi:
            r=(2*q*hi+NUS-1)//NUS;R.append((lo-r,hi+r,c,B,s))
    return tuple(R)
def tops(b):
    return [(z,o) for z in range(430) for o in range(14) if z+o and band((z,o))==b and nub((z+1,o+1))>0]
def allrows(b):return [r for c in tops(b) for r in rows_for(c)]
def C(c):return f'({c[0]},{c[1]})'
def L(it):return '['+','.join(it)+']'
def RL(r):
    lo,hi,c,B,s=r;z,o,l,req=s
    return f'⟨({lo}:Int),({hi}:Int),⟨{C(c)},⟨{L(map(C,B))},⟨{z},{o},{l},{L(map(C,req))}⟩⟩⟩⟩'
def parse_rows(b):
    f=S/f'RiisRootStdBandData{b}.lean'
    s=f.read_text(); found=[]
    for m in re.finditer(r'^def r(\d+) : Row := (.*)$',s,re.M):
        i=int(m[1]);assert i==len(found)
        found.append(m[2])
    return found
for b in range(6,12):
    old=parse_rows(b);new=[RL(r) for r in allrows(b)]
    assert old==new,(b,len(old),len(new),next(((i,a[-160:],c[-160:]) for i,(a,c) in enumerate(zip(old,new)) if a!=c),None))
    print('EXACT old band rows match',b,len(old))
for b in range(6):
    ts=tops(b);R=allrows(b);ns=f'RiisRootStdBandData{b}';out=['import RiisRootStdFastBandFormal','open RiisRootStd',f'namespace {ns}','set_option maxHeartbeats 20000000','set_option maxRecDepth 100000']
    out.extend(f'def r{i} : Row := {RL(r)}' for i,r in enumerate(R))
    out.extend([f'def tops : List Comp := {L(map(C,ts))}',f'theorem tops_eq : tops=fastEligibleBand {b} := by decide +kernel'])
    gs=[];i=0
    for k,c in enumerate(ts):
        n=len(rows_for(c));g=f'group{k}';gs.append(g)
        out.extend([f'def {g} : List Row := {L(f"r{t}" for t in range(i,i+n))}',f'theorem groupEq{k} : {g}=topRows {C(c)} := by decide +kernel']);i+=n
    out += [f'def rows : List (Row) := '+('++'.join(gs+['[]'])),'theorem rows_eq : rows=fastRawBandRows '+str(b)+' := by','  rw [fastRawBandRows,←tops_eq]','  simp only [rows,tops,List.flatMap_cons,List.flatMap_nil,List.append_assoc'+''.join(',←groupEq'+str(k) for k in range(len(gs)))+']',f'theorem coverage : ∀ r∈rawBandRows {b},r∈rows := by intro r hr;rw [rows_eq];exact fastRawBand_coverage _ _ hr','#print axioms tops_eq','#print axioms coverage',f'end {ns}']
    (D/f'{ns}.lean').write_text('\n'.join(out)+'\n')
    print('GENERATED band',b,len(ts),'tops',len(R),'rows')
# Actual proof coverage for all 12 low windows. Smaller windows use exact local chunks, not a monolithic numerical reduction.
for j in range(12):
    B=list(range(max(j-6,0),j+1));rows=sorted([(b,i,r) for b in B for i,r in enumerate(allrows(b))],key=lambda t:t[2][0]);N=len(rows)
    def rr(t):return f'RiisRootStdBandData{t[0]}.r{t[1]}'
    def tags(R):return L(f'({b},{i})' for b,i,r in R)
    def refs(R):return L(rr(t) for t in R)
    name=f'RiisRootStdWindowLowerData{j}';ns=name
    # literal chunks of consecutive sorted rows, exact decoded equality checked by rfl.
    chunks=[rows[i:i+16] for i in range(0,N,16)]
    out=[f'import RiisRootStdBandData{b}' for b in B]+['import RiisRootStdLocalRowGuardsFormal','import RiisRootStdTagMaskFormal','open RiisRootStd',f'namespace {ns}','set_option maxHeartbeats 20000000','set_option maxRecDepth 100000']
    out += ['def data (b:Nat) : List Row := '+' '.join(f'if b={b} then RiisRootStdBandData{b}.rows else' for b in B)+' []']
    for k,chunk in enumerate(chunks):
        out += [f'def tags{k} : List Tag := {tags(chunk)}',f'def rows{k} : List Row := {refs(chunk)}',f'theorem decode{k} : rows{k}=decoded data tags{k} := by rfl']
    out += ['def tags : List Tag := '+'++'.join([f'tags{k}' for k in range(len(chunks))]+['[]']),'def rows : List Row := '+'++'.join([f'rows{k}' for k in range(len(chunks))]+['[]']),'theorem rows_decode : rows=decoded data tags := by','  simp only [rows,tags,decoded_append,decoded_nil'+''.join(f',decode{k}' for k in range(len(chunks)))+']',f'theorem coversData : ∀ b∈windowIndices {j},∀ r∈rawBandRows b,r∈data b := by','  intro b hb r hr','  have H: b≥'+str(B[0])+' ∧ b≤'+str(B[-1])+' := by simpa [windowIndices,List.mem_range\'] using hb','  have Hlo:=H.1;have Hhi:=H.2','  interval_cases b <;> first '+ ' | '.join(f'| simpa [data] using RiisRootStdBandData{b}.coverage r hr' for b in B)]
    # interval_cases is Mathlib tactic unavailable Std! use explicit omega enumeration.
    out=out[:-3]+['  have H : '+ ' ∨ '.join(f'b={b}' for b in B)+' := by','    simp only [windowIndices,List.mem_range\'] at hb','    omega','  rcases H with '+ '|'.join(['rfl']*len(B)) if len(B)>1 else '  subst b']
    # Fix singleton case subst b based on H. multiple branches exact coverage.
    if len(B)>1:out += [f'  · simpa [data] using RiisRootStdBandData{b}.coverage r hr' for b in B]
    else:out += [f'  simpa [data] using RiisRootStdBandData{B[0]}.coverage r hr']
    out += [f'theorem tags_cover : tagCover {j} data tags=true := by decide +kernel','theorem rows_ordered : adjacentOrdered rows=true := by decide +kernel','theorem rows_cap : rowCaps rows=true := by decide +kernel','#print axioms coversData','#print axioms tags_cover','#print axioms rows_decode',f'end {ns}']
    (D/f'{name}.lean').write_text('\n'.join(out)+'\n')
    # Chunk proof plan: each position prefix uses a local tail up through maximum possible overlapping successor.
    # split by up to 8 rows for low windows; exact truncation sentinel.
    chunks2=[(start,min(8,N-start)) for start in range(0,N,8)]
    tailname=f'RiisRootStdLowerTails{j}';out=[f'import {name}','open RiisRootStd '+ns,f'namespace {ns}','set_option maxRecDepth 100000']
    # Full suffix literal definitions. These are untrusted proposals until exact rfl.
    for k,(start,cnt) in enumerate(chunks2):
        out += [f'def tail{k} : List Row := {refs(rows[start:])}']
    out += [f'def tail{len(chunks2)} : List Row := []','theorem tailZero : rows=tail0 := by rfl'] if chunks2 else ['def tail0 : List Row := []','theorem tailZero : rows=tail0 := by rfl']
    for k,(start,cnt) in enumerate(chunks2):out += [f'theorem tailDrop{k} : tail{k}.drop {cnt}=tail{k+1} := by rfl']
    out += [f'end {ns}'];(D/f'{tailname}.lean').write_text('\n'.join(out)+'\n')
    modules=[]
    for k,(start,cnt) in enumerate(chunks2):
        # find first row whose lower exceeds each prefix upper.
        u=max(t[2][1] for t in rows[start:start+cnt]);end=start+cnt
        while end<N and rows[end][2][0]<=u:end+=1
        local=rows[start:end];mod=f'RiisRootStdLowerCheck{j}C{k}';modules.append(mod)
        out=[f'import {tailname}','import RiisRootStdLocalPrefixFormal','import RiisRootStdReducibleRootFormal',f'open RiisRootStd {ns}',f'namespace {ns}','set_option maxHeartbeats 20000000','set_option maxRecDepth 100000',f'def localRows{k} : List Row := {refs(local)}']
        if end<N:
            sentinel=rr(rows[end]);rest=refs(rows[end+1:]);out += [f'theorem localEq{k} : tail{k}=localRows{k}++{sentinel}::{rest} := by rfl',f'theorem localCut{k} : prefixCheck {j} {cnt} tail{k}=prefixCheck {j} {cnt} localRows{k} := by',f'  rw [localEq{k}]','  apply prefixCheck_cut','  · decide +kernel',f'  · have E:(localRows{k}.take {cnt}).all (fun a=>decide (a.upper<{sentinel}.lower))=true:=by decide +kernel','    intro a ha','    exact of_decide_eq_true (List.all_eq_true.mp E a ha)']
        else:out += [f'theorem localCut{k} : prefixCheck {j} {cnt} tail{k}=prefixCheck {j} {cnt} localRows{k} := by rfl']
        out += [f'theorem localCheck{k} : prefixCheck {j} {cnt} tail{k}=true := by rw [localCut{k},←prefixCheckScan_eq];decide +kernel',f'#print axioms localCheck{k}',f'end {ns}'];(D/f'{mod}.lean').write_text('\n'.join(out)+'\n')
    namecheck=f'RiisRootStdLowerWindowCheck{j}';out=[f'import {m}' for m in modules] or [f'import {tailname}'];out+= [f'open RiisRootStd {ns}',f'namespace {ns}','set_option maxHeartbeats 20000000','set_option maxRecDepth 100000',f'theorem tailCheck{len(chunks2)}:pairCheck {j} ((sweptPairs tail{len(chunks2)}).filter (essential {j}))=true:=by rfl']
    for k,(start,cnt) in reversed(list(enumerate(chunks2))):out += [f'theorem tailCheck{k}:pairCheck {j} ((sweptPairs tail{k}).filter (essential {j}))=true:=by',f'  apply essential_prefix_chain {j} {cnt} tail{k} localCheck{k}',f'  rw [tailDrop{k}]',f'  exact tailCheck{k+1}']
    out += [f'theorem pairSweep:pairCheck {j} ((sweptPairs rows).filter (essential {j}))=true:=by rw [tailZero];exact tailCheck0','#print axioms pairSweep',f'end {ns}'];(D/f'{namecheck}.lean').write_text('\n'.join(out)+'\n')
    out=['import RiisRootStdBridgeCSplitFormal',f'import {namecheck}',f'namespace RiisRootStdActualWindow','open '+ns,f'theorem windowCheck{j} : RiisRootWindowActual.windowCheck {j}=true := RiisRootStdBridge.actual_window_of_std_tagged {j} data tags rows coversData tags_cover rows_decode rows_ordered rows_cap pairSweep',f'#print axioms windowCheck{j}','end RiisRootStdActualWindow'];(D/f'RiisRootStdActualWindow{j}.lean').write_text('\n'.join(out)+'\n')
    print('GENERATED window',j,'rows',N,'prefix chunks',len(chunks2))
