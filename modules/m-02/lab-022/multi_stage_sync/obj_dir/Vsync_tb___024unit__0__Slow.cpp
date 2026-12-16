// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vsync_tb.h for the primary calling header

#include "Vsync_tb__pch.h"

VL_ATTR_COLD void Vsync_tb___024unit___ctor_var_reset(Vsync_tb___024unit* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+      Vsync_tb___024unit___ctor_var_reset\n"); );
    Vsync_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelf->__VmonitorOff = 0;
}
