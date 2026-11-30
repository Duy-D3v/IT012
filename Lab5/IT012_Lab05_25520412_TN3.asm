# Ho ten: Dang Hoang Anh Duy - MSSV: 25520412 - Muc dich: Lap bao cao dien nang 12 thang bang cac thu tuc long nhau (du lieu rieng D = 2)
# Ke hoach dung thanh ghi trong main:
# $s0, $s2: gia tri kiem tra (111, 222) phai duoc bao toan sau khi goi year_report
# $a0, $a1: dia chi mang reading va so thang (12) truyen cho year_report
# $t0: luu tam tong dien nang tra ve tu year_report

.data
# Du lieu rieng MSSV 25520412 (D = 2): reading[0] = 1000 - 10 * 2 = 980
reading: .word 980, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"

.text
.globl main
main:
  li   $s0, 111         # hai gia tri dung de kiem tra
  li   $s2, 222
  la   $a0, reading
  li   $a1, 12
  jal  year_report
  add  $t0, $v0, $zero  # tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# Thu tuc year_report (thu tuc khong la):
# - Tham so: $a0 = dia chi nen mang reading, $a1 = so thang n (12)
# - Gia tri tra ve: $v0 = tong dien nang ca nam
# - Thanh ghi su dung:
#   + Cat va khoi phuc tren ngan xep (khung 24 byte): $ra (20($sp)), $s0 (16($sp)),
#     $s2 (12($sp)), $s1 (8($sp)), $s3 (4($sp)), $s4 (0($sp))
#   + $s0 = dia chi nen reading, $s1 = n, $s2 = i, $s3 = tong dien nang, $s4 = dien nang thang hien tai
#   + $t0: tam tinh dia chi reading[i]
year_report:
  addi $sp, $sp, -24    # mo dau: cap phat khung 24 byte (6 tu)
  sw   $ra, 20($sp)     # cat dia chi tro ve main
  sw   $s0, 16($sp)     # cat $s0
  sw   $s2, 12($sp)     # cat $s2
  sw   $s1, 8($sp)      # cat $s1
  sw   $s3, 4($sp)      # cat $s3
  sw   $s4, 0($sp)      # cat $s4

  add  $s0, $a0, $zero  # $s0 = dia chi nen mang reading
  add  $s1, $a1, $zero  # $s1 = so thang n
  addi $s2, $zero, 0    # $s2 = i = 0
  addi $s3, $zero, 0    # $s3 = tong dien nang = 0

Loop:
  beq  $s2, $s1, Done   # thoat neu i == n

  sll  $t0, $s2, 2      # $t0 = 4 * i
  add  $t0, $s0, $t0    # $t0 = dia chi reading[i]
  lw   $a0, 0($t0)      # $a0 = reading[i]
  lw   $a1, 4($t0)      # $a1 = reading[i+1]
  jal  usage            # $v0 = dien nang thang i+1

  add  $s4, $v0, $zero  # $s4 = dien nang thang hien tai
  add  $s3, $s3, $s4    # cong don vao tong

  add  $a0, $s4, $zero  # truyen dien nang cho tier
  jal  tier             # $v0 = bac gia

  addi $a0, $s2, 1      # $a0 = thang (i + 1)
  add  $a1, $s4, $zero  # $a1 = dien nang
  add  $a2, $v0, $zero  # $a2 = bac gia
  jal  print_line       # in 1 dong bao cao

  addi $s2, $s2, 1      # i = i + 1
  j    Loop

Done:
  add  $v0, $s3, $zero  # dat tong dien nang vao $v0

  lw   $s4, 0($sp)      # ket thuc: khoi phuc thanh ghi
  lw   $s3, 4($sp)
  lw   $s1, 8($sp)
  lw   $s2, 12($sp)
  lw   $s0, 16($sp)
  lw   $ra, 20($sp)
  addi $sp, $sp, 24     # giai phong khung 24 byte
  jr   $ra

# Thu tuc usage (thu tuc la):
# - Tham so: $a0 = chi so dau, $a1 = chi so cuoi
# - Gia tri tra ve: $v0 = dien nang ($a1 - $a0)
# - Thanh ghi su dung: $v0
usage:
  sub  $v0, $a1, $a0
  jr   $ra

# Thu tuc tier (thu tuc la):
# - Tham so: $a0 = dien nang (kWh)
# - Gia tri tra ve: $v0 = bac gia (1..4) theo Bang 2
# - Thanh ghi su dung: $t0, $v0
tier:
  slti $t0, $a0, 101
  bne  $t0, $zero, tier_1
  slti $t0, $a0, 151
  bne  $t0, $zero, tier_2
  slti $t0, $a0, 201
  bne  $t0, $zero, tier_3
  addi $v0, $zero, 4
  j    tier_done
tier_1:
  addi $v0, $zero, 1
  j    tier_done
tier_2:
  addi $v0, $zero, 2
  j    tier_done
tier_3:
  addi $v0, $zero, 3
tier_done:
  jr   $ra

# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  li   $v0, 1
  add  $a0, $a2, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  jr   $ra
