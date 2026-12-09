const a=(x,y)=>Array.from({length:Math.max(x.length,y.length)},(_,i)=>(x[i]||0n)+(y[i]||0n));
const neg=x=>x.map(t=>-t), sub=(x,y)=>a(x,neg(y));
const prod=(x,y)=>{const z=Array(x.length+y.length-1).fill(0n);x.forEach((v,i)=>y.forEach((w,j)=>{z[i+j]+=v*w}));return z};
const mon=i=>[...Array(i).fill(0n),1n], trim=p=>{while(p.length>1&&p.at(-1)===0n)p.pop();return p};
function div(p,f){if(f.at(-1)!==1n)throw Error("not monic");p=trim([...p]);const z=Array(Math.max(1,p.length-f.length+1)).fill(0n);for(let k=p.length-f.length;k>=0;k--){const b=p[k+f.length-1];z[k]=b;for(let j=0;j<f.length;j++)p[k+j]-=b*f[j]}return [trim(z),trim(p)];}
const key=x=>trim([...x]).join(",");const zero=x=>key(x)==="0";const ps=[null];for(let m=1;m<=34;m++){let p=sub(mon(m),[1n]);for(let d=1;d<m;d++)if(m%d===0){let rem;[p,rem]=div(p,ps[d]);if(!zero(rem))throw Error("bad division")}ps[m]=p;}
const rows=[];
for(let h=11;h<=17;h++)for(let phase=0;phase<=Number(h%2===0);phase++){
const m=2*h,red=p=>div(p,ps[m])[1],mul=(x,y)=>red(prod(x,y)),co=r=>red(a(mon((r+m)%m),mon((-r+m)%m))),ds=[];
for(let j=1;j<=Math.floor(h/2);j++)ds.push(sub([2n],co(2*j)));
const levels=new Map();
for(let j=0;j<h;j++){const p=co(2*j-phase),k=key(p);if(levels.has(k))levels.get(k)[1]++;else levels.set(k,[p,1]);}
const L=[...levels.values()],T=11-2*(8-Math.floor(h/2));
let hit=0,good=0,mx=0;
for(let i=0;i<L.length;i++)for(let j=i+1;j<L.length;j++)for(let u=0;u<ds.length;u++)for(let v=0;v<ds.length;v++)if(u!==v){
const A=sub(ds[v],ds[u]),B=sub(L[i][0],L[j][0]),aa=mul(A,A),bb=mul(B,B),ab=mul(A,B);
const un=p=>red(sub(a(aa,bb),mul(ab,p)));
if(key(un(L[i][0]))!==key(mul(bb,ds[u])))continue;
if(key(un(L[j][0]))!==key(mul(bb,ds[v])))throw Error("second equality");
hit++;
const allowed=new Set(ds.map(d=>key(mul(bb,d))));
const count=L.reduce((n,[p,k])=>n+(allowed.has(key(un(p)))?k:0),0);
if(key(aa)!==key(bb))mx=Math.max(mx,count);
if(count>=T){good++;if(phase!==0||(!(key(A)===key(B))&&!(h%2===0&&key(A)===key(neg(B)))))throw Error("new point");}
}
rows.push([h,phase,T,mx,hit,good]);
}
const expected=[[11,0,5,0,10,10],[12,0,7,4,38,30],[12,1,7,6,18,0],[13,0,7,0,15,15],[14,0,9,3,54,42],[14,1,9,0,0,0],[15,0,9,4,27,21],[16,0,11,3,68,56],[16,1,11,0,0,0],[17,0,11,0,28,28]];
if(JSON.stringify(rows)!==JSON.stringify(expected))throw Error("table mismatch");
for(const row of rows)console.log(row.join(' '));