import Mathlib.GroupTheory.Sylow
import Mathlib.Tactic
open scoped Pointwise
namespace SylowSync
noncomputable section
variable {G:Type*} [Group G]
def StrongT (G:Type*) [Group G] : Prop :=
    ∀ (n:ℕ) (p:Fin n→ℕ), (∀ i,Nat.Prime (p i))→Function.Injective p→
      ∀ (P Q:∀ i,Sylow (p i) G),∃ x:G,∀ i,
        (P i:Subgroup G)⊓((x • Q i:Sylow (p i) G):Subgroup G)=⊥
def StrongD (G:Type*) [Group G] : Prop :=
    ∀ (n:ℕ) (p:Fin n→ℕ), (∀ i,Nat.Prime (p i))→Function.Injective p→
      ∀ (P Q:∀ i,Sylow (p i) G) (w:Fin n→G),∃ x:G,∀ i,
        (P i:Subgroup G)⊓((x • Q i:Sylow (p i) G):Subgroup G)≤
          (P i:Subgroup G)⊓((w i • Q i:Sylow (p i) G):Subgroup G)
theorem T_implies_D (h:StrongT G) : StrongD G := by
  intro n p hp hi P Q w
  obtain ⟨x,hx⟩:=h n p hp hi P Q
  exact ⟨x,fun i=>by rw [hx i];exact bot_le⟩
theorem mem_smul_iff {p:ℕ} (P:Sylow p G) (g z:G) :
    z∈(g • P:Sylow p G)↔g⁻¹*z*g∈P := by
  change z∈((g • P:Sylow p G):Subgroup G)↔g⁻¹*z*g∈(P:Subgroup G)
  rw [Sylow.coe_subgroup_smul,Subgroup.mem_pointwise_smul_iff_inv_smul_mem,←map_inv,
    MulAut.smul_def,MulAut.conj_apply,inv_inv]
