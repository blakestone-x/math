'use strict';
// Ordinary width-three exact diagnostic. Run with node.
const calc=(a,b,c,hook)=>{let vis=new Set,res=[];let enc=(i,j,l)=>((i*(b+1)+j)*(c+1)+l);let size=(i,j,l)=>hook?+(i>j)+ +(j>0&&(j>1||l===0)) + +(l>0):+(i>j)+ +(j>l)+ +(l>0);for(let i=0;i<=a;i++)for(let j=0;j<=Math.min(i,b);j++)for(let l=0;l<=(hook?(j?c:0):Math.min(j,c));l++){let x=i,y=j,z=l,id=enc(x,y,z);if(vis.has(id))continue;let v=[0,0,0,0],states=[];while(!vis.has(id)){vis.add(id);v[size(x,y,z)]++;states.push([x,y,z]);let p=x<a?x+1:0,q=x>y&&y<b?y+1:0,r=z<c&&(hook?y>0:y>z)?z+1:0;[x,y,z]=[Math.max(p,q,hook?+(r>0):r),Math.max(q,hook?+(r>0):r),r];id=enc(x,y,z)}res.push(v)}return res};
function compatible(B,obs){let [a,b,c]=B.map((u,i)=>u+3-i).reverse();for(let [L,M] of obs){let t=3*L-M,rem=3*L-a*t,den=b-2*a,num=c-3*a,ok=false;for(let j=0;j<=Math.floor(t/3);j++){let r=rem-num*j;if(den===0){if(r===0){ok=true;break}}else if(r%den===0&&r/den>=0&&2*r/den+3*j<=t){ok=true;break}}if(!ok)return false}return true}
function comparePromotion(a,b,c){let B=[c+1,b+2,a+3],vis=new Set,res=[];for(let x=1;x<=B[0];x++)for(let y=x+1;y<=B[1];y++)for(let z=y+1;z<=B[2];z++){let X=[x,y,z],id=X.join(",");if(vis.has(id))continue;let L=0,M=0,n=[0,0,0];while(!vis.has(id)){vis.add(id);L++;if(X[0]>1)X=X.map(u=>u-1);else{let j=0;while(j<2&&X[j+1]-1<=B[j])j++;n[j]++;M+=B[j]-j-1;X=X.map((u,i)=>i<j?X[i+1]-1:i===j?B[j]:u-1)}id=X.join(",")}if(3*L!==n.reduce((s,u,i)=>s+u*B[i],0))throw new Error("drift");res.push([L,M])}return [res,vis.size]}
const norm=x=>x.map(y=>y.join(",")).sort().join(";");
const stats=s=>calc(...s,0).map(u=>[u.reduce((x,y)=>x+y),u[1]+2*u[2]+3*u[3]]);
let shapes=0,states=0;
for(let a=3;a<=30;a++)for(let b=2;b<=a;b++)for(let c=1;c<=b;c++){let [A,T]=comparePromotion(a,b,c);if(norm(A)!==norm(stats([a,b,c])))throw new Error("promotion mismatch");shapes++;states+=T}
console.log({shapes,states});
let pairs=0,unit=0,sep=0,unsep=[],count=0;
for(let n=6;n<=250;n++){let maps=new Map;for(let c=1;c<=n/3;c++)for(let b=Math.max(2,c);b<=(n-c)/2;b++){let a=n-b-c;if(a<3)continue;let Q=a*b-b*(b+1)/2,K=Q+c*(n-c)-c*(c+1),T=c*(6*Q-3*a*(c+1)+(c+1)*(c+2))/6;let key=[K,T].join(",");if(!maps.has(key))maps.set(key,[]);maps.get(key).push([a,b,c]);count++}
for(let v of maps.values())if(v.length>1)for(let i=0;i<v.length;i++)for(let j=i+1;j<v.length;j++){pairs++;if(v[i][1]===v[j][1]&&Math.abs(v[i][0]-v[j][0])===1){unit++;continue}if(!compatible(v[j],stats(v[i]))||!compatible(v[i],stats(v[j])))sep++;else unsep.push([v[i],v[j]])}
if(n%50===0)console.log({n,count,pairs,unit,sep,unsep:unsep.length});}
console.log({count,pairs,unit,sep,unsep});
