namespace Panse

def occ {n : Nat} (a z : Fin n) : Nat := if a = z then 1 else 0

def B3 {n : Nat} (m : Nat) (b : Fin n → Int) : Prop :=
  ∀ a c d u v w : Fin n,
  (b a + b c + b d) % (m : Int) = (b u + b v + b w) % (m : Int) →
  ∀ z, occ a z + occ c z + occ d z = occ u z + occ v z + occ w z

theorem b3_injective {n m : Nat} {b : Fin n → Int} (h : B3 m b)
    {a c : Fin n} (he : b a % (m : Int) = b c % (m : Int)) : a = c := by
  have eq : (b a + b a + b a) % (m : Int) = (b c + b c + b c) % (m : Int) := by
    rw [Int.add_emod (b a + b a), Int.add_emod (b c + b c),
      Int.add_emod (b a) (b a), Int.add_emod (b c) (b c), he]
  have hc := h a a a c c c eq a
  by_cases hca : c = a
  · exact hca.symm
  · simp [occ, hca] at hc

structure Mixed (n : Nat) where
  u : Fin n
  v : Fin n
  w : Fin n
  sorted : u.val ≤ v.val
  u_ne : u ≠ w
  v_ne : v ≠ w

def difference {n : Nat} (b : Fin n → Int) (t : Mixed n) : Int :=
  b t.u + b t.v - b t.w

theorem addback {m : Nat} {a b c d : Int}
    (he : (a - b) % (m : Int) = (c - d) % (m : Int)) :
    (a + d) % (m : Int) = (c + b) % (m : Int) := by
  have hh : (a - b + (b + d)) % (m : Int) = (c - d + (b + d)) % (m : Int) := by
    rw [Int.add_emod (a-b), Int.add_emod (c-d), he]
  have ha : a - b + (b+d) = a+d := by omega
  have hb : c - d + (b+d) = c+b := by omega
  rwa [ha, hb] at hh

theorem sorted_pair_unique {n : Nat} {a b c d : Fin n}
    (hab : a.val ≤ b.val) (hcd : c.val ≤ d.val)
    (h : ∀ z, occ a z + occ b z = occ c z + occ d z) :
    a = c ∧ b = d := by
  have hac : a = c ∨ a = d := by
    by_cases h1 : a = c
    · exact Or.inl h1
    by_cases h2 : a = d
    · exact Or.inr h2
    have ha := h a
    have hc : c ≠ a := fun he => h1 he.symm
    have hd : d ≠ a := fun he => h2 he.symm
    simp [occ,hc,hd] at ha
  have hca : c = a ∨ c = b := by
    by_cases h1 : c = a
    · exact Or.inl h1
    by_cases h2 : c = b
    · exact Or.inr h2
    have hc := h c
    have ha : a ≠ c := fun he => h1 he.symm
    have hb : b ≠ c := fun he => h2 he.symm
    simp [occ,ha,hb] at hc
    omega
  have h1 : a = c := by
    rcases hac with he | he
    · exact he
    rcases hca with he' | he'
    · exact he'.symm
    apply Fin.ext
    have hd := congrArg Fin.val he
    have hb := congrArg Fin.val he'
    omega
  have h2 : b = d := by
    have hb := h b
    rw [h1] at hb
    by_cases he : d = b
    · exact he.symm
    simp [occ,he] at hb
  exact ⟨h1,h2⟩

theorem mixed_injective {n m : Nat} {b : Fin n → Int} (h : B3 m b)
    {x y : Mixed n} (he : difference b x % (m : Int) = difference b y % (m : Int)) :
    x = y := by
  have ht := h x.u x.v y.w y.u y.v x.w (addback he)
  have hw : x.w = y.w := by
    by_cases hw : y.w = x.w
    · exact hw.symm
    have hz := ht x.w
    simp [occ,x.u_ne,x.v_ne,hw] at hz
  have hp : ∀ z, occ x.u z + occ x.v z = occ y.u z + occ y.v z := by
    intro z
    have hz := ht z
    rw [hw] at hz
    omega
  obtain ⟨hu,hv⟩ := sorted_pair_unique x.sorted y.sorted hp
  cases x
  cases y
  simp_all

