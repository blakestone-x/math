import CliqueCover
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Combinatorics.SimpleGraph.Maps

namespace CliqueAction
open CliqueCover

structure RightAction (A B : Type*) [Group A] where
  act : B → A → B
  identity : ∀ q, act q 1=q
  associative : ∀ q g h, act (act q g) h=act q (g*h)

variable {A B : Type*} [Group A]

def stabilizer (T : RightAction A B) (q : B) : Subgroup A where
  carrier := {g | T.act q g=q}
  one_mem' := T.identity q
  mul_mem' := by
    intro g h hg hh
    change T.act q (g*h)=q
    rw [← T.associative,hg,hh]
  inv_mem' := by
    intro g hg
    change T.act q g⁻¹=q
    have h := T.associative q g g⁻¹
    change T.act q g=q at hg
    rw [hg,mul_inv_cancel,T.identity] at h
    exact h

theorem stabilizer_mem (T : RightAction A B) (q : B) (g : A) :
    g∈stabilizer T q ↔ T.act q g=q := Iff.rfl

/-- The credited classical Ivanov–Ol'shanskii property is explicit:
each nontrivial proper subgroup contains a conjugate of x. -/
def conjugateInEveryProper (x : A) : Prop :=
  ∀ S : Subgroup A, S≠⊥ → S≠⊤ → ∃ g : A, g*x*g⁻¹ ∈ S

theorem fixed_conjugate_fixed_point (T : RightAction A B) (q : B) (x g : A)
    (h : T.act q (g*x*g⁻¹)=q) :
    T.act (T.act q g) x=T.act q g := by
  have h' := congrArg (fun b => T.act b g) h
  change T.act (T.act q (g*x*g⁻¹)) g=T.act q g at h'
  rw [T.associative] at h'
  rw [mul_assoc (g*x) g⁻¹ g,inv_mul_cancel,mul_one] at h'
  rwa [T.associative]

theorem stabilizer_trivial (T : RightAction A B) (x : A)
    (hconj : conjugateInEveryProper x)
    (hfix : ∀ q, T.act q x≠q) (q : B) :
    stabilizer T q=⊥ := by
  have htop : stabilizer T q≠⊤ := by
    intro h
    have hx : x∈stabilizer T q := by rw [h]; exact Subgroup.mem_top x
    exact hfix q ((stabilizer_mem T q x).1 hx)
  by_contra hn
  obtain ⟨g,hg⟩ := hconj (stabilizer T q) hn htop
  have h := fixed_conjugate_fixed_point T q x g ((stabilizer_mem T q _).1 hg)
  exact hfix (T.act q g) h

theorem action_free (T : RightAction A B) (x : A)
    (hconj : conjugateInEveryProper x)
    (hfix : ∀ q, T.act q x≠q) :
    ∀ q g, T.act q g=q → g=1 := by
  intro q g hg
  have hmem : g∈stabilizer T q := (stabilizer_mem T q g).2 hg
  rw [stabilizer_trivial T x hconj hfix q] at hmem
  exact Subgroup.mem_bot.mp hmem

