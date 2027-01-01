// Exact normal-basis degree/residue diagnostic and attachment state examples.
let degreeChecks=0,pairChecks=0,torsionChecks=0;
for(let n=2;n<=40;n++)for(let d=0;d<=3*n;d++){
 const labels=Array.from({length:2*d+1},(_,i)=>i-d);
 const parent=labels.map((_,i)=>i);
 const find=x=>parent[x]===x?x:parent[x]=find(parent[x]);
 const join=(a,b)=>{const x=find(a+d),y=find(b+d);parent[x]=y;};
 if(d>=n-1){let r=d-n+1;for(let a=1;a<n;a++)for(let t=-r;t<=r;t++){join(a+t,a+t-n);pairChecks++;}}
 const dim=new Set(labels.map(s=>find(s+d))).size;
 if(dim!==(d<n-1?2*d+1:n))throw Error('dimension');
 const res=new Set(labels.map(s=>((s%n)+n)%n));
 const torsion=dim-res.size;
 if(torsion!==(d<n-1?Math.max(0,2*d+1-n):0))throw Error('torsion');
 degreeChecks++;
 if(d===n-2&&n>=4){if(find(2+d)===find(2-n+d))throw Error('socle no distinction');torsionChecks++;}
}
const stateExamples=[
 {name:'zero relation into long sink',G:{a:['b'],b:['I'],I:['I']},maxE:[],expected:1},
 {name:'permitted continuation into long sink',G:{a:['b'],b:[],c:['I'],I:['I']},maxE:[],expected:2},
 {name:'singleton endpoint exception attached to long sink',G:{a:['z'],c:['z'],z:['c','b'],b:[],d:['I'],I:['I']},maxE:['b'],expected:2},
 {name:'singleton endpoint exception absent attached to long sink',G:{c:['z'],z:['c','b'],b:[],d:['I'],I:['I']},maxE:[],expected:1}
];
for(const {name,G,maxE,expected} of stateExamples){
 function h(v,S){if(S.has(v))return Infinity;const T=new Set(S);T.add(v);return G[v].reduce((x,w)=>Math.max(x,1+h(w,T)),0);}
 let hs=Object.fromEntries(Object.keys(G).map(v=>[v,h(v,new Set())]));
 let H=Math.max(0,...Object.values(hs).filter(Number.isFinite));
 let E=maxE.some(v=>Number.isFinite(hs[v])&&hs[v]===H);
 let fin=H+1+(E?1:0);
 if(fin!==expected)throw Error(name);
 console.log(JSON.stringify({name,H,E,fin,global:'infinite'}));
}
console.log(JSON.stringify({degreeChecks,pairChecks,torsionChecks,discrepancies:0}));
