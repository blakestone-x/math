// Exact cut-layout arithmetic and finite residual cases for semiregular (D,2).
function ok(x,m){if(!x)throw Error(m)}
function exact(a,pairs){let n=a+pairs.length,E=pairs.flatMap(([u,v],i)=>[[u,a+i],[v,a+i]]),F=Array(1<<n).fill(0);for(let S=1;S<F.length;S++){let cut=0;for(let[u,v]of E)cut+=((S>>u)&1)!==((S>>v)&1);let z=0;for(let k=0;k<n;k++)if(S>>k&1)z=Math.max(z,F[S^(1<<k)]);F[S]=cut+z;}return F[F.length-1]}
const small=[{a:3,E:[[0,1],[0,1],[0,2],[0,2],[1,2],[1,2]],expect:54},
{a:4,E:[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]],expect:60},
{a:4,E:[[0,1],[0,1],[2,3],[2,3],[0,2],[1,3]],expect:64}];
for(let s of small)ok(exact(s.a,s.E)===s.expect,'small DP');
let count=0,strict=0;
for(let a=2;a<=60;a++)for(let D=3;D<=40;D++){if(a*D%2)continue;let b=a*D/2,h=D/2,n=a+b,Aleft=Math.ceil(a/2),Aright=Math.floor(a/2);
let leftSize=Math.floor(n/2)-Aleft,rightSize=Math.floor(n/2)-Aright;
for(let C=0;C<=D*Aright;C++){let IL=(D*Aleft-C)/2,IR=(D*Aright-C)/2;if(IL%1||IR%1||IL<0||IR<0)continue;
let L=[],R=[],near=(n%2===0?.5:1);
if(a%2===0){let x=(C-(n%2))/2;ok(x>=0&&x%1===0,'even parity');L=Array(x).fill(1).concat(Array(IR).fill(0));R=Array(x).fill(1).concat(Array(IL).fill(0));}
else if(n%2===0){if(C>=h-1){L=Array((C+h-1)/2).fill(1).concat(Array(IR).fill(0));R=Array((C-h+1)/2).fill(1).concat(Array(IL).fill(0));}else{let k=(h-1-C)/2;L=Array(k).fill(2).concat(Array(C).fill(1),Array(IR).fill(0));R=Array(IL-k).fill(0);}}
else{if(C>=h){L=Array((C+h-2)/2).fill(1).concat(Array(IR).fill(0));R=Array((C-h)/2).fill(1).concat(Array(IL).fill(0));}else{let k=(h-2-C)/2;L=Array(k).fill(2).concat(Array(C).fill(1),Array(IR).fill(0));R=Array(IL-k-1).fill(0);}}
ok(L.length===leftSize&&R.length===rightSize,'side counts');let P=L.reduce((s,k,i)=>s+2*k*(i+near),0)+R.reduce((s,k,i)=>s+2*k*(i+near),0);
let expected=a%2===0?(C*C-(n%2))/2:(C*C+(h-1)*(h-1)-(n%2))/2;ok(P===expected,'penalty');count++;
}
if(a===2||a===3&&D===4||a===4&&D===3)continue;
let mean=a%2===0?b*a/(2*(a-1)):b*(a+1)/(2*a),c=Math.floor(mean);while((D*Aleft-c)%2)c--;
ok(b*(b-a)-c*c-(a%2?h*(h-1):0)>0,'strict');strict++;
}
console.log({cutCountCases:count,strictParameterCases:strict,residualDP:small.map(s=>s.expect)});

