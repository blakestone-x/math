"use strict";
const choose=(n,k)=>{const out=[];function f(i,a){if(a.length===k){out.push(a.slice());return}for(let j=i;j<=n-k+a.length;j++){a.push(j);f(j+1,a);a.pop()}}f(0,[]);return out};
function det(A){const n=A.length,M=A.map(r=>r.slice());if(!n)return 1n;let z=1n,sgn=1n;for(let k=0;k<n-1;k++){let p=k;while(p<n&&M[p][k]===0n)p++;if(p===n)return 0n;if(p!==k){[M[p],M[k]]=[M[k],M[p]];sgn=-sgn}const a=M[k][k];for(let i=k+1;i<n;i++){for(let j=k+1;j<n;j++){const x=M[i][j]*a-M[i][k]*M[k][j];if(x%z)throw Error("nonexact Bareiss");M[i][j]=x/z}M[i][k]=0n}z=a}return sgn*M[n-1][n-1]}
const sub=(a,b)=>a.map((x,k)=>x-b[k]),norm=a=>a.reduce((z,x)=>z+x*x,0n), sign=x=>x<0n?-1:x>0n?1:0,key=a=>a.slice().sort((a,b)=>a-b).join(",");
function verify(P){const n=P.length,d=P[0].length,F=new Set(),used=new Set(),T=[],counts={orient:0,sphere:0,zeroSimplex:0,zeroSphereTest:0};for(const S of choose(n,d)){let r=S.slice(1).map(i=>sub(P[i],P[S[0]])),s=0,ok=true;for(let j=0;j<n;j++)if(!S.includes(j)){let z=sign(det([...r,sub(P[j],P[S[0]])]));counts.orient++;if(!z||s*z<0){ok=false;break}s=z}if(ok){F.add(key(S));S.forEach(i=>used.add(i))}}
if(used.size!==n)throw Error("missing or nonextreme vertex");
for(const S of choose(n,d+1)){let r=S.slice(1).map(i=>sub(P[i],P[S[0]])),a=sign(det(r));counts.orient++;if(!a){counts.zeroSimplex++;continue}r=r.map(z=>[...z,norm(z)]);let ok=true;for(let j=0;j<n;j++)if(!S.includes(j)){let z=sub(P[j],P[S[0]]),b=sign(det([...r,[...z,norm(z)]]));counts.sphere++;if(!b)counts.zeroSphereTest++;if(a*b<=0){ok=false;break}}if(ok){let opp=S.filter(i=>F.has(key(S.filter(x=>x!==i))));T.push({S,opp})}}
const ears=T.filter(t=>t.opp.length>=2),ridges=ears.reduce((s,t)=>s+t.opp.length*(t.opp.length-1)/2,0);
return {n,d,facets:F.size,tets:T.length,earCount:ears.length,ridges,ears,opposite0:T.filter(t=>t.opp.includes(0)),missing0:ears.filter(t=>!t.S.includes(0)).length,counts,T};
}
let P=[[0,0,0],[84,0,0],[6,38,0],[-7,0,38],[-5,-10,49],[-6,51,-8],[59,-2,2],[16,10,-2]].map(r=>r.map(BigInt)),summary=[];
{let count=0;for(const S of choose(P.length,5)){const r=S.slice(1).map(i=>sub(P[i],P[S[0]]));if(det(r.map(z=>[...z,norm(z)]))===0n)throw Error('source five cospherical');count++}console.log(JSON.stringify({sourceFivePointDeterminants:count}));}
for(let d=3;d<=9;d++){const r=verify(P);if(r.d!==d||r.ridges!==d-1||r.ears.some(t=>t.opp.length!==2)||r.opposite0.length!==0||r.missing0!==1)throw Error("invariant");if(d===3){const a=r.ears.map(t=>key(t.S)).sort();if(a.join(";")!=="0,1,6,7;2,3,4,5")throw Error("source ears");console.log(JSON.stringify({source:r}));}
const {T,...s}=r;summary.push(s);if(d<9){const v=P[0].map(x=>1000n*x);P=[ [...v,1n],...P.slice(1).map(row=>[...row.map(x=>1000n*x),0n]),[...v,-1n]]}}
console.log(JSON.stringify({summary}));