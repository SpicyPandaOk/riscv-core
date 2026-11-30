#include <cstdint>
#include <climits>
#include "AluControl.hpp"
#include "InstDecoder.hpp"

struct AluOut{
    int32_t result = 0;
    bool overflow = 0;
    bool negative = 0;
    bool zero = 0;
};

AluOut runAlu(AluType sel, int32_t r1, int32_t r2){
    AluOut a;


    uint32_t u1 = static_cast<uint32_t>(r1);
    uint32_t u2 = static_cast<uint32_t>(r2);

    uint32_t addOut = u1 + u2;
    uint32_t subOut = u1 - u2;
    int32_t xorOut = (r1 ^ r2);
    int32_t orOut = (r1 | r2);
    int32_t andOut = (r1 & r2);
    uint32_t sllOut = (u1 << (r2 & 0x1f));
    uint32_t srlOut = (static_cast<uint32_t>(r1) >> (r2 & 0x1f));
    int32_t sraOut = (r1 >> (r2 & 0x1f));
    int32_t sltOut = (r1 < r2);
    int32_t sltuOut = (static_cast<uint32_t>(r1) < static_cast<uint32_t>(r2));

    int64_t s1 = r1;
    int64_t s2 = r2;
    uint64_t z1 = u1;
    uint64_t z2 = u2;
    int32_t mul_out = static_cast<int32_t>(s1 * s2);
    int32_t mulh_out = static_cast<int32_t>((s1 * s2) >> 32);
    int32_t mulsu_out = static_cast<int32_t>((s1 *z2) >> 32);
    int32_t mulu_out = static_cast<int32_t>((z1 * z2) >> 32);
    int32_t div_out;
    if (r2 == 0 ) {
        div_out = -1;
    } else if (r1 == INT32_MIN && r2 == -1) {
        div_out = INT32_MIN;
    } else {
        div_out = r1 / r2;
    }

    int32_t divu_out = (r2 == 0) ? 0xFFFFFFFF : static_cast<uint32_t>(r1) / static_cast<uint32_t>(r2);
    int32_t rem_out;
    if (r2 == 0) {
        rem_out = r1;
    } else if (r1 == INT32_MIN && r2 == -1) {
        rem_out = 0;
    } else {
        rem_out = r1 % r2;
    }

    int32_t remu_out = (r2 == 0) ? static_cast<uint32_t>(r1) : static_cast<uint32_t>(r1) % static_cast<uint32_t>(r2);

    switch(sel)
    {
        case AluType::ALU_add:{
            a.result = static_cast<int32_t>(addOut);
            break;
        }
        case AluType::ALU_sub:{
            a.result = static_cast<int32_t>(subOut);
            break;
        }
        case AluType::ALU_xor:{
            a.result = xorOut;
            break;
        }
        case AluType::ALU_or:{
            a.result = orOut;
            break;
        }
        case AluType::ALU_and:{
            a.result = andOut;
            break;
        }
        case AluType::ALU_sll:{
            a.result = static_cast<int32_t>(sllOut);
            break;

        }
        case AluType::ALU_srl:{
            a.result = static_cast<int32_t>(srlOut);
            break;
        }
        case AluType::ALU_sra:{
            a.result = sraOut;
            break;
        }
        case AluType::ALU_slt:{
            a.result = sltOut;
            break;
        }
        case AluType::ALU_sltu:{
            a.result = sltuOut;
            break;
        }
        case AluType::ALU_mul: {
            a.result = mul_out;
            break;
        }
        case AluType::ALU_mulh: {
            a.result = mulh_out;
            break;
        }case AluType::ALU_mulsu: {
            a.result = mulsu_out;
            break;
        }
        case AluType::ALU_mulu: {
            a.result = mulu_out;
            break;
        }
        case AluType::ALU_div: {
            a.result = div_out;
            break;
        }
        case AluType::ALU_divu: {
            a.result = divu_out;
            break;
        }
        case AluType::ALU_rem: {
            a.result = rem_out;
            break;
        }
        case AluType::ALU_remu: {
            a.result = remu_out;
            break;
        }
        case AluType::Invalid:{
            a.result = static_cast<int32_t>(addOut);
            break;
        }
        


    }
    return a;
}