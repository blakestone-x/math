const assert=require("node:assert/strict");
function dot(a,b){return a.reduce((s,x,i)=>s+x*b[i],0)}
const e=Array.from({length:5},(_,i)=>Array.from({length:5},(_,j)=>+(i===j)));
const pos=Array.from({length:6},(_,i)=>Array.from({length:5},(_,j)=>+(j<i)));
const scale=(p,s)=>p.map(x=>s*x);
const add=(p,q)=>p.map((x,i)=>x+q[i]);
const neg=p=>scale(p,-1);
const pair=[],trip=[], qs=[];
for(let a=0;a<6;a++)for(let b=a+1;b<6;b++)for(let c=b+1;c<6;c++)for(let d=c+1;d<6;d++)
 pair.push(add(add(pos[a],pos[d]),neg(add(pos[b],pos[c]))));
const total=pos.reduce(add,[0,0,0,0,0]);
for(let i=1;i<6;i++)for(let j=i+1;j<6;j++){
 trip.push(add(scale(add(pos[i],pos[j]),2),neg(total)));qs.push('1'+(i+1)+(j+1));
}
const targets=['126','136','145','146','156'];
const walls=e.concat(pair,trip);
function det(P){
 if(P.length===1)return P[0][0];
 return P[0].reduce((a,x,i)=>a+(i%2?-1:1)*x*det(P.slice(1).map(p=>p.filter((_,j)=>j!==i))),0);
}
function ray(P){
 let R=e.map((_,j)=>(j%2?-1:1)*det(P.map(p=>p.filter((_,i)=>i!==j))));
 if(R.some(x=>x<0))R=neg(R);
 if(R.some(x=>x<0)||!R.some(x=>x>0))return null;
 const gcd=(a,b)=>b?gcd(b,a%b):a,n=R.reduce(gcd,0);
 return R.map(x=>x/n);
}
function openings(g,shift){
 const W=g.reduce((s,x)=>s+x,0), a=pos.map(p=>dot(p,g)+(shift??(3*W+1)));
 const F=63,M=new Map();
 function v(R,d){
   if(!R)return -d;const key=R+":"+d;if(M.has(key))return M.get(key);
   let out=-Infinity;
   for(let i=0;i<6;i++)if(R&(1<<i)){
     const S=R^(1<<i),x=a[i];out=Math.max(out,x<d?v(S,d-x):-v(S,x-d));}
   M.set(key,out);return out;
 }
 const wholeMemo=new Map();
 function sum(R){return a.reduce((s,x,i)=>s+((R>>i)&1)*x,0);}
 function w(R,d){
   const s=sum(R);if(!R||s<d)return s-d;
   const key=R+":"+d;if(wholeMemo.has(key))return wholeMemo.get(key);
   let out=-Infinity;
   for(let X=R;X;X=(X-1)&R){
     const t=sum(X), large=a[31-Math.clz32(X)];
     if(t<d||((X&(X-1))!==0&&t-large>=d))continue;
     out=Math.max(out,-w(R^X,t-d));
   }
   wholeMemo.set(key,out);return out;
 }
 const row=a.map((x,i)=>-v(F^(1<<i),x));
 assert.deepEqual(row,a.map((x,i)=>-w(F^(1<<i),x)));
 return row;
}
const stats=[];
for(const key of targets){
 const balance=trip[qs.indexOf(key)], uniq=new Map();
 for(let i=0;i<walls.length;i++)for(let j=i+1;j<walls.length;j++)for(let k=j+1;k<walls.length;k++){
   const r=ray([balance,walls[i],walls[j],walls[k]]);
   if(r){assert.equal(dot(balance,r),0);uniq.set(r.join(','),r);}
 }
 const rays=[...uniq.values()].map(r=>({r,v:walls.map(p=>dot(p,r))}));
 let n=0, W=0,D=0, maxGap=0,maxmargin=0;
 function feasible(rs,strict){return rs.length>0&&strict.every(([i,s])=>rs.some(r=>r.v[i]*s>0))}
 const initial=e.map((_,i)=>[i,1]);
 function walk(i,rs,strict){
   if(i===walls.length){
     const g=rs.map(r=>r.r).reduce(add,[0,0,0,0,0]);assert(g.every(x=>x>0));assert.equal(dot(balance,g),0);
     const os=openings(g),v=Math.max(...os);
     if(v<0)throw Error(JSON.stringify({key,g,os,strict}));
     n++;if(v===0)D++;else W++;
     if(key==='126'||key==='136'||key==='145')assert(os[5]>=0);
     if(key==='146')assert(Math.max(os[3],os[5])>=0);
     if(key==='156')assert(os[1]>=0);
     maxGap=Math.max(maxGap,...g);maxmargin=Math.max(maxmargin,v);
     return;
   }
   for(const s of [-1,0,1]){
    const next=rs.filter(r=>s?r.v[i]*s>=0:r.v[i]===0);
    const ns=s?[...strict,[i,s]]:strict;
    if(feasible(next,ns))walk(i+1,next,ns);
   }
 }
 if(feasible(rays,initial))walk(5,rays,initial);
 stats.push({key,rays:rays.length,n,W,D,maxGap,maxmargin});
}
assert.equal(JSON.stringify(stats.map(({key,rays,n,W,D})=>[key,rays,n,W,D])),JSON.stringify([['126',10,39,39,0],['136',23,189,117,72],['145',17,139,0,139],['146',23,189,0,189],['156',10,39,24,15]]));
console.log(JSON.stringify(stats));

const low=[1,1,1,5,2];
for(let M=1;M<=40;M++){
 const scores=openings(low,M);
 assert.equal(Math.max(...scores),M===4?-2:0);
 if(M===4)assert.deepEqual(scores,[-2,-2,-2,-2,-2,-2]);
 if(M>=16)assert.deepEqual(scores,[-4,-2,-2,0,-2,0]);
}
console.log("Verified the six-card non-dense exception and translation plateau.");

const widths=[], losses=[];
for(let W=5;W<=10;W++){
 let shapes=0, shifts=0;
 for(let a=1;a<W;a++)for(let b=a+1;b<W;b++)for(let c=b+1;c<W;c++)for(let d=c+1;d<W;d++){
 const p=[0,a,b,c,d,W], t=p.reduce((x,y)=>x+y,0);
 if(!p.slice(1).some((x,i)=>p.slice(i+2).some(y=>2*(x+y)===t)))continue;
 shapes++;
 const g=p.slice(1).map((x,i)=>x-p[i]),stop=Math.max(1,1+d+W-a-b);
 for(let M=1;M<=stop;M++){
  shifts++;const score=Math.max(...openings(g,M));
  if(score<0)losses.push([p.map(x=>x+M),score]);
 }
 }
 widths.push([W,shapes,shifts]);
}
assert.deepEqual(widths,[[5,0,0],[6,3,24],[7,6,57],[8,17,176],[9,26,308],[10,48,616]]);
assert.deepEqual(losses,[[[4,5,6,7,12,14],-2]]);
console.log("Small-width census verified: "+JSON.stringify(widths));
