// Independent checker using permutation model D8, signed quaternion units Q8,
// and direct cyclic addition, with independent exhaustive base-size failures.
const F={D:[0,28,4,27,32,6,9,15,24,26,1,18,35,8,25,17,38,14,37,2,12,3,19,21,39,34,11,33,5,20,29,16,36,31,22,7,30,23,10,13],Q:[0,24,31,21,7,27,9,8,16,30,25,14,5,37,4,1,18,33,3,26,39,19,13,20,2,35,36,22,11,17,12,38,15,23,6,28,10,29,34,32]};
const P=Array.from({length:8},(_,a)=>Array.from({length:4},(_,v)=>((a%4)+(a<4?v:-v)+4)%4));
const Q=[[1,0],[1,1],[-1,0],[-1,1],[1,2],[1,3],[-1,2],[-1,3]];
const key=a=>a.join(",");
function mulD(a,b){return P.findIndex(p=>key(p)===key(P[b].map(v=>P[a][v])))}
function mulQ(a,b){let [s,j]=Q[a],[t,k]=Q[b],u=j^k;let signs=[[1,1,1,1],[1,-1,1,-1],[1,-1,-1,1],[1,1,-1,-1]];
return Q.findIndex(q=>q[0]===s*t*signs[j][k]&&q[1]===u)}
let out={groups:0,values:0,negatives:[],assoc:0,inv:0};
for(const [name,mul] of [["D",mulD],["Q",mulQ]]){
 let inv=Array.from({length:8},(_,i)=>Array.from({length:8},(_,j)=>j).find(j=>mul(i,j)===0&&mul(j,i)===0));out.inv+=8;
 for(let i=0;i<8;i++)for(let j=0;j<8;j++)for(let k=0;k<8;k++){if(mul(mul(i,j),k)!==mul(i,mul(j,k)))throw Error("assoc");out.assoc++}
 const group=(a,b)=>mul(a%8,b%8)+8*((Math.floor(a/8)+Math.floor(b/8))%5);
 const inverse=a=>inv[a%8]+8*((5-Math.floor(a/8))%5);
 const f=F[name],sets=[f,f.map((b,a)=>group(a,b)),f.map((b,a)=>group(inverse(a),b))];for(let arr of sets){if(arr.length!==40||arr.slice().sort((a,b)=>a-b).some((v,i)=>v!==i))throw Error(name);out.values+=40;}out.groups++;
 let perms=0,sol=0;
 const rec=(arr,mask)=>{if(arr.length===8){perms++;if(new Set(arr.map((b,a)=>mul(a,b))).size===8&&new Set(arr.map((b,a)=>mul(inv[a],b))).size===8)sol++;return;}for(let j=0;j<8;j++)if(!(mask>>j&1))rec([...arr,j],mask|1<<j)};
 rec([],0);if(sol)throw Error("negative");out.negatives.push({name,perms,sol});
}console.log(out)