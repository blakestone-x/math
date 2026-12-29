import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic

namespace SignedRayFormal

section Digits
variable (p : ℕ) [Fact p.Prime]

noncomputable def digit (a h y t : ℕ) : ℕ :=
  ((-((y:ZMod p)+(h:ZMod p)*(t:ZMod p)))/(a:ZMod p)).val

theorem digit_lt (a h y t : ℕ) : digit p a h y t<p := ZMod.val_lt _

theorem digit_dvd (a h y t : ℕ) (ha : (a:ZMod p)≠0) :
    p ∣ y+a*digit p a h y t+h*t := by
  apply (ZMod.natCast_eq_zero_iff _ p).mp
  push_cast
  unfold digit
  rw [ZMod.natCast_zmod_val]
  field_simp
  ring

noncomputable def next (a h y t : ℕ) :=
  (y+a*digit p a h y t+h*t)/p

theorem next_eq (a h y t : ℕ) (ha : (a:ZMod p)≠0) :
    p*next p a h y t=y+a*digit p a h y t+h*t :=
  Nat.mul_div_cancel' (digit_dvd p a h y t ha)

theorem digit_unique (a h y t j : ℕ) (ha : (a:ZMod p)≠0)
    (hj : j<p) (hd : p∣y+a*j+h*t) : digit p a h y t=j := by
  have he := (ZMod.natCast_eq_zero_iff _ p).mpr hd
  push_cast at he
  unfold digit
  have hh : (-((y:ZMod p)+(h:ZMod p)*(t:ZMod p)))/(a:ZMod p)=(j:ZMod p) := by
    apply (div_eq_iff ha).mpr
    linear_combination -he
  rw [hh,ZMod.val_natCast_of_lt hj]

theorem tzero_interior (a h y : ℕ) (ha : (a:ZMod p)≠0)
    (hy : 0<y) (hya : y<a) :
    0<next p a h y 0 ∧ next p a h y 0<a := by
  have hp : 0<p := (Fact.out : p.Prime).pos
  have hd := digit_lt p a h y 0
  have hn := next_eq p a h y 0 ha
  simp only [mul_zero,add_zero] at hn
  constructor <;> nlinarith

theorem endpoint_tone_good (a b h : ℕ) (hab : a=b+h) (hb : 0<b) (hh : 0<h)
    (ha : (a:ZMod p)≠0) (hbp : (b:ZMod p)≠0) (hhp : (h:ZMod p)≠0) :
    digit p a h 0 1+1<p ∧ digit p a h a 1+1<p ∧
    (0<next p a h 0 1 ∧ next p a h 0 1<a) ∧
    (0<next p a h a 1 ∧ next p a h a 1<a) := by
  have hp : 0<p := (Fact.out : p.Prime).pos
  have hab' : (a:ZMod p)=(b:ZMod p)+(h:ZMod p) := by
    simpa only [Nat.cast_add] using congrArg (fun n : ℕ => (n:ZMod p)) hab
  have h0j := digit_lt p a h 0 1
  have haj := digit_lt p a h a 1
  have hn0 := next_eq p a h 0 1 ha
  have hna := next_eq p a h a 1 ha
  have h0 : digit p a h 0 1+1<p := by
    by_contra hn
    have he : digit p a h 0 1+1=p := by omega
    have he' : (digit p a h 0 1:ZMod p)+1=0 := by
      simpa only [Nat.cast_add,Nat.cast_one,Nat.cast_ofNat,ZMod.natCast_self] using
        congrArg (fun n : ℕ => (n:ZMod p)) he
    have hd := (ZMod.natCast_eq_zero_iff _ p).mpr (digit_dvd p a h 0 1 ha)
    push_cast at hd
    simp at hd
    apply hbp
    linear_combination -hd + (a:ZMod p)*he' - hab'
  have h1 : digit p a h a 1+1<p := by
    by_contra hn
    have he : digit p a h a 1+1=p := by omega
    have he' : (digit p a h a 1:ZMod p)+1=0 := by
      simpa only [Nat.cast_add,Nat.cast_one,Nat.cast_ofNat,ZMod.natCast_self] using
        congrArg (fun n : ℕ => (n:ZMod p)) he
    have hd := (ZMod.natCast_eq_zero_iff _ p).mpr (digit_dvd p a h a 1 ha)
    push_cast at hd
    simp at hd
    apply hhp
    linear_combination hd - (a:ZMod p)*he'
  simp only [mul_one,zero_add] at hn0 hna
  refine ⟨h0,h1,⟨?_,?_⟩,⟨?_,?_⟩⟩ <;> nlinarith

