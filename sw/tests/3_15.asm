# ID:3_15   title:load half with no offset
# Generated from testplan edit there not here
    main:
        li x1, 12391
        sw x1, 0(x0)
        lh x2, 0(x0)
        ebreak
