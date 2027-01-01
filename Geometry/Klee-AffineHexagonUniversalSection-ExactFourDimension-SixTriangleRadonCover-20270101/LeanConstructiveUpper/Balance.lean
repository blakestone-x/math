import Cyclic
noncomputable section
namespace KleeHexagon
def relabel (v:ℕ→V) (i:ℕ) : Fin 6→V := ![v (i+2),v (i+3),v (i+4),v (i+5),v i,v (i+1)]
def sumSix (z:Fin 6→ℝ):ℝ := z 0+z 1+z 2+z 3+z 4+z 5
def circuit (z:Fin 6→ℝ):ℝ := z 0-z 1+z 2-z 3
def weightedTotal (l:Fin 6→ℝ) (v:Fin 6→V):V :=
    l 0•v 0+l 1•v 1+l 2•v 2+l 3•v 3+l 4•v 4+l 5•v 5
def weightedCircuit (l:Fin 6→ℝ) (v:Fin 6→V):V :=
    l 0•v 0-l 1•v 1+l 2•v 2-l 3•v 3
structure Balanced (l:Fin 6→ℝ) (v:Fin 6→V) : Prop where
  pos : ∀ j,0<l j
  total : sumSix l=6
  circ : circuit l=0
  center : weightedTotal l v=0
  circuit_center : weightedCircuit l v=0
theorem positive_balancing {v:ℕ→V} (h:CyclicHex v) :
    ∃ i:ℕ,∃ l:Fin 6→ℝ,Balanced l (relabel v i) := by
  obtain ⟨i,R,⟨hA,hB⟩,hp⟩:=six_triangle_cover h
  obtain ⟨u,hu,hu1,heu⟩:=hA
  obtain ⟨w,hw,hw1,hew⟩:=hB
  obtain ⟨p,q,t,hp,hq,ht,hsum,hctr⟩:=hp
  let l:Fin 6→ℝ := ![3*t*(1-u),3*t*(1-w),3*t*u,3*t*w,6*p,6*q]
  have hu':0<1-u:=by linarith
  have hw':0<1-w:=by linarith
  refine ⟨i,l,⟨?_,?_,?_,?_,?_⟩⟩
  · intro j
    fin_cases j
    · exact mul_pos (by positivity) hu'
    · exact mul_pos (by positivity) hw'
    · exact mul_pos (by positivity) hu
    · exact mul_pos (by positivity) hw
    · exact mul_pos (by norm_num) hp
    · exact mul_pos (by norm_num) hq
  · change 3*t*(1-u)+3*t*(1-w)+3*t*u+3*t*w+6*p+6*q=6
    linarith
  · change 3*t*(1-u)-3*t*(1-w)+3*t*u-3*t*w=0
    ring
  · apply Prod.ext
    · have H1:=congrArg Prod.fst heu
      have H2:=congrArg Prod.fst hew
      have H3:=congrArg Prod.fst hctr
      simp at H1 H2 H3
      change 3*t*(1-u)*(v (i+2)).1+3*t*(1-w)*(v (i+3)).1+
        3*t*u*(v (i+4)).1+3*t*w*(v (i+5)).1+6*p*(v i).1+6*q*(v (i+1)).1=0
      linear_combination -3*t*H1-3*t*H2+6*H3
    · have H1:=congrArg Prod.snd heu
      have H2:=congrArg Prod.snd hew
      have H3:=congrArg Prod.snd hctr
      simp at H1 H2 H3
      change 3*t*(1-u)*(v (i+2)).2+3*t*(1-w)*(v (i+3)).2+
        3*t*u*(v (i+4)).2+3*t*w*(v (i+5)).2+6*p*(v i).2+6*q*(v (i+1)).2=0
      linear_combination -3*t*H1-3*t*H2+6*H3
  · apply Prod.ext
    · have H1:=congrArg Prod.fst heu
      have H2:=congrArg Prod.fst hew
      simp at H1 H2
      change 3*t*(1-u)*(v (i+2)).1-3*t*(1-w)*(v (i+3)).1+
        3*t*u*(v (i+4)).1-3*t*w*(v (i+5)).1=0
      linear_combination -3*t*H1+3*t*H2
    · have H1:=congrArg Prod.snd heu
      have H2:=congrArg Prod.snd hew
      simp at H1 H2
      change 3*t*(1-u)*(v (i+2)).2-3*t*(1-w)*(v (i+3)).2+
        3*t*u*(v (i+4)).2-3*t*w*(v (i+5)).2=0
      linear_combination -3*t*H1+3*t*H2
theorem period_mod {v:ℕ→V} (h:∀ i,v (i+6)=v i) (n:ℕ) :
    v n=v (n%6) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn:n<6
    · rw [Nat.mod_eq_of_lt hn]
    · have he:n=n-6+6:=by omega
      calc
        v n=v (n-6):=by conv_lhs=>rw [he,h]
        _=v ((n-6)%6):=ih _ (by omega)
        _=v (n%6):=by congr 1;omega
def dot (a b:V):ℝ := a.1*b.1+a.2*b.2
def target (v:ℕ→V):Set V := {x | ∀ n:ℕ,dot (v n) x≤1}
theorem relabel_target_iff {v:ℕ→V} (h:CyclicHex v) (i:ℕ) (x:V) :
    x∈target v ↔ ∀ j:Fin 6,dot (relabel v i j) x≤1 := by
  constructor
  · intro H j
    fin_cases j
    · exact H (i+2)
    · exact H (i+3)
    · exact H (i+4)
    · exact H (i+5)
    · exact H i
    · exact H (i+1)
  · intro H n
    let k:ℕ:=(n%6+6-i%6)%6
    have hk:k<6:=Nat.mod_lt _ (by decide)
    have he:(i+k)%6=n%6:=by dsimp[k];omega
    have hv:v n=v (i+k):=by rw [period_mod h.period n,period_mod h.period (i+k),he]
    rw [hv]
    interval_cases k
    · exact H 4
    · exact H 5
    · exact H 0
    · exact H 1
    · exact H 2
    · exact H 3
end KleeHexagon

#print axioms KleeHexagon.relabel
#print axioms KleeHexagon.sumSix
#print axioms KleeHexagon.circuit
#print axioms KleeHexagon.weightedTotal
#print axioms KleeHexagon.weightedCircuit
#print axioms KleeHexagon.Balanced
#print axioms KleeHexagon.positive_balancing
#print axioms KleeHexagon.period_mod
#print axioms KleeHexagon.dot
#print axioms KleeHexagon.target
#print axioms KleeHexagon.relabel_target_iff
