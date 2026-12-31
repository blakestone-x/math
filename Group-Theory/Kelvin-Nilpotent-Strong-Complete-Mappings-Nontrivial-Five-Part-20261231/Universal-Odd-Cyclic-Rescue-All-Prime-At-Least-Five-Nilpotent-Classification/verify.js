
const T=[{"2":[[10,14,12,6,5,1,13,15],[10,0,12,8,11,1,3,15]],"5":[[9,15,8,6,5,1,14,10],[9,0,8,12,10,1,3,15],[10,5,11,12,1,6,8,15],[14,4,10,12,5,15,13,3],[8,10,15,6,5,11,12,3]]},{"2":[[2,4,10,15,0,6,13,8],[9,4,1,15,6,13,11,3]],"5":[[2,4,10,12,0,6,13,9],[3,14,10,6,15,1,4,9],[2,4,15,11,0,6,13,9],[8,13,0,6,15,10,7,3],[9,3,5,15,0,13,11,4]]}];
const mod=(x,n)=>(x%n+n)%n;
let cases=0,inputs=0,outputs=0,periodChecks=0,transitionChecks=0,states=[];
for(const [kind,tables] of T.entries()){
 const e=2*kind;
 const mul=(x,y)=>mod(x%4+(x>=4?-1:1)*(y%4)+e*(x>=4?1:0)*(y>=4?1:0),4)+4*((x>>2)^(y>>2));
 const inv=x=>{for(let y=0;y<8;y++)if(mul(x,y)===0&&mul(y,x)===0)return y;throw Error("inverse")};
 function row(table,t,g){let z=table[mod(t,table.length)][g],h=z%8,a=z>>3;return [[t+3*a,h],[t+2*a,mul(g,h)],[t+6*a,mul(inv(g),h)]];}
 function boundary(table){let S=new Set();for(let t=-6;t<0;t++)for(let g=0;g<8;g++)for(let [k,[u,h]] of row(table,t,g).entries())if(u>=0){let key=k*48+u*8+h;if(S.has(key))throw Error("duplicate boundary");S.add(key)}return S}
 function same(A,B){return A.size===B.size&&[...A].every(x=>B.has(x))}
 let S=boundary(tables[2]);if(!same(S,boundary(tables[5])))throw Error("boundary mismatch");
 let bm=Array.from({length:3},()=>Array(6).fill(0));for(let z of S){let k=Math.floor(z/48),u=Math.floor(z%48/8),h=z%8;bm[k][u]|=1<<h}states.push(bm);
 for(let L of [2,5]){
  let table=tables[L],seen=Array.from({length:3},()=>new Set());
  for(let t=0;t<L;t++)for(let g=0;g<8;g++)for(let [k,[u,h]] of row(table,t,g).entries()){let v=8*mod(u,L)+h;if(seen[k].has(v))throw Error("not periodic");seen[k].add(v)}
  if(seen.some(x=>x.size!==8*L))throw Error("period gap");periodChecks++;
  // Verify standalone transition from incoming state S, all occupied slots through L,
  // translated outgoing boundary S and no collision, using integer keys.
  let occ=Array.from({length:3},()=>new Set());for(let key of S){let k=Math.floor(key/48);occ[k].add(key%48)}
  for(let t=0;t<L;t++)for(let g=0;g<8;g++)for(let [k,[u,h]] of row(table,t,g).entries()){let v=8*u+h;if(occ[k].has(v))throw Error("transition collision");occ[k].add(v)}
  let S2=new Set();
  for(let k=0;k<3;k++){for(let v=0;v<8*L;v++)if(!occ[k].has(v))throw Error("transition gap");for(let v of occ[k])if(v>=8*L)S2.add(k*48+v-8*L)}
  if(!same(S,S2))throw Error("transition not closed");transitionChecks++;
 }
 for(let n=5;n<=1025;n+=2)if(n%3){
  let maps=[new Uint8Array(8*n),new Uint8Array(8*n),new Uint8Array(8*n)];
  for(let t=0;t<n;t++)for(let g=0;g<8;g++){
   let v=t<5?tables[5][t][g]:tables[2][(t-5)%2][g],h=v%8,a=v>>3,s=mod(2*t+6*a,n);
   let out=[h+8*s,mul(g,h)+8*mod(t+s,n),mul(inv(g),h)+8*mod(s-t,n)];
   out.forEach((x,k)=>{if(maps[k][x]++)throw Error("collision "+[kind,n,t,g,k,x]);outputs++});inputs++;
  }cases++;
 }
}
console.log({cases,inputs,outputs,periodChecks,transitionChecks,states,status:"PASS"});
