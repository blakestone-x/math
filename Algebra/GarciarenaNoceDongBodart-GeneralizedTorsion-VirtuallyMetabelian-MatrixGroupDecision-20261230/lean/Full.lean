import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.Tactic

namespace DiagonalGeneralizedTorsion
variable {G : Type*} [Group G]

def conj (x g : G) : G := x*g*x⁻¹

theorem conj_one (x : G) : conj x 1=1 := by simp [conj]
theorem conj_mul (x a b : G) : conj x (a*b)=conj x a*conj x b := by unfold conj; group
theorem conj_conj (x y g : G) : conj x (conj y g)=conj (x*y) g := by unfold conj; group
theorem conj_pow (x g : G) (n : ℕ) : conj x (g^n)=conj x g^n := by
  induction n with
  | zero => simp [conj]
  | succ n ih => rw [pow_succ,conj_mul,ih,pow_succ]

def GT (g : G) : Prop :=
  ∃ xs : List G, xs≠[] ∧ (xs.map fun x => conj x g).prod=1

def orbitProducts (g : G) : Submonoid G where
  carrier := {a | ∃ xs : List G, (xs.map fun x => conj x g).prod=a}
  one_mem' := ⟨[],rfl⟩
  mul_mem' := by
    rintro a b ⟨xs,hx⟩ ⟨ys,hy⟩
    exact ⟨xs++ys,by rw [List.map_append,List.prod_append,hx,hy]⟩

theorem orbit_mem (g x : G) : conj x g ∈ orbitProducts g := ⟨[x],by simp⟩

theorem conj_prod (x g : G) (xs : List G) :
    conj x (xs.map fun y => conj y g).prod = ((xs.map fun y => x*y).map fun y => conj y g).prod := by
  induction xs with
  | nil => simp [conj]
  | cons y ys ih => simp only [List.map_cons,List.prod_cons,conj_mul,conj_conj,ih]

theorem orbit_conj (g x a : G) (ha : a ∈ orbitProducts g) : conj x a ∈ orbitProducts g := by
  obtain ⟨xs,rfl⟩ := ha
  exact ⟨xs.map (fun y => x*y),(conj_prod x g xs).symm⟩

theorem GT_iff_inverse_orbit (g : G) : GT g ↔ g⁻¹ ∈ orbitProducts g := by
  constructor
  · rintro ⟨xs,hn,hx⟩
    cases xs with
    | nil => contradiction
    | cons x xs =>
      simp only [List.map_cons,List.prod_cons] at hx
      have h := congrArg (conj x⁻¹) hx
      rw [conj_mul,conj_conj,inv_mul_cancel,show conj (1:G) g=g by simp [conj],conj_one,conj_prod] at h
      exact ⟨xs.map (fun y => x⁻¹*y),eq_inv_of_mul_eq_one_right h⟩
  · rintro ⟨xs,hx⟩
    refine ⟨1::xs,by simp,?_⟩
    simp only [List.map_cons,List.prod_cons,show conj (1:G) g=g by simp [conj],hx,mul_inv_cancel]

def diag (x : G) : G×G := (x,x)
def horizontal (x : G) : G×G := (x,1)

def diagonalSet (X : Set G) (g : G) : Set (G×G) :=
  diag '' X ∪ {horizontal g}
def diagonalMonoid (X : Set G) (g : G) : Submonoid (G×G) :=
  Submonoid.closure (diagonalSet X g)

def groupClosed {H : Type*} [Group H] (S : Submonoid H) : Prop := ∀ x ∈ S, x⁻¹ ∈ S

theorem every_diag (X : Set G) (g : G) (hX : ∀ x∈X, x⁻¹∈X)
    (hgen : Subgroup.closure X=⊤) (x : G) :
    diag x ∈ diagonalMonoid X g := by
  have hEq : X ∪ X⁻¹ = X := Set.union_eq_left.mpr (by intro y hy; simpa using hX y⁻¹ hy)
  have hC : (Subgroup.closure X).toSubmonoid=Submonoid.closure X := by
    rw [Subgroup.closure_toSubmonoid,hEq]
  have hh : x∈Submonoid.closure X := by rw [← hC,hgen]; trivial
  induction hh using Submonoid.closure_induction with
  | mem y hy => exact Submonoid.subset_closure (Or.inl ⟨y,hy,rfl⟩)
  | one => exact Submonoid.one_mem _
  | mul y z hy hz iy iz => exact Submonoid.mul_mem _ iy iz

