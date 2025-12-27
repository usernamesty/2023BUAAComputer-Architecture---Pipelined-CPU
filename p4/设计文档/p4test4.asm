ori $sp, $0, 0xffff
ori $at, $0, 0x3456
ori $s0, $s0, 0x3000
jal Jump
ori $t3, $t3, 0x1000
ori $t5, $t5, 0x2000
ori $t4, $0, 0x3030
Jump:
ori $t1, $t1, 0xabcd
sub $t2, $ra, $s0
ori $t4, $t4, 4
add $t4, $ra, $t4
jr $t4
