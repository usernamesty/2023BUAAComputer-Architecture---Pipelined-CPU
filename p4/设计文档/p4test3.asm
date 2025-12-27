ori $t0 $zero 1
ori $t1 $zero 2 
ori $t2 $zero 3 
ori $t3 $zero 65535
ori $t4 $zero 32768
ori $t5 $zero 0
add $t3 $zero -1
add $t4 $zero -2
add $s1 $t0 $t1 
add $zero $t0 $t0
add $s1 $t0 $t3
add $s1 $t0 $t4
add $t2 $t2 $t0
add $s1 $t2 $t4
sub $s0 $t0 $t0
sub $s0 $t0 $t1
sub $s0 $t0 $t4
sub $s0 $t4 $t4
sub $s0 $t4 $t0
lui $s0 65535
beq $t0 $t1 beq1_end
nop
add $t0 $t0 $t0
beq1_end:
beq $t0 $t1 beq2_end
nop
add $t0 $t0 $t1
beq2_end:
nop
sw $t1 4($t2)
lw $t1 4($t2)
lw $t1 8($t2)
jal jaldst
add $t3 $t1 $t2
sub $t4 $t1 $t2
jaldst:
add $t1 $t1 $t1
sub $t1 $t1 $t1
jr $ra