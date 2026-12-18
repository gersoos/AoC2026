\ cd ../day2

path:"roygbv";

fun:{sum last {[x;y] p:x[0];seq:x[1];d:1+(1_p,p)?y;:(6#(d)_p,p;seq,d)}/[(path;[0]);x] };

fun "obbvb" // 16
fun "vbgyor" // 30
fun "vvvvvv" // 35

fun first read0 `$"input.txt"