theorem horizontal_orbit (X : Set G) (g : G) (hX : ∀ x∈X, x⁻¹∈X)
    (hgen : Subgroup.closure X=⊤) {a : G} (ha : a ∈ orbitProducts g) :
    horizontal a ∈ diagonalMonoid X g := by
  obtain ⟨xs,rfl⟩ := ha
  induction xs with
  | nil => exact Submonoid.one_mem _
  | cons x xs ih =>
    have hg : horizontal g ∈ diagonalMonoid X g := Submonoid.subset_closure (Or.inr rfl)
    have h1 := every_diag X g hX hgen x
    have h2 := every_diag X g hX hgen x⁻¹
    have h3 := Submonoid.mul_mem _ (Submonoid.mul_mem _ h1 hg) h2
    have hconj : diag x * horizontal g * diag x⁻¹ = horizontal (conj x g) := by ext <;> simp [diag,horizontal,conj]
    rw [hconj] at h3
    simp only [List.map_cons,List.prod_cons]
    simpa [horizontal] using (Submonoid.mul_mem _ h3 ih)

theorem diagonal_normal_form (X : Set G) (g : G) {p : G×G}
    (hp : p ∈ diagonalMonoid X g) : p.1*p.2⁻¹ ∈ orbitProducts g := by
  induction hp using Submonoid.closure_induction with
  | mem p hp =>
    rcases hp with ⟨x,hx,rfl⟩ | hp
    · simp [diag]
    · have he : p=horizontal g := hp
      subst p
      simp only [horizontal,inv_one,mul_one]
      have hh := orbit_mem g 1
      simpa [conj] using hh
  | one => simp
  | mul a b ha hb ia ib =>
    have he : (a*b).1*(a*b).2⁻¹ =
        (a.1*a.2⁻¹)*conj a.2 (b.1*b.2⁻¹) := by simp only [Prod.fst_mul,Prod.snd_mul]; unfold conj; group
    rw [he]
    exact Submonoid.mul_mem _ ia (orbit_conj _ _ _ ib)

theorem diagonal_form_iff (X : Set G) (g : G) (hX : ∀ x∈X, x⁻¹∈X)
    (hgen : Subgroup.closure X=⊤) (p : G×G) :
    p ∈ diagonalMonoid X g ↔ p.1*p.2⁻¹ ∈ orbitProducts g := by
  refine ⟨diagonal_normal_form X g,?_⟩
  intro h
  have hp := Submonoid.mul_mem (diagonalMonoid X g) (horizontal_orbit X g hX hgen h) (every_diag X g hX hgen p.2)
  have he : horizontal (p.1*p.2⁻¹)*diag p.2=p := by ext <;> simp [horizontal,diag]
  rwa [he] at hp

theorem diagonal_groupness (X : Set G) (g : G) (hX : ∀ x∈X, x⁻¹∈X)
    (hgen : Subgroup.closure X=⊤) :
    GT g ↔ groupClosed (diagonalMonoid X g) := by
  constructor
  · intro hg p hp
    have hi := (GT_iff_inverse_orbit g).mp hg
    induction hp using Submonoid.closure_induction with
    | mem p hp =>
      rcases hp with ⟨x,hx,rfl⟩ | hp
      · exact every_diag X g hX hgen x⁻¹
      · have he : p=horizontal g := hp
        subst p
        simpa [horizontal] using horizontal_orbit X g hX hgen hi
    | one => simp
    | mul a b ha hb ia ib => rw [mul_inv_rev]; exact Submonoid.mul_mem _ ib ia
  · intro h
    have hg : horizontal g ∈ diagonalMonoid X g := Submonoid.subset_closure (Or.inr rfl)
    have hi := diagonal_normal_form X g (h _ hg)
    apply (GT_iff_inverse_orbit g).mpr
    simpa [horizontal] using hi

theorem finite_power_intersection (S : Submonoid G) (K : Subgroup G)
    (hp : ∀ x∈S, ∃ n : ℕ, 0 < n ∧ x^n∈K) :
    groupClosed S ↔ groupClosed (S ⊓ K.toSubmonoid) := by
  constructor
  · intro h x hx
    exact ⟨h x hx.1,K.inv_mem hx.2⟩
  · intro h x hx
    obtain ⟨n,hn,hK⟩ := hp x hx
    have hh := h (x^n) ⟨Submonoid.pow_mem S hx n,hK⟩
    have hprod := S.mul_mem (S.pow_mem hx (n-1)) hh.1
    have he : x^(n-1)*(x^n)⁻¹=x⁻¹ := by
      obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
      simp only [Nat.succ_sub_one,pow_succ,mul_inv_rev]
      group
    rwa [he] at hprod

