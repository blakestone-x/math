// Exact integer row/column unit-pivot reductions for the clique 2-skeleton examples.
// Not the general proof. Remaining one-row gcd gives cyclic torsion.
function facesFrom(facets){
 let M=new Map();
 for(let F of facets){F=[...F].sort((a,b)=>a-b);for(let s=1;s<(1<<F.length);s++){let S=F.filter((_,i)=>(s>>i)&1);M.set(S.join(','),S)}}
 return [...M.values()];
}
function bary(facets){
 const faces=facesFrom(facets),subset=(a,b)=>a.every(x=>b.includes(x));
 let ids=new Map(faces.map((f,i)=>[f.join(','),i])),out=[];
 for(let F of faces.filter(f=>f.length===3)){
   for(let v of F)for(let w of F)if(w!==v){
     let E=[v,w].sort((a,b)=>a-b);
     out.push([ids.get(String(v)),ids.get(E.join(',')),ids.get(F.join(','))].sort((a,b)=>a-b))
   }
 }
 return out;
}
function moore(m){
 let B=[0,1,2],A=Array.from({length:3*m},(_,i)=>i+3),c=3*m+3,facets=[];
 for(let j=0;j<A.length;j++){
   let k=(j+1)%A.length,i=j%3,l=(j+1)%3;
   facets.push([A[j],A[k],B[l]],[A[j],B[i],B[l]],[c,A[j],A[k]])
 }
 return facets;
}
function oct(){let F=[];for(let a=0;a<2;a++)for(let b=2;b<4;b++)for(let c=4;c<6;c++)F.push([a,b,c]);return F;}
function reduce(facets){
 let edges=new Map(),rows=[];
 for(let F of facets){let [a,b,c]=[...F].sort((x,y)=>x-y),keys=[[b,c,1],[a,c,-1],[a,b,1]],r=new Map();
 for(let [u,v,w] of keys){let k=u+','+v;if(!edges.has(k))edges.set(k,edges.size);r.set(edges.get(k),BigInt(w))}
 rows.push(r)}
 let N=rows.length,t=0;
 while(true){let i=-1,j=-1,p=0n;for(let k=0;k<rows.length&&i<0;k++)for(let [col,x]of rows[k])if(x===1n||x===-1n){i=k;j=col;p=x;break}
 if(i<0)break;
 let r=rows[i];rows.splice(i,1);t++;
 for(let x of rows){let u=x.get(j)||0n;if(!u)continue;u/=p;for(let [k,v]of r){let y=(x.get(k)||0n)-u*v;if(y)x.set(k,y);else x.delete(k)}}
 }
 function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}
 let nz=rows.filter(r=>r.size),g=0n;
 for(let r of nz)for(let v of r.values())g=gcd(g,v)
 return {faces:N,unitPivots:t,freeRows:rows.length-nz.length,nonzeroRows:nz.length,gcd:String(g)}
}
let ans=[];
for(let m of [2,3,4,5,7,9,12]){
 let r=reduce(bary(moore(m)));if(r.freeRows!==0||r.nonzeroRows!==1||r.gcd!==String(m))throw Error(JSON.stringify({m,r}));ans.push({m,...r});
}
let sphere=reduce(oct());if(sphere.freeRows!==1||sphere.nonzeroRows!==0)throw Error('sphere');
console.log(JSON.stringify({ans,sphere}));
