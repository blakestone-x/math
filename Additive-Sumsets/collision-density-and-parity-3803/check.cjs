// Exact finite regression. The symbolic proof, not this replay, covers all h.
const assert=require("node:assert/strict");
function sums(a,h){
 if(!h)return new Set([0]);
 const previous=sums(a,h-1),out=new Set();
 for(const x of a)for(const y of previous)out.add(x+y);
 return out;
}
for(let q=4;q<=35;q++){
 let actual=0;for(let a=1;a<=q;a++)for(let b=a+1;b<=q;b++)for(let c=b+1;c<=q;c++)for(let d=c+1;d<=q;d++)if(sums([a,b,c,d],2).size!==10)actual++;
 let predicted=0;
 for(let x=1;x<q;x++)for(let y=1;y<q;y++)for(let z=1;z<q;z++){
   const w=q-x-y-z;if(w<=0)continue;
   const hits=Number(x===y)+Number(x===z)+Number(y===z)+Number(x===y+z)+Number(z===x+y);
   predicted+=w*(hits-2*Number(x===y&&y===z)-Number(x===2*y&&y===z)-Number(z===2*y&&x===y));
 }
 assert.equal(actual,predicted);
}
assert.equal(sums([0,1,3,4],3).size,13);
console.log("Exact inclusion-exclusion checks q=4..35; exact h=3 boundary.");

