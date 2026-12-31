"use strict";
const min=m=>{for(let i=1;i<=3;i++)if(m>>(i-1)&1)return i},max=m=>{for(let i=3;i>=1;i--)if(m>>(i-1)&1)return i},letters=m=>[1,2,3].filter(i=>m>>(i-1)&1);
function rows(n,lo=1){let out=[];function rec(a){if(a.length===n){out.push([...a]);return}for(let m=1;m<8;m++)if(min(m)>=(a.length?max(a.at(-1)):lo)){a.push(m);rec(a);a.pop()}}rec([]);return out}
const all=new Map;
for(let a=0;a<=7;a++)for(let b=0;b<=a;b++){let T=[];for(let A of rows(a))for(let B of rows(b,2)){if(B.some((m,j)=>max(A[j])>=min(m)))continue;let word=[...A].reverse().flatMap(m=>letters(m).reverse()).concat([...B].reverse().flatMap(m=>letters(m).reverse())),j=B.some(m=>m===6)?1:0,L=A.some(m=>(m&1)&&m>1)?1:0,R=A.some(m=>(m&6)===6)?1:0;T.push({word,j,L,R})}all.set(a+","+b,T)}
const counts=(a,b,c,d,p,q,r,j,L,R)=>{if(L&&!R&&q-b-d-j+r<1)return [1,0];return [Math.max(j-b,r-b-d,r-a,c+j+L-p,j+r-q,d+j+R-q),Math.min(r-b-R,0,c+j-q)]}
const sz=([l,u])=>Math.max(0,u-l+1);
function pair(a,b,c,d,p,q,r,z){const A=counts(a,b,c,d,p,q,r,0,z,1),B=counts(a,b,c,d,p,q,r,1,z,0),L=Math.max(-2*b,2*(r-b-d)-1,2*(r-a)-1,2*(c+z-p),2*(r-q),2*(d-q)+1),U=Math.min(2*(r-b)-1,0,2*(c-q)+1);let lhs=[];for(let h=A[0];h<=A[1];h++)lhs.push(2*h);for(let h=B[0];h<=B[1];h++)lhs.push(2*(h-1)+1);lhs.sort((a,b)=>a-b);let rhs=[];if(!z||q-b-d+r>=2)for(let H=L;H<=U;H++)rhs.push(H);if(lhs.join(",")!==rhs.join(","))throw Error("parity "+[a,b,c,d,p,q,r,z,A,B,lhs,rhs]);return rhs.length}
let checks=0,positives=0,tabChecks=0,pairChecks=0;
for(let a=0;a<=7;a++)for(let b=0;b<=a;b++)for(let c=0;c<=7;c++)for(let d=0;d<=c;d++){
let M=new Map;for(let T of all.get(a+","+b)){let K=[c,d,0],ok=true;for(let x of T.word){K[x-1]++;if(K[0]<K[1]||K[1]<K[2]){ok=false;break}}if(!ok)continue;let key=K.join(",")+";"+T.j+T.L+T.R;M.set(key,(M.get(key)||0)+1);tabChecks++}
for(let e=0;e<=3;e++){let n=a+b+c+d+e;for(let r=0;r<=n/3;r++)for(let q=r;q<=(n-r)/2;q++){let p=n-q-r;let k=0;for(let j=0;j<=1;j++)for(let L=0;L<=1;L++)for(let R=0;R<=1;R++){if(j+L+R!==e)continue;let v=sz(counts(a,b,c,d,p,q,r,j,L,R)),w=M.get([p,q,r].join(",")+";"+j+L+R)||0;if(v!==w)throw Error("literal "+[a,b,c,d,p,q,r,j,L,R,v,w]);k+=v;checks++}if(k)positives++;
 if(e===1||e===2){let z=e-1,s=e===1?sz(counts(a,b,c,d,p,q,r,0,1,0)):sz(counts(a,b,c,d,p,q,r,1,0,1)),s2=e===1?sz(counts(c,d,a,b,p,q,r,0,1,0)):sz(counts(c,d,a,b,p,q,r,1,0,1)),v=pair(a,b,c,d,p,q,r,z),v2=pair(c,d,a,b,p,q,r,z);if(s!==s2||v!==v2||s+v!==k)throw Error("slice");pairChecks++}
}}}
let result={shapes:all.size,checks,positives,tabChecks,pairChecks};
if(JSON.stringify(result)!==JSON.stringify({shapes:36,checks:315504,positives:35071,tabChecks:62628,pairChecks:78768}))throw Error("count mismatch");
console.log(JSON.stringify(result));

