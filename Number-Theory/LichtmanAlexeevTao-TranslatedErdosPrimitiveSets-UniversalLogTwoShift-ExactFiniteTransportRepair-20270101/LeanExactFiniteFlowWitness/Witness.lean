import FlowData
namespace PrimitiveFlow
open scoped BigOperators
def rowCheckEntry (x:(List Arc×ℕ)×ℕ):Bool:=
  x.1.1.all (fun a=>decide (a.src.val=x.2 ∧ goodArc a)) &&
  decide ((x.1.1.map GArc.mass).sum=x.1.2) &&
  decide (0<x.1.2↔2≤x.2 ∧ ¬x.2.Prime)

def colCheckEntry (x:(List Arc×ℕ)×ℕ):Bool:=
  x.1.1.all (fun a=>decide (a.dst.val=x.2)) &&
  decide ((x.1.1.map GArc.mass).sum≤x.1.2)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem rowsCheck : ((rows.toList.zip supplyArray.toList).zipIdx).all rowCheckEntry=true:=by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem colsCheck : ((cols.toList.zip capArray.toList).zipIdx).all colCheckEntry=true:=by decide


theorem rowCheckAt (n:V):rowCheckEntry ((row n,supply n),n.val)=true:=
  zipped_check_at rows supplyArray rows_size supply_size rowCheckEntry rowsCheck n

theorem colCheckAt (m:V):colCheckEntry ((col m,capped m),m.val)=true:=
  zipped_check_at cols capArray cols_size cap_size colCheckEntry colsCheck m

theorem row_keys :∀n:V,∀a∈row n,a.src=n:=by
  intro n a ha
  have H:=rowCheckAt n
  simp only [rowCheckEntry,Bool.and_eq_true,decide_eq_true_eq] at H
  have hh:=List.all_eq_true.mp H.1.1 a ha
  exact Fin.ext (of_decide_eq_true hh).1

theorem col_keys :∀m:V,∀a∈col m,a.dst=m:=by
  intro m a ha
  have H:=colCheckAt m
  simp only [colCheckEntry,Bool.and_eq_true,decide_eq_true_eq] at H
  exact Fin.ext (of_decide_eq_true (List.all_eq_true.mp H.1 a ha))

theorem rows_mass_exact :∀n:V,((row n).map GArc.mass).sum=supply n:=by
  intro n
  have H:=rowCheckAt n
  simp only [rowCheckEntry,Bool.and_eq_true,decide_eq_true_eq] at H
  exact H.1.2

theorem cols_mass_bound :∀m:V,((col m).map GArc.mass).sum≤capped m:=by
  intro m
  have H:=colCheckAt m
  simp only [colCheckEntry,Bool.and_eq_true,decide_eq_true_eq] at H
  exact H.2

theorem arcs_good_by_row : ∀n:V,∀a∈row n,goodArc a:=by
  intro n a ha
  have H:=rowCheckAt n
  simp only [rowCheckEntry,Bool.and_eq_true,decide_eq_true_eq] at H
  exact (of_decide_eq_true (List.all_eq_true.mp H.1.1 a ha)).2

theorem supply_composite :∀n:V,0<supply n↔2≤n.val ∧ ¬n.val.Prime:=by
  intro n
  have H:=rowCheckAt n
  simp only [rowCheckEntry,Bool.and_eq_true,decide_eq_true_eq] at H
  exact H.2


set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem perm_check : ∀k:Fin 11, (arcsCol.filter (fun a=>decide (a.src.val/50=k.val))).isPerm (arcs.filter (fun a=>decide (a.src.val/50=k.val)))=true:=by decide

theorem arcs_perm : arcsCol.Perm arcs := by
  let bucket (a:Arc):Fin 11:=⟨a.src.val/50,by have H:=a.src.isLt; omega⟩
  apply perm_by_buckets bucket
  intro k
  apply List.isPerm_iff.mp
  simpa only [bucket,Fin.ext_iff] using perm_check k

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem total_supply : supplyArray.toList.sum=9124337865502993 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem total_slack : capArray.toList.sum-supplyArray.toList.sum=67548503883507 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem arc_count : arcs.length=626:=by decide

theorem arc_data_good : ∀a∈arcs,goodArc a:=by
  intro a ha
  rw [arcs,rowList_eq,List.mem_flatten] at ha
  obtain ⟨L,hL,h⟩:=ha
  rw [List.mem_ofFn] at hL
  obtain ⟨n,rfl⟩:=hL
  exact arcs_good_by_row n a h

set_option maxRecDepth 100000 in
theorem row_data_exact : ∀n:V,rowTotal arcs n=supply n:=by
  intro n
  rw [arcs,rowList_eq,grouped_row_data row n row_keys,rows_mass_exact]

set_option maxRecDepth 100000 in
theorem col_data_bound : ∀m:V,colTotal arcs m≤capped m:=by
  intro m
  have H:colTotal arcs m=colTotal arcsCol m:=(arcs_perm.map _).sum_eq.symm
  rw [H,arcsCol,colList_eq,grouped_col_data col m col_keys]
  exact cols_mass_bound m

theorem actual_row (n:V):∑m:V,flow arcs n m=supply n:= (rowTotal_exact arcs n).trans (row_data_exact n)
theorem actual_col (m:V):∑n:V,flow arcs n m≤capped m:= (colTotal_exact arcs m).le.trans (col_data_bound m)
theorem actual_support (n m:V) (h:flow arcs n m≠0):2≤m.val ∧ m.val<n.val ∧ m.val∣n.val:=flow_support arcs arc_data_good n m h

end PrimitiveFlow
#print axioms PrimitiveFlow.rowTotal_exact
#print axioms PrimitiveFlow.colTotal_exact
#print axioms PrimitiveFlow.flow_support
#print axioms PrimitiveFlow.grouped_total
#print axioms PrimitiveFlow.singular_group
#print axioms PrimitiveFlow.rowsCheck
#print axioms PrimitiveFlow.colsCheck
#print axioms PrimitiveFlow.row_keys
#print axioms PrimitiveFlow.col_keys
#print axioms PrimitiveFlow.rows_mass_exact
#print axioms PrimitiveFlow.cols_mass_bound
#print axioms PrimitiveFlow.arcs_good_by_row
#print axioms PrimitiveFlow.perm_check
#print axioms PrimitiveFlow.arcs_perm
#print axioms PrimitiveFlow.total_supply
#print axioms PrimitiveFlow.total_slack
#print axioms PrimitiveFlow.arc_count
#print axioms PrimitiveFlow.arc_data_good
#print axioms PrimitiveFlow.row_data_exact
#print axioms PrimitiveFlow.col_data_bound
#print axioms PrimitiveFlow.supply_composite
#print axioms PrimitiveFlow.actual_row
#print axioms PrimitiveFlow.actual_col
#print axioms PrimitiveFlow.actual_support
