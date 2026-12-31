function det3(a,b,c){return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])}
function cross(a,b){return[a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]]}
function dot(a,b){return a.reduce((s,v,i)=>s+v*b[i],0)}
function pairs(v){for(let i=0;i<v.length;i++)for(let j=i+1;j<v.length;j++){let a=v[i],b=v[j],c=cross(a,b);if(c.every(x=>x===0)&&dot(a,b)<0)return [a,b]}return null}
function tri(v){for(let i=0;i<v.length;i++)for(let j=i+1;j<v.length;j++)for(let k=j+1;k<v.length;k++){let a=v[i],b=v[j],c=v[k];if(det3(a,b,c)!==0)continue;let u=cross(b,c),w=cross(c,a),z=cross(a,b);if(!u.every(x=>x===0)&&dot(u,w)>0&&dot(u,z)>0)return[a,b,c]}return null}
function quad(v){for(let i=0;i<v.length;i++)for(let j=i+1;j<v.length;j++)for(let k=j+1;k<v.length;k++)for(let l=k+1;l<v.length;l++){let a=v[i],b=v[j],c=v[k],d=v[l],u=[det3(b,c,d),-det3(a,c,d),det3(a,b,d),-det3(a,b,c)];if(u.every(x=>x>0)||u.every(x=>x<0))return[a,b,c,d]}return null}
function rec(ps,X,i,a,n,out){if(i===ps.length){if(a.some((x,i)=>x!==1))out.push({n,v:a.map(x=>x-1)});return}for(let e=0;n<=X;e++,n*=ps[i])rec(ps,X,i+1,[...a,e],n,out)}

function assert(v,s){if(!v)throw Error(s)}
function hull2(points){const cross=(a,b,c)=>(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);let low=[],up=[];for(const p of points){while(low.length>=2&&cross(low.at(-2),low.at(-1),p)<=0)low.pop();low.push(p)}for(const p of [...points].reverse()){while(up.length>=2&&cross(up.at(-2),up.at(-1),p)<=0)up.pop();up.push(p)}return new Set(low.concat(up).map(p=>p.join(',')))}
let hulls=0,hullPoints=0,midpoints=0;
for(let w1=1;w1<=12;w1++)for(let w2=1;w2<=12;w2++)for(let B=0;B<=48;B++){
 let P=[];for(let x=0;x*w1<=B;x++)for(let y=0;x*w1+y*w2<=B;y++)P.push([x,y]);
 const H=hull2(P);hulls++;
 for(let [x,y] of P){let delta=B-w1*x-w2*y,mid=(x>0&&delta>=w1)||(y>0&&delta>=w2);
 if(!mid)for(let u=1;u<=x&&!mid;u++)for(let v=1;v<=y;v++)if(Math.abs(w1*u-w2*v)<=delta){mid=true;break}
 assert(mid!==H.has(x+','+y),'2D hull midpoint');hullPoints++;if(mid)midpoints++}
}
const ps=[2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97];let checked=0,strict=0,totalPoints=0;
for(let i=0;i<ps.length;i++)for(let j=i+1;j<ps.length;j++)for(let k=j+1;k<ps.length;k++){
 const p=[ps[i],ps[j],ps[k]],m=p.reduce((a,b)=>a*b,1);let div=[1];for(let x of p)div=div.concat(div.map(y=>x*y));let th=m*p[0];for(let x of div)for(let y of div)if(x<y)th=Math.min(th,m*y/x);
 let W=Math.max(p[2]**2,p[1]**3,p[0]**3*p[2]),pred=Math.min(W,th);let out=[];rec(p,pred-1,0,[],1,out);let v=out.map(x=>x.v);totalPoints+=v.length;assert(!pairs(v)&&!tri(v)&&!quad(v),'triple premature loss '+p);
 if(W<th){strict++;assert(p[2]**2<=W&&p[1]**3<=W&&p[0]**3*p[2]<=W,'witness bound');assert(BigInt(th)**4n<=BigInt(p[0])*(BigInt(W)**4n),'sharp gap');}
 checked++;
}
let w=[2,16,9,21],moves=[[3,0,0,2],[0,3,0,0],[0,0,3,1]];let width=0,subsetCount=0;
for(let d=4;d<=10;d++){
 let subs=[0];for(let x of w)subs=subs.concat(subs.map(y=>y+x));subs.sort((a,b)=>a-b);
 assert(new Set(subs).size===subs.length&&Math.min(...subs.slice(1).map((x,i)=>x-subs[i]))===2,'subset gap');
 for(let j=0;j<d;j++)assert(moves.map(a=>a[j]).reduce((a,b)=>a+b,0)===3,'witness mean');
 for(let a of moves)assert(dot(a,w)===w.reduce((a,b)=>a+b,0),'weight equality');width++;subsetCount+=subs.length;
 let W=w.reduce((a,b)=>a+b,0);w.push(W+2);for(let a of moves)a.push(1)
}
console.log({hulls,hullPoints,midpoints,checked,strict,totalPoints,width,subsetCount});

