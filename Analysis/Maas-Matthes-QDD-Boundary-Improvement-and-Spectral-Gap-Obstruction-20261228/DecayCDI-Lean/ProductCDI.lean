import WeightedCDI
open scoped BigOperators Interval
namespace ProductCDI
open MeshCDI WeightedCDI
noncomputable section
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false

structure Network (V E:Type*) where
  mass:V→ℝ
  left:E→V
  right:E→V
  conductance:E→ℝ
  mass_pos:∀x,0<mass x
  conductance_nonneg:∀e,0≤conductance e

namespace Network
variable {V E:Type*} [Fintype V] [Fintype E] [DecidableEq V]

def lap (G:Network V E) (f:V→ℝ) (x:V) :=
  (∑e:E, ((if G.left e=x then G.conductance e*(f (G.right e)-f x) else 0)+
          (if G.right e=x then G.conductance e*(f (G.left e)-f x) else 0)))/G.mass x

def info (G:Network V E) (f:V→ℝ) :=
  ∑e:E,G.conductance e*Psi (f (G.left e)) (f (G.right e))

def rawJ (G:Network V E) (f:V→ℝ) :=
  ∑e:E,G.conductance e*(-gradX (f (G.left e)) (f (G.right e))*G.lap f (G.left e)-
                         gradY (f (G.left e)) (f (G.right e))*G.lap f (G.right e))

def HasCDI (G:Network V E) (r:ℝ) : Prop :=
  ∀ f : V → ℝ, (∀ x, 0 < f x) → r * G.info f ≤ G.rawJ f