theorem orbit_injective (T : RightAction A B) (x : A)
    (hconj : conjugateInEveryProper x)
    (hfix : ∀ q, T.act q x≠q) (q : B) :
    Function.Injective (T.act q) := by
  intro g h he
  have hh := congrArg (fun b => T.act b h⁻¹) he
  change T.act (T.act q g) h⁻¹=T.act (T.act q h) h⁻¹ at hh
  rw [T.associative,T.associative,mul_inv_cancel,T.identity] at hh
  have he' := action_free T x hconj hfix q (g*h⁻¹) hh
  calc
    g = (g*h⁻¹)*h := by group
    _ = h := by rw [he',one_mul]

theorem equivariant_map_injective (T : RightAction A B) (x : A)
    (hconj : conjugateInEveryProper x) (hfix : ∀ q, T.act q x≠q)
    (ψ : A→B) (hact : ∀ g h, ψ (g*h)=T.act (ψ g) h) :
    Function.Injective ψ := by
  intro g h hh
  have he : ∀ g, ψ g=T.act (ψ 1) g := by
    intro a
    simpa using hact 1 a
  rw [he g,he h] at hh
  exact orbit_injective T x hconj hfix (ψ 1) hh

variable {V W : Type*} [DecidableEq V] [DecidableEq W] [DecidableEq A]
variable {G : SimpleGraph V} {H : SimpleGraph W}

/-- Actual finite cliques and locally bijective cover. If the canonical
image blocks encode an equivariant right action satisfying the explicit
fixed-point and subgroup premises, the original covering has no collisions. -/
theorem absolute_cover_injective (f : V→W) (h : Cover G H f)
    (F : A→Finset V) (L d : ℕ) (hf : Fibers (G:=G) F L)
    (hd : closedDegreeBound H (L+d)) (hL : 2*d<L)
    (T : RightAction A B) (x : A)
    (hconj : conjugateInEveryProper x)
    (hfix : ∀ q, T.act q x≠q)
    (ψ : A→B) (hact : ∀ g h, ψ (g*h)=T.act (ψ g) h)
    (decode : B→Finset W) (hdecode : Function.Injective decode)
    (himage : ∀ g, decode (ψ g)=(F g).image f) :
    Function.Injective f := by
  intro u v huv
  obtain ⟨g,hg⟩:=hf.covers u
  obtain ⟨k,hk⟩:=hf.covers v
  have hu : f u∈(F g).image f := Finset.mem_image.mpr ⟨u,hg,rfl⟩
  have hv : f u∈(F k).image f := Finset.mem_image.mpr ⟨v,hk,huv.symm⟩
  have hC := cover_clique_image f h (F k) (hf.isClique k)
  have he : (F k).image f=(F g).image f :=
    canonical_image_clique f h F L d hf hd hL g _ hC.1 (hC.2.trans (hf.size k)) _ hu hv
  rw [← himage,← himage] at he
  have hk' := equivariant_map_injective T x hconj hfix ψ hact (hdecode he)
  subst k
  by_contra hn
  have hAdj := hf.isClique g u hg v hk hn
  exact H.irrefl (huv ▸ h.map_adj hAdj)

/-- Full graph isomorphism under the explicit actual local cover and block
right-action premises, for arbitrary infinite or finite vertex types. -/
noncomputable def absoluteCoverIso (f : V→W) (h : Cover G H f)
    (F : A→Finset V) (L d : ℕ) (hf : Fibers (G:=G) F L)
    (hd : closedDegreeBound H (L+d)) (hL : 2*d<L)
    (T : RightAction A B) (x : A)
    (hconj : conjugateInEveryProper x) (hfix : ∀ q, T.act q x≠q)
    (ψ : A→B) (hact : ∀ g h, ψ (g*h)=T.act (ψ g) h)
    (decode : B→Finset W) (hdecode : Function.Injective decode)
    (himage : ∀ g, decode (ψ g)=(F g).image f) : G ≃g H := by
  let hi := absolute_cover_injective f h F L d hf hd hL T x hconj hfix ψ hact decode hdecode himage
  refine { Equiv.ofBijective f ⟨hi,h.surjective⟩ with map_rel_iff' := ?_ }
  intro a b
  change H.Adj (f a) (f b) ↔ G.Adj a b
  constructor
  · intro hab
    obtain ⟨z,hz,he⟩:=h.local_surjective hab
    have : z=b := hi he
    rwa [←this]
  · exact h.map_adj

end CliqueAction

#print axioms CliqueAction.stabilizer_mem
#print axioms CliqueAction.fixed_conjugate_fixed_point
#print axioms CliqueAction.stabilizer_trivial
#print axioms CliqueAction.action_free
#print axioms CliqueAction.orbit_injective
#print axioms CliqueAction.equivariant_map_injective
#print axioms CliqueAction.absolute_cover_injective
#print axioms CliqueAction.absoluteCoverIso
