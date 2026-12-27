// Exact exhaustive check of legal-coloring coefficient identity (3), all cycle partitions n<=10.
let cases=0, assignments=0;
function parts(n,m=n) { if(n===0)return [[]]; let out=[]; for(let a=1;a<=Math.min(m,n);a++)for(const p of parts(n-a,a))out.push([a,...p]); return out; }
function choose(n,k) { let v=1n; for(let i=1;i<=k;i++)v=v*BigInt(n-i+1)/BigInt(i); return v; }
function h(n,a,b,c) { return BigInt(n)*choose(c+a-1,a)*choose(c+b-1,b)/BigInt(c); }
for(let n=1;n<=10;n++)for(const p of parts(n)) {
  let next=[],j=0; for(const l of p){ for(let i=0;i<l;i++) next[j+i]=j+(i+1)%l; j+=l; }
  let count=Array.from({length:n+1},()=>Array(n+1).fill(0n));
  for(let v=0;v<3**n;v++){
    let t=v,a=0,b=0,col=[];
    for(let i=0;i<n;i++){col[i]=t%3;t=Math.floor(t/3);a+=col[i]===0;b+=col[i]===1;}
    assignments++;
    if(a+b===n||col.some((x,i)=>x===0&&col[next[i]]===1))continue;
    count[a][b]++;
  }
  let mult=Array(n+1).fill(0n);mult[0]=1n;
  for(const l of p)for(let k=n-l;k>=0;k--)mult[k+l]+=mult[k];
  for(let a=0;a<n;a++)for(let b=0;a+b<n;b++){
    let c=n-a-b,rhs=0n;
    for(let L=0;L<=Math.min(a,b);L++)rhs+=mult[L]*h(n-2*L,a-L,b-L,c);
    if(rhs!==count[a][b])throw Error(JSON.stringify({n,p,a,b,got:String(count[a][b]),rhs:String(rhs)}));
    cases++;
  }
}
console.log(JSON.stringify({maxN:10,cases,assignments,pass:true}));
