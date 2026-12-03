# ID:4_01   title:branch equal taken
# Generated from testplan edit there not here
    main:
        li x1, 5
        li x2, 5
        beq x1, x2, 8
        li x3, 10
        li x4, 10
        ebreak
