
const trees=[[],["x"]];
for(let n=2;n<=9;n++){let arr=[];for(let i=1;i<n;i++)for(const a of trees[i])for(const b of trees[n-i])arr.push("("+a+b+")");trees[n]=arr}
function parse(s,pos=0){if(s[pos]==="x")return [null,pos+1];let [a,j]=parse(s,pos+1),[b,k]=parse(s,j);if(s[k]!==")")throw Error("parse");return [[a,b],k+1]}
function str(t){return t===null?"x":"("+str(t[0])+str(t[1])+")"}
function rotations(t){if(t===null)return [];let [a,b]=t,r=[];if(a!==null)r.push([a[0],[a[1],b]]);if(b!==null)r.push([[a,b[0]],b[1]]);for(let u of rotations(a))r.push([u,b]);for(let v of rotations(b))r.push([a,v]);return r}
let TT=[],ES=[];
for(let n=1;n<=9;n++){TT[n]=trees[n].map(s=>parse(s)[0]);let idx=new Map(trees[n].map((s,i)=>[s,i]));ES[n]=[];for(let i=0;i<TT[n].length;i++)for(let t of rotations(TT[n][i])){let j=idx.get(str(t));if(j===undefined)throw Error("rotation");if(i<j)ES[n].push([i,j])}}
let Q=Array(16).fill(-1);Q[0]=1;let nodes=0,cut=Array(10).fill(0),leaves=0,sol=null;
function evalT(t){if(t===null)return 0;let a=evalT(t[0]);if(a<0)return a;let b=evalT(t[1]);if(b<0)return b;let k=4*a+b;return Q[k]<0?-k-2:Q[k]}
function search(){nodes++;for(let n=2;n<=9;n++){let z=TT[n].map(evalT);for(let [i,j] of ES[n])if(z[i]>=0&&z[i]===z[j]){cut[n]++;return false}let unk=z.find(v=>v<0);if(unk!==undefined){let k=-unk-2;for(let v=0;v<4;v++){Q[k]=v;if(search())return true}Q[k]=-1;return false}}
leaves++;sol=Q.slice();return true}
let ok=search();console.log(JSON.stringify({ok,nodes,cut,leaves,sol,graph:TT.slice(1).map((t,i)=>[i+1,t.length,ES[i+1].length])}));if(ok)process.exitCode=1;

