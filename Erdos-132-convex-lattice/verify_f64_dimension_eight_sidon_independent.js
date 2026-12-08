'use strict';
const insist=(c,m)=>{if(!c)throw Error(m);};
const S0=Array.from({length:256},(_,i)=>i);
function times(a,b){let p=0;while(b){if(b&1)p^=a;b>>>=1;a<<=1;if(a&256)a^=0x11b;}return p;}
function power(a,n){let v=1;while(n){if(n&1)v=times(v,a);n>>>=1;a=times(a,a);}return v;}
insist(S0.slice(1).every(a=>power(a,255)===1),'field');
const S=S0.filter(a=>power(a,17)===1);
insist(S.length===17,'circle');
const diffs=[];for(let i=0;i<17;i++)for(let j=0;j<i;j++)diffs.push(S[i]^S[j]);
insist(new Set(diffs.concat(S)).size===153,'18-Sidon witness');
const B=[1,8,29,47,53,54,64,194,211],D=B.slice(1).map(x=>x^B[0]);
insist(B.every(x=>S.includes(x)),'basis lies on circle');
const coord=new Int16Array(256).fill(-1);
for(let i=0;i<256;i++){let q=0;for(let j=0;j<8;j++)if(i>>j&1)q^=D[j];insist(coord[q]===-1,'affine basis');coord[q]=i;}
const g=S.find(x=>x!==1),logs=new Map(Array.from({length:17},(_,i)=>[power(g,i),i]));
const H=new Set(Array.from({length:8},(_,i)=>2**i%17)),orbit=[0,0];
for(let i=0;i<B.length;i++)for(let j=0;j<i;j++)orbit[H.has((logs.get(B[i])-logs.get(B[j])+17)%17)?0:1]++;
insist(orbit.join()==='18,18','balanced information basis');
const slots=[];for(let i=0;i<8;i++)slots.push([i,i]);for(let i=0;i<8;i++)for(let j=i+1;j<8;j++)slots.push([i,j]);
const L=slots.map(()=>new Int32Array(5)),C=new Int32Array(5);
function pop(x){x-=(x>>>1)&0x55555555;x=(x&0x33333333)+((x>>>2)&0x33333333);return ((x+(x>>>4)&0x0f0f0f0f)*0x01010101)>>>24;}
diffs.forEach((d,e)=>{
 const x=coord[d],k=pop(x),b=1<<(e%32),j=e>>>5;
 if((1+k+k*(k-1)/2)&1)C[j]|=b;
 slots.forEach(([u,v],i)=>{if(u===v?((k&1)&&(x>>u&1)):((x>>u&1)&&(x>>v&1)))L[i][j]|=b;});
});
let visited=0;const h=[{},{}],chosen=new Uint8Array(36);
function rank(c){const M=Array(8).fill(0);for(let k=8;k<36;k++){const [u,v]=slots[k];if(chosen[k]^chosen[u]^chosen[v]^c){M[u]|=1<<v;M[v]|=1<<u;}}
 let r=0;for(let j=0;j<8;j++){let k=r;while(k<8&&(M[k]>>j&1)===0)k++;if(k===8)continue;[M[k],M[r]]=[M[r],M[k]];for(let i=r+1;i<8;i++)if(M[i]>>j&1)M[i]^=M[r];r++;}return r;
}
function test(c,w){if(w<22||w>28)return;const r=rank(c),id=w+':'+r;h[c][id]=(h[c][id]||0)+1;}
function visit(i,k,a,b,c,d,e){visited++;test(0,pop(a)+pop(b)+pop(c)+pop(d)+pop(e));test(1,pop(a^C[0])+pop(b^C[1])+pop(c^C[2])+pop(d^C[3])+pop(e^C[4]));if(k===7)return;for(let j=i;j<36;j++){const q=L[j];chosen[j]=1;visit(j+1,k+1,a^q[0],b^q[1],c^q[2],d^q[3],e^q[4]);chosen[j]=0;}}
visit(0,0,0,0,0,0,0);
insist(visited===10739176,'full weight-through-seven enumeration');
insist(h[0]['24:2']===147&&h[0]['25:2']===38&&h[0]['27:2']===503&&h[0]['28:2']===454&&Object.keys(h[0]).length===4&&h[1]['28:2']===227&&Object.keys(h[1]).length===1,'rank and weight histogram');
const report={circle:S,balancedOrbitEdgeCounts:orbit,visited,byIntercept:h};
console.log(JSON.stringify(report));