theorem mixed_avoids_base {n m : Nat} {b : Fin n → Int} (h : B3 m b)
    (x : Mixed n) (z : Fin n) :
    difference b x % (m : Int) ≠ b z % (m : Int) := by
  intro he
  unfold difference at he
  have h1 : (b x.u + b x.v) % (m : Int) = (b z + b x.w) % (m : Int) := by
    have hh : ((b x.u + b x.v - b x.w) + b x.w) % (m : Int) = (b z + b x.w) % (m : Int) := by
      rw [Int.add_emod (b x.u+b x.v-b x.w), Int.add_emod (b z), he]
    have ha : b x.u+b x.v-b x.w+b x.w = b x.u+b x.v := by omega
    rwa [ha] at hh
  have ht : (b x.u+b x.v+b x.w) % (m : Int) = (b z+b x.w+b x.w) % (m : Int) := by
    rw [Int.add_emod (b x.u+b x.v), Int.add_emod (b z+b x.w), h1]
  have hz := h x.u x.v x.w z x.w x.w ht x.w
  simp [occ,x.u_ne,x.v_ne] at hz

def skip {n : Nat} (w : Fin (n+1)) (j : Fin n) : Fin (n+1) :=
  ⟨if j.val < w.val then j.val else j.val+1, by
    split <;> omega⟩

theorem skip_ne {n : Nat} (w : Fin (n+1)) (j : Fin n) : skip w j ≠ w := by
  intro he
  have he' := congrArg Fin.val he
  change (if j.val < w.val then j.val else j.val+1) = w.val at he'
  split at he' <;> omega

theorem skip_strict {n : Nat} (w : Fin (n+1)) {i j : Fin n} (h : i.val < j.val) :
    (skip w i).val < (skip w j).val := by
  change (if i.val < w.val then i.val else i.val+1) <
    (if j.val < w.val then j.val else j.val+1)
  split <;> split <;> omega

theorem skip_mono {n : Nat} (w : Fin (n+1)) {i j : Fin n} (h : i.val ≤ j.val) :
    (skip w i).val ≤ (skip w j).val := by
  by_cases he : i.val = j.val
  · rw [Fin.ext he]
    exact Nat.le_refl _
  · have := skip_strict w (show i.val < j.val by omega)
    omega

theorem skip_injective {n : Nat} (w : Fin (n+1)) {i j : Fin n}
    (h : skip w i = skip w j) : i = j := by
  apply Fin.ext
  have he := congrArg Fin.val h
  by_cases hlt : i.val < j.val
  · have := skip_strict w hlt
    omega
  by_cases hgt : j.val < i.val
  · have := skip_strict w hgt
    omega
  omega

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + (n+1)

