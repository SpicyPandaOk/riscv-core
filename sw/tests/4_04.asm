# ID:4_04   title:branch not equal not taken
# Generated from testplan edit there not here
    main:
        li x1, 5
        li x2, 5
        bne x1, x2, 8
        li x3, 10
        li x4, 15
        ebreak
