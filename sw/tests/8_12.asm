# ID:8_12   title:back-to-back branches
# Generated from testplan edit there not here
    main:
        li   x1, 1
        li   x2, 2
        beq  x1, x2, bad        # not taken
        bne  x1, x2, second     # taken, right behind another branch
        addi x20, x0, 99        # wrong path
    second:
        beq  x0, x0, third      # taken
        beq  x0, x0, bad        # wrong-path branch: must not redirect the PC
    third:
        addi x22, x0, 22
        ebreak
    bad:
        addi x21, x0, 99        # never reached
        ebreak
