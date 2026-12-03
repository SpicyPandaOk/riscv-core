# ID:4_03   title:branch not equal taken
# Generated from testplan edit there not here
    main:
        li x1, 5
        li x2, 10
        bne x1, x2, 8
        li x3, 15
        li x4, 20
        ebreak
