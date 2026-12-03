# ID:4_06   title:branch less than not taken
# Generated from testplan edit there not here
    main:
        li x1, -5
        li x2, -10
        blt x1, x2, 8
        li x3, 10
        li x4, 15
        ebreak
