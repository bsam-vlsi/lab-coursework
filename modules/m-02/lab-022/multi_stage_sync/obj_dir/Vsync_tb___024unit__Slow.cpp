// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vsync_tb.h for the primary calling header

#include "Vsync_tb__pch.h"

void Vsync_tb___024unit___ctor_var_reset(Vsync_tb___024unit* vlSelf);

Vsync_tb___024unit::Vsync_tb___024unit() = default;
Vsync_tb___024unit::~Vsync_tb___024unit() = default;

void Vsync_tb___024unit::ctor(Vsync_tb__Syms* symsp, const char* namep) {
    vlSymsp = symsp;
    vlNamep = strdup(Verilated::catName(vlSymsp->name(), namep));
    // Reset structure values
    Vsync_tb___024unit___ctor_var_reset(this);
}

void Vsync_tb___024unit::__Vconfigure(bool first) {
    (void)first;  // Prevent unused variable warning
}

void Vsync_tb___024unit::dtor() {
    VL_DO_DANGLING(std::free(const_cast<char*>(vlNamep)), vlNamep);
}
