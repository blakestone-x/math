"use strict";
function checkField(q,d){
const m=q**d-1,s=(q-1)/2,b=s*q**(d-1),c=s*s*q**(d-2);
const V=Array.from({length:m},(_,i)=>{let v=[],x=i+1;for(let j=0;j<d;j++){v.push(x%q);x=Math.floor(x/q)}return v});
const rows=V.map(x=>Uint8Array.from(V.map(y=>{let z=0;for(let i=0;i<d;i++)z+=x[i]*y[i];z%=q;return +(z>=1&&z<=s)})));
let checked=0;for(let i=0;i<m;i++){if(rows[i].reduce((a,b)=>a+b,0)!==b)throw Error("row sum");let abs=0,nd=0;
for(let j=0;j<m;j++){let dep=false;for(let a=1;a<q;a++){if(V[i].every((v,k)=>(a*v)%q===V[j][k])){dep=true;break}}if(dep)nd++;let n=0;for(let k=0;k<m;k++)n+=rows[i][k]*rows[j][k];if(!dep&&n!==c)throw Error("independent codegree");const scaled=m*n-b*b;if(!dep&&scaled!==-c)throw Error("centered codegree");if(dep&&Math.abs(scaled)>m*b)throw Error("dependent Gram bound");abs+=Math.abs(scaled);checked++}if(nd!==q-1||abs>m*q*b)throw Error("norm row bound")}
console.log(JSON.stringify({q,d,m,checked}))
}
function checkLemma(){
const es=[];for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)if((i>>1)!==(j>>1))es.push([i,j]);
const parts=[];function gen(a){if(a.length===6){parts.push(a);return}let max=a.length?Math.max(...a):-1;for(let i=0;i<=max+1;i++)gen([...a,i])}gen([]);
let checked=0;
for(let mask=0;mask<1<<es.length;mask++){
const H=Array.from({length:6},()=>Array(6).fill(0));es.forEach(([u,v],i)=>{if(mask>>i&1)H[u][v]=H[v][u]=1});
for(const col of parts){let proper=true;for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)if(col[i]===col[j]&&!H[i][j])proper=false;if(!proper)continue;
const cls=Array.from({length:Math.max(...col)+1},()=>[]);for(let i=0;i<6;i++)cls[col[i]].push(i);let valid=true;
for(let i=0;i<cls.length;i++)for(let j=i+1;j<cls.length;j++)for(let a=0;a<cls[i].length;a++)for(let b=a+1;b<cls[i].length;b++)for(let c=0;c<cls[j].length;c++)for(let d=c+1;d<cls[j].length;d++)if([cls[i][a],cls[i][b]].every(x=>[cls[j][c],cls[j][d]].every(y=>!H[x][y])))valid=false;if(!valid)continue;
let pairs=Array.from({length:3},()=>Array.from({length:3},()=>[]));for(const C of cls)for(let i=1;i<C.length;i++){let a=C[0],b=C[i];if(a>b)[a,b]=[b,a];pairs[a>>1][b>>1].push([a,b])}
let total=0;for(let i=0;i<3;i++)for(let j=i+1;j<3;j++){let P=pairs[i][j],r=P.length;total+=r;let e=0;for(const [a] of P)for(const [,b] of P)e+=H[a][b];if(2*e<r*(r+1))throw Error("pair count")}
// Exact savings; the selected star can share endpoints only across part pairs.
if(total!==6-cls.length)throw Error("savings");checked++;
}}
console.log(JSON.stringify({partPairExamples:checked}))
}
for(const [q,d] of [[3,2],[5,2],[7,2],[3,3],[5,3]])checkField(q,d);
checkLemma();