theorem ibp (G:Network V E) (u f:V→ℝ) :
    -(∑x:V,G.mass x*u x*G.lap f x)=
      ∑e:E,G.conductance e*(u (G.left e)-u (G.right e))*(f (G.left e)-f (G.right e)) := by
  unfold lap
  have he (x:V):G.mass x*u x*((∑e:E,
    ((if G.left e=x then G.conductance e*(f (G.right e)-f x) else 0)+
    (if G.right e=x then G.conductance e*(f (G.left e)-f x) else 0)))/G.mass x)=
    u x*(∑e:E,((if G.left e=x then G.conductance e*(f (G.right e)-f x) else 0)+
    (if G.right e=x then G.conductance e*(f (G.left e)-f x) else 0))) :=by
      field_simp [(G.mass_pos x).ne']
  simp_rw [he,Finset.mul_sum]
  rw [Finset.sum_comm]
  rw [←Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro e he
  simp only [mul_add,Finset.sum_add_distrib,mul_ite,mul_zero]
  rw [Finset.sum_ite_eq,Finset.sum_ite_eq]
  simp only [Finset.mem_univ,if_true]
  ring

variable {W F:Type*} [Fintype W] [Fintype F] [DecidableEq W]

def prod (G:Network V E) (H:Network W F) : Network (V×W) ((E×W) ⊕ (V×F)) where
  mass:=fun p=>G.mass p.1*H.mass p.2
  left:=fun e=>match e with
    | .inl (e,y)=>(G.left e,y)
    | .inr (x,e)=>(x,H.left e)
  right:=fun e=>match e with
    | .inl (e,y)=>(G.right e,y)
    | .inr (x,e)=>(x,H.right e)
  conductance:=fun e=>match e with
    | .inl (e,y)=>G.conductance e*H.mass y
    | .inr (x,e)=>G.mass x*H.conductance e
  mass_pos:=fun p=>mul_pos (G.mass_pos _) (H.mass_pos _)
  conductance_nonneg:=by
    intro e
    cases e with
    | inl p=>exact mul_nonneg (G.conductance_nonneg _) (H.mass_pos _).le
    | inr p=>exact mul_nonneg (G.mass_pos _).le (H.conductance_nonneg _)

def sliceV (f:V×W→ℝ) (y:W) (x:V):=f (x,y)
def sliceW (f:V×W→ℝ) (x:V) (y:W):=f (x,y)

theorem prod_lap (G:Network V E) (H:Network W F) (f:V×W→ℝ) (x:V) (y:W) :
    (G.prod H).lap f (x,y)=G.lap (sliceV f y) x+H.lap (sliceW f x) y := by
  unfold lap
  simp only [Fintype.sum_sum_type,Fintype.sum_prod_type,prod]
  have h1 (e:E):
      (∑y':W,((if (G.left e,y')=(x,y) then G.conductance e*H.mass y'*(f (G.right e,y')-f (x,y)) else 0)+
        (if (G.right e,y')=(x,y) then G.conductance e*H.mass y'*(f (G.left e,y')-f (x,y)) else 0)))=
      H.mass y*((if G.left e=x then G.conductance e*(f (G.right e,y)-f (x,y)) else 0)+
        (if G.right e=x then G.conductance e*(f (G.left e,y)-f (x,y)) else 0)) := by
    simp only [Prod.mk.injEq,ite_and,Finset.sum_add_distrib]
    by_cases hl:G.left e=x <;> by_cases hr:G.right e=x <;>
      simp [hl,hr,Finset.sum_ite_eq'] <;> ring
  have h2 (e:F):
      (∑x':V,((if (x',H.left e)=(x,y) then G.mass x'*H.conductance e*(f (x',H.right e)-f (x,y)) else 0)+
        (if (x',H.right e)=(x,y) then G.mass x'*H.conductance e*(f (x',H.left e)-f (x,y)) else 0)))=
      G.mass x*((if H.left e=y then H.conductance e*(f (x,H.right e)-f (x,y)) else 0)+
        (if H.right e=y then H.conductance e*(f (x,H.left e)-f (x,y)) else 0)) := by
    simp only [Prod.mk.injEq,and_comm (a:=_ = x),ite_and,Finset.sum_add_distrib]
    by_cases hl:H.left e=y <;> by_cases hr:H.right e=y <;>
      simp [hl,hr,Finset.sum_ite_eq'] <;> ring
  rw [Finset.sum_comm (s:=(Finset.univ : Finset V)) (t:=(Finset.univ : Finset F))]
  simp_rw [h1,h2,←Finset.mul_sum]
  unfold sliceV sliceW
  field_simp [(G.mass_pos x).ne',(H.mass_pos y).ne']

def negGrad (G:Network V E) (f k:V→ℝ) :=
  ∑e:E,G.conductance e*(-gradX (f (G.left e)) (f (G.right e))*k (G.left e)-
      gradY (f (G.left e)) (f (G.right e))*k (G.right e))

theorem negGrad_add (G:Network V E) (f k l:V→ℝ) :
    G.negGrad f (fun x=>k x+l x)=G.negGrad f k+G.negGrad f l := by
  unfold negGrad
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro e he
  ring

theorem prod_info (G:Network V E) (H:Network W F) (f:V×W→ℝ) :
    (G.prod H).info f=(∑y:W,H.mass y*G.info (sliceV f y))+(∑x:V,G.mass x*H.info (sliceW f x)) := by
  unfold info sliceV sliceW
  simp only [Fintype.sum_sum_type,Fintype.sum_prod_type,prod,Finset.mul_sum]
  congr 1
  · rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro y hy
    apply Finset.sum_congr rfl
    intro e he
    ring
  · apply Finset.sum_congr rfl
    intro x hx
    apply Finset.sum_congr rfl
    intro e he
    ring

theorem prod_negGrad (G:Network V E) (H:Network W F) (f k:V×W→ℝ) :
    (G.prod H).negGrad f k=(∑y:W,H.mass y*G.negGrad (sliceV f y) (sliceV k y))+
      (∑x:V,G.mass x*H.negGrad (sliceW f x) (sliceW k x)) := by
  unfold negGrad sliceV sliceW
  simp only [Fintype.sum_sum_type,Fintype.sum_prod_type,prod,Finset.mul_sum]
  congr 1
  · rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro y hy
    apply Finset.sum_congr rfl
    intro e he
    ring
  · apply Finset.sum_congr rfl
    intro x hx
    apply Finset.sum_congr rfl
    intro e he
    ring

theorem cross_nonnegative (G:Network V E) (H:Network W F) (f:V×W→ℝ) (hf:∀p,0<f p) :
    0≤∑y:W,H.mass y*G.negGrad (sliceV f y) (fun x=>H.lap (sliceW f x) y) := by
  unfold negGrad sliceV
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_nonneg
  intro e he
  let u:=sliceW f (G.left e)
  let v:=sliceW f (G.right e)
  let gx:=fun y=>gradX (u y) (v y)
  let gy:=fun y=>gradY (u y) (v y)
  have hconv :
      (∑y:W,H.mass y*(G.conductance e*(-gx y*H.lap u y-gy y*H.lap v y)))=
      G.conductance e*((-(∑y:W,H.mass y*gx y*H.lap u y))+
                         (-(∑y:W,H.mass y*gy y*H.lap v y))) := by
    simp only [mul_add,Finset.mul_sum,←Finset.sum_neg_distrib,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro y hy
    ring
  change 0≤∑y:W,H.mass y*(G.conductance e*(-gx y*H.lap u y-gy y*H.lap v y))
  rw [hconv,H.ibp,H.ibp]
  apply mul_nonneg (G.conductance_nonneg e)
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_nonneg
  intro k hk
  let x:=H.left k
  let y:=H.right k
  have hpair:=paired_shift (u x) (v x) (u y) (v y)
  have hn1:=Bregman_nonnegative (u x) (v x) (u y) (v y) (hf _) (hf _) (hf _) (hf _)
  have hn2:=Bregman_nonnegative (u y) (v y) (u x) (v x) (hf _) (hf _) (hf _) (hf _)
  have hp : 0≤linShift (u x) (v x) (u y) (v y)+linShift (u y) (v y) (u x) (v x) := by
    rw [hpair]
    exact add_nonneg hn1 hn2
  have hc:=mul_nonneg (H.conductance_nonneg k) hp
  change 0≤H.conductance k*(gx x-gx y)*(u x-u y)+H.conductance k*(gy x-gy y)*(v x-v y)
  unfold gx gy
  unfold linShift at hc
  convert hc using 1;ring

theorem info_nonnegative (G:Network V E) (f:V→ℝ) (hf:∀x,0<f x) : 0≤G.info f := by
  unfold info
  exact Finset.sum_nonneg (fun e he=>mul_nonneg (G.conductance_nonneg e) (Psi_nonnegative (hf _) (hf _)))

theorem tensor_CDI (G:Network V E) (H:Network W F) (rG rH r:ℝ)
    (hG:G.HasCDI rG) (hH:H.HasCDI rH) (hrG:r≤rG) (hrH:r≤rH) :
    (G.prod H).HasCDI r := by
  intro f hf
  have hcross1:=cross_nonnegative G H f hf
  have hcross2:=cross_nonnegative H G (fun p:W×V=>f (p.2,p.1)) (fun p=>hf _)
  have hcross2' : 0≤∑x:V,G.mass x*H.negGrad (sliceW f x) (fun y=>G.lap (sliceV f y) x) := hcross2
  have hV (y:W):r*G.info (sliceV f y)≤G.rawJ (sliceV f y) :=
    (mul_le_mul_of_nonneg_right hrG (info_nonnegative G _ (fun x=>hf _))).trans (hG _ (fun x=>hf _))
  have hW (x:V):r*H.info (sliceW f x)≤H.rawJ (sliceW f x) :=
    (mul_le_mul_of_nonneg_right hrH (info_nonnegative H _ (fun y=>hf _))).trans (hH _ (fun y=>hf _))
  have hVsum:=Finset.sum_le_sum (s:=Finset.univ) (fun y (_:y∈Finset.univ)=>mul_le_mul_of_nonneg_left (hV y) (H.mass_pos y).le)
  have hWsum:=Finset.sum_le_sum (s:=Finset.univ) (fun x (_:x∈Finset.univ)=>mul_le_mul_of_nonneg_left (hW x) (G.mass_pos x).le)
  rw [prod_info]
  change _≤(G.prod H).negGrad f ((G.prod H).lap f)
  rw [prod_negGrad]
  have hv (y:W):sliceV ((G.prod H).lap f) y=(fun x=>G.lap (sliceV f y) x+H.lap (sliceW f x) y) := by
    funext x
    exact prod_lap G H f x y
  have hw (x:V):sliceW ((G.prod H).lap f) x=(fun y=>H.lap (sliceW f x) y+G.lap (sliceV f y) x) := by
    funext y
    exact (prod_lap G H f x y).trans (add_comm _ _)
  simp_rw [hv,hw,negGrad_add,mul_add,Finset.sum_add_distrib]
  change r*(∑j:W,H.mass j*G.info (sliceV f j))+r*(∑i:V,G.mass i*H.info (sliceW f i)) ≤
    ((∑j:W,H.mass j*G.rawJ (sliceV f j))+(∑j:W,H.mass j*G.negGrad (sliceV f j) (fun i=>H.lap (sliceW f i) j)))+
    ((∑i:V,G.mass i*H.rawJ (sliceW f i))+(∑i:V,G.mass i*H.negGrad (sliceW f i) (fun j=>G.lap (sliceV f j) i)))
  have h1 : r*(∑j:W,H.mass j*G.info (sliceV f j))≤∑j:W,H.mass j*G.rawJ (sliceV f j):=by
    rw [Finset.mul_sum]
    convert hVsum using 1
    apply Finset.sum_congr rfl
    intro j hj
    ring
  have h2 : r*(∑i:V,G.mass i*H.info (sliceW f i))≤∑i:V,G.mass i*H.rawJ (sliceW f i):=by
    rw [Finset.mul_sum]
    convert hWsum using 1
    apply Finset.sum_congr rfl
    intro i hi
    ring
  linarith

def scale (G:Network V E) (s:ℝ) (hs:0≤s) : Network V E where
  mass:=G.mass
  left:=G.left
  right:=G.right
  conductance:=fun e=>s*G.conductance e
  mass_pos:=G.mass_pos
  conductance_nonneg:=fun e=>mul_nonneg hs (G.conductance_nonneg e)

theorem scale_lap (G:Network V E) (s:ℝ) (hs:0≤s) (f:V→ℝ) (x:V) :
    (G.scale s hs).lap f x=s*G.lap f x := by
  unfold lap
  simp only [scale]
  rw [←mul_div_assoc,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro e he
  by_cases hl:G.left e=x <;> by_cases hr:G.right e=x <;> simp [hl,hr] <;> ring

theorem scale_info (G:Network V E) (s:ℝ) (hs:0≤s) (f:V→ℝ) :
    (G.scale s hs).info f=s*G.info f := by
  unfold info
  simp only [scale,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro e he
  ring

theorem scale_rawJ (G:Network V E) (s:ℝ) (hs:0≤s) (f:V→ℝ) :
    (G.scale s hs).rawJ f=s^2*G.rawJ f := by
  unfold rawJ
  simp only [scale,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro e he
  change (s*G.conductance e)*(-gradX (f (G.left e)) (f (G.right e))*(G.scale s hs).lap f (G.left e)-
    gradY (f (G.left e)) (f (G.right e))*(G.scale s hs).lap f (G.right e))=_
  rw [scale_lap,scale_lap]
  ring

theorem scale_CDI (G:Network V E) (s r:ℝ) (hs:0≤s) (h:G.HasCDI r) :
    (G.scale s hs).HasCDI (s*r) := by
  intro f hf
  rw [scale_info,scale_rawJ]
  have h1:=mul_le_mul_of_nonneg_left (h f hf) (sq_nonneg s)
  convert h1 using 1;ring

end Network

def natExtension (n:ℕ) (f:Fin (n+1)→ℝ) (j:ℕ) :=
  if h:j<n+1 then f ⟨j,h⟩ else 0

theorem natExtension_pos (n:ℕ) (f:Fin (n+1)→ℝ) (hf:∀x,0<f x) (j:ℕ) (hj:j≤n) :
    0<natExtension n f j := by
  unfold natExtension
  rw [dif_pos (by omega:j<n+1)]
  exact hf _

theorem natExtension_val (n:ℕ) (f:Fin (n+1)→ℝ) (j:Fin (n+1)) :
    natExtension n f j.val=f j := by simp [natExtension,j.isLt]

def pathNet (n:ℕ) (h W:ℝ) (V:ℕ→ℝ) (hh:0<h) (hW:0<W) : Network (Fin (n+1)) (Fin n) where
  mass:=fun j=>sPi h W V j.val
  left:=Fin.castSucc
  right:=Fin.succ
  conductance:=fun j=>sC h W V j.val
  mass_pos:=by intro j;unfold sPi;positivity
  conductance_nonneg:=by intro j;unfold sC;positivity

theorem path_sum_left (n:ℕ) (x:Fin (n+1)) (g:Fin n→ℝ) :
    (∑e:Fin n,if e.castSucc=x then g e else 0) =
    if h:x.val<n then g ⟨x.val,h⟩ else 0 := by
  split
  · rename_i hx
    rw [Finset.sum_eq_single (⟨x.val,hx⟩:Fin n)]
    · have he:(⟨x.val,hx⟩:Fin n).castSucc=x:=Fin.ext rfl
      rw [if_pos he]
    · intro e he hne
      apply if_neg
      intro heq
      apply hne
      exact Fin.ext (show e.val=x.val from congrArg (fun t:Fin (n+1)=>t.val) heq)
    · simp
  · rename_i hx
    apply Finset.sum_eq_zero
    intro e he
    apply if_neg
    intro heq
    have hval:=congrArg Fin.val heq
    exact hx (hval ▸ e.isLt)

theorem path_sum_right (n:ℕ) (x:Fin (n+1)) (g:Fin n→ℝ) :
    (∑e:Fin n,if e.succ=x then g e else 0) =
    if h:0<x.val then g ⟨x.val-1,by have:=x.isLt;omega⟩ else 0 := by
  split
  · rename_i hx
    let e0:Fin n:=⟨x.val-1,by have:=x.isLt;omega⟩
    have he0:e0.succ=x:=Fin.ext (by dsimp [e0];omega)
    rw [Finset.sum_eq_single e0]
    · rw [if_pos he0]
    · intro e he hne
      apply if_neg
      intro heq
      apply hne
      apply Fin.ext
      have hh:=congrArg Fin.val heq
      change e.val+1=x.val at hh
      dsimp [e0]
      omega
    · simp
  · rename_i hx
    apply Finset.sum_eq_zero
    intro e he
    apply if_neg
    intro heq
    have h:=congrArg Fin.val heq
    change e.val+1=x.val at h
    omega

theorem actual_path_lap (n:ℕ) (h W:ℝ) (V:ℕ→ℝ) (hh:0<h) (hW:0<W)
    (f:Fin (n+1)→ℝ) (x:Fin (n+1)) :
    (pathNet n h W V hh hW).lap f x=L (sA n h V) (sB n h V) (natExtension n f) x.val := by
  let p:=sPi h W V x.val
  have hp:0<p:=by unfold p sPi;positivity
  have hL : (∑e:Fin n,if e.castSucc=x then sC h W V e.val*(f e.succ-f x) else 0) =
      p*sA n h V x.val*(natExtension n f (x.val+1)-natExtension n f x.val) := by
    rw [path_sum_left]
    by_cases hx:x.val<n
    · rw [dif_pos hx]
      have hc:=source_conductance_left n h W V x.val hh hx
      change sC h W V x.val*(f (Fin.succ (⟨x.val,hx⟩:Fin n))-f x)=_
      rw [←hc,natExtension_val]
      have hval:natExtension n f (x.val+1)=f (Fin.succ (⟨x.val,hx⟩:Fin n)):=by
        unfold natExtension
        rw [dif_pos (by omega:x.val+1<n+1)]
        rfl
      rw [hval]
    · rw [dif_neg hx]
      have h0:sA n h V x.val=0:=by simp [sA,hx]
      rw [h0]
      ring
  have hR : (∑e:Fin n,if e.succ=x then sC h W V e.val*(f e.castSucc-f x) else 0) =
      p*sB n h V x.val*(natExtension n f (x.val-1)-natExtension n f x.val) := by
    rw [path_sum_right]
    by_cases hx:0<x.val
    · rw [dif_pos hx]
      have hx':x.val-1<n:=by have:=x.isLt;omega
      have hc:=source_conductance_right n h W V (x.val-1) hh hx'
      rw [show x.val-1+1=x.val by omega] at hc
      change sC h W V (x.val-1)*(f (Fin.castSucc (⟨x.val-1,hx'⟩:Fin n))-f x)=_
      rw [←hc,natExtension_val]
      have hval:natExtension n f (x.val-1)=f (Fin.castSucc (⟨x.val-1,hx'⟩:Fin n)):=by
        unfold natExtension
        rw [dif_pos (by omega:x.val-1<n+1)]
        rfl
      rw [hval]
    · rw [dif_neg hx]
      have h0:sB n h V x.val=0:=by simp [sB,hx]
      rw [h0]
      ring
  unfold Network.lap
  simp only [pathNet,Finset.sum_add_distrib]
  rw [hL,hR]
  unfold L
  change (p*sA n h V x.val*(natExtension n f (x.val+1)-natExtension n f x.val)+
    p*sB n h V x.val*(natExtension n f (x.val-1)-natExtension n f x.val))/p=_
  field_simp [hp.ne']

theorem actual_path_info (n:ℕ) (h W:ℝ) (V:ℕ→ℝ) (hh:0<h) (hW:0<W)
    (f:Fin (n+1)→ℝ) :
    (pathNet n h W V hh hW).info f=weightedInfo n (sC h W V) (natExtension n f) := by
  unfold Network.info weightedInfo
  simp only [pathNet]
  rw [←Fin.sum_univ_eq_sum_range (fun j=>sC h W V j*Psi (natExtension n f j) (natExtension n f (j+1)))]
  apply Finset.sum_congr rfl
  intro j hj
  rw [show natExtension n f j.val=f j.castSucc from natExtension_val n f j.castSucc,
      show natExtension n f (j.val+1)=f j.succ from natExtension_val n f j.succ]

theorem actual_path_rawJ (n:ℕ) (h W:ℝ) (V:ℕ→ℝ) (hh:0<h) (hW:0<W)
    (f:Fin (n+1)→ℝ) :
    (pathNet n h W V hh hW).rawJ f=rawJ n (sA n h V) (sB n h V) (sC h W V) (natExtension n f) := by
  unfold Network.rawJ rawJ
  simp only [pathNet]
  -- preserve pathNet in the two actual generator terms
  rw [←Fin.sum_univ_eq_sum_range (fun j=>sC h W V j*(-gradX (natExtension n f j) (natExtension n f (j+1))*
    L (sA n h V) (sB n h V) (natExtension n f) j-
    gradY (natExtension n f j) (natExtension n f (j+1))*L (sA n h V) (sB n h V) (natExtension n f) (j+1)))]
  apply Finset.sum_congr rfl
  intro j hj
  rw [show natExtension n f j.val=f j.castSucc from natExtension_val n f j.castSucc,
      show natExtension n f (j.val+1)=f j.succ from natExtension_val n f j.succ]
  have h1:=actual_path_lap n h W V hh hW f j.castSucc
  have h2:=actual_path_lap n h W V hh hW f j.succ
  change sC h W V j.val*(-gradX (f j.castSucc) (f j.succ)*(pathNet n h W V hh hW).lap f j.castSucc-
    gradY (f j.castSucc) (f j.succ)*(pathNet n h W V hh hW).lap f j.succ)=_
  rw [h1,h2]
  rfl

structure Axis where
  n:ℕ
  n_pos:1≤n
  length:ℝ
  length_pos:0<length
  lam:ℝ
  lam_nonneg:0≤lam
  lo:ℝ
  hi:ℝ
  V:ℝ→ℝ
  cont:ContinuousOn V (Set.Icc 0 1)
  stronglyConvex:ConvexOn ℝ (Set.Icc 0 1) (fun x=>V x-lam*x^2/2)
  bounds:∀ x∈Set.Icc (0:ℝ) 1,lo≤V x ∧ V x≤hi

namespace Axis

def h (A:Axis) :ℝ := 1/(A.n+1:ℝ)
theorem h_pos (A:Axis):0<A.h:=by unfold h;positivity
def Vh (A:Axis):ℕ→ℝ:=cellAverage A.h A.V
def W (A:Axis):ℝ:=sourceNormalizer A.n A.h A.Vh
theorem W_pos (A:Axis):0<A.W:=sourceNormalizer_positive A.n A.h A.Vh A.h_pos
def unitNet (A:Axis):Network (Fin (A.n+1)) (Fin A.n):=pathNet A.n A.h A.W A.Vh A.h_pos A.W_pos
def unitRate (A:Axis):ℝ:=4*st A.h A.lam/A.h^2+Real.exp (-3*(A.hi-A.lo)/2-A.lam/2)/1458
def net (A:Axis):Network (Fin (A.n+1)) (Fin A.n):=A.unitNet.scale (1/A.length^2) (by positivity)
def rate (A:Axis):ℝ:=(1/A.length^2)*A.unitRate

theorem exact_unit_axis_CDI (A:Axis) : A.unitNet.HasCDI A.unitRate := by
  intro f hf
  unfold unitNet
  rw [actual_path_info,actual_path_rawJ]
  exact actual_unit_interval_cell_average_CDI A.n A.lo A.hi A.lam A.V (natExtension A.n f)
    A.n_pos A.lam_nonneg (natExtension_pos A.n f hf) A.cont A.stronglyConvex A.bounds

theorem exact_axis_CDI (A:Axis) : A.net.HasCDI A.rate :=
  Network.scale_CDI A.unitNet (1/A.length^2) A.unitRate (by positivity) (exact_unit_axis_CDI A)

theorem axis_rate_physical (A:Axis) :
    A.rate=4*(1-Real.exp (-(A.lam/A.length^2)*(A.length*A.h)^2/2))/(A.length*A.h)^2+
    Real.exp (-3*(A.hi-A.lo)/2-(A.lam/A.length^2)*A.length^2/2)/(1458*A.length^2) := by
  unfold rate unitRate st
  have hh:A.h≠0:=A.h_pos.ne'
  have hl:A.length≠0:=A.length_pos.ne'
  have he:-(A.lam/A.length^2)*(A.length*A.h)^2/2=-A.lam*A.h^2/2:=by field_simp
  have he2:-(A.lam/A.length^2)*A.length^2/2=-A.lam/2:=by field_simp
  rw [he,show -3*(A.hi-A.lo)/2-(A.lam/A.length^2)*A.length^2/2= -3*(A.hi-A.lo)/2+(-(A.lam/A.length^2)*A.length^2/2) by ring,he2]
  field_simp
  ring

theorem axis_normalization (A:Axis) : (∑x:Fin (A.n+1), A.net.mass x)=1 := by
  unfold net Network.scale unitNet pathNet
  rw [Fin.sum_univ_eq_sum_range]
  exact source_normalized_mass A.n A.h A.Vh A.h_pos

theorem scaled_cell_average (l h:ℝ) (V:ℝ→ℝ) (j:ℕ) (hl:0<l) (_hh:0<h) :
    cellAverage h (fun x=>V (l*x)) j=cellAverage (l*h) V j := by
  let F:=fun x:ℝ=>V ((j:ℝ)*(l*h)+x)
  unfold cellAverage
  have he:(fun x:ℝ=>V (l*((j:ℝ)*h+x)))=(fun x=>F (l*x)):=by
    funext x
    unfold F
    congr 1
    ring
  rw [he,intervalIntegral.integral_comp_mul_left F hl.ne']
  simp only [mul_zero,smul_eq_mul]
  unfold F
  ring

def ofPhysical (n:ℕ) (hn:1≤n) (l:ℝ) (hl:0<l) (lam:ℝ) (hlam:0≤lam)
    (lo hi:ℝ) (V:ℝ→ℝ)
    (hcont:ContinuousOn V (Set.Icc 0 l))
    (hconv:ConvexOn ℝ (Set.Icc 0 l) (fun x=>V x-lam*x^2/2))
    (hbound:∀x∈Set.Icc 0 l,lo≤V x ∧ V x≤hi) : Axis where
  n:=n
  n_pos:=hn
  length:=l
  length_pos:=hl
  lam:=lam*l^2
  lam_nonneg:=by positivity
  lo:=lo
  hi:=hi
  V:=fun x=>V (l*x)
  cont:=by
    apply hcont.comp (by fun_prop)
    intro x hx
    exact ⟨mul_nonneg hl.le hx.1,by nlinarith [mul_le_mul_of_nonneg_left hx.2 hl.le]⟩
  stronglyConvex:=by
    refine ⟨convex_Icc _ _,?_⟩
    intro x hx y hy a b ha hb hab
    have hx':l*x∈Set.Icc 0 l:=⟨mul_nonneg hl.le hx.1,by nlinarith [mul_le_mul_of_nonneg_left hx.2 hl.le]⟩
    have hy':l*y∈Set.Icc 0 l:=⟨mul_nonneg hl.le hy.1,by nlinarith [mul_le_mul_of_nonneg_left hy.2 hl.le]⟩
    have hc:=hconv.2 hx' hy' ha hb hab
    simp only [smul_eq_mul] at hc ⊢
    rw [show l*(a*x+b*y)=a*(l*x)+b*(l*y) by ring]
    convert hc using 1 <;> ring
  bounds:=by
    intro x hx
    exact hbound (l*x) ⟨mul_nonneg hl.le hx.1,by nlinarith [mul_le_mul_of_nonneg_left hx.2 hl.le]⟩

theorem physical_axis_average (n:ℕ) (hn:1≤n) (l:ℝ) (hl:0<l) (lam:ℝ) (hlam:0≤lam)
    (lo hi:ℝ) (V:ℝ→ℝ)
    (hcont:ContinuousOn V (Set.Icc 0 l))
    (hconv:ConvexOn ℝ (Set.Icc 0 l) (fun x=>V x-lam*x^2/2))
    (hbound:∀x∈Set.Icc 0 l,lo≤V x ∧ V x≤hi) :
    let A:=ofPhysical n hn l hl lam hlam lo hi V hcont hconv hbound
    A.Vh=cellAverage (l*A.h) V := by
  dsimp [Vh,ofPhysical]
  funext j
  exact scaled_cell_average l _ V j hl (by unfold h;positivity)

theorem physical_normalizer_scale (n:ℕ) (l h:ℝ) (V:ℕ→ℝ) (_hl:0<l) :
    sourceNormalizer n (l*h) V=sourceNormalizer n h V/l := by
  unfold sourceNormalizer
  ring

theorem axis_mass_physical (A:Axis) (j:Fin (A.n+1)) :
    A.net.mass j=sPi (A.length*A.h) (sourceNormalizer A.n (A.length*A.h) A.Vh) A.Vh j.val := by
  unfold net unitNet Network.scale pathNet W
  rw [physical_normalizer_scale A.n A.length A.h A.Vh A.length_pos]
  unfold sPi
  field_simp [A.length_pos.ne']

theorem axis_conductance_physical (A:Axis) (j:Fin A.n) :
    A.net.conductance j=sC (A.length*A.h) (sourceNormalizer A.n (A.length*A.h) A.Vh) A.Vh j.val := by
  unfold net unitNet Network.scale pathNet W
  rw [physical_normalizer_scale A.n A.length A.h A.Vh A.length_pos]
  unfold sC
  ring

end Axis

def GridV : List Axis→Type
  | [] => PUnit
  | a::l => Fin (a.n+1)×GridV l

def GridE : List Axis→Type
  | [] => Empty
  | a::l => (Fin a.n×GridV l) ⊕ (Fin (a.n+1)×GridE l)

noncomputable instance gridVFintype (l:List Axis) : Fintype (GridV l) := by
  induction l with
  | nil => exact inferInstanceAs (Fintype PUnit)
  | cons a l ih =>
    letI:=ih
    exact inferInstanceAs (Fintype (Fin (a.n+1)×GridV l))

noncomputable instance gridEFintype (l:List Axis) : Fintype (GridE l) := by
  induction l with
  | nil => exact inferInstanceAs (Fintype Empty)
  | cons a l ih =>
    letI:=ih
    exact inferInstanceAs (Fintype ((Fin a.n×GridV l) ⊕ (Fin (a.n+1)×GridE l)))

instance gridVDecEq (l:List Axis) : DecidableEq (GridV l) := by
  induction l with
  | nil => exact inferInstanceAs (DecidableEq PUnit)
  | cons a l ih =>
    letI:=ih
    exact inferInstanceAs (DecidableEq (Fin (a.n+1)×GridV l))

def emptyGrid : Network PUnit Empty where
  mass:=fun _=>1
  left:=Empty.elim
  right:=Empty.elim
  conductance:=Empty.elim
  mass_pos:=by intro x;norm_num
  conductance_nonneg:=fun e=>nomatch e

def gridNet : (l:List Axis)→Network (GridV l) (GridE l)
  | [] => emptyGrid
  | a::l => a.net.prod (gridNet l)

theorem actual_arbitrary_grid_CDI (l:List Axis) (r:ℝ)
    (hr:∀a∈l,r≤a.rate) : (gridNet l).HasCDI r := by
  induction l with
  | nil =>
    intro f hf
    change r*emptyGrid.info f≤emptyGrid.rawJ f
    simp [Network.info,Network.rawJ]
  | cons a l ih =>
    change (a.net.prod (gridNet l)).HasCDI r
    exact Network.tensor_CDI a.net (gridNet l) a.rate r r (Axis.exact_axis_CDI a)
      (ih (fun b hb=>hr b (List.mem_cons_of_mem a hb))) (hr a (by simp)) le_rfl

theorem actual_grid_normalization (l:List Axis) : (∑x:GridV l,(gridNet l).mass x)=1 := by
  induction l with
  | nil => change (∑x:PUnit,emptyGrid.mass x)=1;simp [emptyGrid]
  | cons a l ih =>
    change (∑x:Fin (a.n+1)×GridV l, a.net.mass x.1*(gridNet l).mass x.2)=1
    rw [Fintype.sum_prod_type]
    simp_rw [←Finset.mul_sum]
    rw [ih]
    simp only [mul_one]
    exact a.axis_normalization

theorem grid_Fisher_derivative (l:List Axis) (f:GridV l→ℝ) (hf:∀x,0<f x) :
    HasDerivAt (fun t:ℝ=>(gridNet l).info (fun x=>f x+t*(gridNet l).lap f x))
      (-(gridNet l).rawJ f) 0 := by
  let G:=gridNet l
  have h:=HasDerivAt.sum (u:=(Finset.univ:Finset (GridE l))) (fun e he=>
    (Psi_line_derivative (f (G.left e)) (f (G.right e)) (G.lap f (G.left e)) (G.lap f (G.right e))
      (hf _) (hf _)).const_mul (G.conductance e))
  change HasDerivAt (fun t:ℝ=>G.info (fun x=>f x+t*G.lap f x)) (-G.rawJ f) 0
  convert h using 1
  · funext z
    simp [Network.info,Finset.sum_apply]
  · unfold Network.rawJ
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro e he
    ring

theorem actual_common_unit_box_CDI (l:List Axis) (n:ℕ) (lam O:ℝ)
    (haxes:∀a∈l,a.n=n ∧ a.length=1 ∧ a.lam=lam ∧ a.hi-a.lo≤O) :
    let h:=1/(n+1:ℝ)
    let r:=4*st h lam/h^2+Real.exp (-3*O/2-lam/2)/1458
    (gridNet l).HasCDI r := by
  dsimp only
  apply actual_arbitrary_grid_CDI
  intro a ha
  obtain ⟨hn,hl,hlam,hO⟩:=haxes a ha
  unfold Axis.rate Axis.unitRate Axis.h
  rw [hn,hl,hlam]
  norm_num
  apply div_le_div_of_nonneg_right _ (by norm_num)
  apply Real.exp_le_exp.mpr
  linarith

end
end ProductCDI

#print axioms ProductCDI.Network.ibp
#print axioms ProductCDI.Network.prod_lap
#print axioms ProductCDI.Network.negGrad_add
#print axioms ProductCDI.Network.prod_info
#print axioms ProductCDI.Network.prod_negGrad
#print axioms ProductCDI.Network.cross_nonnegative
#print axioms ProductCDI.Network.info_nonnegative
#print axioms ProductCDI.Network.tensor_CDI
#print axioms ProductCDI.Network.scale_lap
#print axioms ProductCDI.Network.scale_info
#print axioms ProductCDI.Network.scale_rawJ
#print axioms ProductCDI.Network.scale_CDI
#print axioms ProductCDI.natExtension_pos
#print axioms ProductCDI.natExtension_val
#print axioms ProductCDI.path_sum_left
#print axioms ProductCDI.path_sum_right
#print axioms ProductCDI.actual_path_lap
#print axioms ProductCDI.actual_path_info
#print axioms ProductCDI.actual_path_rawJ
#print axioms ProductCDI.Axis.h_pos
#print axioms ProductCDI.Axis.W_pos
#print axioms ProductCDI.Axis.exact_unit_axis_CDI
#print axioms ProductCDI.Axis.exact_axis_CDI
#print axioms ProductCDI.Axis.axis_rate_physical
#print axioms ProductCDI.Axis.axis_normalization
#print axioms ProductCDI.Axis.scaled_cell_average
#print axioms ProductCDI.Axis.physical_axis_average
#print axioms ProductCDI.Axis.physical_normalizer_scale
#print axioms ProductCDI.Axis.axis_mass_physical
#print axioms ProductCDI.Axis.axis_conductance_physical
#print axioms ProductCDI.actual_arbitrary_grid_CDI
#print axioms ProductCDI.actual_grid_normalization
#print axioms ProductCDI.grid_Fisher_derivative
#print axioms ProductCDI.actual_common_unit_box_CDI
