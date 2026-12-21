const eq=(a,b)=>a===b;
function conflict(n,t,u) {
 const both=t.filter(v=>u.includes(v)); if(both.length!==1)return false;
 const v=both[0], idx=x=>(x-v+n)%n;
 const a=t.filter(x=>x!==v).map(idx).sort((a,b)=>a-b), b=u.filter(x=>x!==v).map(idx).sort((a,b)=>a-b);
 return (a[0]<b[0]&&b[1]<a[1])||(b[0]<a[0]&&a[1]<b[1]);
}
let cases=0, checks=0;
for(let p=2;p<=12;p++) for(let q=4;q<=12;q++){
 const n=p+q, X=[],Y=[];
 for(let a=0;a<p;a++)for(let b=p;b<n-1;b++)X.push([a,b,b+1]);
 for(let b=p;b<n-2;b++)Y.push([b,b+1,b+2]);
 const key=t=>String(t), family=new Set([...X,...Y].map(key));let min=Infinity;
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++){
  const t=[i,j,k], c=X.filter(x=>conflict(n,x,t)).length;checks++;
  if(family.has(key(t))){if(c)throw Error("baseline");continue;}
  const r=t.filter(x=>x<p).length;
  const bound=[p,p-1,q-3,q-1][r];
  if(c<bound)throw Error(JSON.stringify({p,q,t,c,bound}));
  min=Math.min(min,c);
 }
 if(min!==Math.min(p-1,q-3))throw Error("not sharp");
 for(const t of Y)if(Y.some(u=>conflict(n,t,u)))throw Error("Y");
 cases++;
}
console.log({cases,checks});
