// Independent finite check of endpoint-preserving four-card switch.
const init=[5,10,20,30,40], low=[2,6,7], high=[32,35,45];
function play(cards){let t=init.slice(), cnt=0,bar=true;for(let v of cards){let j=t.findIndex(q=>q>v);if(j<0){j=t.length;t.push(v)}else t[j]=v;if(j===2)cnt++;if(t[1]<8)bar=false}return{t,cnt,bar}}
let tested=0,valid=0;
function weave(outside, list, k, o, a){
 if(k===4&&o===outside.length){let A=play(a),b=a.map(v=>v===13?17:v===17?13:v),B=play(b);tested++;if(A.bar!==B.bar)throw Error("bar");if(A.bar){valid++;if(JSON.stringify(A.t)!==JSON.stringify(B.t)||B.cnt!==A.cnt+1)throw Error(JSON.stringify({a,A,B}))}return}
 if(k<4)weave(outside,list,k+1,o,a.concat(list[k]));
 if(o<outside.length)weave(outside,list,k,o+1,a.concat(outside[o]));
}
function outside(a,rem){weave(a,[13,17,11,15],0,0,[]);if(a.length<4)for(let j=0;j<rem.length;j++)outside(a.concat(rem[j]),rem.filter((_,k)=>j!==k))}
outside([],low.concat(high));console.log({tested,valid});
