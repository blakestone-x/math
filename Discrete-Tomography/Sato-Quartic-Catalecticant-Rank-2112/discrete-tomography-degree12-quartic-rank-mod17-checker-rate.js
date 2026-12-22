// Exact finite-field checker: degree 12, order 4, balanced and normalized
const m=12,p=17,e=4,iv=Array(p);
for(let a=1;a<p;a++)for(let k=1;k<p;k++)if(k*a%p===1){iv[a]=k;break}
function binom(n,k){let z=1;for(let j=1;j<=k;j++)z=z*(n-j+1)%p*iv[j]%p;return z}
const bi=Array.from({length:m+1},(_,j)=>iv[binom(m,j)]);
let total=0;
function test(c){
 let a=[1];
 for(let i=0;i<=p;i++)for(let j=0;j<c[i];j++){
  let z=Array(a.length+1).fill(0);
  for(let k=0;k<a.length;k++){
   if(i===p)z[k+1]=(z[k+1]+a[k])%p;
   else{z[k]=(z[k]+a[k])%p;z[k+1]=(z[k+1]+a[k]*(p-i))%p}
  }
  a=z;
 }
 let h=a.map((x,j)=>x*bi[j]%p),A=Array.from({length:m-e+1},(_,r)=>h.slice(r,r+e+1)),r=0;
 for(let j=0;j<=e;j++){
  let k=r;while(k<A.length&&!A[k][j])k++;if(k===A.length)continue;
  [A[k],A[r]]=[A[r],A[k]];let v=iv[A[r][j]];
  for(let i=r+1;i<A.length;i++){let w=A[i][j]*v%p;for(let l=j;l<=e;l++)A[i][l]=(A[i][l]+p-A[r][l]*w%p)%p}r++;
 }
 if(r!==5)throw Error("rank deficiency "+c);
 total++;
}
let c=[];
function go(i,left){
 if(i===p+1){if(!left)test(c);return}
 let lo=i===0||i===1||i===p?1:0;
 for(let x=lo;x<=3&&x<=left;x++){c.push(x);go(i+1,left-x);c.pop()}
}
go(0,m);
if(total!==2439703)throw Error("wrong total");
console.log("PASS",total,"normalized degree-12 quartic rank cases mod17");

