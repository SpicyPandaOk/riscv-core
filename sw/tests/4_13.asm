# ID:4_13   title:branch backwards
# Generated from testplan edit there not here
    main:
        li x1, 5
        addi x1, x1, -1
        beq x1, x0, 8
        bne x1, x0, -8
        ebreak
