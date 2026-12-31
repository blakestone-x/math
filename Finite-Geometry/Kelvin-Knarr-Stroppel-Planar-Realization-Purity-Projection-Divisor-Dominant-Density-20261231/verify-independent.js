
'use strict';
const same=(x,y)=>{if(x!==y)throw Error(String(x)+' != '+String(y))};
const data=[
 [[[0,0,4],[4,1,-4],[3,-3,-1],[-1,2,-3]],[0,4,-3],0,0,1977562189824n],
 [[[0,-4,-3],[1,-1,4],[0,4,-4],[-1,-4,-4]],[-4,-2,1],0,0,-478131662694400n],
 [[[2,-3,0],[2,3,-2],[-2,-3,3],[1,2,-1]],[-3,-2,-2],0,2,4183042500n],
 [[[0,-4,2],[4,-3,1],[2,-4,-4],[2,2,-1]],[-4,-3,2],0,0,5791813632n]
];
function evaluate(a,c,i,j,one,zero,A,S,M){
 const add=(u,v)=>[A(u[0],v[0]),A(u[1],v[1])];
 const sub=(u,v)=>[S(u[0],v[0]),S(u[1],v[1])];
 const mul=(u,v)=>[M(u[0],v[0]),A(M(u[0],v[1]),M(u[1],v[0]))];
 const cross=(u,v)=>[0,1,2].map(k=>sub(mul(u[(k+1)%3],v[(k+2)%3]),mul(u[(k+2)%3],v[(k+1)%3])));
 const p=a.concat(a.map(v=>v.map((x,l)=>S(c[l],x)))).map((v,k)=>v.map((x,l)=>[x,k===i&&l===j?one:zero]));
 let R={};for(let u=0;u<4;u++)for(let v=u+1;v<4;v++)R[''+u+v]=cross(cross(p[u],p[v+4]),cross(p[v],p[u+4]));
 const x=cross(R['01'],R['23']),y=cross(R['02'],R['13']),z=cross(R['03'],R['12']);
 const perms=[[0,1,2,1],[1,2,0,1],[2,0,1,1],[0,2,1,-1],[2,1,0,-1],[1,0,2,-1]];
 let d=[zero,zero];for(let [u,v,w,sign] of perms){let t=mul(mul(x[u],y[v]),z[w]);d=sign>0?add(d,t):sub(d,t)}
 return d;
}
function gcd(a,b){return b===0n?(a<0n?-a:a):gcd(b,a%b);}
let g=0n;
for(let [a,c,i,j,w] of data){let d=evaluate(a.map(v=>v.map(BigInt)),c.map(BigInt),i,j,1n,0n,(x,y)=>x+y,(x,y)=>x-y,(x,y)=>x*y);same(d[0],0n);same(d[1],w);g=gcd(g,d[1]);console.log(String(d[1]));}same(g,4n);
function gf8(x,y){let z=0;for(let j=0;j<3;j++)for(let k=0;k<3;k++)if(((x>>j)&1)&&((y>>k)&1))z^=1<<(j+k);for(let i=4;i>=3;i--)if((z>>i)&1)z^=11<<(i-3);return z;}
let d=evaluate([[6,6,0],[0,6,7],[5,6,6],[5,5,0]],[7,6,7],0,0,1,0,(x,y)=>x^y,(x,y)=>x^y,gf8);same(d[0],0);same(d[1],6);console.log('dual integer values + gcd4 and GF8 derivative6 PASS');

