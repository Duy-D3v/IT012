# Ho ten: Dang Hoang Anh Duy - MSSV: 25520412 - Muc dich: Tinh tong mang dien nang bang thu tuc de quy sum_rec (khong dung vong lap)
# Ke hoach dung thanh ghi trong main:
# $a0: dia chi nen mang usage_arr
# $a1: so phan tu cua mang (12)
# $t0: luu tam ket qua tong tra ve tu sum_rec de in ra man hinh

.data
usage_arr: .word 95, 110, 140, 165, 205, 240, 255, 230, 185, 150, 120, 100
msg:       .asciiz "Tong: "
nl:        .asciiz "\n"

.text
.globl main
main:
  la   $a0, usage_arr     # $a0 = dia chi phan tu dau
  li   $a1, 12            # $a1 = so phan tu n = 12
  jal  sum_rec            # $v0 = tong 12 phan tu (1995)
  add  $t0, $v0, $zero    # luu tam tong vao $t0

  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $t0, $zero
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall

# Thu tuc sum_rec (thu tuc de quy):
# - Tham so: $a0 = dia chi phan tu dau, $a1 = so phan tu n
# - Gia tri tra ve: $v0 = tong n phan tu (0 neu n <= 0)
# - Thanh ghi su dung:
#   + Khung ngan xep 8 byte cho moi loi goi de quy (n > 0): $ra (4($sp)), gia tri phan tu hien tai (0($sp))
#   + $t0: tam doc phan tu hien tai va kiem tra dieu kien dung
#   + $sp, $a0, $a1, $v0
sum_rec:
  slti $t0, $a1, 1        # $t0 = 1 neu n <= 0 (truong hop co so n = 0)
  bne  $t0, $zero, sum_base

  addi $sp, $sp, -8       # cap phat khung 8 byte (2 tu)
  sw   $ra, 4($sp)        # cat dia chi tro ve
  lw   $t0, 0($a0)        # doc phan tu hien tai arr[0]
  sw   $t0, 0($sp)        # cat gia tri phan tu hien tai len ngan xep

  addi $a0, $a0, 4        # dia chi phan tu tiep theo
  addi $a1, $a1, -1       # giam so phan tu con lai di 1
  jal  sum_rec            # goi de quy tinh tong n - 1 phan tu con lai

  lw   $t0, 0($sp)        # lay lai gia tri phan tu hien tai
  add  $v0, $v0, $t0      # $v0 = arr[0] + sum_rec(arr + 1, n - 1)
  lw   $ra, 4($sp)        # khoi phuc $ra
  addi $sp, $sp, 8        # giai phong khung 8 byte
  jr   $ra

sum_base:
  addi $v0, $zero, 0      # n = 0 -> tong = 0
  jr   $ra