def norm (g : G) : ℕ → G → G
  | 0, _ => 1
  | n+1, h => h*conj g (norm g n h)

theorem norm_mem (A : Subgroup G) [A.Normal] (g h : G) (hh : h∈A) (n : ℕ) :
    norm g n h∈A := by
  induction n with
  | zero => exact A.one_mem
  | succ n ih => exact A.mul_mem hh (Subgroup.Normal.conj_mem inferInstance _ ih g)

theorem norm_mul (A : Subgroup G) [A.Normal] (hcomm : ∀ x∈A, ∀ y∈A, Commute x y)
    (g a b : G) (ha : a∈A) (hb : b∈A) (n : ℕ) :
    norm g n (a*b)=norm g n a*norm g n b := by
  induction n with
  | zero => simp [norm]
  | succ n ih =>
    rw [norm,norm,norm,ih,conj_mul]
    have hc := hcomm b hb (conj g (norm g n a))
      (Subgroup.Normal.conj_mem inferInstance _ (norm_mem A g a ha n) g)
    calc
      _ = a*(b*conj g (norm g n a))*conj g (norm g n b) := by group
      _ = _ := by rw [hc.eq]; group

theorem norm_conj (g h : G) (n : ℕ) :
    norm g n (conj g h)=conj g (norm g n h) := by
  induction n with
  | zero => simp [norm,conj]
  | succ n ih => rw [norm,norm,ih,conj_mul]

