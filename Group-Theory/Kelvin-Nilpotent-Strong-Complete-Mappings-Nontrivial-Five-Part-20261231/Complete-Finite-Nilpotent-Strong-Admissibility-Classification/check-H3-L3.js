// Universal 24-row templates with corrected finite v(h,i,j) arrays for H3/L3.
const T={D:[[0,0],[6,1],[7,0],[3,2],[4,1],[2,2],[1,2],[5,1],[6,0],[0,1],[5,2],[1,1],[2,1],[3,2],[7,2],[4,0],[4,1],[2,0],[0,1],[6,2],[7,2],[1,0],[5,1],[3,2]],Q:[[0,0],[7,2],[3,1],[6,2],[4,1],[5,2],[1,0],[2,1],[2,2],[6,1],[4,2],[0,1],[1,2],[7,0],[3,0],[5,1],[3,2],[0,1],[6,1],[7,2],[2,0],[1,2],[5,1],[4,0]]};
const data={H:{C:[0,2,0,1,0,0,0,0,0],v:[0,0,2,1,2,1,2,1,0,0,1,1,2,2,0,1,0,2,2,0,0,1,2,1,0,1,2]},L:{C:[2,1,0,0,0,0,0,0,0],v:[0,1,2,1,2,0,2,0,1,1,2,0,2,0,1,0,1,2,1,2,0,2,0,1,0,1,2]}};
const mod=(x,m)=>(x%m+m)%m,pack=(g,u,v,j)=>g+8*(mod(u,3)+3*mod(v,3)+9*mod(j,3)),
unpack=x=>[x%8,Math.floor(x/8)%3,Math.floor(x/24)%3,Math.floor(x/72)%3];
let values=0,cases=0,arrayChecks=0;
for(let [kind,{C,v}] of Object.entries(data)){let a=(h,i,j)=>v[h*9+i*3+j],c=(i,j)=>C[i*3+j],check=x=>{if(new Set(x).size!==3)throw Error("array");arrayChecks++};
for(let h=0;h<3;h++)for(let j=0;j<3;j++)check([0,1,2].map(i=>a(h,i,j)));
for(let h=0;h<3;h++)for(let i=0;i<3;i++)check([0,1,2].map(j=>mod(c(i,j)-a(h,i,j),3)));
for(let u=0;u<3;u++)for(let d=0;d<3;d++)check([0,1,2].map(i=>{let h=mod(u-i,3),j=mod(i-d,3);return mod(h+a(h,i,j)-h*(i+d)+c(i,j)-(kind==="L"?+(j+d>=3):0),3)}));
for(let typ of ["D","Q"]){
const mult=(a,b)=>mod(a%4+(a>=4?-b%4:b%4)+(typ==="Q"?2*(a>>2)*(b>>2):0),4)+4*((a>>2)^(b>>2));
const prod=(a,b)=>{let[g,u,v,j]=unpack(a),[y,U,V,J]=unpack(b);return pack(mult(g,y),u+U,v+V+u*J+(kind==="L"?Math.floor((j+J)/3):0),j+J)};
let inv=Array.from({length:216},(_,a)=>Array.from({length:216},(_,b)=>b).find(b=>prod(a,b)===0&&prod(b,a)===0)),f=new Int16Array(216).fill(-1);
for(let g=0;g<8;g++)for(let h=0;h<3;h++)for(let i=0;i<3;i++)for(let j=0;j<3;j++){
let[y,w]=T[typ][g+8*h],V=a(h,i,j),x=pack(g,h,V,j),Y=pack(y,-h+i,h-V-h*i+c(i,j)+w,i);if(f[x]!==-1)throw Error("domain");f[x]=Y}
for(let A of [Array.from(f),Array.from(f,(b,a)=>prod(a,b)),Array.from(f,(b,a)=>prod(inv[a],b))]){if(A.length!==216||new Set(A).size!==216||A.some(z=>z<0||z>=216))throw Error(typ+kind);values+=216}cases++;
}}
console.log({cases,values,arrayChecks,status:"PASS"});