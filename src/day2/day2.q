\ cd ../day2

path:"roygbv";

fun:{sum last {[x;y] p:x[0];seq:x[1];d:1+(1_p,p)?y;:(6#(d)_p,p;seq,d)}/[(path;[0]);x] };

fun "obbvb" // 16
fun "vbgyor" // 30
fun "vvvvvv" // 35

fun first read0 `$"input.txt"


inp:`cc xdesc 0!select cc:count i by a from  ([] a:enlist each first read0 `$"input.txt")

perm:{{raze x{x,/:y except x}\:y}[;y]/[x-1;y]};
 
max fun each perm[5; raze {x`a}inp]
//25

25 + sum 6*-1 + {x`cc}inp

