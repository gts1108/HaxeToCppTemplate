#pragma once
#include <cstdint>

inline std::uintptr_t get_address_int(int* value)
{
    return reinterpret_cast<std::uintptr_t>(value);
}