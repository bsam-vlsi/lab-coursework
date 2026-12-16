// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vsync_tb.h for the primary calling header

#ifndef VERILATED_VSYNC_TB___024UNIT_H_
#define VERILATED_VSYNC_TB___024UNIT_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"


class Vsync_tb__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vsync_tb___024unit final {
  public:

    // DESIGN SPECIFIC STATE
    CData/*0:0*/ __VmonitorOff;

    // INTERNAL VARIABLES
    Vsync_tb__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Vsync_tb___024unit();
    ~Vsync_tb___024unit();
    void ctor(Vsync_tb__Syms* symsp, const char* namep);
    void dtor();
    VL_UNCOPYABLE(Vsync_tb___024unit);

    // INTERNAL METHODS
    void __Vconfigure(bool first);
};


#endif  // guard
