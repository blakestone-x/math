const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],sub=(a,b)=>[a[0]-b[0],a[1]-b[1]],mul=(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]],dot=(a,b)=>a[0]*b[0]+a[1]*b[1],cross=(a,b)=>a[0]*b[1]-a[1]*b[0],scale=(a,k)=>[a[0]*k,a[1]*k],norm=a=>dot(a,a);
function dist(a,b){let v=sub(b,a),D=norm(v),t=-dot(a,v);if(D===0n||t<=0n)return [norm(a),1n];if(t>=D)return [norm(b),1n];let c=cross(a,v);return [c*c,D]}
function cmp(a,b){let x=a[0]*b[1]-b[0]*a[1];return x<0n?-1:x>0n?1:0}
let counts={modes:0,degreeCases:0,chordCases:0,cancelCases:0,pairChecks:0,sideChecks:0,endpointChecks:0,FNECases:0};
for(let D=2;D<=17;D++)for(let x=-D+1;x<D;x++)for(let y=1;y<D;y++)if(x*x+y*y<D*D){counts.modes++;let pp=[[1n,0n]];for(let m=1;m<=12;m++)pp.push(mul(pp[m-1],[BigInt(x),BigInt(y)]));let first=pp.findIndex((a,j)=>j>0&&a[1]<=0n);for(let m=1;m<=12;m++){counts.degreeCases++;if(x*x+y*y<=x*D)counts.FNECases++;
 let P=pp.slice(0,m+1).map((a,j)=>scale(a,BigInt(D)**BigInt(m-j)));
 if(first!==-1&&first<=m){let k=first;let a=P[0],b=P[k-1],c=P[k];if(c[1]===0n){if(c[0]>=0n)throw Error("first crossing not neg");}else{if(cross(a,b)<=0n||cross(b,c)<=0n||cross(c,a)<=0n)throw Error("triangle");}counts.cancelCases++;continue;}
 if(P[m][1]<=0n)throw Error("wrong ray");let v=sub(P[m],P[0]);for(let j=1;j<m;j++){if(cross(v,sub(P[j],P[0]))>=0n)throw Error("side");counts.sideChecks++}
 let best=dist(P[0],P[m]);for(let i=0;i<=m;i++)for(let j=i;j<=m;j++){let q=dist(P[i],P[j]);if(cmp(q,best)<0)throw Error("segment");counts.pairChecks++}
 if(dot(P[m],sub(P[0],P[m]))>=0n){for(let j=0;j<m;j++){if(dot(P[m],sub(P[j],P[m]))<0n)throw Error("endpoint");counts.endpointChecks++;}}
 counts.chordCases++;
}}
console.log(counts);