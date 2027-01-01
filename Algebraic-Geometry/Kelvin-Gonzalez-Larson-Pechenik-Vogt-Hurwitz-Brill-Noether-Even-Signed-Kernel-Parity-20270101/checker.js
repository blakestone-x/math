const mod=(a,k)=>(a%k+k)%k;
const key=a=>a.join(',');
function steps(a,k){
 const corners=[]; for(let r=0;r<=a.length;r++)if(r===0||a[r-1]>(a[r]||0)){let c=a[r]||0;corners.push([r,mod(c-r,k)]);}
 const R=new Map();for(let [r,z] of corners){if(!R.has(z)) R.set(z,a.slice());let b=R.get(z);b[r]=(b[r]||0)+1;}return [...R].map(([z,b])=>[z,key(b)]);
}
function conj(a){return Array.from({length:a[0]||0},(_,i)=>a.filter(x=>x>i).length)}
function bounded(a,k){let b=[];for(let i=0;i<a.length;i++){let n=0;for(let j=0;j<a[i];j++)if(a[i]-j+a.slice(i+1).filter(x=>x>j).length<k)n++;if(n)b.push(n);}return b;}
function excluded(a,k){let i=0;while(a[i]===k-1)i++;return a.slice(i+1).every(x=>x===1)||k===4&&a.every(x=>x<=2)&&a.filter(x=>x===1).length<=2;}
function graph(k,g){let layers=[new Map([['',{a:[],F:1n,P:[],S:new Map()}]])];for(let i=0;i<g;i++){let L=new Map;for(let [a,x] of layers[i])for(let [z,b] of steps(x.a,k)){if(!L.has(b))L.set(b,{a:b.split(',').map(Number),F:0n,P:[],S:new Map});let y=L.get(b);y.F+=x.F;y.P.push([z,a]);x.S.set(z,b);}layers.push(L);}return layers;}
function words(L,r,t){if(r===0)return [''];return L[r].get(t).P.flatMap(([z,a])=>words(L,r-1,a).map(s=>s+String.fromCharCode(65+z)));}
function direct(L,g,t,k){let W=words(L,g,t), trans=w=>[...w].map(c=>String.fromCharCode(65+mod(65-c.charCodeAt(0),k))).join('');let S=new Set(W),orient=new Map;for(let w of W){let v=trans(w);if(!S.has(v)||w===v)throw Error('bad trans');orient.set(w,w<v?0:1);}
 let cs=[];for(let i=0;i<g-1;i++){for(let d=2;d<=Math.floor(k/2);d++)cs.push(['C',i,d]);if(i<g-2)cs.push(['B',i,1]);}
 let adj=new Map(W.map(w=>[w,[]])),counts=[],flips=0;for(let ci=0;ci<cs.length;ci++){let [c,i,d]=cs[ci],moved=0, edges=[];for(let w of W){let a=w.charCodeAt(i)-65,b=w.charCodeAt(i+1)-65,dd=Math.min(mod(a-b,k),mod(b-a,k));let v=w;if(c==='C'&&dd===d)v=w.slice(0,i)+w[i+1]+w[i]+w.slice(i+2);if(c==='B'&&dd===1&&w[i]===w[i+2])v=w.slice(0,i)+w[i+1]+w[i]+w[i+1]+w.slice(i+3);if(v===w)continue;if(!S.has(v))throw Error('missing');if(v===trans(w))flips++;moved++;edges.push([w,v]);}
 counts.push(moved/2);if(moved===W.length)for(let [w,v] of edges)adj.get(w).push([v,1]);else for(let [w,v] of edges)adj.get(w).push([v,0]);}
 // all colors with fixed word have c=0; exceptions in tested family unique fixedfree, transitivity requires c=1
 let seen=new Map([[W[0],0]]),q=[W[0]],bad=false;for(let w of q){for(let [v,b] of adj.get(w)){let y=seen.get(w)^b;if(seen.has(v)){if(seen.get(v)!==y)bad=true;}else{seen.set(v,y);q.push(v);}}}
 return {N:W.length,free:counts.filter(x=>2*x===W.length).length,flips,bad,transpose:seen.get(trans(W[0]))};}

function counts(L,g,t,k){
 let B=Array.from({length:g+1},()=>new Map);B[g].set(t,1n);
 for(let i=g;i>0;i--)for(let [y,n] of B[i])for(let [z,x] of L[i].get(y).P)B[i-1].set(x,(B[i-1].get(x)||0n)+n);
 let C=new Map;
 const add=(c,n)=>C.set(c,(C.get(c)||0n)+n);
 for(let i=0;i<g-1;i++)for(let [x,bb] of B[i])for(let [a,y] of L[i].get(x).S)for(let [b,z] of L[i].get(x).S)if(a<b){
 let d=Math.min(mod(a-b,k),mod(b-a,k));
 let u=L[i+1].get(y).S.get(b),v=L[i+1].get(z).S.get(a);
 if(d>=2&&u&&u===v)add("C"+(i+1)+","+d,L[i].get(x).F*(B[i+2].get(u)||0n));
 if(d===1&&i<g-2&&u&&v){let u2=L[i+2].get(u).S.get(a),v2=L[i+2].get(v).S.get(b);if(u2&&u2===v2)add("B"+(i+1),L[i].get(x).F*(B[i+3].get(u2)||0n));}}
 return C;
}
function assert(v){if(!v)throw Error("assert");}
for(let k=3;k<=10;k++){let L=graph(k,20),n=0,A=0,S=0,free=0;for(let g=7;g<=20;g++)for(let [t,v] of L[g]){if(key(conj(v.a))!==t||excluded(bounded(v.a,k),k))continue;n++;let C=counts(L,g,t,k),H=0;for(let [c,x] of C){assert(x%2n===0n);if(x%4n)H=1;if(x*2n===v.F){free++;console.log("fixedfree",k,g,bounded(v.a,k).join(","),String(v.F),c);let z=direct(L,g,t,k);assert(z.free===1&&z.flips===0&&z.bad);}}H?S++:A++;}
 console.log("affine",k,n,S,A,free);
}

let k=100,L=graph(k,32),n=0,A=0,S=0;
for(let g=6;g<=32;g++)for(let [t,v] of L[g])if(key(conj(v.a))===t&&v.a[0]>=3&&v.a[1]>=2){n++;let C=counts(L,g,t,k),H=0;for(let [c,x] of C){assert(x%2n===0n&&2n*x<v.F);if(x%4n)H=1;}H?S++:A++;if(['3,2,1','3,3,3','6,5,4,3,2,1'].includes(t))console.log("example",t,String(v.F),H?"S":"A");}
console.log("ordinary",n,S,A);

