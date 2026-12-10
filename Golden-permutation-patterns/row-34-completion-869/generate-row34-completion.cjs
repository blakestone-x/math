'use strict';
const pp=[13,26,5,18,31,10,23,2,15,28,7,20,33,12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21];
const bit=i=>1n<<BigInt(i-1),pc=x=>{let i=0;while(x){x&=x-1n;i++}return i},maxbit=bit(34),N=33;

function gen(c,g,cap=18,pcap=16,orient=0,depth=3,acap=21){let q=pp.slice(c).concat(pp.slice(0,c));q.splice(g,0,34);const pos=[0];q.forEach((v,i)=>pos[v]=i);const B=[],H=[];for(let v=1;v<=34;v++){B[v]=v<=32?1<<(v-1):0;H[v]=v>32?1<<(v-33):0}
const pop=x=>{x=x-((x>>>1)&0x55555555);x=(x&0x33333333)+((x>>>2)&0x33333333);return (((x+(x>>>4))&0x0f0f0f0f)*0x01010101)>>>24};
const big=(l,h)=>(BigInt(h)<<32n)|BigInt(l>>>0),num=(l,h)=>h*4294967296+(l>>>0);
const L=Array.from({length:35},()=>new Int32Array(35)),G=Array.from({length:35},()=>new Int32Array(35));for(let x=1;x<=34;x++)for(let y=1;y<x;y++){let v=0,h=0;for(let z=1;z<=34;z++)if((y<z&&z<x)||((pos[x]-pos[z])*(pos[y]-pos[z])<0)){v|=B[z];h|=H[z]}L[x][y]=L[y][x]=v;G[x][y]=G[y][x]=h}
const rank=q.map((v,i)=>v===34?2**33:orient===0?2**(v-1):orient===1?2**(33-v):2**(i-(pos[34]<i)));const w=Object.fromEntries(q.map((v,i)=>[v,rank[i]]));
let moves=[],cubes=new Map,nd=0,tr=0;function add(yl,yh,nl,nh,dl,dh,al,ah,delta){let b=big(yl,yh&1),v=big(nl,nh),key=(b<<33n)|v;let old=cubes.get(key);if(!old||old[3].delta>delta)cubes.set(key,[b,v,pop(yl|nl)+pop((yh|nh)&1),{yl,yh:yh|2,nl,nh,dl,dh,al,ah,delta}])}
function base(yl,yh,nl,nh,dl,dh,al,ah,delta){if(nh&2)return;add(yl,yh,nl,nh,dl,dh,al,ah,delta);nd++;if(pop(yl|nl)+pop((yh|nh)&1)<=pcap)moves.push({yl,yh:yh|2,nl,nh,dl,dh,al,ah,delta})}
for(let x=1;x<=33;x++)for(let z=x+1;z<=34;z++){let [s,t]=w[x]>w[z]?[x,z]:[z,x];base(B[s],H[s],B[t]|L[x][z],H[t]|G[x][z],B[s],H[s],B[t],H[t],w[t]-w[s])}
for(let r of [2,3]){let D=Array.from({length:r===2?2:8},()=>[]);for(let i=0;i<34;i++)for(let j=i+1;j<34;j++){let x=q[i],y=q[j];if(r===2){D[+(x>y)].push([x,y,0,w[x]+w[y],B[x]|B[y],H[x]|H[y]]);continue}
for(let k=j+1;k<34;k++){let z=q[k];D[(+(x>y))+(+(x>z))*2+(+(y>z))*4].push([x,y,z,w[x]+w[y]+w[z],B[x]|B[y]|B[z],H[x]|H[y]|H[z]])}}
for(let group of D)for(let i=0;i<group.length;i++){let a=group[i];for(let j=0;j<i;j++){let b=group[j];if(a[0]===b[0]||a[1]===b[1]||(r===3&&a[2]===b[2]))continue;
const [s,t]=a[3]>b[3]?[a,b]:[b,a];let nl=(t[4]|L[s[0]][t[0]]|L[s[1]][t[1]]|(r===3?L[s[2]][t[2]]:0))&~s[4],nh=(t[5]|G[s[0]][t[0]]|G[s[1]][t[1]]|(r===3?G[s[2]][t[2]]:0))&~s[5];if(nh&2||pop(nl|s[4])+pop((nh|s[5])&1)>cap)continue;base(s[4],s[5],nl,nh,s[4]&~t[4],s[5]&~t[5],t[4]&~s[4],t[5]&~s[5],t[3]-s[3])}}}
let ndist=cubes.size,waves=[];for(let round=0;;round++){let width=round===0?cap:acap;moves.sort((a,b)=>a.delta-b.delta);for(let i=0;i<moves.length;i++){const y=moves[i];if(y.dh&2)continue;for(let j=0;j<i;j++){const x=moves[j];if(x.delta===y.delta||(!(y.dl&x.yl)&&!(y.dh&x.yh)&&!(y.al&x.nl)&&!(y.ah&x.nh)))continue;
 if((x.yl&y.nl)||(y.yl&x.nl)||(x.yh&y.nh)||(y.yh&x.nh))continue;
 const y0=((y.yl|x.yl)&~y.dl)|y.al,y1=((y.yh|x.yh)&~y.dh)|y.ah,n0=((y.nl|x.nl)&~y.al)|y.dl,n1=((y.nh|x.nh)&~y.ah)|y.dh;
 if(pop(y0|n0)+pop((y1|n1)&1)>width)continue;let zl=(x.dl|x.al)^(y.dl|y.al),zh=(x.dh|x.ah)^(y.dh|y.ah);tr++;add(y0,y1,n0,n1,zl&y0,zh&y1,zl&n0,zh&n1,x.delta-y.delta)}}
let ret=[],kept=[],by=new Map,rows=[...cubes.values()].sort((a,b)=>a[2]-b[2]);for(let [y,n,wd,move] of rows){let omit=false;for(let b=y;;b=(b-1n)&y){let prev=by.get(b);if(prev&&prev.some(t=>(n&t)===t)){omit=true;break}if(!b)break}if(!omit){let ar=by.get(y);if(!ar){ar=[];by.set(y,ar)}ar.push(n);ret.push([y,n]);kept.push(move)}}
waves.push([moves.length,tr,rows.length,ret.length]);if(round+1>=depth)return {cubes:ret,kept,stats:[nd,ndist,waves]};moves=kept;cubes=new Map;for(let move of moves)add(move.yl,move.yh,move.nl,move.nh,move.dl,move.dh,move.al,move.ah,move.delta)}}

for(let [c,g,cap,depth] of [[9,32,18,1],[32,8,19,2]]){let rr=gen(c,g,cap,16,0,depth,cap),big=(l,h)=>(BigInt(h)<<32n)|BigInt(l>>>0);for(let m of rr.kept){let y=big(m.yl,m.yh),n=big(m.nl,m.nh),d=big(m.dl,m.dh),a=big(m.al,m.ah);console.log(c,g,y.toString(16),n.toString(16),((y&~d)|a).toString(16))}}
