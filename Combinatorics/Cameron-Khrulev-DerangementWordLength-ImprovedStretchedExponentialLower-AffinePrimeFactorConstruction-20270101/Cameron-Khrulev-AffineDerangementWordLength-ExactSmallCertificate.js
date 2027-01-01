// Small exact sanity checks for affine derangement word length.
"use strict";
function verify(parts,pad2=0,pad3=0){
 let A=[],B=[],off=0,L=1;
 for(let [p,q,c] of parts){
  let v=1;for(let j=1;j<=q;j++){v=v*c%p;if((v===1)!==(j===q))throw Error("bad order")}
  for(let x=0;x<p;x++){A.push(off+c*x%p);B.push(off+(x+1)%p)}off+=p;L*=q;
 }
 for(let i=0;i<pad2+1;i++){A.push(off+1,off);B.push(off,off+1);off+=2}
 for(let i=0;i<pad3;i++){A.push(off,off+1,off+2);B.push(off+1,off+2,off);off+=3}
 const inv=a=>a.map((_,i)=>a.indexOf(i)),id=A.map((_,i)=>i),key=a=>a.join(",");
 for(let gens of [[A,B],[A,B,inv(A),inv(B)]]){
  let seen=new Set([key(id)]),Q=[id],dist=0,found=false;
  while(Q.length&&!found){let next=[];for(let g of Q){
   if(g.every((x,i)=>x!==i)){found=true;break}
   for(let s of gens){let h=g.map(x=>s[x]),k=key(h);if(!seen.has(k)){seen.add(k);next.push(h)}}
  }if(!found){Q=next;dist++}}
  if(!found||dist!==L+1)throw Error("bad length "+dist);
 }
 console.log("PASS degree "+off+" exact signed and positive minimum "+(L+1));
}
verify([[7,3,2]]);
verify([[7,3,2],[11,5,3]],1,1);
verify([[7,3,2],[11,5,3],[29,7,16]]);
