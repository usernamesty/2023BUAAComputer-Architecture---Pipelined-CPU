ori $gp, $0, 0
ori $sp, $0, 0
ori $at, $0, 0x3456
add $at, $at, $at
lw  $at, 4($0)
sw  $at, 4($0)
lui $v0, 0x7878
sub $v1, $v0, $at
lui $a1, 0x1234
ori $a0, $zero, 5
nop
sw  $a1, -1($a0)
lw  $v1, -1($a0)
beq $v1, $a1, b1
nop
beq $0, $0, b2
nop
b1:ori $a3, $v1, 0x404
beq $a3, $v1, b2
nop 
lui $t0, 0x7777
ori $t0, $t0, 0xffff
sub $0, $0, $t0
ori $0, $0, 0x1100
add $t2, $a3, $a2
ori $t0, $0, 0
ori $t1, $0, 1
ori $t2, $0, 1
b3:add $t0, $t0, $t2
beq $t0, $t1, b3
jal b4
nop 
add $t2, $t2, $t2
b2:beq $0, $0, b2
b4:add $t2, $t2, $t2
jr $ra
nop