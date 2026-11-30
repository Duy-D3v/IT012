# Ho ten: Dang Hoang Anh Duy - MSSV: 25520412 - Muc dich: Minh hoa bao toan thanh ghi $s0 bang ngan xep trong thu tuc triple
# Ke hoach dung thanh ghi trong main:
# $s0: tong dien nang ca nam (1995), phai duoc bao toan sau loi goi triple
# $a0: tham so dien nang thang 1 (95) truyen cho triple

.data
msg: .asciiz "Tong ca nam: "
nl:  .asciiz "\n"

.text
.globl main
main:
  li   $s0, 1995        # tong dien nang ca nam
  li   $a0, 95          # dien nang thang 1
  jal  triple
  add  $a0, $v0, $zero  # in 3 lan dien nang thang 1
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  la   $a0, msg
  syscall
  li   $v0, 1
  add  $a0, $s0, $zero  # in tong ca nam
  syscall
  li   $v0, 10
  syscall

# Thu tuc triple (thu tuc la):
# - Tham so: $a0 = x
# - Gia tri tra ve: $v0 = 3x
# - Thanh ghi su dung: $s0 (duoc cat len ngan xep va khoi phuc truoc khi tro ve), $sp, $v0
triple:
  addi $sp, $sp, -4     # cap phat 4 byte tren ngan xep
  sw   $s0, 0($sp)      # cat gia tri cu cua $s0
  add  $s0, $a0, $a0    # $s0 = 2x
  add  $v0, $s0, $a0    # $v0 = 3x
  lw   $s0, 0($sp)      # khoi phuc gia tri cu cua $s0
  addi $sp, $sp, 4      # giai phong 4 byte tren ngan xep
  jr   $ra
