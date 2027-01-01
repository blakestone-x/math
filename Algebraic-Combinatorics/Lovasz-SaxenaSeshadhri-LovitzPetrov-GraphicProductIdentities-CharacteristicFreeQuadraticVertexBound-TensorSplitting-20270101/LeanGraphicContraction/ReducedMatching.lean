import ComponentSizes
namespace GraphicRank
open Classical
variable {V K E I:Type*} [Field K] [Fintype E]
def singletonVertex (G:SimpleGraph V) (u:V) : Prop :=
  ∀ t,G.connectedComponentMk t=G.connectedComponentMk u→t=u
noncomputable def quotientPair (G:SimpleGraph V) (ends:E→V×V) (e:E) : Finset G.ConnectedComponent :=
  {G.connectedComponentMk (ends e).1,G.connectedComponentMk (ends e).2}
noncomputable def classMultiplicity (G:SimpleGraph V) (ends:E→V×V) (m:I→E→ℕ) (j:I) (e:E) : ℕ :=
  ∑ f,if quotientPair G ends f=quotientPair G ends e then m j f else 0
omit [Fintype E] in theorem singleton_pair_unique (G:SimpleGraph V) (ends:E→V×V)
    (hinj:Function.Injective (fun e=>({(ends e).1,(ends e).2}:Finset V)))
    {e f:E} (huv:(ends e).1≠(ends e).2)
    (hu:singletonVertex G (ends e).1) (hv:singletonVertex G (ends e).2)
    (h:quotientPair G ends f=quotientPair G ends e) : f=e := by
  apply hinj
  change ({(ends f).1,(ends f).2}:Finset V)={(ends e).1,(ends e).2}
  have hw:G.connectedComponentMk (ends f).1∈quotientPair G ends e:=by rw [←h]; simp [quotientPair]
  have hz:G.connectedComponentMk (ends f).2∈quotientPair G ends e:=by rw [←h]; simp [quotientPair]
  simp only [quotientPair,Finset.mem_insert,Finset.mem_singleton] at hw hz
  have hn:G.connectedComponentMk (ends e).1≠G.connectedComponentMk (ends e).2:=fun H=>huv (hu _ H.symm).symm
  rcases hw with hw|hw <;> rcases hz with hz|hz
  · have H:=h
    unfold quotientPair at H
    rw [hw,hz] at H
    have Hmem:G.connectedComponentMk (ends e).2∈({G.connectedComponentMk (ends e).1,G.connectedComponentMk (ends e).2}:Finset G.ConnectedComponent):=by simp
    rw [←H] at Hmem
    have Hbad:G.connectedComponentMk (ends e).2=G.connectedComponentMk (ends e).1:=by simpa using Hmem
    exact False.elim (hn Hbad.symm)
  · rw [hu _ hw,hv _ hz]
  · rw [hv _ hw,hu _ hz,Finset.pair_comm]
  · have H:=h
    unfold quotientPair at H
    rw [hw,hz] at H
    have Hmem:G.connectedComponentMk (ends e).1∈({G.connectedComponentMk (ends e).1,G.connectedComponentMk (ends e).2}:Finset G.ConnectedComponent):=by simp
    rw [←H] at Hmem
    exact False.elim (hn (by simpa using Hmem))
theorem singleton_classMultiplicity (G:SimpleGraph V) (ends:E→V×V) (m:I→E→ℕ) (j:I)
    (hinj:Function.Injective (fun e=>({(ends e).1,(ends e).2}:Finset V)))
    {e:E} (huv:(ends e).1≠(ends e).2)
    (hu:singletonVertex G (ends e).1) (hv:singletonVertex G (ends e).2) :
    classMultiplicity G ends m j e=m j e := by
  unfold classMultiplicity
  rw [Finset.sum_eq_single e]
  · simp
  · intro f _ hne
    simp [show quotientPair G ends f≠quotientPair G ends e from fun H=>hne (singleton_pair_unique G ends hinj huv hu hv H)]
  · simp
theorem reduced_matching_no_singleton_edge (G:SimpleGraph V) (ends:E→V×V) (m:I→E→ℕ)
    (hinj:Function.Injective (fun e=>({(ends e).1,(ends e).2}:Finset V)))
    (hred:∀ e,∃ j,m j e=0)
    (hmatching:∀ (e:E) (j k:I), (ends e).1≠(ends e).2→
       G.connectedComponentMk (ends e).1≠G.connectedComponentMk (ends e).2→
       classMultiplicity G ends m j e=classMultiplicity G ends m k e)
    {e:E} (huv:(ends e).1≠(ends e).2)
    (hu:singletonVertex G (ends e).1) (hv:singletonVertex G (ends e).2) :
    ∀ j,m j e=0 := by
  obtain ⟨k,hk⟩:=hred e
  intro j
  have hn:G.connectedComponentMk (ends e).1≠G.connectedComponentMk (ends e).2:=fun H=>huv (hu _ H.symm).symm
  have H:=hmatching e j k huv hn
  rw [singleton_classMultiplicity G ends m j hinj huv hu hv,
      singleton_classMultiplicity G ends m k hinj huv hu hv,hk] at H
  exact H
end GraphicRank

#print axioms GraphicRank.singletonVertex
#print axioms GraphicRank.quotientPair
#print axioms GraphicRank.classMultiplicity
#print axioms GraphicRank.singleton_pair_unique
#print axioms GraphicRank.singleton_classMultiplicity
#print axioms GraphicRank.reduced_matching_no_singleton_edge
