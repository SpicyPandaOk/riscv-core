# ID:3_14   title:load byte with register offset
# Generated from testplan edit there not here
    main:
        li x1, 12391
        li x2, 16
        sw x1, 0(x2)
        lb x2, 0(x2)
        ebreak
