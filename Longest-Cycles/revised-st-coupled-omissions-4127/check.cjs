const assert=require("node:assert/strict");
let cases=0;
const bitcount=z=>{let k=0;while(z){z&=z-1;k++}return k};
function compare(row,z,w,m){
 const n=row.length, left=z-1,right=w+1, B=(u,v)=>bitcount(row[u]&row[v])&1;
 let f;
 if(w-z>=3){const b=z+1,c=w-1; f=B(left,b)^B(c,right)^(B(left,b)&B(c,right))^(B(left,c)&B(b,right));}
 else if(w-z===2){const b=z+1;f=B(left,b)^B(b,right)^(B(left,b)&B(b,right))^(bitcount(row[left]&row[b]&row[right])&1);}
 else{
   f=B(left,w)^B(z,right)^B(left,right);
   for(let u=0;u+1<left;u++)f^=B(u,left)&B(u+1,right);
   for(let u=right+1;u+1<n;u++)f^=B(left,u)&B(right,u+1);
 }
 let exact=0,req=((1<<n)-1)^(1<<z)^(1<<w);
 const visit=(v,seen,j)=>{
   if(v===n-1){const omissions=n-bitcount(seen&((1<<n)-1));if((seen&req)===req&&j>0&&j<=omissions)exact^=1;return}
   const move=u=>{if(!(seen&(1<<u)))visit(u,seen|(1<<u),j+Number(u>=n));};
   if(v<n){if(v>0)move(v-1);if(v+1<n)move(v+1);if(j<2)for(let t=0;t<m;t++)if(row[v]&(1<<t))move(n+t);}
   else for(let u=0;u<n;u++)if(row[u]&(1<<(v-n)))move(u);
 };
 visit(0,1,0);assert.equal(f,exact,JSON.stringify({row,z,w,m}));cases++;
}
for(const [z,w] of [[2,5],[2,4]]){let n=7,m=3;const flanks=[...new Set([z-1,z+1,w-1,w+1])];for(let mask=0;mask<(1<<(m*flanks.length));mask++){let row=Array(n).fill(0);flanks.forEach((v,i)=>row[v]=(mask>>(m*i))&7);compare(row,z,w,m);}}
for(let n=4;n<=8;n++)for(let z=1;z+1<n-1;z++)for(let mask=0;mask<(1<<(2*n));mask++){const row=Array.from({length:n},(_,i)=>(mask>>(2*i))&3);if(row.some((v,i)=>i&&v&row[i-1]))continue;compare(row,z,z+1,2)}
console.log(cases+" exact parity checks");
