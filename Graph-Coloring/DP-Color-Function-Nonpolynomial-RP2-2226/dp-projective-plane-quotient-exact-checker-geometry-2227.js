// Explicit antipodal cube triangulation quotient, independent exact geometry check.
"use strict";
const assert=(x,s)=>{if(!x)throw Error(s||"assertion")};
let V=[];for(let x of [-2,0,2])for(let y of [-2,0,2])for(let z of [-2,0,2])if(Math.max(Math.abs(x),Math.abs(y),Math.abs(z))===2)V.push([x,y,z]);
for(let i=0;i<3;i++)for(let s of [-2,2])for(let a of [-1,1])for(let b of [-1,1]){let x=[a,b];x.splice(i,0,s);V.push(x)}
const key=p=>p.join(","),neg=p=>p.map(x=>-x),canon=p=>key(p)<key(neg(p))?p:neg(p),idx=new Map(),Q=[];
for(let p of V){let k=key(canon(p));if(!idx.has(k)){idx.set(k,Q.length);Q.push(canon(p))}}
function adj(p,q){let lp=p.every(a=>a%2===0),lq=q.every(a=>a%2===0);return (lp||lq)&&p.reduce((s,a,i)=>s+Math.abs(a-q[i]),0)===2;}
const A=Array.from({length:Q.length},()=>Array(Q.length).fill(-1));let edges=0,dup=0,loops=0;
for(let i=0;i<Q.length;i++){if(adj(Q[i],neg(Q[i])))loops++;for(let j=i+1;j<Q.length;j++){let a=adj(Q[i],Q[j]),b=adj(Q[i],neg(Q[j]));if(a&&b)dup++;if(a||b){A[i][j]=A[j][i]=a?0:1;edges++}}}
let tris=0,estri=0,c4=0,esc4=0,chord=0;
for(let i=0;i<Q.length;i++)for(let j=i+1;j<Q.length;j++)if(A[i][j]>=0)for(let k=j+1;k<Q.length;k++)if(A[i][k]>=0&&A[j][k]>=0){tris++;if(A[i][j]^A[i][k]^A[j][k])estri++}
for(let i=0;i<Q.length;i++)for(let j=i+1;j<Q.length;j++)if(A[i][j]>=0)for(let k=i+1;k<Q.length;k++)if(k!==j&&A[j][k]>=0)for(let l=j+1;l<Q.length;l++)if(l!==k&&A[k][l]>=0&&A[l][i]>=0){c4++;if(A[i][j]^A[j][k]^A[k][l]^A[l][i]){esc4++;if(A[i][k]>=0||A[j][l]>=0)chord++}}
assert(V.length===50&&Q.length===25&&edges===72&&dup===0&&loops===0&&tris===48&&estri===0&&c4===87&&esc4===3&&chord===0);
console.log(JSON.stringify({status:"PASS",liftVertices:V.length,quotientVertices:Q.length,edges,duplicates:dup,loops,triangles:tris,essentialC3:estri,C4:c4,essentialC4:esc4,essentialC4chords:chord}));

