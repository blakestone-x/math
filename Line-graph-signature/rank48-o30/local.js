/* Rank48 O30: integer token checks and one bounded P4--C9 port check. No host enumeration. */
const T=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3],[7,14,4],[8,16,4],[9,18,5]];
function bags(n,r,i=0){if(r===0)return [[]];let z=[];for(let j=i;j<T.length;j++)if(T[j][0]<=r&&T[j][1]<=n)for(const t of bags(n-T[j][1],r-T[j][0],j))z.push([j,...t]);return z;}
for(const [n,r,b,want] of [[28,9,5,[[0,0,7],[0,3,5]]],[26,5,3,[[0,0,0,1],[0,0,0,2],[0,0,3]]]]){
 const bad=bags(n,r).filter(t=>t.reduce((a,i)=>a+T[i][2],0)>b);
 if(JSON.stringify(bad)!==JSON.stringify(want))throw Error(JSON.stringify({n,r,b,bad}));
 console.log(JSON.stringify({n,r,b,bad:bad.map(t=>t.map(i=>T[i]))}));
}
const l=9,A=Array.from({length:l+4},()=>[]);
function put(u,v){A[u].push(v);A[v].push(u);}
for(let i=0;i<l;i++)put(i,(i+1)%l);
for(let i=0;i<3;i++)put(l+i,l+i+1);
function short(u,v){
 let s=new Set([u]),q=[u];
 for(let d=0;d<5;d++){
  if(q.includes(v))return true;
  const t=[];for(const x of q)for(const y of A[x])if(!s.has(y)){s.add(y);t.push(y);}q=t;
 }
 return false;
}
let max=0,count=0;
function fill(x,start,k){
 if(x===4){max=Math.max(max,k);count++;return;}
 fill(x+1,0,k);
 if(A[l+x].length===3)return;
 for(let i=start;i<l;i++)if(A[i].length===2&&!short(l+x,i)){
  put(l+x,i);fill(x,i+1,k+1);A[l+x].pop();A[i].pop();
 }
}
fill(0,0,0);
if(max!==4)throw Error(JSON.stringify({max,count}));
console.log(JSON.stringify({ring:l,path:4,max,count}));