theorem forbidden_tone_forces (a b h y : ℕ) (hab : a=b+h)
    (ha : (a:ZMod p)≠0) (hn : ¬digit p a h y 1+1<p) :
    (y:ZMod p)=(b:ZMod p) := by
  have hlt := digit_lt p a h y 1
  have he : digit p a h y 1+1=p := by omega
  have he' : (digit p a h y 1:ZMod p)+1=0 := by
      simpa only [Nat.cast_add,Nat.cast_one,Nat.cast_ofNat,ZMod.natCast_self] using
        congrArg (fun n : ℕ => (n:ZMod p)) he
  have hd := (ZMod.natCast_eq_zero_iff _ p).mpr (digit_dvd p a h y 1 ha)
  have hab' : (a:ZMod p)=(b:ZMod p)+(h:ZMod p) := by
    simpa only [Nat.cast_add] using congrArg (fun n : ℕ => (n:ZMod p)) hab
  push_cast at hd
  simp at hd
  linear_combination hd-(a:ZMod p)*he'+hab'

theorem t_two_legal (a b h y : ℕ) (hab : a=b+h) (_hp : 3≤p)
    (ha : (a:ZMod p)≠0) (hbp : (b:ZMod p)≠0) (hhp : (h:ZMod p)≠0)
    (hy : (y:ZMod p)=(b:ZMod p)) :
    digit p a h y 2+2<p := by
  have hlt := digit_lt p a h y 2
  by_contra hn
  have he : digit p a h y 2+1=p ∨ digit p a h y 2+2=p := by omega
  have hd := (ZMod.natCast_eq_zero_iff _ p).mpr (digit_dvd p a h y 2 ha)
  have hab' : (a:ZMod p)=(b:ZMod p)+(h:ZMod p) := by
    simpa only [Nat.cast_add] using congrArg (fun n : ℕ => (n:ZMod p)) hab
  push_cast at hd
  rcases he with he|he
  · have he' : (digit p a h y 2:ZMod p)+1=0 := by
      simpa only [Nat.cast_add,Nat.cast_one,Nat.cast_ofNat,ZMod.natCast_self] using
        congrArg (fun n : ℕ => (n:ZMod p)) he
    apply hhp
    linear_combination hd-(a:ZMod p)*he'-hy+hab'
  · have he' : (digit p a h y 2:ZMod p)+2=0 := by
      simpa only [Nat.cast_add,Nat.cast_one,Nat.cast_ofNat,ZMod.natCast_self] using
        congrArg (fun n : ℕ => (n:ZMod p)) he
    apply hbp
    linear_combination -hd+(a:ZMod p)*he'+hy-2*hab'

theorem next_core (a h y t : ℕ) (hy : y≤a) (hh : h≤a)
    (ha : (a:ZMod p)≠0) (hd : digit p a h y t+t<p) :
    next p a h y t≤a := by
  have hp : 0<p := (Fact.out : p.Prime).pos
  have hn := next_eq p a h y t ha
  have h1 := Nat.mul_le_mul_right t hh
  nlinarith

inductive Representable (a h b : ℕ) : ℤ → Prop
  | zero : Representable a h b 0
  | step {x : ℤ} (i j : ℕ) (hij : i+j<p) :
      Representable a h b x →
      Representable a h b ((h:ℤ)*i-(b:ℤ)*j+(p:ℤ)*x)

