const assert=require("node:assert/strict");
const n=25,bc=x=>{let s=0;while(x){x&=x-1;s++}return s;};
const all=(1<<n)-1,C=Array(n).fill(0);
function tiles(left,used,c1,c2){
 if(left===25){C[c1]|=1<<c2;return;}
 for(let j=0;j<5;j++)if(!(used&(1<<j))){
  let middle=left+j;
  tiles(left+2*j+1,used|1<<j,j===4?middle:c1,j===3?middle:c2);
 }
}
tiles(0,0,-1,-1);
const counts=C.map(bc);assert.deepEqual(counts,[0,0,0,0,8,4,0,4,2,4,2,1,4,1,2,4,2,4,0,4,8,0,0,0,0]);
function escapes(R,k,burnedCanBeRevealed){
 for(let c=0;c<n;c++)if((R&(1<<c))&&C[c]){
   const B=((c>0?1<<(c-1):0)|(1<<c)|(c<n-1?1<<(c+1):0));
   const hidden=Math.max(n-2*k-(burnedCanBeRevealed?0:bc(B&~R)),0);
   if((C[c]&R)||counts[c]>hidden)return true;
 }
 return false;
}
function count(k,burnedCanBeRevealed){
 let total=0,bad=0;
 for(let R=(1<<k)-1;R<=all;){total++;bad+=Number(!escapes(R,k,burnedCanBeRevealed));let low=R&-R,next=R+low;R=next|(((R^next)>>>2)/low);}
 return [total,bad];
}
assert.deepEqual(count(11,false),[4457400,0]);
assert.deepEqual(count(12,true),[5200300,0]);
const badMask=[1,2,3,4,7,9,11,14,23,24,25].reduce((m,k)=>m|1<<(k-1),0);
assert.equal(bc(badMask),11);assert.equal(escapes(badMask,11,true),false);
console.log("P25 exact widths: 11 (unburned slots) and 12 (burned slots allowed).");
