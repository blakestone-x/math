"use strict";
function scan(W){
 let counts={},live=[];
 for(let n of [25,26])for(let R=8;R<=n;R++)for(let h=4;R+2*(h-1)<=n;h++)for(let B=0;B<h;B++){
  const T=h-B-1;
  for(let b=0;b<=B;b++)for(let i=0;i<=B;i++)for(let w of W)for(let q=1;q<=h;q++)for(let f=0;f<=Math.min(h-q,B-b-i-w-1);f++){
   const j=h-q-f, a0=R+2*(h-1)+T;
   for(let x=0;x<=n-a0-2*q-j-i;x++)for(let y=0;y<=n-a0-2*q-j-i-x;y++){
    const a=a0+y,e=n-a-2*q-x-j-i;
    if(e<0)continue;
    const k=Math.min(e,T+2*b+w,Math.floor((e+2*b+w)/2));
    const X=Math.min(w,2*(T+1),q+2*T);
    const S=T===0?w-Math.max(1,X):w-1;
    const L=i===0&&e+j>0?1:i===1&&e===0&&b<2?1+ +(j>0):0;
    const score=k+b+2*i+X+S-(R-4)-L;
    const key=[w,b,i].join(",");
    const t=counts[key]??{rows:0,positive:0};t.rows++;if(score>0)t.positive++;counts[key]=t;
    if(score>0)live.push({n,R,h,B,T,b,i,w,q,f,j,x,y,a,e,k,X,S,L,score});
   }
  }
 }
 return {counts,live};
}
function replay(){
 const {counts,live}=scan([3,4]);
 const expected=[[25,1,0,0,3],[26,1,0,0,4],[26,1,0,1,3],[26,1,1,0,3],[26,2,0,0,3]].map(r=>r.join(" "));
 const got=live.map(row=>{
  const {w,R,h,B,T,b,i,f,k,score,n,q,x,y,e}=row;
  if(w!==3||R!==8||h!==5||B!==4||T||b||i||f||k!==3||score!==1)throw Error(JSON.stringify(row));
  return [n,q,x,y,e].join(" ");
 }).sort();
 if(got.join(";")!==expected.sort().join(";"))throw Error("wrong residual");
 return ["w b i relaxed-populations positive-rows", ...Object.entries(counts).sort().map(([key,a])=>[...key.split(","),a.rows,a.positive].join(" ")),"n q x y e (five pre-isolation rows)",...got].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