theorem core_transition (a b h y t : ℕ) (hab : a=b+h)
    (ha : (a:ZMod p)≠0) (hd : digit p a h y t+t<p)
    (hr : Representable p a h b ((next p a h y t:ℤ)-h)) :
    Representable p a h b ((y:ℤ)-h) := by
  let j := digit p a h y t
  let i := p-1-j-t
  have hjt : j+t<p := hd
  have hij : i+j<p := by dsimp [i]; omega
  have he := next_eq p a h y t ha
  have he' : (p:ℤ)*(next p a h y t:ℤ)=
      (y:ℤ)+(a:ℤ)*(digit p a h y t:ℤ)+(h:ℤ)*(t:ℤ) := by exact_mod_cast he
  have hi' : (i:ℤ)+(j:ℤ)+(t:ℤ)=(p:ℤ)-1 := by
    have hh : i+j+t=p-1 := by dsimp [i]; omega
    omega
  have hrep := Representable.step i j hij hr
  have hEq : ((h:ℤ)*i-(b:ℤ)*j+(p:ℤ)*((next p a h y t:ℤ)-h))=((y:ℤ)-h) := by
    have hab' : (a:ℤ)=(b:ℤ)+(h:ℤ) := by exact_mod_cast hab
    change (h:ℤ)*i-(b:ℤ)*j+(p:ℤ)*((next p a h y t:ℤ)-h)=(y:ℤ)-h
    change (p:ℤ)*(next p a h y t:ℤ)=(y:ℤ)+(a:ℤ)*j+(h:ℤ)*t at he'
    nlinarith [congrArg (fun z : ℤ => (h:ℤ)*z) hi',congrArg (fun z : ℤ => (j:ℤ)*z) hab']
  rwa [hEq] at hrep


theorem tzero_lt (a h y : ℕ) (ha : (a:ZMod p)≠0) (hy : y<a) :
    next p a h y 0<a := by
  have hp : 0<p := (Fact.out : p.Prime).pos
  have hd := digit_lt p a h y 0
  have hn := next_eq p a h y 0 ha
  simp only [mul_zero,add_zero] at hn
  nlinarith

