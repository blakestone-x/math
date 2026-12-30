function C(a,k){let out=[];function f(s,b){if(!k||b.length===k){out.push(b);return}for(let j=s;j<=a.length-(k-b.length);j++)f(j+1,[...b,a[j]])}f(0,[]);return out}
function match(a){if(!a.length)return [[]];let out=[];for(let j=1;j<a.length;j++){for(const x of match(a.filter((_,i)=>i!==0&&i!==j)))out.push([[a[0],a[j]],...x])}return out}
function base(t){if(t===1)return {n:9,B:[[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8]]};let P=C([0,1,2,3,4,5],2), idx=(i,j)=>P.findIndex(a=>a[0]===Math.min(i,j)&&a[1]===Math.max(i,j));let B=match([0,1,2,3,4,5]).map(m=>m.map(([i,j])=>idx(i,j)).sort((a,b)=>a-b));if(t===4)for(let i=0;i<6;i++)for(let j=0;j<6;j++)if(i!==j)B.push([idx(i,j),15+i,21+j]);return {n:t===2?15:27,B}}
function allgrids(B){let G=[],seen=new Set();for(const r of C(B.map((_,i)=>i),3)){if(new Set(r.flatMap(i=>B[i])).size!==9)continue;let cs=B.map((_,i)=>i).filter(j=>!r.includes(j)&&r.every(i=>B[i].filter(x=>B[j].includes(x)).length===1));for(const c of C(cs,3)){if(new Set(c.flatMap(i=>B[i])).size!==9)continue;let key=[...r,...c].sort((a,b)=>a-b).join(',');if(!seen.has(key)){seen.add(key);G.push({r,c})}}}return G}
function rank(rows){let P=new Map();for(let x of rows){while(x){let l=x&-x;if(P.has(l))x^=P.get(l);else{P.set(l,x);break}}}return P.size}
function fixture(t,s){const {n,B}=base(t),G=allgrids(B);let N=[],M=[],P=0,V=0,H=0;let bit=i=>1n<<BigInt(i),id=(b,a,c)=>b*s*s+a*s+c;function block(b,labels){let a=labels[B[b][0]],c=labels[B[b][1]];if((a^c)!==labels[B[b][2]])throw Error('bad grid lift');return bit(id(b,a,c))}
for(let b=0;b<B.length;b++)for(let a=0;a<s;a++)for(let c=0;c<s;c++){N.push(bit(B[b][0]*s+a)^bit(B[b][1]*s+c)^bit(B[b][2]*s+(a^c)))}
for(let b=0;b<B.length;b++)for(let r=1;r<s;r++)for(let a=0;a<s;a++)if(a<(a^r))for(let c=0;c<s;c++)if(c<(c^r)){M.push(bit(id(b,a,c))^bit(id(b,a^r,c))^bit(id(b,a,c^r))^bit(id(b,a^r,c^r)));P++}
// Vertical grids: every 2D subspace and deleted labels u,v, all six pairs of distinct nonzero differences.
let planes=new Map();for(let r=1;r<s;r++)for(let z=r+1;z<s;z++){let U=[r,z,r^z].sort((a,b)=>a-b);planes.set(U.join(','),U)}
for(let b=0;b<B.length;b++)for(let U of planes.values())for(let u=0;u<s;u++)for(let v=0;v<s;v++){let mask=0n;for(let a of U)for(let c of U)if(a!==c)mask^=bit(id(b,u^a,v^c));M.push(mask);V++}
for(const {r,c} of G){let x=r.map(i=>c.map(j=>B[i].find(y=>B[j].includes(y))));for(let a=0;a<s;a++)for(let b=0;b<s;b++)for(let d=0;d<s;d++)for(let e=0;e<s;e++){let v=[[a,b,a^b],[d,e,d^e],[a^d,b^e,a^b^d^e]],labels={};for(let i=0;i<3;i++)for(let j=0;j<3;j++)labels[x[i][j]]=v[i][j];let mask=0n;for(let j of [...r,...c])mask^=block(j,labels);M.push(mask);H++}}
let index=new Map(N.map((_,i)=>[bit(i),i]));for(let row of M){let z=0n;while(row){let l=row&-row;z^=N[index.get(l)];row^=l}if(z)throw Error('MN nonzero')}let rn=rank(N),rm=rank(M),aug=rank(M.map(x=>x^bit(B.length*s*s))),Q=B.length*s*s-rn-rm;if(aug-rm!==(s===4?1:0))throw Error('affine rank mismatch');return{t,s,n:n*s,blocks:B.length*s*s,baseGrids:G.length,P,V,H,rn,rm,aug,Q}}
let ans=[];for(let t of [1,2,4])for(let s of [1,2,4]){let f=fixture(t,s);if(f.Q!==0)throw Error(JSON.stringify(f));ans.push(f)};console.log(JSON.stringify(ans));
// Independent explicit seven-configuration indicator certificate in the 3x3 grid over F2^2.
const rows=[[0,1,2],[3,4,5],[6,7,8]],cols=[[0,3,6],[1,4,7],[2,5,8]],blocks=[...rows,...cols];
let horizontal=0n,vertical=0n,grids=new Set();
for(let eps=0;eps<2;eps++)for(let eta=0;eta<2;eta++){
 const labels=[1,2,3].flatMap(r=>[eps*r,eta*r,(eps^eta)*r]);
 let g=0n;
 for(let i=0;i<blocks.length;i++){
  const [a,b,c]=blocks[i].map(p=>labels[p]);if((a^b^c)!==0)throw Error('invalid block');
  g^=1n<<BigInt(i*16+a*4+b);
 }
 grids.add(g);horizontal^=g;
}
for(let i=0;i<3;i++)for(let a of [0,i+1])for(let b of [0,i+1])vertical^=1n<<BigInt(i*16+a*4+b);
if(grids.size!==4||horizontal!==vertical)throw Error('seven-equation certificate failed');
console.log('Seven-equation parity obstruction: four distinct grids and three vertical Paschs, exact indicator equality PASS.');