section Kernel
variable [Finite G] (N:Subgroup G) [N.Normal]
theorem exists_kernel_sylow {p:ℕ} [Fact p.Prime] (P:Sylow p G) :
    ∃ S:Sylow p N,(S:Subgroup N)=(P:Subgroup G).comap N.subtype := by
  let R:Sylow p N:=Classical.choice Sylow.nonempty
  obtain ⟨P0,h0⟩:=(R.isPGroup'.map N.subtype).exists_le_sylow
  obtain ⟨g,hg⟩:=MulAction.IsPretransitive.exists_smul_eq (M:=G) P0 P
  let S:Sylow p N:=(MulAut.conjNormal g:MulAut N) • R
  have hle:(S:Subgroup N)≤(P:Subgroup G).comap N.subtype := by
    intro z hz
    change (z:G)∈P
    rw [←hg,mem_smul_iff]
    change z∈((MulAut.conjNormal g:MulAut N) • R:Sylow p N) at hz
    change z∈(((MulAut.conjNormal g:MulAut N) • R:Sylow p N):Subgroup N) at hz
    rw [Sylow.pointwise_smul_def,Subgroup.mem_pointwise_smul_iff_inv_smul_mem,←map_inv,MulAut.smul_def] at hz
    have hh:=h0 (Subgroup.mem_map_of_mem N.subtype hz)
    change ↑((MulAut.conjNormal g⁻¹) z)∈(P0:Subgroup G) at hh
    rw [MulAut.conjNormal_apply,inv_inv] at hh
    exact hh
  have hk:=P.isPGroup'.comap_of_injective N.subtype N.subtype_injective
  exact ⟨S,(S.is_maximal' hk hle).symm⟩
def kernelSylow (p:ℕ) (hp:Nat.Prime p) (P:Sylow p G) : Sylow p N := by
  letI:Fact p.Prime:=⟨hp⟩
  exact Classical.choose (exists_kernel_sylow N P)
theorem kernelSylow_coe (p:ℕ) (hp:Nat.Prime p) (P:Sylow p G) :
    (kernelSylow N p hp P:Subgroup N)=(P:Subgroup G).comap N.subtype := by
  letI:Fact p.Prime:=⟨hp⟩
  exact Classical.choose_spec (exists_kernel_sylow N P)
theorem mem_kernelSylow (p:ℕ) (hp:Nat.Prime p) (P:Sylow p G) (z:N) :
    z∈kernelSylow N p hp P↔(z:G)∈P := by
  change z∈(kernelSylow N p hp P:Subgroup N)↔_
  rw [kernelSylow_coe]
  rfl
def quotientSylow (p:ℕ) (hp:Nat.Prime p) (P:Sylow p G) : Sylow p (G⧸N) := by
  letI:Fact p.Prime:=⟨hp⟩
  exact P.mapSurjective (QuotientGroup.mk'_surjective N)
theorem quotientSylow_coe (p:ℕ) (hp:Nat.Prime p) (P:Sylow p G) :
    (quotientSylow N p hp P:Subgroup (G⧸N))=(P:Subgroup G).map (QuotientGroup.mk' N) := rfl
theorem mem_quotientSylow (p:ℕ) (hp:Nat.Prime p) (P:Sylow p G) (z:G) (hz:z∈P) :
    QuotientGroup.mk' N z∈quotientSylow N p hp P := by
  change QuotientGroup.mk' N z∈(quotientSylow N p hp P:Subgroup (G⧸N))
  rw [quotientSylow_coe]
  exact Subgroup.mem_map_of_mem _ hz
theorem quotient_of_conjugate (p:ℕ) (hp:Nat.Prime p) (Q:Sylow p G) (g z:G)
    (hz:z∈g • Q) :
    QuotientGroup.mk' N z∈(QuotientGroup.mk' N g) • quotientSylow N p hp Q := by
  rw [mem_smul_iff] at hz ⊢
  have hh:=mem_quotientSylow N p hp Q _ hz
  simpa only [map_mul,map_inv] using hh
theorem inside_kernel (p:ℕ) (hp:Nat.Prime p) (P Q:Sylow p G) (g z:G)
    (hdis:(quotientSylow N p hp P:Subgroup (G⧸N))⊓
      (((QuotientGroup.mk' N g) • quotientSylow N p hp Q:Sylow p (G⧸N)):Subgroup (G⧸N))=⊥)
    (hzP:z∈P) (hzQ:z∈g • Q) : z∈N := by
  have hh : QuotientGroup.mk' N z∈(quotientSylow N p hp P:Subgroup (G⧸N))⊓
      (((QuotientGroup.mk' N g) • quotientSylow N p hp Q:Sylow p (G⧸N)):Subgroup (G⧸N)) :=
    ⟨mem_quotientSylow N p hp P z hzP, quotient_of_conjugate N p hp Q g z hzQ⟩
  rw [hdis,Subgroup.mem_bot] at hh
  have he:z∈(QuotientGroup.mk' N).ker:=hh
  rwa [QuotientGroup.ker_mk'] at he
theorem kernel_conjugate_mem (p:ℕ) (hp:Nat.Prime p) (Q:Sylow p G) (a z:N) :
    z∈a • kernelSylow N p hp Q↔(z:G)∈(a:G) • Q := by
  rw [mem_smul_iff,mem_smul_iff,mem_kernelSylow]
  rfl

theorem quotient_setup (hT:StrongT (G⧸N)) (n:ℕ) (p:Fin n→ℕ)
    (hp:∀ i,Nat.Prime (p i)) (hi:Function.Injective p) (P Q:∀ i,Sylow (p i) G) :
    ∃ x0:G,∀ (i:Fin n) (a:N),(quotientSylow N (p i) (hp i) (P i):Subgroup (G⧸N))⊓
      (((QuotientGroup.mk' N ((a:G)*x0)) • quotientSylow N (p i) (hp i) (Q i):
        Sylow (p i) (G⧸N)):Subgroup (G⧸N))=⊥ := by
  obtain ⟨q,hq⟩:=hT n p hp hi (fun i=>quotientSylow N (p i) (hp i) (P i))
    (fun i=>quotientSylow N (p i) (hp i) (Q i))
  obtain ⟨x0,hx0⟩:=QuotientGroup.mk'_surjective N q
  refine ⟨x0,?_⟩
  intro i a
  have ha:(a:G)∈(QuotientGroup.mk' N).ker:=by rw [QuotientGroup.ker_mk'];exact a.property
  change QuotientGroup.mk' N (a:G)=1 at ha
  rw [map_mul,ha,one_mul,hx0]
  exact hq i
theorem D_normal_extension (hD:StrongD N) (hT:StrongT (G⧸N)) : StrongD G := by
  intro n p hp hi P Q w
  obtain ⟨x0,hx0⟩:=quotient_setup N hT n p hp hi P Q
  let KP(i:Fin n):Sylow (p i) N:=kernelSylow N (p i) (hp i) (P i)
  let KQ(i:Fin n):Sylow (p i) N:=kernelSylow N (p i) (hp i) (x0 • Q i)
  let KT(i:Fin n):Sylow (p i) N:=kernelSylow N (p i) (hp i) (w i • Q i)
  have hw:∀ i:Fin n,∃ t:N,t • KQ i=KT i := by
    intro i
    letI:Fact (p i).Prime:=⟨hp i⟩
    exact MulAction.IsPretransitive.exists_smul_eq (M:=N) (KQ i) (KT i)
  choose wN hwN using hw
  obtain ⟨a,ha⟩:=hD n p hp hi KP KQ wN
  refine ⟨(a:G)*x0,?_⟩
  intro i z hz
  have hzP:z∈P i:=hz.1
  have hzQ:z∈((a:G)*x0) • Q i:=hz.2
  have hN:z∈N:=inside_kernel N (p i) (hp i) (P i) (Q i) ((a:G)*x0) z (hx0 i a) hzP hzQ
  let zN:N:=⟨z,hN⟩
  have hzKP:zN∈KP i:=(mem_kernelSylow N (p i) (hp i) (P i) zN).2 hzP
  have hzKQ:zN∈a • KQ i := by
    apply (kernel_conjugate_mem N (p i) (hp i) (x0 • Q i) a zN).2
    rw [←mul_smul]
    exact hzQ
  have hdom:=ha i (show zN∈(KP i:Subgroup N)⊓((a • KQ i:Sylow (p i) N):Subgroup N) from ⟨hzKP,hzKQ⟩)
  rw [hwN] at hdom
  exact ⟨hzP,(mem_kernelSylow N (p i) (hp i) (w i • Q i) zN).1 hdom.2⟩
theorem T_normal_extension (hN:StrongT N) (hT:StrongT (G⧸N)) : StrongT G := by
  intro n p hp hi P Q
  obtain ⟨x0,hx0⟩:=quotient_setup N hT n p hp hi P Q
  let KP(i:Fin n):Sylow (p i) N:=kernelSylow N (p i) (hp i) (P i)
  let KQ(i:Fin n):Sylow (p i) N:=kernelSylow N (p i) (hp i) (x0 • Q i)
  obtain ⟨a,ha⟩:=hN n p hp hi KP KQ
  refine ⟨(a:G)*x0,fun i=>le_antisymm ?_ bot_le⟩
  intro z hz
  have hzP:z∈P i:=hz.1
  have hzQ:z∈((a:G)*x0) • Q i:=hz.2
  have hzN:z∈N:=inside_kernel N (p i) (hp i) (P i) (Q i) ((a:G)*x0) z (hx0 i a) hzP hzQ
  let zN:N:=⟨z,hzN⟩
  have hzKP:zN∈KP i:=(mem_kernelSylow N (p i) (hp i) (P i) zN).2 hzP
  have hzKQ:zN∈a • KQ i := by
    apply (kernel_conjugate_mem N (p i) (hp i) (x0 • Q i) a zN).2
    rw [←mul_smul]
    exact hzQ
  have hh:zN∈(KP i:Subgroup N)⊓((a • KQ i:Sylow (p i) N):Subgroup N):=⟨hzKP,hzKQ⟩
  rw [ha i,Subgroup.mem_bot] at hh
  exact Subgroup.mem_bot.2 (congrArg Subtype.val hh)
end Kernel
theorem T_subsingleton [Subsingleton G] : StrongT G := by
  intro n p hp hi P Q
  refine ⟨1,fun i=>le_antisymm ?_ bot_le⟩
  intro z hz
  exact Subgroup.mem_bot.2 (Subsingleton.elim _ _)
universe u
def TSeries (n:ℕ) (G:Type u) [Group G] : Prop :=
  match n with
  | 0 => Subsingleton G
  | k+1 => ∃ N:Subgroup G,∃ h:N.Normal,
      letI := h
      TSeries k N∧StrongT (G⧸N)
termination_by n
theorem T_of_series (n:ℕ) (G:Type u) [Group G] [Finite G] (h:TSeries n G) : StrongT G := by
  induction n generalizing G with
  | zero =>
    haveI : Subsingleton G := by simpa [TSeries] using h
    exact T_subsingleton
  | succ n ih =>
    rw [TSeries] at h
    obtain ⟨N,hn,hN,hQ⟩:=h
    letI := hn
    exact T_normal_extension N (ih N hN) hQ
theorem D_normal_series [Finite G] (N:Subgroup G) [N.Normal] (n:ℕ)
    (hD:StrongD N) (hQ:TSeries n (G⧸N)) : StrongD G :=
    D_normal_extension N hD (T_of_series n (G⧸N) hQ)

section Isomorphism
variable [Finite G] {H:Type*} [Group H] [Finite H]
def transportSylow (e:G≃*H) (p:ℕ) (hp:Nat.Prime p) (P:Sylow p G) : Sylow p H := by
  letI:Fact p.Prime:=⟨hp⟩
  exact P.mapSurjective (f:=e.toMonoidHom) e.surjective
omit [Finite H] in
theorem transportSylow_coe (e:G≃*H) (p:ℕ) (hp:Nat.Prime p) (P:Sylow p G) :
    (transportSylow e p hp P:Subgroup H)=(P:Subgroup G).map e.toMonoidHom := rfl
omit [Finite H] in
theorem transport_mem (e:G≃*H) (p:ℕ) (hp:Nat.Prime p) (P:Sylow p G) (z:G) :
    e z∈transportSylow e p hp P↔z∈P := by
  change e z∈(transportSylow e p hp P:Subgroup H)↔z∈(P:Subgroup G)
  rw [transportSylow_coe]
  exact Subgroup.mem_map_iff_mem e.injective
omit [Finite H] in
theorem transport_smul_mem (e:G≃*H) (p:ℕ) (hp:Nat.Prime p) (P:Sylow p G) (g z:G) :
    e z∈(e g) • transportSylow e p hp P↔z∈g • P := by
  rw [mem_smul_iff,mem_smul_iff,←map_inv,←map_mul,←map_mul,transport_mem]
omit [Finite G] in
theorem T_of_equiv (e:G≃*H) (h:StrongT G) : StrongT H := by
  intro n p hp hi P Q
  let P'(i:Fin n):Sylow (p i) G:=transportSylow e.symm (p i) (hp i) (P i)
  let Q'(i:Fin n):Sylow (p i) G:=transportSylow e.symm (p i) (hp i) (Q i)
  obtain ⟨x,hx⟩:=h n p hp hi P' Q'
  refine ⟨e x,fun i=>le_antisymm ?_ bot_le⟩
  intro z hz
  have hzP:e.symm z∈P' i:=(transport_mem e.symm (p i) (hp i) (P i) z).2 hz.1
  have hzQ:e.symm z∈x • Q' i := by
    have hh: e.symm z∈(e.symm (e x)) • Q' i :=
      (transport_smul_mem e.symm (p i) (hp i) (Q i) (e x) z).2 hz.2
    simpa using hh
  have hmem:e.symm z∈(P' i:Subgroup G)⊓((x • Q' i:Sylow (p i) G):Subgroup G):=⟨hzP,hzQ⟩
  rw [hx i,Subgroup.mem_bot] at hmem
  exact Subgroup.mem_bot.2 (by simpa using congrArg e hmem)
omit [Finite G] in
theorem D_of_equiv (e:G≃*H) (h:StrongD G) : StrongD H := by
  intro n p hp hi P Q w
  let P'(i:Fin n):Sylow (p i) G:=transportSylow e.symm (p i) (hp i) (P i)
  let Q'(i:Fin n):Sylow (p i) G:=transportSylow e.symm (p i) (hp i) (Q i)
  obtain ⟨x,hx⟩:=h n p hp hi P' Q' (fun i=>e.symm (w i))
  refine ⟨e x,?_⟩
  intro i z hz
  have hzP:e.symm z∈P' i:=(transport_mem e.symm (p i) (hp i) (P i) z).2 hz.1
  have hzQ:e.symm z∈x • Q' i := by
    have hh:e.symm z∈(e.symm (e x)) • Q' i :=
      (transport_smul_mem e.symm (p i) (hp i) (Q i) (e x) z).2 hz.2
    simpa using hh
  have hmem:=hx i (show e.symm z∈(P' i:Subgroup G)⊓((x • Q' i:Sylow (p i) G):Subgroup G) from ⟨hzP,hzQ⟩)
  exact ⟨hz.1,(transport_smul_mem e.symm (p i) (hp i) (Q i) (w i) z).1 hmem.2⟩
theorem T_equiv (e:G≃*H) : StrongT G↔StrongT H :=
  ⟨T_of_equiv e,T_of_equiv e.symm⟩
theorem D_equiv (e:G≃*H) : StrongD G↔StrongD H :=
  ⟨D_of_equiv e,D_of_equiv e.symm⟩

end Isomorphism
section Risk
variable [Fintype G] [DecidableEq G]
def badSet {p:ℕ} (P Q:Sylow p G) : Finset G := by
  classical exact Finset.univ.filter (fun x=>(P:Subgroup G)⊓((x • Q:Sylow p G):Subgroup G)≠⊥)
omit [DecidableEq G] in
theorem mem_badSet {p:ℕ} (P Q:Sylow p G) (x:G) :
    x∈badSet P Q↔(P:Subgroup G)⊓((x • Q:Sylow p G):Subgroup G)≠⊥ := by
  classical simp [badSet]
omit [DecidableEq G] in
theorem badSet_card_self {p:ℕ} [Fact p.Prime] (P Q:Sylow p G) :
    (badSet P Q).card=(badSet P P).card := by
  classical
  obtain ⟨g,hg⟩:=MulAction.IsPretransitive.exists_smul_eq (M:=G) P Q
  let e:Equiv.Perm G:=Equiv.mulRight g
  have he:(badSet P Q).map e.toEmbedding=badSet P P := by
    ext y
    constructor
    · intro hy
      obtain ⟨x,hx,rfl⟩:=Finset.mem_map.1 hy
      rw [mem_badSet] at hx ⊢
      change (P:Subgroup G)⊓(((x*g) • P:Sylow p G):Subgroup G)≠⊥
      rw [mul_smul,hg]
      exact hx
    · intro hy
      refine Finset.mem_map.2 ⟨e.symm y,?_,e.apply_symm_apply y⟩
      rw [mem_badSet] at hy ⊢
      rw [←hg,←mul_smul]
      have hh:e.symm y*g=y:=e.apply_symm_apply y
      rw [hh]
      exact hy
  rw [←he,Finset.card_map]
omit [DecidableEq G] in
theorem T_of_self_risk
    (hrisk:∀ (n:ℕ) (p:Fin n→ℕ), (∀ i,Nat.Prime (p i))→Function.Injective p→
      ∀ (P:∀ i,Sylow (p i) G),∑ i:Fin n,(badSet (P i) (P i)).card<Fintype.card G) :
    StrongT G := by
  classical
  intro n p hp hi P Q
  let U:Finset G:=Finset.univ.biUnion (fun i:Fin n=>badSet (P i) (Q i))
  have hcards:∑ i:Fin n,(badSet (P i) (Q i)).card=∑ i:Fin n,(badSet (P i) (P i)).card := by
    apply Finset.sum_congr rfl
    intro i _
    letI:Fact (p i).Prime:=⟨hp i⟩
    exact badSet_card_self (P i) (Q i)
  have hlt:U.card<Fintype.card G :=
    (Finset.card_biUnion_le.trans (le_of_eq hcards)).trans_lt (hrisk n p hp hi P)
  have he:∃ x:G,x∉U := by
    by_contra hn
    push Not at hn
    have hh:U=Finset.univ:=Finset.eq_univ_of_forall hn
    rw [hh,Finset.card_univ] at hlt
    exact (lt_irrefl _) hlt
  obtain ⟨x,hx⟩:=he
  refine ⟨x,fun i=>?_⟩
  by_contra hn
  apply hx
  exact Finset.mem_biUnion.2 ⟨i,Finset.mem_univ _,(mem_badSet _ _ _).2 hn⟩
end Risk
end
end SylowSync

#print axioms SylowSync.T_implies_D
#print axioms SylowSync.mem_smul_iff
#print axioms SylowSync.exists_kernel_sylow
#print axioms SylowSync.kernelSylow_coe
#print axioms SylowSync.mem_kernelSylow
#print axioms SylowSync.quotientSylow_coe
#print axioms SylowSync.mem_quotientSylow
#print axioms SylowSync.quotient_of_conjugate
#print axioms SylowSync.inside_kernel
#print axioms SylowSync.kernel_conjugate_mem
#print axioms SylowSync.quotient_setup
#print axioms SylowSync.D_normal_extension
#print axioms SylowSync.T_normal_extension
#print axioms SylowSync.T_subsingleton
#print axioms SylowSync.T_of_series
#print axioms SylowSync.D_normal_series
#print axioms SylowSync.transportSylow_coe
#print axioms SylowSync.transport_mem
#print axioms SylowSync.transport_smul_mem
#print axioms SylowSync.T_of_equiv
#print axioms SylowSync.D_of_equiv
#print axioms SylowSync.T_equiv
#print axioms SylowSync.D_equiv
#print axioms SylowSync.mem_badSet
#print axioms SylowSync.badSet_card_self
#print axioms SylowSync.T_of_self_risk
