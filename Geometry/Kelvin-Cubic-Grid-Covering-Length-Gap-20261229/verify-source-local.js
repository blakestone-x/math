const source=[[1,1,3],[1,1,0],[1,3,0],[4,3,3],[0,3,3],[3,0,0],[3,4,0],[3,0,4],[0,3,1],[0,0,1],[4,0,1],[0,4,1],[4,2,3],[0,2,3],[0,0,3],[3,0,3],[0,3,0],[0,0,0],[2,0,0],[2,4,0],[4,0,2],[0,0,2],[0,4,2],[3,1,2]];
function verify(P){let points=[];for(let x=0;x<4;x++)for(let y=0;y<4;y++)for(let z=0;z<4;z++)points.push([x,y,z]);const sub=(x,y)=>x.map((v,i)=>v-y[i]),cross=(x,y)=>[x[1]*y[2]-x[2]*y[1],x[2]*y[0]-x[0]*y[2],x[0]*y[1]-x[1]*y[0]],zero=x=>x.every(v=>v===0);let seen=new Set(),rad={};for(let i=0;i<P.length-1;i++){let a=P[i],b=P[i+1],d=sub(b,a),k=d.findIndex(x=>x!==0);if(k<0)throw Error('zero');for(let p of points){let q=sub(p,a),u=q[k],v=d[k];if(u*v>=0&&Math.abs(u)<=Math.abs(v)&&zero(cross(d,q)))seen.add(p.join(','))}
let n=d.reduce((s,v)=>s+v*v,0),c=1;for(let p=2;p*p<=n;p++)while(n%(p*p)===0){n/=p*p;c*=p}rad[n]=(rad[n]||0)+c;
for(let j=0;j<i;j++){let a2=P[j],b2=P[j+1],d2=sub(b2,a2);if(zero(cross(d,d2))&&zero(cross(d,sub(a2,a)))){let A=[a[k],b[k]].sort((x,y)=>x-y),B=[a2[k],b2[k]].sort((x,y)=>x-y);if(Math.max(A[0],B[0])<Math.min(A[1],B[1]))throw Error('retraces')}}}
return {n:P.length-1,visited:seen.size,rad}}

console.log(JSON.stringify(verify(source)));
function checkLocal(){let p=[];for(let x=0;x<4;x++)for(let y=0;y<4;y++)for(let z=0;z<4;z++)p.push([x,y,z]);let R=[];for(let a of p)for(let q of p){let diff=q.map((x,i)=>x-a[i]),nz=diff.flatMap((x,i)=>x?[i]:[]);if(nz.length===1){let j=nz[0];R.push({a,q,j,l:Math.abs(diff[j]),C:a.every((x,i)=>i===j||x===1||x===2)})}}
let pos=new Map(),neg=new Map();for(let r of R){let a=r.a.join(),b=r.q.join();(pos.get(a)||pos.set(a,[]).get(a)).push(r);(neg.get(b)||neg.set(b,[]).get(b)).push(r);}
let pChecked=0,tChecked=0,bad=0;for(let r of R){for(let q of pos.get(r.q.join())||[])if(r.j!==q.j&&r.C){pChecked++;if(q.l>2)bad++}for(let a of neg.get(r.a.join())||[])for(let b of pos.get(r.q.join())||[])if(a.C&&b.C&&a.j!==r.j&&b.j!==r.j){tChecked++;if(r.l!==1)bad++;}}
return {runs:R.length,pChecked,tChecked,bad}}
console.log(checkLocal());

