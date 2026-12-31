const f=[29,64,25,52,0,43,4,10,71,48,59,41,11,18,42,14,45,60,68,51,56,15,33,37,9,23,32,38,20,53,69,3,21,12,40,30,62,16,31,27,7,17,66,55,1,22,63,65,47,46,49,67,6,34,19,39,2,57,61,50,54,35,70,5,8,26,36,13,28,24,44,58],base=[46,34,45,60,29,37,57,44,31,58,30,11,47,28,5,16,7,54,0,65,14,23,24,66,8,35,59,15,20,64,68,42,41,56,67,6,2,17,22,62,43,71,39,27,36,69,53,38,70,63,9,48,25,13,32,40,49,18,4,33,10,1,26,19,3,61,52,50,51,21,12,55];
const m=[4,3,3];function decode(x){let j=Math.floor(x/36);x%=36;let a=[];for(let p of m){a.push(x%p);x=Math.floor(x/p)}return [a,j]}
function encode(a,j){return ((j*3+a[2])*3+a[1])*4+a[0]}
function product(x,y,z){let [a,j]=decode(x),[b,k]=decode(y);return encode(a.map((v,i)=>((v+(j?-1:1)*b[i]+j*k*z[i])%m[i]+m[i])%m[i]),(j+k)%2)}
function table(n,op){return Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>op(i,j)))}
function check(T,f){let n=f.length,I=T.map((r,i)=>r.findIndex((x,j)=>x===0&&T[j][i]===0));if(I.some(x=>x<0))throw Error("inverse");for(let v of [f,f.map((y,x)=>T[x][y]),f.map((y,x)=>T[I[x]][y])])if(v.some(x=>x<0||x>=n)||new Set(v).size!==n)throw Error("SCM");return 3*n}
let out=0,ass=0;
for(let [z,g] of [[[2,0,0],f],[[0,0,0],base]]){let T=table(72,(x,y)=>product(x,y,z));out+=check(T,g);for(let x=0;x<72;x++)for(let y=0;y<72;y++)for(let w=0;w<72;w++){if(T[T[x][y]][w]!==T[x][T[y][w]])throw Error("assoc");ass++}}
let T=table(72,(x,y)=>product(x,y,[0,0,0])),h=2,chi=x=>decode(x)[1],fi=base.map((_,x)=>base.indexOf(x)),colors=Array(72).fill(-1);
for(let x=0;x<72;x++){let y=fi[T[h][base[x]]];if(y===x)throw Error("fixed");if(colors[x]<0){colors[x]=0;colors[y]=1}if(colors[x]+colors[y]!==1)throw Error("color")}
let lift=Array(144);for(let x=0;x<72;x++){let u=colors[x]*72;lift[x]=base[x]+u;lift[T[h][x]+72]=T[h][base[x]]+u}
// Independent representation as Dicyclic (C4×C3²×C2,z_new), reflection lane j and new central coordinate v; product computed directly with new central carry j*k.
let U=table(144,(x,y)=>{let a=x%72,b=y%72,v=x>=72?1:0,w=y>=72?1:0;return T[a][b]+72*((v+w+chi(a)*chi(b))%2)});
out+=check(U,lift);for(let x=0;x<144;x++)for(let y=0;y<144;y++)for(let w=0;w<144;w++){if(U[U[x][y]][w]!==U[x][U[y][w]])throw Error("assoc2");ass++}
console.log({outputChecks:out,assocTriples:ass});