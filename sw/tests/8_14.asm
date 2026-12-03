# ID:8_14   title:jump squashing (jal and jalr)
# Generated from testplan edit there not here
    main:
        jal  x1, over           # addr 0: x1 = 4
        addi x16, x0, 99        # addr 4: wrong path after jal
    over:
        jalr x0, x1, 12         # addr 8: jump to 4 + 12 = 16
        addi x17, x0, 99        # addr 12: wrong path after jalr
        addi x18, x0, 18        # addr 16
        ebreak
