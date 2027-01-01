'use strict';
const p=[[3000000n,0n,0n],[-15000000n,15000000n,0n],[-15000000n,-15000000n,0n],[88n,0n,30000n],[1n,-1n,0n],[1n,1n,0n]];
const d2=(a,b)=>(a[0]-b[0])**2n+3n*(a[1]-b[1])**2n+(a[2]-b[2])**2n;
function isqrt(x){if(x<2n)return x;let a=1n<<BigInt(Math.ceil(x.toString(2).length/2));for(;;){let b=(a+x/a)>>1n;if(b>=a)return a;a=b}}
const Q=10n**12n,D=p.map(a=>p.map(b=>isqrt(d2(a,b)*Q*Q)));
const M=[[0,3],[1,4],[2,5]],key=m=>m.map(([a,b])=>a+':'+b).join(',');
function* matching(a){if(!a.length){yield [];return}for(let j=1;j<a.length;j++)for(let r of matching(a.slice(1,j).concat(a.slice(j+1))))yield [[a[0],a[j]],...r]}
const w=m=>m.reduce((s,[i,j])=>s+D[i][j],0n);
const w0=w(M);let count=0,gap=null;
for(const m of matching([0,1,2,3,4,5])){count++;if(key(m)===key(M))continue;let g=w0-w(m)-3n;if(g<=0n)throw Error('matching');if(gap===null||g<gap)gap=g}
const lamb=[10n,1n,1n];let dot=(a,b)=>a[0]*b[0]+3n*a[1]*b[1]+a[2]*b[2];
let A=lamb.reduce((s,x)=>s+x,0n),V=[0n,0n,0n],cross=0n;
for(let i=0;i<3;i++){cross+=lamb[i]*dot(p[i],p[i+3]);for(let k=0;k<3;k++)V[k]+=lamb[i]*(p[i][k]+p[i+3][k]);}
const cert=4n*A*cross-dot(V,V);
if(cert<=0n)throw Error('ball certificate');
console.log(JSON.stringify({count,uniqueMatching:key(M),certifiedGapLowerScaledTimesQ:gap.toString(),Q:Q.toString(),weightedQuadraticMinNumerator:cert.toString(),denominator:(4n*A).toString()}));
