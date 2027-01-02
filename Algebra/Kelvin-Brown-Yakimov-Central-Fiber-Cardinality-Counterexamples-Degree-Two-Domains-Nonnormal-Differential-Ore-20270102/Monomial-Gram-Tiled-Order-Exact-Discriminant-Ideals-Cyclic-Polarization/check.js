// Verify cyclic polarization selection lemma on all involutions/supports up to size 8.
const assert=x=>{if(!x)throw Error("selection lemma")};
function* invol(n,a=Array(n).fill(-1)){let i=a.indexOf(-1);if(i<0){yield a.slice();return}a[i]=i;yield* invol(n,a);a[i]=-1;for(let j=i+1;j<n;j++)if(a[j]<0){a[i]=j;a[j]=i;yield* invol(n,a);a[i]=a[j]=-1}}
let sigmaCount=0, supports=0, assignments=0, max=0;
for(let n=1;n<=8;n++)for(const sigma of invol(n)){
 sigmaCount++;
 for(let mask=1;mask<(1<<n);mask++){
  const c=[];for(let i=0;i<n;i++)if(mask>>i&1)c.push(i);
  const l=c.length,theta=c.map((z,i)=>{const j=c.indexOf(sigma[z]);return j<0?i:j});
  const pi=theta.map(j=>(j+1)%l),inv=Array(l);pi.forEach((j,i)=>inv[j]=i);
  let valid=0;
  for(let s=0;s<(1<<l);s++){
   assignments++;const row=[],col=[];
   for(let j=0;j<l;j++){const u=c[j],v=sigma[c[inv[j]]];if(s>>j&1){row.push(u);col.push(v)}else{row.push(v);col.push(u)}}
   if(new Set(row).size===l&&new Set(col).size===l&&row.every(z=>col.includes(sigma[z]))){valid++;assert(s===0||s===(1<<l)-1)}
  }assert(valid===2);max=Math.max(max,valid);supports++;
 }
}
console.log(JSON.stringify({sigmaCount,supports,assignments,max}));

