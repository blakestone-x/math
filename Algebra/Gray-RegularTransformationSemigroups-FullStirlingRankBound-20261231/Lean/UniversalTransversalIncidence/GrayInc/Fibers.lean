import GrayInc.Partition
namespace GrayInc
open Finset
open scoped BigOperators
variable {α : Type*} [Fintype α] [DecidableEq α]
noncomputable section

abbrev Outside (Y : Finset α) := {x : α // x∉Y}
def assign {Y : Finset α} (f : Outside Y→Y) (x : α) : Y :=
  if h : x∈Y then ⟨x,h⟩ else f ⟨x,h⟩

omit [Fintype α] in
theorem assign_inside {Y : Finset α} (f : Outside Y→Y) (x : Y) : assign f x.val=x := by
  simp [assign,x.property]

omit [Fintype α] in
theorem assign_outside {Y : Finset α} (f : Outside Y→Y) (x : Outside Y) : assign f x.val=f x := by
  simp [assign,x.property]

def fiber {Y : Finset α} (f : Outside Y→Y) (y : Y) : Finset α := univ.filter fun x=>assign f x=y

theorem mem_fiber {Y : Finset α} (f : Outside Y→Y) (x : α) (y : Y) :
    x∈fiber f y↔assign f x=y := by simp [fiber]

theorem fiber_nonempty {Y : Finset α} (f : Outside Y→Y) (y : Y) : (fiber f y).Nonempty :=
  ⟨y.val,(mem_fiber f y.val y).mpr (assign_inside f y)⟩

theorem fiber_injective {Y : Finset α} (f : Outside Y→Y) : Function.Injective (fiber f) := by
  intro y z he
  have hy := (mem_fiber f y.val y).mpr (assign_inside f y)
  rw [he,mem_fiber,assign_inside] at hy
  exact hy

def partitionsFrom {Y : Finset α} (f : Outside Y→Y) : Finset (Finset α) := univ.image (fiber f)

theorem partitionsFrom_valid {Y : Finset α} (f : Outside Y→Y) : valid (partitionsFrom f) := by
  constructor
  · intro B hB
    obtain ⟨y,_,rfl⟩ := mem_image.mp hB
    exact fiber_nonempty f y
  · intro x
    refine ⟨fiber f (assign f x),⟨mem_image_of_mem _ (mem_univ _),(mem_fiber _ _ _).mpr rfl⟩,?_⟩
    intro B hB
    obtain ⟨y,_,hy⟩ := mem_image.mp hB.1
    have hx := hB.2
    rw [←hy,mem_fiber] at hx
    rw [hx,hy]

theorem partitionsFrom_card {Y : Finset α} (f : Outside Y→Y) : (partitionsFrom f).card=Y.card := by
  rw [partitionsFrom,card_image_of_injective _ (fiber_injective f)]
  simp

theorem partitionsFrom_transversal {Y : Finset α} (f : Outside Y→Y) : transversal (partitionsFrom f) Y := by
  intro B hB
  obtain ⟨y,_,rfl⟩ := mem_image.mp hB
  refine ⟨y.val,⟨(mem_fiber _ _ _).mpr (assign_inside f y),y.property⟩,?_⟩
  intro x hx
  have he := (mem_fiber _ _ _).mp hx.1
  change assign f (⟨x,hx.2⟩ : Y).val=y at he
  rw [assign_inside] at he
  exact congrArg Subtype.val he

theorem partitionsFrom_injective {Y : Finset α} : Function.Injective (partitionsFrom (Y:=Y)) := by
  intro f g h
  funext x
  let y := f x
  have hf : fiber f y∈partitionsFrom f := mem_image_of_mem _ (mem_univ _)
  rw [h] at hf
  obtain ⟨z,_,hz⟩ := mem_image.mp hf
  have h1 := (mem_fiber f y.val y).mpr (assign_inside f y)
  rw [←hz,mem_fiber,assign_inside] at h1
  subst z
  have hx : x.val∈fiber f y := (mem_fiber _ _ _).mpr (assign_outside f x)
  rw [←hz,mem_fiber,assign_outside] at hx
  exact hx.symm

def rep {P : Finset (Finset α)} {Y : Finset α} (hY : transversal P Y) (B : P) : Y :=
  ⟨Classical.choose (hY B.val B.property),(Classical.choose_spec (hY B.val B.property)).1.2⟩

omit [Fintype α] [DecidableEq α] in
theorem rep_mem {P : Finset (Finset α)} {Y : Finset α} (hY : transversal P Y) (B : P) :
    (rep hY B).val∈B.val := (Classical.choose_spec (hY B.val B.property)).1.1

omit [Fintype α] [DecidableEq α] in
theorem rep_unique {P : Finset (Finset α)} {Y : Finset α} (hY : transversal P Y) (B : P) (y : Y) (hy : y.val∈B.val) :
    rep hY B=y := by
  apply Subtype.ext
  exact ((Classical.choose_spec (hY B.val B.property)).2 y.val ⟨hy,y.property⟩).symm

def recover {P : Finset (Finset α)} {Y : Finset α} (hP : valid P) (hY : transversal P Y) : Outside Y→Y :=
  fun x=>rep hY (block P hP x.val)

omit [Fintype α] in
theorem assign_recover {P : Finset (Finset α)} {Y : Finset α} (hP : valid P) (hY : transversal P Y) (x : α) :
    assign (recover hP hY) x=rep hY (block P hP x) := by
  by_cases hx : x∈Y
  · change assign (recover hP hY) (⟨x,hx⟩ : Y).val=_
    rw [assign_inside]
    exact (rep_unique hY (block P hP x) ⟨x,hx⟩ (mem_block P hP x)).symm
  · change assign (recover hP hY) (⟨x,hx⟩ : Outside Y).val=_
    rw [assign_outside]
    rfl

omit [Fintype α] [DecidableEq α] in
theorem rep_injective {P : Finset (Finset α)} {Y : Finset α} (hP : valid P) (hY : transversal P Y) :
    Function.Injective (rep hY) := by
  intro B C he
  have hm := rep_mem hY B
  have hn := rep_mem hY C
  rw [←he] at hn
  exact (block_unique hP hm).symm.trans (block_unique hP hn)

theorem fiber_recover {P : Finset (Finset α)} {Y : Finset α} (hP : valid P) (hY : transversal P Y) (B : P) :
    fiber (recover hP hY) (rep hY B)=B.val := by
  ext x
  rw [mem_fiber,assign_recover]
  constructor
  · intro h
    have he := rep_injective hP hY h
    rw [←he]
    exact mem_block _ _ _
  · intro h
    rw [block_unique hP h]

theorem partitionsFrom_recover {P : Finset (Finset α)} {Y : Finset α} (hP : valid P) (hY : transversal P Y) :
    partitionsFrom (recover hP hY)=P := by
  ext B
  constructor
  · intro h
    obtain ⟨y,_,hy⟩ := mem_image.mp h
    let C := block P hP y.val
    have he := rep_unique hY C y (mem_block P hP y.val)
    rw [←he,fiber_recover] at hy
    rw [←hy]
    exact C.property
  · intro h
    exact mem_image.mpr ⟨rep hY ⟨B,h⟩,mem_univ _,fiber_recover hP hY ⟨B,h⟩⟩

def kernelEquiv (Y : Finset α) :
    (Outside Y→Y) ≃ {P : Finset (Finset α) // valid P ∧ transversal P Y} :=
  Equiv.ofBijective (fun f=>⟨partitionsFrom f,partitionsFrom_valid f,partitionsFrom_transversal f⟩)
    ⟨fun _ _ h=>partitionsFrom_injective (congrArg Subtype.val h),
      fun P=>⟨recover P.property.1 P.property.2,Subtype.ext (partitionsFrom_recover P.property.1 P.property.2)⟩⟩

theorem transversal_part_card {P : Finset (Finset α)} (hP : valid P) {Y : Finset α} (hY : transversal P Y) :
    P.card=Y.card := by
  rw [←partitionsFrom_recover hP hY,partitionsFrom_card]

theorem kernel_degree (Y : Finset α) :
    Nat.card {P : Finset (Finset α) // valid P ∧ transversal P Y} = Y.card^(Fintype.card α-Y.card) := by
  classical
  letI : Fintype {P : Finset (Finset α) // valid P ∧ transversal P Y} := Fintype.ofFinite _
  letI : Fintype (Outside Y) := Fintype.ofFinite _
  rw [Nat.card_eq_fintype_card,Fintype.card_congr (kernelEquiv Y).symm,Fintype.card_fun,Fintype.card_coe]
  congr 1
  let e : Outside Y ≃ ↥(Yᶜ) :=
    ⟨fun x=>⟨x.val,Finset.mem_compl.mpr x.property⟩,fun x=>⟨x.val,Finset.mem_compl.mp x.property⟩,fun _=>rfl,fun _=>rfl⟩
  rw [Fintype.card_congr e,Fintype.card_coe,card_compl]

end
end GrayInc

#print axioms GrayInc.Outside
#print axioms GrayInc.assign
#print axioms GrayInc.assign_inside
#print axioms GrayInc.assign_outside
#print axioms GrayInc.fiber
#print axioms GrayInc.mem_fiber
#print axioms GrayInc.fiber_nonempty
#print axioms GrayInc.fiber_injective
#print axioms GrayInc.partitionsFrom
#print axioms GrayInc.partitionsFrom_valid
#print axioms GrayInc.partitionsFrom_card
#print axioms GrayInc.partitionsFrom_transversal
#print axioms GrayInc.partitionsFrom_injective
#print axioms GrayInc.rep
#print axioms GrayInc.rep_mem
#print axioms GrayInc.rep_unique
#print axioms GrayInc.recover
#print axioms GrayInc.assign_recover
#print axioms GrayInc.rep_injective
#print axioms GrayInc.fiber_recover
#print axioms GrayInc.partitionsFrom_recover
#print axioms GrayInc.kernelEquiv
#print axioms GrayInc.transversal_part_card
#print axioms GrayInc.kernel_degree