theorem tri_double (n : Nat) : 2 * tri n = n * (n+1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    change 2 * (tri n + (n+1)) = (n+1)*(n+1+1)
    rw [Nat.mul_add, ih, Nat.add_mul, Nat.mul_add n (n+1) 1]
    omega

theorem tri_formula (n : Nat) : tri n = n*(n+1)/2 := by
  rw [← tri_double, Nat.mul_div_cancel_left _ (by decide : 0<2)]

def pairs : (n : Nat) → Fin (tri n) → Fin n × Fin n
  | 0, k => False.elim (by have := k.isLt; simp [tri] at this)
  | n+1, k =>
    if h : k.val < tri n then
      let p := pairs n ⟨k.val,h⟩
      (p.1.castSucc,p.2.castSucc)
    else
      (⟨k.val-tri n,by have := k.isLt; change k.val < tri n + (n+1) at this; omega⟩,
       ⟨n,by omega⟩)

theorem pairs_sorted (n : Nat) (k : Fin (tri n)) :
    (pairs n k).1.val ≤ (pairs n k).2.val := by
  induction n with
  | zero =>
    have := k.isLt
    simp [tri] at this
  | succ n ih =>
    rw [pairs]
    split
    · exact ih _
    · have := k.isLt
      change k.val < tri n + (n+1) at this
      simp
      omega

theorem pairs_injective (n : Nat) (i j : Fin (tri n)) (he : pairs n i = pairs n j) :
    i = j := by
  induction n with
  | zero =>
    have := i.isLt
    simp [tri] at this
  | succ n ih =>
    rw [pairs, pairs] at he
    split at he <;> split at he
    · have h1 := congrArg (fun p => p.1.val) he
      have h2 := congrArg (fun p => p.2.val) he
      have eq : pairs n ⟨i.val,by assumption⟩ = pairs n ⟨j.val,by assumption⟩ :=
        Prod.ext (Fin.ext h1) (Fin.ext h2)
      exact Fin.ext (congrArg (fun x : Fin (tri n) => x.val) (ih _ _ eq))
    · have h2 := congrArg (fun p => p.2.val) he
      simp at h2
      have := (pairs n ⟨i.val,by assumption⟩).2.isLt
      omega
    · have h2 := congrArg (fun p => p.2.val) he
      simp at h2
      have := (pairs n ⟨j.val,by assumption⟩).2.isLt
      omega
    · have h1 := congrArg (fun p => p.1.val) he
      simp at h1
      apply Fin.ext
      omega

theorem pigeonhole (n m : Nat) (f : Fin n → Fin m)
    (h : ∀ i j, f i = f j → i = j) : n ≤ m := by
  induction m generalizing n with
  | zero =>
    cases n with
    | zero => simp
    | succ n =>
      have z := (f ⟨0,by omega⟩).isLt
      omega
  | succ m ih =>
    cases n with
    | zero => simp
    | succ n =>
      let w := f ⟨n,by omega⟩
      let g : Fin n → Fin m := fun j =>
        let x := f j.castSucc
        have hn : x ≠ w := by
          intro he
          have hj := congrArg Fin.val (h _ _ he)
          change j.val = n at hj
          have := j.isLt
          omega
        ⟨if x.val < w.val then x.val else x.val-1, by
          have hx := x.isLt
          have hw := w.isLt
          have hv : x.val ≠ w.val := fun he => hn (Fin.ext he)
          split <;> omega⟩
      have hg : ∀ i j, g i = g j → i = j := by
        intro i j he
        have he' := congrArg Fin.val he
        let x := f i.castSucc
        let y := f j.castSucc
        change (if x.val < w.val then x.val else x.val-1) =
            (if y.val < w.val then y.val else y.val-1) at he'
        have hx : x.val ≠ w.val := by
          intro he
          have hj := congrArg Fin.val (h _ _ (Fin.ext he))
          change i.val = n at hj
          have := i.isLt
          omega
        have hy : y.val ≠ w.val := by
          intro he
          have hj := congrArg Fin.val (h _ _ (Fin.ext he))
          change j.val = n at hj
          have := j.isLt
          omega
        have xy : x.val = y.val := by split at he' <;> split at he' <;> omega
        exact Fin.ext (congrArg (fun i : Fin (n+1) => i.val) (h _ _ (Fin.ext xy)))
      have := ih n g hg
      omega

def wIndex {n : Nat} (k : Fin ((n+1)*tri n)) : Fin (n+1) :=
  ⟨k.val / tri n, by
    have hk := k.isLt
    have ht : 0 < tri n := by
      by_cases he : tri n = 0
      · simp [he] at hk
      · omega
    exact (Nat.div_lt_iff_lt_mul ht).2 hk⟩

def pairIndex {n : Nat} (k : Fin ((n+1)*tri n)) : Fin (tri n) :=
  ⟨k.val % tri n, by
    have hk := k.isLt
    have ht : 0 < tri n := by
      by_cases he : tri n = 0
      · simp [he] at hk
      · omega
    exact Nat.mod_lt _ ht⟩

def mixedIndex {n : Nat} (k : Fin ((n+1)*tri n)) : Mixed (n+1) :=
  let w := wIndex k
  let p := pairs n (pairIndex k)
  ⟨skip w p.1, skip w p.2, w, skip_mono w (pairs_sorted n _),
   skip_ne w _, skip_ne w _⟩

theorem mixedIndex_injective {n : Nat} {i j : Fin ((n+1)*tri n)}
    (he : mixedIndex i = mixedIndex j) : i = j := by
  have hw := congrArg Mixed.w he
  change wIndex i = wIndex j at hw
  have hu := congrArg Mixed.u he
  change skip (wIndex i) (pairs n (pairIndex i)).1 =
    skip (wIndex j) (pairs n (pairIndex j)).1 at hu
  have hv := congrArg Mixed.v he
  change skip (wIndex i) (pairs n (pairIndex i)).2 =
    skip (wIndex j) (pairs n (pairIndex j)).2 at hv
  rw [hw] at hu hv
  have eq := pairs_injective n _ _ (Prod.ext (skip_injective _ hu) (skip_injective _ hv))
  have hdiv := congrArg Fin.val hw
  have hmod := congrArg Fin.val eq
  change i.val / tri n = j.val / tri n at hdiv
  change i.val % tri n = j.val % tri n at hmod
  apply Fin.ext
  calc
    i.val = tri n * (i.val / tri n) + i.val % tri n := (Nat.div_add_mod _ _).symm
    _ = tri n * (j.val / tri n) + j.val % tri n := by rw [hdiv,hmod]
    _ = j.val := Nat.div_add_mod _ _

def residue {m : Nat} (hm : 0 < m) (x : Int) : Fin m :=
  ⟨(x % (m:Int)).toNat, by
    have h1 := Int.emod_nonneg x (show (m:Int) ≠ 0 by omega)
    have h2 := Int.emod_lt_of_pos x (show 0 < (m:Int) by omega)
    have he := Int.toNat_of_nonneg h1
    omega⟩

theorem residue_eq {m : Nat} (hm : 0 < m) {x y : Int}
    (he : residue hm x = residue hm y) : x % (m:Int) = y % (m:Int) := by
  have he' := congrArg Fin.val he
  change (x % (m:Int)).toNat = (y % (m:Int)).toNat at he'
  have hx := Int.toNat_of_nonneg (Int.emod_nonneg x (show (m:Int) ≠ 0 by omega))
  have hy := Int.toNat_of_nonneg (Int.emod_nonneg y (show (m:Int) ≠ 0 by omega))
  omega

def allIndex {m n : Nat} (hm : 0 < m) (b : Fin (n+1) → Int)
    (k : Fin ((n+1)+(n+1)*tri n)) : Fin m :=
  if h : k.val < n+1 then
    residue hm (b ⟨k.val,h⟩)
  else
    residue hm (difference b (mixedIndex ⟨k.val-(n+1),by have := k.isLt; omega⟩))

theorem allIndex_injective {m n : Nat} (hm : 0 < m) {b : Fin (n+1) → Int}
    (hb : B3 m b) (i j : Fin ((n+1)+(n+1)*tri n))
    (he : allIndex hm b i = allIndex hm b j) : i = j := by
  rw [allIndex,allIndex] at he
  split at he <;> split at he
  · exact Fin.ext (congrArg (fun x : Fin (n+1) => x.val) (b3_injective hb (residue_eq hm he)))
  · exact False.elim (mixed_avoids_base hb _ _ (residue_eq hm he).symm)
  · exact False.elim (mixed_avoids_base hb _ _ (residue_eq hm he))
  · have h := mixedIndex_injective (mixed_injective hb (residue_eq hm he))
    have he' := congrArg Fin.val h
    change i.val-(n+1) = j.val-(n+1) at he'
    apply Fin.ext
    omega

/-- Every cyclic B3 set of e elements in Z/mZ uses at least e+e*binom(e,2)
    residues: the base and all unordered mixed differences are disjoint. -/
theorem cyclic_B3_cardinal_bound {m e : Nat} (hm : 0 < m)
    {b : Fin e → Int} (hb : B3 m b) : e + e*((e-1)*e/2) ≤ m := by
  cases e with
  | zero => simp
  | succ n =>
    have hh := pigeonhole ((n+1)+(n+1)*tri n) m (allIndex hm b)
      (allIndex_injective hm hb)
    rw [tri_formula] at hh
    exact hh

end Panse

#print axioms Panse.b3_injective
#print axioms Panse.addback
#print axioms Panse.sorted_pair_unique
#print axioms Panse.mixed_injective
#print axioms Panse.mixed_avoids_base
#print axioms Panse.skip_ne
#print axioms Panse.skip_strict
#print axioms Panse.skip_mono
#print axioms Panse.skip_injective
#print axioms Panse.tri_double
#print axioms Panse.tri_formula
#print axioms Panse.pairs_sorted
#print axioms Panse.pairs_injective
#print axioms Panse.pigeonhole
#print axioms Panse.mixedIndex_injective
#print axioms Panse.residue_eq
#print axioms Panse.allIndex_injective
#print axioms Panse.cyclic_B3_cardinal_bound
