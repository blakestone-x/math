import H95Machine
namespace TarziCameron
def zigDecode (n:ℕ):ℤ := if n%2=0 then ((n/2:ℕ):ℤ) else -((n/2+1:ℕ):ℤ)
def zigEncode (x:ℤ):ℕ := if 0≤x then 2*x.natAbs else 2*x.natAbs-1
theorem zigDecode_encode (x:ℤ) : zigDecode (zigEncode x)=x := by
  unfold zigDecode zigEncode
  by_cases h:0≤x
  · simp only [h,if_true]
    split <;> omega
  · simp only [h,if_false]
    split <;> omega
theorem zigEncode_decode (n:ℕ) : zigEncode (zigDecode n)=n := by
  unfold zigDecode zigEncode
  by_cases h:n%2=0
  · simp only [h,if_true]
    split <;> omega
  · simp only [h,if_false]
    split <;> omega
theorem zigDecode_injective : Function.Injective zigDecode := by
  intro a b h
  rw [←zigEncode_decode a,←zigEncode_decode b,h]
def zigDistance (a b:ℕ):ℕ :=
  if a%2=b%2 then (a/2-b/2)+(b/2-a/2) else a/2+b/2+1
theorem zigDistance_correct (a b:ℕ) :
    zigDistance a b=(zigDecode a-zigDecode b).natAbs := by
  unfold zigDistance zigDecode
  by_cases ha:a%2=0 <;> by_cases hb:b%2=0
  · simp [ha,hb]; omega
  · simp [ha,hb,Ne.symm hb]; omega
  · simp [ha,hb]; omega
  · have he:a%2=b%2:=by omega
    simp [hb,he];omega
theorem prim_zigDistance : Primrec₂ zigDistance := by
  have ha:Primrec (fun p:ℕ×ℕ=>p.1/2):=Primrec.nat_div.comp Primrec.fst (Primrec.const 2)
  have hb:Primrec (fun p:ℕ×ℕ=>p.2/2):=Primrec.nat_div.comp Primrec.snd (Primrec.const 2)
  have hma:Primrec (fun p:ℕ×ℕ=>p.1%2):=Primrec.nat_mod.comp Primrec.fst (Primrec.const 2)
  have hmb:Primrec (fun p:ℕ×ℕ=>p.2%2):=Primrec.nat_mod.comp Primrec.snd (Primrec.const 2)
  exact (Primrec.ite (Primrec.eq.comp hma hmb)
    (Primrec.nat_add.comp (Primrec.nat_sub.comp ha hb) (Primrec.nat_sub.comp hb ha))
    (Primrec.succ.comp (Primrec.nat_add.comp ha hb))).to₂
def codedEdge (w:ℕ→Bool) (a b:ℕ):Bool := if a=b then false else w (zigDistance a b)
theorem codedEdge_correct (w:ℕ→Bool) (a b:ℕ) :
    codedEdge w a b=true ↔ Edge w (zigDecode a) (zigDecode b) := by
  unfold codedEdge Edge
  rw [zigDistance_correct]
  by_cases h:a=b
  · subst b; simp
  · have hn:zigDecode a≠zigDecode b:=fun H=>h (zigDecode_injective H)
    simp [h,hn]
theorem prim_codedEdge {w:ℕ→Bool} (hw:Primrec w) : Primrec₂ (codedEdge w) :=
  (Primrec.ite (Primrec.eq.comp Primrec.fst Primrec.snd) (Primrec.const false)
    (hw.comp₂ prim_zigDistance)).to₂
theorem machine_codedEdge_primrec (c:Nat.Partrec.Code) : Primrec₂ (codedEdge (machineWord c)) :=
  prim_codedEdge (machineWord_primrec c)
theorem diagonal_coded_realization (f:ℕ→ℕ→ℕ)
    (c:Nat.Partrec.Code) (hc:∀ n,diagonal f (n+1)∈Nat.Partrec.Code.eval c n) :
    Primrec₂ (codedEdge (machineWord c))∧ Extension (machineWord c)∧
    ∀ e s,e<s→∀ z:ℤ,Witness (machineWord c) (positiveInterval s) ∅ z→f e s<zigEncode z := by
  obtain ⟨hpr,hExt,hbound⟩:=diagonal_machine_realization f c hc
  refine ⟨prim_codedEdge hpr,hExt,?_⟩
  intro e s he z hz
  have h:=hbound e s he z hz
  unfold zigEncode
  split <;> omega
end TarziCameron

#print axioms TarziCameron.zigDecode
#print axioms TarziCameron.zigEncode
#print axioms TarziCameron.zigDecode_encode
#print axioms TarziCameron.zigEncode_decode
#print axioms TarziCameron.zigDecode_injective
#print axioms TarziCameron.zigDistance
#print axioms TarziCameron.zigDistance_correct
#print axioms TarziCameron.prim_zigDistance
#print axioms TarziCameron.codedEdge
#print axioms TarziCameron.codedEdge_correct
#print axioms TarziCameron.prim_codedEdge
#print axioms TarziCameron.machine_codedEdge_primrec
#print axioms TarziCameron.diagonal_coded_realization
