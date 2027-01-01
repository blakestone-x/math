import CarryArithmetic
namespace GraphicCarry
variable {ι : Type*}
def atCoord (i:ι) (es:List (ι→ℕ)) : List ℕ := es.map (fun e=>e i)
def vectorValue (p:ℕ) (es:List (ι→ℕ)) : ι→ℕ := fun i=>value p (atCoord i es)
def boundedPath (p q:ℕ) (es zs:List (ι→ℕ)) : Prop :=
  ∀ i, accepts p q 0 (atCoord i es) (atCoord i zs)
theorem boundedPath_iff {p q:ℕ} (hp:2≤p) {es zs:List (ι→ℕ)}
    (hlen:es.length=zs.length) (he:∀ e∈es,∀ i,e i≤q*(p-1)) (hz:∀ z∈zs,∀ i,z i<p) :
    boundedPath p q es zs ↔ vectorValue p es=vectorValue p zs := by
  constructor
  · intro h
    funext i
    simpa [vectorValue] using accepted_value (h i)
  · intro h i
    apply (carry_iff hp (by simp [atCoord,hlen]) ?_ ?_).mpr
    · exact congrFun h i
    · intro x hx
      obtain ⟨e,he',rfl⟩:=List.mem_map.mp hx
      exact he e he' i
    · intro x hx
      obtain ⟨z,hz',rfl⟩:=List.mem_map.mp hx
      exact hz z hz' i
theorem value_lt_pow {p:ℕ} {zs:List ℕ}
    (hz:∀ z∈zs,z<p) : value p zs<p^zs.length := by
  induction zs with
  | nil => simp [value]
  | cons z zs ih =>
    have htail:=ih (fun x hx=>hz x (by simp [hx]))
    have hhead:=hz z (by simp)
    simp only [value,List.length_cons,pow_succ]
    calc
      z+p*value p zs < p+p*value p zs:=Nat.add_lt_add_right hhead _
      _=p*(value p zs+1):=by ring
      _≤p*p^zs.length:=Nat.mul_le_mul_left _ htail
      _=p^zs.length*p:=Nat.mul_comm _ _
theorem value_le_digit_bound {p q:ℕ} (hp:2≤p) {es:List ℕ}
    (he:∀ e∈es,e≤q*(p-1)) : value p es≤q*(p^es.length-1) := by
  induction es with
  | nil => simp [value]
  | cons e es ih =>
    have htail:=ih (fun x hx=>he x (by simp [hx]))
    have hhead:=he e (by simp)
    have hpow:1≤p^es.length:=Nat.one_le_pow _ _ (by omega)
    simp only [value,List.length_cons,pow_succ]
    calc
      e+p*value p es≤q*(p-1)+p*(q*(p^es.length-1)):=Nat.add_le_add hhead (Nat.mul_le_mul_left _ htail)
      _=q*(p^es.length*p-1):=by
        calc
          _=q*((p-1)+p*(p^es.length-1)):=by ring
          _=q*(p^es.length*p-1):=by
            congr 1
            rw [Nat.mul_sub_left_distrib,Nat.mul_one]
            have h:p≤p*p^es.length:=by simpa using Nat.mul_le_mul_left p hpow
            rw [Nat.mul_comm (p^es.length) p]
            omega
theorem padding_covers {p q J H:ℕ} (hp:2≤p) (hH:q<p^H) :
    q*(p^J-1)<p^(J+H) := by
  rw [pow_add]
  have hJ:0<p^J:=pow_pos (by omega) _
  calc
    q*(p^J-1)≤q*p^J:=Nat.mul_le_mul_left _ (Nat.sub_le _ _)
    _=p^J*q:=Nat.mul_comm _ _
    _<p^J*p^H:=Nat.mul_lt_mul_of_pos_left hH hJ
end GraphicCarry

#print axioms GraphicCarry.atCoord
#print axioms GraphicCarry.vectorValue
#print axioms GraphicCarry.boundedPath
#print axioms GraphicCarry.boundedPath_iff
#print axioms GraphicCarry.value_lt_pow
#print axioms GraphicCarry.value_le_digit_bound
#print axioms GraphicCarry.padding_covers
