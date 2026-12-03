# ID:8_08   title:mispredict: predicted not taken, actually taken
# Generated from testplan edit there not here
    main:
        li   x1, 3
        li   x2, 3
        beq  x1, x2, target     # taken, predicted not taken
        addi x5, x0, 99         # wrong path: must not execute
        addi x6, x0, 99         # wrong path: must not execute
    target:
        addi x7, x0, 7
        ebreak
