import MultiInject
namespace Palindrome

def half (n:ℕ):ℕ:=(n+1)/2

theorem mirror_index (n i:ℕ) (hi:i<n):min i (n-1-i)<half n:=by
  unfold half
  by_cases H:i ≤ n-1-i
  · rw [min_eq_left H]; omega
  · rw [min_eq_right (by omega)]; omega

def FreeDigits (g n:ℕ):Type:=Fin (g-1) × (Fin (half n-1) → Fin g)

def freeDecode (g n:ℕ) (x:FreeDigits g n) (i:ℕ):ℤ:=
  if hi:i<n then
    let j:=min i (n-1-i)
    if hj:j=0 then (x.1.val:ℤ)+1 else
      (x.2 ⟨j-1,by have :=mirror_index n i hi; omega⟩).val
  else 0

theorem decode_pal (g n:ℕ) (hg:2 ≤ g) (hn:0<n) (x:FreeDigits g n):
    Pal (g:ℤ) n (freeDecode g n x):=by
  refine ⟨?_,?_,?_,?_⟩
  · intro i hi
    unfold freeDecode
    simp only [dif_pos hi]
    split
    · have :=x.1.isLt
      omega
    · have :=(x.2 ⟨min i (n-1-i)-1,by have :=mirror_index n i hi; omega⟩).isLt
      omega
  · intro i hi
    simp [freeDecode,show ¬i<n by omega]
  · intro i hi
    have hmi:n-1-i<n:=by omega
    have he:n-1-(n-1-i)=i:=by omega
    simp only [freeDecode,dif_pos hi,dif_pos hmi,he,min_comm (n-1-i) i]
  · simp [freeDecode,hn]
    omega

def freeEncode (g n:ℕ) (hg:2 ≤ g) (hn:0<n) (p:{p:ℕ → ℤ // Pal (g:ℤ) n p}):FreeDigits g n :=
  (⟨(p.val 0-1).toNat,by have H:=p.property.1 0 hn; have H':=p.property.2.2.2; omega⟩,
   fun i=>⟨(p.val (i.val+1)).toNat,by
     have h:=i.isLt
     unfold half at h
     have H:=p.property.1 (i.val+1) (by omega)
     omega⟩)

theorem decode_encode (g n:ℕ) (hg:2 ≤ g) (hn:0<n) (p:{p:ℕ → ℤ // Pal (g:ℤ) n p}):
    freeDecode g n (freeEncode g n hg hn p)=p.val:=by
  funext i
  by_cases hi:i<n
  · have hmi:n-1-i<n:=by omega
    have H:p.val (min i (n-1-i))=p.val i:=by
      by_cases h:i ≤ n-1-i
      · rw [min_eq_left h]
      · rw [min_eq_right (by omega),p.property.2.2.1 i hi]
    have Hj:=mirror_index n i hi
    have h0:=p.property.1 (min i (n-1-i)) (by omega)
    unfold freeDecode
    simp only [dif_pos hi]
    split
    · rename_i he
      have H0:=p.property.1 0 hn
      have H1:=p.property.2.2.2
      change ((p.val 0-1).toNat:ℤ)+1=p.val i
      rw [he] at H
      omega
    · rename_i he
      change ((p.val (min i (n-1-i)-1+1)).toNat:ℤ)=p.val i
      rw [show min i (n-1-i)-1+1=min i (n-1-i) by omega]
      omega
  · rw [p.property.2.1 i (by omega)]
    simp [freeDecode,hi]

theorem encode_decode (g n:ℕ) (hg:2 ≤ g) (hn:0<n) (x:FreeDigits g n):
    freeEncode g n hg hn ⟨freeDecode g n x,decode_pal g n hg hn x⟩=x:=by
  apply Prod.ext
  · apply Fin.ext
    simp [freeEncode,freeDecode,hn]
  · funext i
    apply Fin.ext
    have h:=i.isLt
    unfold half at h
    have hi:i.val+1<n:=by omega
    have hmin:min (i.val+1) (n-1-(i.val+1))=i.val+1:=min_eq_left (by omega)
    change (freeDecode g n x (i.val+1)).toNat=(x.2 i).val
    unfold freeDecode
    rw [dif_pos hi]
    dsimp only
    rw [dif_neg (by omega : ¬ min (i.val+1) (n-1-(i.val+1))=0)]
    have He : (⟨min (i.val+1) (n-1-(i.val+1))-1, by rw [hmin,Nat.add_sub_cancel]; exact i.isLt⟩ : Fin (half n-1))=i:=by
      apply Fin.ext
      change min (i.val+1) (n-1-(i.val+1))-1=i.val
      rw [hmin,Nat.add_sub_cancel]
    rw [He]
    simp

def freeEquiv (g n:ℕ) (hg:2 ≤ g) (hn:0<n):
    FreeDigits g n ≃ {p:ℕ → ℤ // Pal (g:ℤ) n p} where
  toFun x:=⟨freeDecode g n x,decode_pal g n hg hn x⟩
  invFun:=freeEncode g n hg hn
  left_inv:=encode_decode g n hg hn
  right_inv p:=Subtype.ext (decode_encode g n hg hn p)

theorem pal_count (g n:ℕ) (hg:2 ≤ g) (hn:0<n):
    Nat.card {p:ℕ → ℤ // Pal (g:ℤ) n p}=(g-1)*g^(half n-1):=by
  rw [←Nat.card_congr (freeEquiv g n hg hn)]
  letI : Fintype (FreeDigits g n):=inferInstanceAs (Fintype (Fin (g-1) × (Fin (half n-1) → Fin g)))
  rw [Nat.card_eq_fintype_card]
  change Fintype.card (Fin (g-1) × (Fin (half n-1) → Fin g))=_
  rw [Fintype.card_prod,Fintype.card_fun]
  simp

end Palindrome
#print axioms Palindrome.decode_pal
#print axioms Palindrome.decode_encode
#print axioms Palindrome.encode_decode
#print axioms Palindrome.pal_count
