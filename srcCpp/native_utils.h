#pragma once
#include <cstdint>
#include<cstdlib>


template <typename T> std::uintptr_t get_address_int(T* value)
{
    return reinterpret_cast<std::uintptr_t>(value);
}

inline void* mem_alloc(std::size_t size)
{
    return std::malloc(size);
}