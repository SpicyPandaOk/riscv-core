# ID:4_08   title:branch greater not taken
# Generated from testplan edit there not here
    main:
        li x1, -5
        li x2, -10
        bge x2, x1, 8
        li x3, 15
        li x4, 20
        ebreak
