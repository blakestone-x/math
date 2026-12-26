#!/usr/bin/env python3
"""Create the exact CCTData.lean proof data. This generator is not trusted:
the independent Lean kernel proof checks its output row certificates."""
from pathlib import Path
import hashlib, sys
E=[[0,0,0,0,0,0,0,0,0,0,0,0,0,0],[0,0,0,2,2,0,3,2,2,1,3,2,1,0],[0,0,1,1,1,3,0,3,2,3,2,0,2,2],[0,0,1,3,3,3,2,1,1,2,0,1,3,2],[0,0,3,0,2,1,2,3,0,0,1,2,2,2],[0,1,2,3,2,2,3,1,0,3,2,0,1,0],[0,1,3,1,0,2,2,3,3,2,3,1,0,1],[0,2,0,0,2,1,1,1,2,3,3,3,0,2],[0,2,0,3,1,2,0,2,3,1,1,1,3,3],[0,2,1,2,0,0,2,2,0,0,2,3,3,1],[0,2,2,0,1,3,2,0,2,1,0,3,2,0],[0,2,3,2,3,0,1,3,1,2,1,0,1,3],[0,3,2,1,0,1,0,1,0,2,3,2,2,3],[0,3,2,2,3,2,0,0,2,0,1,2,0,1]]
d=14;n=196;p=101;P=2000000
K=[[ (d*(i==j)+[1,0,-1,0][(E[j//d][i%d]-E[j//d][j%d]+E[i//d][j%d]-E[i//d][i%d])%4])%p for j in range(n)] for i in range(n)]
M=[r+[int(i==j) for j in range(n)] for i,r in enumerate(K)]
for j in range(n):
    k=next(k for k in range(j,n) if M[k][j])
    M[j],M[k]=M[k],M[j]
    z=pow(M[j][j],-1,p)
    M[j]=[x*z%p for x in M[j]]
    for k in range(n):
        if k!=j and M[k][j]:
            z=M[k][j]
            M[k]=[(x-z*y)%p for x,y in zip(M[k],M[j])]
B=[r[n:] for r in M]
S=[[sum(x*y for x,y in zip(r,bc)) for bc in zip(*B)] for r in K]
assert all(S[i][j]%101==int(i==j) for i in range(n) for j in range(n))
def pack(r):
    x=0
    for v in reversed(r): x=x*P+v
    return str(x)
def tree(a,l=0,r=n):
    if r-l==1:return a[l]
    m=(l+r)//2
    return f"(if i.val < {m} then {tree(a,l,m)} else {tree(a,m,r)})"
s="import Mathlib\nset_option maxRecDepth 10000\nset_option maxHeartbeats 20000000\nset_option linter.unusedVariables false\nopen BigOperators Matrix\nnamespace CCTExact\ndef base : ℕ := 2000000\ndef n : ℕ := 196\ndef expRow (i : ℕ) : ℕ := (if i < 7 then (if i < 3 then (if i < 1 then 0 else (if i < 2 then 28750464 else 170839376)) else (if i < 5 then (if i < 4 then 189362128 else 177268272) else (if i < 6 then 19692260 else 75229300))) else (if i < 10 then (if i < 8 then 150885896 else (if i < 9 then 257395144 else 132161688)) else (if i < 12 then (if i < 11 then 46542120 else 219796408) else (if i < 13 then 246957164 else 76680108))))\ndef exps (i j : ℕ) : ℕ := expRow i / 4^j % 4\ndef entry (i j : Fin 196) : ℤ :=\n  (if i=j then 14 else 0) +\n  (#[1,0,-1,0] : Array ℤ).getD\n    ((exps (j.val/14) (i.val%14)+8-exps (j.val/14) (j.val%14)+exps (i.val/14) (j.val%14)-exps (i.val/14) (i.val%14))%4) 0\ndef raw (i j : Fin 196) : ℕ := (entry i j % 101).toNat\ndef Bpack (i : Fin 196) : ℕ := BPACK_PLACEHOLDER\ndef Spack (i : Fin 196) : ℕ := SPACK_PLACEHOLDER\ndef digit (v : ℕ) (j : Fin 196) : ℕ := v/base^j.val%base\ndef B (i j : Fin 196) : ℕ := digit (Bpack i) j\ndef S (i j : Fin 196) : ℕ := digit (Spack i) j\ndef rowCheck (i : Fin 196) : Prop :=\n  (∑ k : Fin 196, raw i k * Bpack k)=Spack i\ndef boundsCheck (i : Fin 196) : Prop := ∀ j : Fin 196, B i j < 101\ndef modCheck (i : Fin 196) : Prop := ∀ j : Fin 196, S i j % 101 = if i=j then 1 else 0\ndef packedBoundCheck (i : Fin 196) : Prop := Bpack i < base^196 ∧ Spack i < base^196\ninstance (i : Fin 196) : Decidable (rowCheck i) := inferInstanceAs (Decidable (_ = _))\ninstance (i : Fin 196) : Decidable (boundsCheck i) := inferInstanceAs (Decidable (∀ _, _ < _))\ninstance (i : Fin 196) : Decidable (modCheck i) := inferInstanceAs (Decidable (∀ _, _ = _))\ninstance (i : Fin 196) : Decidable (packedBoundCheck i) := inferInstanceAs (Decidable (_ ∧ _))\nend CCTExact\n"
s=s.replace("BPACK_PLACEHOLDER",tree(list(map(pack,B)))).replace("SPACK_PLACEHOLDER",tree(list(map(pack,S))))
b=s.encode()
assert hashlib.sha256(b).hexdigest()=='6804475d28736e0c2affb8a328f977c8aba3b7881fe81eacd231577a52dc38ee'
assert len(b)==495882
Path(sys.argv[1] if len(sys.argv)>1 else 'CCTData.lean').write_bytes(b)
