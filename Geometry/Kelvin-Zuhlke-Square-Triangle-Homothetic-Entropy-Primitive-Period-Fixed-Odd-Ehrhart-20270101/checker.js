
function gcd(a,b){while(b){[a,b]=[b,a%b]}return Math.abs(a)}
function mod(a,m){return (a%m+m)%m}
function group(a,b,c){
 const H=a*c, norm=(x,y)=>{const q=Math.floor(y/c);return mod(x-q*b,a)+a*mod(y,c)};
 const add=(i,j)=>norm(i%a+j%a,Math.floor(i/a)+Math.floor(j/a));
 const neg=i=>norm(-i%a,-Math.floor(i/a));
 const sub=(i,j)=>add(i,neg(j));
 const eps=[norm(1,0),norm(-1,1),norm(0,-1)];
 const mul=(i,t)=>norm((i%a)*t,Math.floor(i/a)*t);
 const ord=i=>{let d=1;while(mul(i,d)!==0)d++;return d};
 const cycleData=eps.map(e=>{const id=Array(H).fill(-1),cycles=[];for(let x=0;x<H;x++)if(id[x]<0){const cy=[];let z=x;do{id[z]=cycles.length;cy.push(z);z=add(z,e)}while(z!==x);cycles.push(cy)}return {id,cycles,order:ord(e)}});
 return {H,add,sub,eps,mul,ord,cycleData}
}
function rank(A){ // fraction-free row elimination over Q, divide row by gcd to limit growth
 const gg=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){[a,b]=[b,a%b]}return a};
 let r=0;
 for(let c=0;c<A[0].length&&r<A.length;c++){let p=r;while(p<A.length&&!A[p][c])p++;if(p===A.length)continue;[A[p],A[r]]=[A[r],A[p]];
 for(let i=r+1;i<A.length;i++)if(A[i][c]){const u=A[r][c],v=A[i][c];for(let j=c;j<A[i].length;j++)A[i][j]=u*A[i][j]-v*A[r][j];let d=0n;for(let j=c+1;j<A[i].length;j++)d=gg(d,A[i][j]);if(d>1n)for(let j=c+1;j<A[i].length;j++)A[i][j]/=d;}r++}return r
}
function mat(g,budget){let H=g.H,A=[];for(let x=0;x<H;x++)for(let j=1;j<3;j++){let row=Array(3*H).fill(0n);row[x]++;row[g.sub(x,g.eps[0])]--;row[j*H+x]--;row[j*H+g.sub(x,g.eps[j])]++;A.push(row)}if(budget)for(let j=0;j<3;j++){let row=Array(3*H).fill(0n);for(let x=0;x<H;x++)row[j*H+x]=1n;A.push(row)}return A}
function D(g,W,j){return W.map((v,x)=>v-W[g.sub(x,g.eps[j])])}
function check(g,W,N){if(W.some((w,j)=>w.some(x=>x<0)||w.reduce((a,b)=>a+b,0)!==N[j]))throw Error("budget");let a=D(g,W[0],0),b=D(g,W[1],1),c=D(g,W[2],2);if(a.some((x,i)=>x!==b[i]||x!==c[i]))throw Error("difference")}
function switchAt(g,x){let delta=Array(g.H).fill(0);delta[x]=1;return [D(g,D(g,delta,1),2),D(g,D(g,delta,0),2),D(g,D(g,delta,0),1)]}
function comb(n,k){let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-k+i)/BigInt(i);return r}
function comps(n,k){let out=[];function rec(a,l,s){if(l===1){out.push([...a,s]);return}for(let x=0;x<=s;x++)rec([...a,x],l-1,s-x)}rec([],k,n);return out}
let ranks=0,boundary=0,residual=0,switches=0,primitive=0,configs=0;
for(let a=1;a<=6;a++)for(let c=1;c<=6;c++)for(let b=0;b<a;b++){
 let g=group(a,b,c);if(g.H>24)continue;
 if(3*g.H-rank(mat(g,false))!==g.H+2||3*g.H-rank(mat(g,true))!==g.H-1)throw Error("rank");ranks++;
 if(g.H<=4)for(let mask=0;mask<7;mask++){
 const N=g.cycleData.map((d,j)=>(mask>>j&1)?d.order:0);
 let ws=N.map(n=>comps(n,g.H)),count=0n;
 // direct enumeration of all weak compositions, use zero direction to simplify exact check still direct D differences.
 for(let A of ws[0])for(let B of ws[1])for(let C of ws[2]){if([A,B,C].every((w,j)=>D(g,w,j).every(x=>x===0)))count++}
 let pred=g.cycleData.reduce((v,d,j)=>v*comb(N[j]/d.order+d.cycles.length-1,d.cycles.length-1),1n);if(count!==pred)throw Error("boundary");boundary++;
 }
 // test lifts of aligned base budgets from all short walk triples
 for(let x=0;x<g.H;x++){const n0=g.eps.map((e,j)=>{for(let n=1;n<=2*g.cycleData[j].order;n++)if(g.mul(e,n)===x)return n;return 0});if(n0.some(n=>n===0))continue;
 for(let k=1;k<=5;k++){const G=group(k*a,k*b,k*c),N=n0.map(n=>k*k*n),W=Array.from({length:3},()=>Array(G.H).fill(0));
 for(let j=0;j<3;j++){let d=G.cycleData[j].order;if(d!==k*g.cycleData[j].order)throw Error("order");let r=N[j]%d,q=Math.floor(N[j]/d);for(let i=0;i<r;i++)W[j][G.mul(G.eps[j],i)]++;for(let y of G.cycleData[j].cycles[0])W[j][y]+=q;}check(G,W,N);residual++}
 }
}
for(let k=3;k<=10;k++){
 let g=group(k,0,k),N=[2*g.H,2*g.H,2*g.H],W=Array.from({length:3},()=>Array(g.H).fill(2));let used=new Set(),patches=[];
 for(let x=0;x<g.H;x++){let P=switchAt(g,x),S=[];for(let j=0;j<3;j++)for(let y=0;y<g.H;y++)if(P[j][y])S.push(j*g.H+y);if(S.length===0||S.some(y=>used.has(y)))continue;S.forEach(y=>used.add(y));patches.push({P,S})}
 for(let {P,S} of patches){for(let j=0;j<3;j++){if(P[j].reduce((a,b)=>a+b,0)!==0)throw Error("sum");for(let y=0;y<g.H;y++)if(Math.abs(P[j][y])>2)throw Error("size")}let A=W.map((w,j)=>w.map((v,y)=>v+P[j][y]));check(g,A,N);switches++;
 for(let z=1;z<g.H;z++)if(S.every(t=>S.includes(Math.floor(t/g.H)*g.H+g.add(t%g.H,z))))throw Error("invariant support");primitive++;}
 // enumerate binary switches for modest dimension and check exact weights distinct, count primitive
 let m=Math.min(10,patches.length),seen=new Set(),nprim=0;
 for(let mask=0;mask<2**m;mask++){let A=W.map(w=>w.slice());for(let i=0;i<m;i++)if(mask>>i&1)for(let j=0;j<3;j++)for(let y=0;y<g.H;y++)A[j][y]+=patches[i].P[j][y];check(g,A,N);let key=A.flat().join(",");if(seen.has(key))throw Error("collision");seen.add(key);if(!Array.from({length:g.H-1},(_,i)=>i+1).some(z=>A.every(w=>w.every((v,x)=>v===w[g.add(x,z)]))))nprim++;configs++}
 if(nprim===0)throw Error("no primitive diagnostic");
}
console.log(JSON.stringify({ranks,boundary,residual,switches,primitiveSupportTests:primitive,binaryConfigurations:configs}));