theorem finite_backwards_iff {X : Type*} [Finite X] (f : X→X)
    (hf : Function.Injective f) (G : X→Prop) (h : ∀ x, G (f x) → G x) :
    ∀ x, G (f x) ↔ G x := by
  classical
  intro x
  refine ⟨h x,?_⟩
  intro hx
  by_contra hbad
  let T := {z : X // ¬G z}
  let F : T→T := fun z => ⟨f z, fun hh => z.2 (h z hh)⟩
  have hi : Function.Injective F := fun u v huv => Subtype.ext (hf (congrArg Subtype.val huv))
  obtain ⟨z,hz⟩ := Finite.surjective_of_injective hi ⟨f x,hbad⟩
  have he : (z:X)=x := hf (congrArg Subtype.val hz)
  exact z.2 (he ▸ hx)

theorem no_bad_cyclic {X : Type*} [AddCommGroup X] (u : X) (Bad : X→Prop)
    (hgen : ∀ x, ∃ n : ℕ, x=-(n•u))
    (h0 : ¬Bad 0) (h1 : ¬Bad u)
    (hgap : ∀ x, Bad x→¬Bad (x+u)→Bad (x+u+u)) :
    ∀ x, ¬Bad x := by
  have hh : ∀ n : ℕ, ¬Bad (-(n•u)) ∧ ¬Bad (-(n•u)+u) := by
    intro n
    induction n with
    | zero => simpa using And.intro h0 h1
    | succ n ih =>
      have he : -((n+1)•u)+u=-(n•u) := by rw [add_nsmul]; simp
      refine ⟨?_,?_⟩
      · intro hbad
        have hh := hgap _ hbad (by rw [he]; exact ih.1)
        rw [he] at hh
        exact ih.2 hh
      · rw [he]
        exact ih.1
  intro x
  obtain ⟨n,rfl⟩ := hgen x
  exact (hh n).1

theorem zmod_negative_generator (a h : ℕ) [NeZero a] (hh : h.Coprime a) :
    ∀ z : ZMod a, ∃ n : ℕ, z=-(n•(h:ZMod a)) := by
  intro z
  let u := ZMod.unitOfCoprime h hh
  let w : ZMod a := -z*↑u⁻¹
  refine ⟨w.val,?_⟩
  rw [nsmul_eq_mul,ZMod.natCast_zmod_val]
  change z= -((-z*↑u⁻¹)*(h:ZMod a))
  rw [←ZMod.coe_unitOfCoprime h hh]
  change z= -((-z*↑u⁻¹)*↑u)
  rw [mul_assoc,Units.inv_mul,mul_one,neg_neg]

noncomputable def orbit (a : ℕ) (hc : p.Coprime a) (z : ZMod a) :=
  (↑(ZMod.unitOfCoprime p hc)⁻¹ : ZMod a)*z

omit [Fact (Nat.Prime p)] in
theorem orbit_injective (a : ℕ) (hc : p.Coprime a) :
    Function.Injective (orbit p a hc) := by
  intro x y h
  have hh := congrArg (fun z : ZMod a => (↑(ZMod.unitOfCoprime p hc):ZMod a)*z) h
  unfold orbit at hh
  simpa only [←mul_assoc,Units.mul_inv,one_mul] using hh

theorem next_residue (a h y t : ℕ) (ha : (a:ZMod p)≠0) (hc : p.Coprime a) :
    (next p a h y t:ZMod a)=orbit p a hc ((y:ZMod a)+(h:ZMod a)*(t:ZMod a)) := by
  have hh := congrArg (fun n : ℕ => (n:ZMod a)) (next_eq p a h y t ha)
  push_cast at hh
  simp only [ZMod.natCast_self,zero_mul,add_zero] at hh
  have hu := ZMod.coe_unitOfCoprime p hc
  rw [←hu] at hh
  unfold orbit
  rw [←hh,←mul_assoc,Units.inv_mul,one_mul]


theorem all_core (a b h : ℕ) (hab : a=b+h) (hb : 0<b) (hh : 0<h)
    (hc : h.Coprime a) (hp3 : 3≤p)
    (ha : (a:ZMod p)≠0) (hbp : (b:ZMod p)≠0) (hhp : (h:ZMod p)≠0) :
    ∀ y≤a, Representable p a h b ((y:ℤ)-h) := by
  classical
  have ha0 : a≠0 := by omega
  letI : NeZero a := ⟨ha0⟩
  have hcp : p.Coprime a := ((Fact.out : p.Prime).coprime_iff_not_dvd).mpr
    (fun hd => ha ((ZMod.natCast_eq_zero_iff _ p).mpr hd))
  let G : ZMod a→Prop := fun z => Representable p a h b ((z.val:ℤ)-h)
  have hinv : ∀ z, G (orbit p a hcp z) ↔ G z := by
    apply finite_backwards_iff _ (orbit_injective p a hcp)
    intro z hz
    have hlt := tzero_lt p a h z.val ha (ZMod.val_lt z)
    have he := next_residue p a h z.val 0 ha hcp
    simp only [Nat.cast_zero,mul_zero,add_zero,ZMod.natCast_zmod_val] at he
    unfold G at hz ⊢
    rw [←he,ZMod.val_natCast_of_lt hlt] at hz
    apply core_transition p a b h z.val 0 hab ha
    · simpa using digit_lt p a h z.val 0
    · exact hz
  have hGh : G (h:ZMod a) := by
    unfold G
    rw [ZMod.val_natCast_of_lt (show h<a by omega)]
    simpa using (Representable.zero (p:=p) (a:=a) (h:=h) (b:=b))
  have hend := endpoint_tone_good p a b h hab hb hh ha hbp hhp
  have horb : G (orbit p a hcp (h:ZMod a)) := (hinv _).mpr hGh
  have h0 : Representable p a h b ((0:ℤ)-h) := by
    apply core_transition p a b h 0 1 hab ha hend.1
    have he := next_residue p a h 0 1 ha hcp
    simp at he
    unfold G at horb
    rw [←he,ZMod.val_natCast_of_lt hend.2.2.1.2] at horb
    exact horb
  have haG : Representable p a h b ((a:ℤ)-h) := by
    apply core_transition p a b h a 1 hab ha hend.2.1
    have he := next_residue p a h a 1 ha hcp
    simp at he
    unfold G at horb
    rw [←he,ZMod.val_natCast_of_lt hend.2.2.2.2] at horb
    exact horb
  have hG0 : G 0 := by simpa [G] using h0
  have hstep : ∀ (y t : ℕ), y≤a → digit p a h y t+t<p →
      G (orbit p a hcp ((y:ZMod a)+(h:ZMod a)*(t:ZMod a))) →
      Representable p a h b ((y:ℤ)-h) := by
    intro y t hy hd hG
    apply core_transition p a b h y t hab ha hd
    have hn := next_core p a h y t hy (by omega) ha hd
    by_cases he : next p a h y t=a
    · simpa only [he] using haG
    · have hlt := lt_of_le_of_ne hn he
      have he' := next_residue p a h y t ha hcp
      unfold G at hG
      rw [←he',ZMod.val_natCast_of_lt hlt] at hG
      exact hG
  have hgap : ∀ z : ZMod a, ¬G z → ¬¬G (z+(h:ZMod a)) → ¬G (z+(h:ZMod a)+(h:ZMod a)) := by
    intro z hz hn hz2
    have hG1 := Classical.not_not.mp hn
    have hb1 : ¬ digit p a h z.val 1+1<p := by
      intro hd
      apply hz
      apply hstep z.val 1 (ZMod.val_lt z).le hd
      simpa using (hinv (z+(h:ZMod a))).mpr hG1
    have hpY := forbidden_tone_forces p a b h z.val hab ha hb1
    have hd2 := t_two_legal p a b h z.val hab hp3 ha hbp hhp hpY
    apply hz
    apply hstep z.val 2 (ZMod.val_lt z).le hd2
    have he : (z.val:ZMod a)+(h:ZMod a)*((2:ℕ):ZMod a)=z+(h:ZMod a)+(h:ZMod a) := by
      rw [ZMod.natCast_zmod_val]
      push_cast
      ring
    rw [he]
    exact (hinv _).mpr hz2
  have hall : ∀ z, G z := by
    intro z
    exact Classical.not_not.mp (no_bad_cyclic (h:ZMod a) (fun z=>¬G z)
      (zmod_negative_generator a h hc) (fun h=>h hG0) (fun h=>h hGh) hgap z)
  intro y hy
  by_cases he : y=a
  · simpa only [he] using haG
  · have hlt := lt_of_le_of_ne hy he
    have hGy := hall (y:ZMod a)
    unfold G at hGy
    rw [ZMod.val_natCast_of_lt hlt] at hGy
    exact hGy


theorem int_divisible_of_cast_zero (x : ℤ) (h : (x:ZMod p)=0) :
    (p:ℤ)∣x := by
  apply Int.modEq_zero_iff_dvd.mp
  apply (ZMod.intCast_eq_intCast_iff x 0 p).mp
  simpa using h

theorem all_signed (a b h : ℕ) (hab : a=b+h) (hb : 0<b) (hh : 0<h)
    (hc : h.Coprime a) (hp3 : 3≤p)
    (ha : (a:ZMod p)≠0) (hbp : (b:ZMod p)≠0) (hhp : (h:ZMod p)≠0) :
    ∀ x : ℤ, Representable p a h b x := by
  have hp : (0:ℤ)<p := by omega
  intro x
  induction x using (measure Int.natAbs).wf.induction with
  | h x ih =>
    by_cases hhigh : (b:ℤ)<x
    · let j := ((-(x:ZMod p))/(b:ZMod p)).val
      have hj : j<p := ZMod.val_lt _
      have hj0 : (0:ℤ)≤j := by omega
      have hcast : ((x+(b:ℤ)*j:ℤ):ZMod p)=0 := by
        push_cast
        dsimp [j]
        rw [ZMod.natCast_zmod_val]
        field_simp
        ring
      let w : ℤ := (x+(b:ℤ)*j)/(p:ℤ)
      have he : (p:ℤ)*w=x+(b:ℤ)*j :=
        Int.mul_ediv_cancel' (int_divisible_of_cast_zero p _ hcast)
      have hwpos : 0<w := by nlinarith [mul_nonneg (show (0:ℤ)≤b by omega) hj0]
      have hwlt : w<x := by nlinarith
      have hsmall : w.natAbs<x.natAbs := by omega
      have hr := Representable.step (p:=p) (a:=a) (h:=h) (b:=b) 0 j (by omega) (ih w hsmall)
      have hEq : (h:ℤ)*((0:ℕ):ℤ)-(b:ℤ)*j+(p:ℤ)*w=x := by rw [he]; ring
      rwa [hEq] at hr
    · by_cases hlow : x< -(h:ℤ)
      · let i := ((x:ZMod p)/(h:ZMod p)).val
        have hi : i<p := ZMod.val_lt _
        have hi0 : (0:ℤ)≤ i := by omega
        have hcast : ((x-(h:ℤ)*i:ℤ):ZMod p)=0 := by
          push_cast
          dsimp [i]
          rw [ZMod.natCast_zmod_val]
          field_simp
          ring
        let w : ℤ := (x-(h:ℤ)*i)/(p:ℤ)
        have he : (p:ℤ)*w=x-(h:ℤ)*i :=
          Int.mul_ediv_cancel' (int_divisible_of_cast_zero p _ hcast)
        have hwneg : w<0 := by nlinarith [mul_nonneg (show (0:ℤ)≤h by omega) hi0]
        have hwgt : x<w := by nlinarith
        have hsmall : w.natAbs<x.natAbs := by omega
        have hr := Representable.step (p:=p) (a:=a) (h:=h) (b:=b) i 0 (by omega) (ih w hsmall)
        have hEq : (h:ℤ)*i-(b:ℤ)*((0:ℕ):ℤ)+(p:ℤ)*w=x := by rw [he]; ring
        rwa [hEq] at hr
      · let y := (x+(h:ℤ)).toNat
        have hy : ((y:ℕ):ℤ)=x+(h:ℤ) := by
          dsimp [y]
          exact Int.toNat_of_nonneg (by omega)
        have hya : y≤a := by omega
        have hr := all_core p a b h hab hb hh hc hp3 ha hbp hhp y hya
        have he : (y:ℤ)-h=x := by omega
        rwa [he] at hr

inductive CarryFree : ℕ → ℕ → Prop
  | zero : CarryFree 0 0
  | step {K L : ℕ} (i j : ℕ) (hij : i+j<p) :
      CarryFree K L → CarryFree (i+p*K) (j+p*L)

omit [Fact (Nat.Prime p)] in
theorem representable_carryfree {a h b : ℕ} {x : ℤ} (hr : Representable p a h b x) :
    ∃ K L : ℕ, CarryFree p K L ∧ (h:ℤ)*K-(b:ℤ)*L=x := by
  induction hr with
  | zero => exact ⟨0,0,CarryFree.zero,by simp⟩
  | @step x i j hij hr ih =>
    obtain ⟨K,L,hcf,he⟩ := ih
    refine ⟨i+p*K,j+p*L,CarryFree.step i j hij hcf,?_⟩
    push_cast
    rw [←he]
    ring

theorem all_carryfree (a b h : ℕ) (hab : a=b+h) (hb : 0<b) (hh : 0<h)
    (hc : h.Coprime a) (hp3 : 3≤p)
    (ha : (a:ZMod p)≠0) (hbp : (b:ZMod p)≠0) (hhp : (h:ZMod p)≠0) :
    ∀ x : ℤ, ∃ K L : ℕ, CarryFree p K L ∧ (h:ℤ)*K-(b:ℤ)*L=x :=
  fun x => representable_carryfree p (all_signed p a b h hab hb hh hc hp3 ha hbp hhp x)

end Digits

#print axioms int_divisible_of_cast_zero
#print axioms all_signed
#print axioms representable_carryfree
#print axioms all_carryfree
#print axioms all_core
#print axioms tzero_lt
#print axioms finite_backwards_iff
#print axioms no_bad_cyclic
#print axioms zmod_negative_generator
#print axioms orbit_injective
#print axioms next_residue
#print axioms digit_lt
#print axioms digit_dvd
#print axioms next_eq
#print axioms digit_unique
#print axioms tzero_interior
#print axioms endpoint_tone_good
#print axioms forbidden_tone_forces
#print axioms t_two_legal
#print axioms next_core
#print axioms core_transition
end SignedRayFormal
