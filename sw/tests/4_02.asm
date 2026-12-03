# ID:4_02   title:branch equal not taken
# Generated from testplan edit there not here
    main:
        li x1, 5
        li x2, 10
        beq x1, x2, 8
        li x3, 15
        li x4, 20
        ebreak
