/* Rank44 O30: bounded nine-vertex ordinary exterior checks for two reached pieces. */
const ind=(n,E)=>{const A=Array.from({length:n},()=>[]);for(const [u,v] of E){A[u].push(v);A[v].push(u);}return A;};
const cycle=n=>Array.from({length:n},(_,i)=>[i,(i+1)%n]);
function theta(a,b,c){let x=2,E=[];for(const len of [a,b,c]){let h=0;for(let i=1;i<len;i++){E.push([h,x]);h=x++;}E.push([h,1]);}return E;}
function extCases(k){
 let out=[];
 if(!k){
  for(let l=6;l<=9;l++){
   const go=(n,E)=>{
    if(n===9){out.push(E);return;}
    for(const [v,nei] of ind(n,E).entries())if(nei.length<3)go(n+1,[...E,[v,n]]);
   };
   go(l,cycle(l));
  }
  out.push(theta(3,3,3)); // theta of order eight plus isolate
 }else{
  const t=theta(3,3,3);
  for(let i=2;i<8;i++)out.push([...t,[i,8]]);
  out.push(theta(3,3,4),theta(2,4,4));
 }
 return out;
}
function works(E,arms,k){
 const forests=(V,D)=>{
  const vis=Array(11).fill(-1);const root=v=>vis[v]<0?v:root(vis[v]);
  const put=(u,v)=>{u=root(u);v=root(v);if(u===v)return false;vis[u]=v;return true;};
  for(const [u,v] of E)if((V>>u&1)&&(V>>v&1)&&!put(u,v))return false;
  for(let u=0;u<9;u++)if(V>>u&1) for(let j=0;j<2;j++)
   for(let a=0;a<arms[j][u]-(D[j]===u);a++)if(!put(u,9+j))return false;
  return true;
 };
 const test=(V,C)=>{
  const rr=[0,1].map(j=>{const a=[-1];if(!(C>>j&1))for(let i=0;i<9;i++)if((V>>i&1)&&arms[j][i])a.push(i);return a;});
  for(const a of rr[0])for(const b of rr[1])
   if((!k||(!(C&1)&&a===-1)||(!(C&2)&&b===-1))&&forests(V,[a,b]))return true;
  return false;
 };
 for(let i=0;i<E.length;i++)for(let j=0;j<i;j++){
  const [a,b]=E[i],[c,d]=E[j];
  if(a!==c&&a!==d&&b!==c&&b!==d&&test(1<<a|1<<b|1<<c|1<<d,0))return true;
 }
 for(let j=0;j<2;j++)for(let p=0;p<9;p++)if(arms[j][p])
  for(const [a,b] of E)if(a!==p&&b!==p&&test(1<<a|1<<b|1<<p,1<<j))return true;
 if(!k)for(let p=0;p<9;p++)if(arms[0][p])for(let q=0;q<9;q++)if(p!==q&&arms[1][q]&&test(1<<p|1<<q,3))return true;
 return false;
}
function check(){
 for(let k=0;k<=1;k++){
  let total=0, bad=[], cases=extCases(k);
  for(const E of cases){
   const def=ind(9,E).map(a=>3-a.length);
   for(let mask=0;mask<512;mask++){
    const a=def.map((_,i)=>mask>>i&1);
    if(a.reduce((s,v)=>s+v,0)!==6-k||a.some((x,i)=>x>def[i]))continue;
    const arms=[a,def.map((x,i)=>x-a[i])];
    total++;if(!works(E,arms,k))bad.push({E,arms});
   }
  }
  console.log(JSON.stringify({k,templates:cases.length,total,bad:bad.length,example:bad[0]}));
  const expect=k?[8,78]:[281,1765];
  if(bad.length||cases.length!==expect[0]||total!==expect[1])throw Error("unsafe port row or census mismatch");
 }
}
check();

/* Just the token arithmetic needed by the connected adjacent-dimer row. */
const tok=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3],[7,14,4],[8,16,4],[9,18,5]];
function tokens(n,r,start=0){
 if(r===0)return [[]];
 const out=[];
 for(let i=start;i<tok.length;i++){
  const [a,b]=tok[i];
  if(a<=r&&b<=n)for(const tail of tokens(n-b,r-a,i))out.push([tok[i],...tail]);
 }
 return out;
}
const bad=tokens(26,9).filter(t=>t.reduce((x,z)=>x+z[2],0)>5);
if(JSON.stringify(bad)!==JSON.stringify([[[1,6,1],[1,6,1],[7,14,4]]]))throw Error("token mismatch");
console.log(JSON.stringify({order:26,rank:9,budget:5,exception:bad}));
