# ID:3_07   title:store byte not first word
# Generated from testplan edit there not here
    main:
        li x1, 20920
        li x2, 20
        sb x1, 0(x2)
        ebreak
