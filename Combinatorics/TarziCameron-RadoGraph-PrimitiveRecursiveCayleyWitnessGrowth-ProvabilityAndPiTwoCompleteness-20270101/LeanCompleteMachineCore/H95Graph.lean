import H95Stage
import Mathlib.Data.Finset.Image
import Mathlib.Data.Finset.Lattice.Fold
namespace TarziCameron
open Finset
def Edge (w:ℕ→Bool) (x y:ℤ):Prop := x≠y∧w (x-y).natAbs=true
theorem edge_symmetric (w:ℕ→Bool) (x y:ℤ) : Edge w x y↔Edge w y x := by
  unfold Edge
  rw [show (y-x).natAbs=(x-y).natAbs by rw [←Int.natAbs_neg]; congr 1; ring]
  tauto
theorem edge_irrefl (w:ℕ→Bool) (x:ℤ) : ¬Edge w x x := by simp [Edge]
theorem edge_translate (w:ℕ→Bool) (x y h:ℤ) : Edge w (x+h) (y+h) ↔ Edge w x y := by
  unfold Edge
  rw [show x+h-(y+h)=x-y by ring]
  simp
def Witness (w:ℕ→Bool) (U V:Finset ℤ) (z:ℤ):Prop :=
  z∉U∧z∉V∧(∀ u∈U,Edge w z u)∧∀ v∈V,¬Edge w z v
def Extension (w:ℕ→Bool):Prop :=
  ∀ U V:Finset ℤ,Disjoint U V→∃ z,Witness w U V z
