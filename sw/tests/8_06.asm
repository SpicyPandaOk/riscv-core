# ID:8_06   title:branch forwarding
# Generated from testplan edit there not here
    main:
        li x1, 10
        li x3, 20
        add x2, x1, x1
        beq x2, x3, 8
        li x4, 25
        li x5, 30
        ebreak
