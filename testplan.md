# List of all test plans after running the regress

## basic functionality

### 1.1 halt behavior
**concept**
checks that the cpu succesfully halts and retires on an ebreak
**program
```assembly
    main:
        ebreak
```

