// Exact deterministic equivalence checks, not asymptotic proof.
let c=0,good=0,degOnly=0,checks=0;
function pop(x){let a=0;while(x){x&=x-1;a++}return a}
for(let n=2;n<=5;n++)for(let m=1;m<n;m++){
 const d=n-m,mask=(1<<n)-1;
 for(let g=0;g<2**(n*m);g++){
  c++;let row=Array.from({length:m},(_,i)=>(g>>(i*n))&mask);
  let deg=row.every(x=>pop(x)>=d+1),right=true,left=true;
  for(let s=1;s<(1<<m);s++){
   let u=0;for(let i=0;i<m;i++)if(s>>i&1)u|=row[i];
   checks++;if(pop(u)<d+pop(s)){right=false;break}
  }
  for(let s=1;s<(1<<n);s++){
   if(pop(s)>m)continue;let u=0;for(let i=0;i<m;i++)if(row[i]&s)u++;
   checks++;if(u<pop(s)){left=false;break}
  }
  if(left!==right||right&&!deg)throw Error([n,m,g]);
  if(right)good++;if(deg&&!right)degOnly++;
 }
}
console.log({c,good,degOnly,checks});
if(c!==1086844||good!==358510||degOnly!==103974||checks!==28420738)throw Error("count mismatch");
