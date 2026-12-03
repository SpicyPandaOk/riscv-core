# ID:7_07   title:div max negative by -1
# Generated from testplan edit there not here
    main:
        li x1, -2147483648
        li x2, -1
        div x3, x1, x2
        ebreak