theorem natAbs_of_nonneg_eq {x:ℤ} {a:ℕ} (h:x=(a:ℤ)) : x.natAbs=a := by rw [h,Int.natAbs_natCast]
theorem universal_gives_extension {ready:ℕ→ℕ→Bool} (ht:ReadyTotal ready) :
    Extension (distanceWord ready) := by
  intro U V hdis
  let n:ℕ:=(U∪V).sup Int.natAbs
  have hn:∀ x∈U∪V,-(n:ℤ)≤x∧x≤n := by
    intro x hx
    have H:x.natAbs≤n:=Finset.le_sup (f:=Int.natAbs) hx
    omega
  let b:ℕ→Bool:=fun i=>decide ((n:ℤ)-(i:ℤ)∈U)
  obtain ⟨d,hd⟩:=universal_patterns ht (s:=2*n+1) (by omega) b
  let z:ℤ:=(d+1+n:ℕ)
  have hz:(n:ℤ)<z:=by dsimp [z];omega
  have H:∀ x∈U∪V,distanceWord ready (z-x).natAbs=b ((n:ℤ)-x).toNat := by
    intro x hx
    obtain ⟨hxl,hxu⟩:=hn x hx
    let i:=((n:ℤ)-x).toNat
    have hi:i<2*n+1:=by dsimp [i];omega
    have hie:(i:ℤ)=(n:ℤ)-x:=by dsimp [i];omega
    have hdist:(z-x).natAbs=d+i+1:=by dsimp [z];omega
    rw [hdist,distanceWord]
    exact hd i hi
  refine ⟨z,?_,?_,?_,?_⟩
  · intro hu
    have H:=hn z (mem_union_left _ hu)
    omega
  · intro hv
    have H:=hn z (mem_union_right _ hv)
    omega
  · intro u hu
    have hu':u∈U∪V:=mem_union_left _ hu
    obtain ⟨hul,huu⟩:=hn u hu'
    refine ⟨by omega,?_⟩
    rw [H u hu']
    have he:(n:ℤ)-(((n:ℤ)-u).toNat:ℤ)=u:=by omega
    change decide ((n:ℤ)-(((n:ℤ)-u).toNat:ℤ)∈U)=true
    rw [he]
    simp [hu]
  · intro v hv he
    have hv':v∈U∪V:=mem_union_right _ hv
    obtain ⟨hvl,hvu⟩:=hn v hv'
    obtain ⟨_,he⟩:=he
    rw [H v hv'] at he
    have hnot:v∉U:=fun h=>Finset.disjoint_left.mp hdis h hv
    have heq:(n:ℤ)-(((n:ℤ)-v).toNat:ℤ)=v:=by omega
    change decide ((n:ℤ)-(((n:ℤ)-v).toNat:ℤ)∈U)=true at he
    rw [heq] at he
    simp [hnot] at he
def positiveInterval (s:ℕ):Finset ℤ := (range s).image (fun x:ℕ=>(x:ℤ))
theorem positiveInterval_mem (s:ℕ) (x:ℤ) : x∈positiveInterval s ↔ 0≤x∧x<s := by
  unfold positiveInterval
  rw [mem_image]
  constructor
  · rintro ⟨a,ha,rfl⟩
    have h:=mem_range.mp ha
    omega
  · intro h
    refine ⟨x.toNat,mem_range.mpr (by omega),by omega⟩
theorem witness_run {ready:ℕ→ℕ→Bool} {s:ℕ} (hs:0<s) {z:ℤ}
    (hw:Witness (distanceWord ready) (positiveInterval s) ∅ z) :
    ∃ d,d+1≤z.natAbs∧Run ready s d := by
  have hz:¬(0≤z∧z<s):=fun h=>hw.1 ((positiveInterval_mem s z).mpr h)
  by_cases hp:0≤z
  · have hzs:(s:ℤ)≤z:=by omega
    let d:=z.natAbs-s
    have hdz:d+1≤z.natAbs:=by dsimp [d];omega
    refine ⟨d,hdz,?_⟩
    intro j hj
    let x:ℤ:=((s-1-j:ℕ):ℤ)
    have hx:x∈positiveInterval s:=(positiveInterval_mem s x).mpr (by dsimp [x];omega)
    have H:distanceWord ready (z-x).natAbs=true:=(hw.2.2.1 x hx).2
    have he:(z-x).natAbs=d+j+1:=by dsimp [d,x];omega
    rwa [he,distanceWord] at H
  · let d:=z.natAbs-1
    have hdz:d+1≤z.natAbs:=by dsimp [d];omega
    refine ⟨d,hdz,?_⟩
    intro j hj
    let x:ℤ:=(j:ℤ)
    have hx:x∈positiveInterval s:=(positiveInterval_mem s x).mpr (by dsimp [x];omega)
    have H:distanceWord ready (z-x).natAbs=true:=(hw.2.2.1 x hx).2
    have he:(z-x).natAbs=d+j+1:=by dsimp [d,x];omega
    rwa [he,distanceWord] at H
theorem extension_requires_readiness {ready:ℕ→ℕ→Bool}
    (he:Extension (distanceWord ready)) : ∀ s>0,∃ d,ready s (d+1)=true := by
  intro s hs
  obtain ⟨z,hz⟩:=he (positiveInterval s) ∅ (by simp)
  obtain ⟨d,_,hr⟩:=witness_run hs hz
  obtain ⟨t,_,ht⟩:=run_requires_ready hs hr
  exact ⟨t,ht⟩
theorem readyTotal_of_monotone {ready:ℕ→ℕ→Bool}
    (hm:∀ s a b,a≤b→ ready s a=true→ ready s b=true)
    (h:∀ s>0,∃ d,ready s (d+1)=true) : ReadyTotal ready := by
  intro s hs N
  obtain ⟨d,hd⟩:=h s hs
  exact ⟨max d N,le_max_right _ _,hm s (d+1) (max d N+1) (by omega) hd⟩
theorem extension_iff_monotone_readiness {ready:ℕ→ℕ→Bool}
    (hm:∀ s a b,a≤b→ ready s a=true→ ready s b=true) :
    Extension (distanceWord ready) ↔ ∀ s>0,∃ d,ready s (d+1)=true :=
  ⟨extension_requires_readiness,fun h=>universal_gives_extension (readyTotal_of_monotone hm h)⟩
theorem witness_threshold {ready:ℕ→ℕ→Bool} (F:ℕ→ℕ)
    (hready:∀ s d,ready s (d+1)=true→F s≤d+1)
    {s:ℕ} (hs:0<s) {z:ℤ}
    (hw:Witness (distanceWord ready) (positiveInterval s) ∅ z) : F s≤z.natAbs := by
  obtain ⟨d,hd,hr⟩:=witness_run hs hw
  exact (run_threshold F hready hs hr).trans hd
def diagonal (f:ℕ→ℕ→ℕ) (s:ℕ):ℕ:=s+1+(range s).sup (fun e=>f e s)
theorem diagonal_gt (f:ℕ→ℕ→ℕ) {e s:ℕ} (he:e<s) : f e s<diagonal f s := by
  have h:f e s≤(range s).sup (fun e=>f e s):=Finset.le_sup (f:=fun e=>f e s) (mem_range.mpr he)
  unfold diagonal;omega
theorem every_bound_eventually_exceeded {ready:ℕ→ℕ→Bool} (f:ℕ→ℕ→ℕ)
    (hready:∀ s d,ready s (d+1)=true→diagonal f s≤d+1) (e:ℕ) :
    ∀ s>e,∀ z:ℤ,Witness (distanceWord ready) (positiveInterval s) ∅ z→f e s<z.natAbs := by
  intro s hs z hz
  exact (diagonal_gt f hs).trans_le (witness_threshold (diagonal f) hready (by omega) hz)
end TarziCameron

#print axioms TarziCameron.Edge
#print axioms TarziCameron.edge_symmetric
#print axioms TarziCameron.edge_irrefl
#print axioms TarziCameron.edge_translate
#print axioms TarziCameron.Witness
#print axioms TarziCameron.Extension
#print axioms TarziCameron.natAbs_of_nonneg_eq
#print axioms TarziCameron.universal_gives_extension
#print axioms TarziCameron.positiveInterval
#print axioms TarziCameron.positiveInterval_mem
#print axioms TarziCameron.witness_run
#print axioms TarziCameron.extension_requires_readiness
#print axioms TarziCameron.readyTotal_of_monotone
#print axioms TarziCameron.extension_iff_monotone_readiness
#print axioms TarziCameron.witness_threshold
#print axioms TarziCameron.diagonal
#print axioms TarziCameron.diagonal_gt
#print axioms TarziCameron.every_bound_eventually_exceeded