theorem norm_append (g h : G) (n : ℕ) :
    norm g (n+1) h=norm g n h*conj (g^n) h := by
  induction n with
  | zero => simp [norm,conj]
  | succ n ih =>
    rw [norm,ih,conj_mul,conj_conj,← pow_succ']
    rw [← mul_assoc,← show norm g (n+1) h = h*conj g (norm g n h) from rfl,ih]

theorem norm_shift (A : Subgroup G) [A.Normal] (hcomm : ∀ x∈A, ∀ y∈A, Commute x y)
    (g h : G) (hh : h∈A) (k : ℕ) (hk : g^k∈A) :
    norm g k (conj g h)=norm g k h := by
  rw [norm_conj]
  have hc := hcomm (g^k) hk h hh
  have he : conj (g^k) h = h := by unfold conj; rw [hc.eq]; group
  have hnorm := norm_append g h k
  rw [he,norm] at hnorm
  have hc' := hcomm (norm g k h) (norm_mem A g h hh k) h hh
  rw [hc'.eq] at hnorm
  exact mul_left_cancel hnorm

theorem norm_pow_collect (g h : G) (n : ℕ) : (h*g)^n=norm g n h*g^n := by
  induction n with
  | zero => simp [norm]
  | succ n ih =>
    rw [pow_succ',ih,norm,pow_succ']
    unfold conj
    group

theorem norm_of_commute (g h : G) (hc : Commute g h) (n : ℕ) : norm g n h=h^n := by
  induction n with
  | zero => simp [norm]
  | succ n ih =>
    rw [norm,ih,conj_pow]
    have he : conj g h=h := by unfold conj; rw [hc.eq]; group
    rw [he,pow_succ']

def correction (g x : G) : G := conj x g*g⁻¹
def collect (g : G) : List G → G
  | [] => 1
  | x::xs => correction g x * conj g (collect g xs)

theorem correction_mem_derived (g x : G) :
    correction g x ∈ ⁅(⊤ : Subgroup G),(⊤ : Subgroup G)⁆ := by
  exact Subgroup.commutator_mem_commutator (Subgroup.mem_top x) (Subgroup.mem_top g)

theorem collect_mem (A : Subgroup G) [A.Normal] (g : G)
    (hA : ∀ x, correction g x∈A) (xs : List G) :
    collect g xs∈A := by
  induction xs with
  | nil => exact A.one_mem
  | cons x xs ih => exact A.mul_mem (hA x) (Subgroup.Normal.conj_mem inferInstance _ ih g)

theorem collect_product (g : G) (xs : List G) :
    (xs.map fun x => conj x g).prod=collect g xs*g^xs.length := by
  induction xs with
  | nil => simp [collect]
  | cons x xs ih =>
    simp only [List.map_cons,List.prod_cons,List.length_cons,collect,ih,pow_succ']
    unfold correction conj
    group

theorem norm_collect_product (A : Subgroup G) [A.Normal]
    (hcomm : ∀ x∈A, ∀ y∈A, Commute x y)
    (g : G) (hA : ∀ x, correction g x∈A) (k : ℕ) (hk : g^k∈A) (xs : List G) :
    (xs.map fun x => conj x (g^k)).prod=norm g k (collect g xs)*(g^k)^xs.length := by
  induction xs with
  | nil =>
    simp only [List.map_nil,List.prod_nil,List.length_nil,collect,pow_zero,mul_one]
    rw [norm_of_commute g 1 (Commute.one_right g),one_pow]
  | cons x xs ih =>
    have hc : collect g xs∈A := collect_mem A g hA xs
    have hnc : conj g (collect g xs)∈A := Subgroup.Normal.conj_mem inferInstance _ hc g
    have hmul := norm_mul A hcomm g (correction g x) (conj g (collect g xs)) (hA x) hnc k
    have hs := norm_shift A hcomm g (collect g xs) hc k hk
    have hpow : conj x (g^k) = norm g k (correction g x)*g^k := by
      rw [conj_pow,← norm_pow_collect]
      congr 1
      unfold correction
      group
    simp only [List.map_cons,List.prod_cons,List.length_cons,collect,hmul,hs,ih,hpow,pow_succ']
    have hv := hcomm (g^k) hk (norm g k (collect g xs)) (norm_mem A g _ hc k)
    calc
      _ = norm g k (correction g x)*(g^k*norm g k (collect g xs))*(g^k)^xs.length := by group
      _ = _ := by rw [hv.eq]; group

theorem GT_power_forward (A : Subgroup G) [A.Normal]
    (hcomm : ∀ x∈A, ∀ y∈A, Commute x y)
    (g : G) (hA : ∀ x, correction g x∈A) (k : ℕ) (hk : g^k∈A) :
    GT g → GT (g^k) := by
  rintro ⟨xs,hne,hprod⟩
  have hc := collect_product g xs
  rw [hprod] at hc
  have he : collect g xs=(g^xs.length)⁻¹ := eq_inv_of_mul_eq_one_left hc.symm
  have hcomm' : Commute g (collect g xs) := by rw [he]; exact (Commute.refl g).pow_right xs.length |>.inv_right
  have hnorm := norm_collect_product A hcomm g hA k hk xs
  rw [norm_of_commute _ _ hcomm',he,inv_pow,← pow_mul,← pow_mul, Nat.mul_comm xs.length k] at hnorm
  exact ⟨xs,hne,by simpa using hnorm⟩

theorem repeat_conjugates (g : G) (k : ℕ) (xs : List G) :
    ((xs.flatMap fun x => List.replicate k x).map fun x => conj x g).prod =
      (xs.map fun x => conj x (g^k)).prod := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.flatMap_cons,List.map_append,List.prod_append,List.map_replicate,List.prod_replicate,ih,List.map_cons,List.prod_cons,conj_pow]

theorem GT_power_backward (g : G) (k : ℕ) (hk : 0 < k) :
    GT (g^k) → GT g := by
  rintro ⟨xs,hne,hprod⟩
  refine ⟨xs.flatMap (fun x => List.replicate k x),?_,(repeat_conjugates g k xs).trans hprod⟩
  cases xs with
  | nil => contradiction
  | cons x xs =>
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hk)
    simp

theorem GT_power_iff (A : Subgroup G) [A.Normal]
    (hcomm : ∀ x∈A, ∀ y∈A, Commute x y) (g : G)
    (hA : ∀ x, correction g x∈A) (k : ℕ) (hk : 0 < k) (hv : g^k∈A) :
    GT g ↔ GT (g^k) :=
  ⟨GT_power_forward A hcomm g hA k hv,GT_power_backward g k hk⟩

theorem metabelian_gt_power (g : G) (k : ℕ) (hk : 0 < k)
    (hcomm : ∀ x∈⁅(⊤ : Subgroup G),(⊤ : Subgroup G)⁆, ∀ y∈⁅(⊤ : Subgroup G),(⊤ : Subgroup G)⁆, Commute x y)
    (hv : g^k∈⁅(⊤ : Subgroup G),(⊤ : Subgroup G)⁆) :
    GT g ↔ GT (g^k) := GT_power_iff _ hcomm g (correction_mem_derived g) k hk hv

theorem GT_quotient_finite (A : Subgroup G) [A.Normal] (g : G)
    (hA : ∀ x, correction g x∈A) : GT g → IsOfFinOrder (QuotientGroup.mk' A g) := by
  rintro ⟨xs,hne,hprod⟩
  let q := QuotientGroup.mk' A
  have horbit (x : G) : q (conj x g) = q g := by
    have hh : q (correction g x)=1 := (QuotientGroup.eq_one_iff _).mpr (hA x)
    unfold correction at hh
    rw [map_mul,map_inv] at hh
    exact mul_inv_eq_one.mp hh
  have h := congrArg q hprod
  rw [MonoidHom.map_list_prod,map_one] at h
  simp only [List.map_map,Function.comp_def,horbit] at h
  change (List.map (Function.const G (q g)) xs).prod=1 at h
  rw [List.map_const,List.prod_replicate] at h
  exact isOfFinOrder_iff_pow_eq_one.mpr ⟨xs.length,List.length_pos_iff.mpr hne,h⟩

theorem metabelian_quotient_criterion (g : G)
    (hcomm : ∀ x∈⁅(⊤ : Subgroup G),(⊤ : Subgroup G)⁆,
      ∀ y∈⁅(⊤ : Subgroup G),(⊤ : Subgroup G)⁆, Commute x y) :
    GT g ↔ ∃ k : ℕ, 0 < k ∧ g^k∈⁅(⊤ : Subgroup G),(⊤ : Subgroup G)⁆ ∧ GT (g^k) := by
  let A := ⁅(⊤ : Subgroup G),(⊤ : Subgroup G)⁆
  constructor
  · intro hg
    have hh := GT_quotient_finite A g (correction_mem_derived g) hg
    obtain ⟨k,hk,hp⟩ := hh.exists_pow_eq_one
    have hv : g^k∈A := (QuotientGroup.eq_one_iff _).mp (by simpa only [map_pow,QuotientGroup.mk'_apply] using hp)
    exact ⟨k,hk,hv,(GT_power_iff A hcomm g (correction_mem_derived g) k hk hv).mp hg⟩
  · rintro ⟨k,hk,hv,hg⟩
    exact GT_power_backward g k hk hg

theorem finite_quotient_intersection (S : Submonoid G) (K : Subgroup G) [K.Normal] [Finite (G ⧸ K)] :
    groupClosed S ↔ groupClosed (S ⊓ K.toSubmonoid) := by
  apply finite_power_intersection S K
  intro x hx
  let q := QuotientGroup.mk' K
  refine ⟨orderOf (q x),orderOf_pos _,?_⟩
  apply (QuotientGroup.eq_one_iff _).mp
  simpa only [map_pow,QuotientGroup.mk'_apply] using pow_orderOf_eq_one (q x)

theorem groupClosed_image {H : Type*} [Group H] (S : Submonoid G) (q : G→*H)
    (h : groupClosed S) : groupClosed (S.map q) := by
  rintro y ⟨x,hx,rfl⟩
  exact ⟨x⁻¹,h x hx,map_inv q x⟩

theorem groupClosed_preimage {H : Type*} [Group H] (S : Submonoid H) (q : G→*H)
    (hq : Function.Surjective q) :
    groupClosed (S.comap q) ↔ groupClosed S := by
  constructor
  · intro h y hy
    obtain ⟨x,rfl⟩ := hq y
    have hx : x ∈ S.comap q := hy
    have hh := h x hx
    change q x⁻¹ ∈ S at hh
    rwa [map_inv] at hh
  · intro h x hx
    change q x⁻¹∈S
    rw [map_inv]
    exact h _ hx

section Schreier
variable {H : Type*} [Group H]

def schreierLetter (q : G→*H) (t : H→G) (f : H) (a : G) : G :=
  t f*a*(t (f*q a))⁻¹

def schreierPath (q : G→*H) (t : H→G) : H → List G → List G
  | _, [] => []
  | f, a::xs => schreierLetter q t f a :: schreierPath q t (f*q a) xs

theorem schreierLetter_kernel (q : G→*H) (t : H→G) (ht : ∀ f, q (t f)=f) (f : H) (a : G) :
    q (schreierLetter q t f a)=1 := by simp [schreierLetter,map_mul,map_inv,ht]

theorem schreierPath_product (q : G→*H) (t : H→G) (xs : List G) (f : H) :
    (schreierPath q t f xs).prod=t f*xs.prod*(t (f*q xs.prod))⁻¹ := by
  induction xs generalizing f with
  | nil => simp [schreierPath]
  | cons a xs ih =>
    simp only [schreierPath,List.prod_cons,ih,schreierLetter,map_mul]
    rw [mul_assoc f (q a) (q xs.prod)]
    group

theorem schreierPath_kernel (q : G→*H) (t : H→G) (ht : ∀ f, q (t f)=f)
    (xs : List G) (f : H) : ∀ a ∈ schreierPath q t f xs, a∈q.ker := by
  induction xs generalizing f with
  | nil => simp [schreierPath]
  | cons a xs ih =>
    intro x hx
    simp only [schreierPath,List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact schreierLetter_kernel q t ht f a
    · exact ih _ x hx

def acceptedProducts (X : Set G) (q : G→*H) (t : H→G) : Set G :=
  {z | ∃ xs : List G, (∀ x∈xs, x∈X) ∧ q xs.prod=1 ∧
    (schreierPath q t 1 xs).prod=z}

theorem schreier_exact_language (X : Set G) (q : G→*H) (t : H→G) (h1 : t 1=1) :
    acceptedProducts X q t = (↑(Submonoid.closure X) : Set G) ∩ (↑q.ker : Set G) := by
  ext z
  constructor
  · rintro ⟨xs,hxs,hq,hz⟩
    have hp := schreierPath_product q t xs 1
    rw [hq,mul_one,h1,one_mul,inv_one,mul_one] at hp
    have he : xs.prod=z := hp.symm.trans hz
    refine ⟨?_,?_⟩
    · rw [← he,Submonoid.closure_eq_image_prod]
      exact ⟨xs,hxs,rfl⟩
    · rw [← he]; exact hq
  · rintro ⟨hz,hq⟩
    obtain ⟨xs,hxs,rfl⟩ := Submonoid.exists_list_of_mem_closure hz
    change q xs.prod=1 at hq
    refine ⟨xs,hxs,hq,?_⟩
    rw [schreierPath_product,hq,mul_one,h1,one_mul,inv_one,mul_one]

theorem finite_quotient_groupness (X : Set G) (q : G→*H) [Finite H] :
    groupClosed (Submonoid.closure X) ↔ groupClosed (Submonoid.closure X ⊓ q.ker.toSubmonoid) := by
  apply finite_power_intersection (Submonoid.closure X) q.ker
  intro x hx
  refine ⟨orderOf (q x),orderOf_pos _,?_⟩
  change q (x^orderOf (q x))=1
  rw [map_pow,pow_orderOf_eq_one]

end Schreier

theorem groupClosed_iff_subgroup {H : Type*} [Group H] (S : Submonoid H) :
    groupClosed S ↔ ∃ K : Subgroup H, K.toSubmonoid=S := by
  constructor
  · intro h
    let K : Subgroup H := { S with inv_mem' := h _ }
    exact ⟨K,rfl⟩
  · rintro ⟨K,rfl⟩
    exact fun x hx => K.inv_mem hx

theorem identity_nonempty_word (X : Set G) (g : G) (hX : ∀ x∈X,x⁻¹∈X)
    (hgen : Subgroup.closure X=⊤) :
    ∃ xs : List (G×G), xs≠[] ∧ (∀ x∈xs, x∈diagonalSet X g) ∧ xs.prod=1 := by
  classical
  by_cases hn : X.Nonempty
  · obtain ⟨x,hx⟩ := hn
    refine ⟨[diag x,diag x⁻¹],by simp,?_,?_⟩
    · intro y hy
      simp at hy
      rcases hy with rfl | rfl
      · exact Or.inl ⟨x,hx,rfl⟩
      · exact Or.inl ⟨x⁻¹,hX x hx,rfl⟩
    · simp [diag]
  · have h0 : X=∅ := Set.not_nonempty_iff_eq_empty.mp hn
    rw [h0,Subgroup.closure_empty] at hgen
    have hg : g∈(⊥:Subgroup G) := hgen ▸ Subgroup.mem_top g
    have hg' : g=1 := by simpa using hg
    refine ⟨[horizontal g],by simp,?_,?_⟩
    · intro x hx
      have he : x=horizontal g := List.mem_singleton.mp hx
      exact Or.inr he
    · simp [horizontal,hg']

theorem nonempty_words (X : Set G) (g : G)
    (hX : ∀ x∈X,x⁻¹∈X) (hgen : Subgroup.closure X=⊤) (p : G×G) :
    p∈diagonalMonoid X g ↔
    ∃ xs : List (G×G), xs≠[] ∧ (∀ x∈xs,x∈diagonalSet X g) ∧ xs.prod=p := by
  constructor
  · intro hp
    obtain ⟨xs,hxs,hprod⟩ := Submonoid.exists_list_of_mem_closure hp
    by_cases hn : xs=[]
    · subst xs
      obtain ⟨ys,hy,hyX,hyprod⟩ := identity_nonempty_word X g hX hgen
      exact ⟨ys,hy,hyX,hyprod.trans hprod⟩
    · exact ⟨xs,hn,hxs,hprod⟩
  · rintro ⟨xs,hn,hxs,rfl⟩
    change xs.prod ∈ (↑(Submonoid.closure (diagonalSet X g)) : Set (G×G))
    rw [Submonoid.closure_eq_image_prod]
    exact ⟨xs,hxs,rfl⟩

end DiagonalGeneralizedTorsion

#print axioms DiagonalGeneralizedTorsion.conj_one
#print axioms DiagonalGeneralizedTorsion.conj_mul
#print axioms DiagonalGeneralizedTorsion.conj_conj
#print axioms DiagonalGeneralizedTorsion.conj_pow
#print axioms DiagonalGeneralizedTorsion.orbit_mem
#print axioms DiagonalGeneralizedTorsion.conj_prod
#print axioms DiagonalGeneralizedTorsion.orbit_conj
#print axioms DiagonalGeneralizedTorsion.GT_iff_inverse_orbit
#print axioms DiagonalGeneralizedTorsion.every_diag
#print axioms DiagonalGeneralizedTorsion.horizontal_orbit
#print axioms DiagonalGeneralizedTorsion.diagonal_normal_form
#print axioms DiagonalGeneralizedTorsion.diagonal_form_iff
#print axioms DiagonalGeneralizedTorsion.diagonal_groupness
#print axioms DiagonalGeneralizedTorsion.finite_power_intersection
#print axioms DiagonalGeneralizedTorsion.norm_mem
#print axioms DiagonalGeneralizedTorsion.norm_mul
#print axioms DiagonalGeneralizedTorsion.norm_conj
#print axioms DiagonalGeneralizedTorsion.norm_append
#print axioms DiagonalGeneralizedTorsion.norm_shift
#print axioms DiagonalGeneralizedTorsion.norm_pow_collect
#print axioms DiagonalGeneralizedTorsion.norm_of_commute
#print axioms DiagonalGeneralizedTorsion.correction_mem_derived
#print axioms DiagonalGeneralizedTorsion.collect_mem
#print axioms DiagonalGeneralizedTorsion.collect_product
#print axioms DiagonalGeneralizedTorsion.norm_collect_product
#print axioms DiagonalGeneralizedTorsion.GT_power_forward
#print axioms DiagonalGeneralizedTorsion.repeat_conjugates
#print axioms DiagonalGeneralizedTorsion.GT_power_backward
#print axioms DiagonalGeneralizedTorsion.GT_power_iff
#print axioms DiagonalGeneralizedTorsion.metabelian_gt_power
#print axioms DiagonalGeneralizedTorsion.GT_quotient_finite
#print axioms DiagonalGeneralizedTorsion.metabelian_quotient_criterion
#print axioms DiagonalGeneralizedTorsion.finite_quotient_intersection
#print axioms DiagonalGeneralizedTorsion.groupClosed_image
#print axioms DiagonalGeneralizedTorsion.groupClosed_preimage
#print axioms DiagonalGeneralizedTorsion.schreierLetter_kernel
#print axioms DiagonalGeneralizedTorsion.schreierPath_product
#print axioms DiagonalGeneralizedTorsion.schreierPath_kernel
#print axioms DiagonalGeneralizedTorsion.schreier_exact_language
#print axioms DiagonalGeneralizedTorsion.finite_quotient_groupness
#print axioms DiagonalGeneralizedTorsion.groupClosed_iff_subgroup
#print axioms DiagonalGeneralizedTorsion.identity_nonempty_word
#print axioms DiagonalGeneralizedTorsion.nonempty_words
