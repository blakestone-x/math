/* Exact integer shore-arithmetic reproduction for selected O30 splits.
   No graph search. Rows are [ordinary order, cut, erasures, rank, feedback cap]. */
function minOrdinary(cut){return [Infinity,Infinity,14,13,12,11][cut]??6}
function packing(n,r){
 let f=0;
 while(r>0){
  if(r===4&&n<=15)return f+2;
  r-=(r>1&&n<6*r)?2:1;n--;f++;
 }
 return f;
}
function table(o,cut,erased,done,qs){
 const out=[];
 for(let d=2;d<=cut-d;d++){
  const t=cut-d;
  for(let a=minOrdinary(d);a<=o-minOrdinary(t);a++){
   const b=o-a;
   if(a%2!==d%2||b%2!==t%2||d===2&&a>16||t===2&&b>16||
       d===3&&a>17||t===3&&b>17)continue;
   for(const q of (qs??Array.from({length:erased+1},(_,i)=>i))){
    const w=erased-q;
    if(a<[0,8,10,11,12][q]||b<[0,8,10,11,12][w])continue;
    const r=1+(a-d)/2-q,s=1+(b-t)/2-w;
    if(Math.min(r,s)<1)continue;
    const x=Math.min(packing(a,r),Math.floor((3*a-d-2*q)/10));
    const y=Math.min(packing(b,s),Math.floor((3*b-t-2*w)/10));
    if(x+y>done)out.push([[a,d,q,r,x],[b,t,w,s,y]]);
   }
  }
 }
 return out;
}
const cases={d2t0:[26,8,2,5],d4t1good:[25,11,3,4],
 d4t1singleton:[24,8,3,4],d4t1adjacent:[25,9,3,4],
 d6t2:[28,6,4,5,[0,4]],d6t3both:[27,9,3,5],d6t3c3:[26,6,3,5]};
for(const [name,args] of Object.entries(cases))console.log(name,JSON.stringify(table(...args)));
