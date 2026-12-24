#pragma once

#include "ostim/Threads.h"

// Only does anything in builds made with build.ps1 -Diagnostic.
namespace Diagnostics
{
#ifdef OSTIM_ADAPTER_DIAGNOSTIC
    void Startup();
    void DataLoaded();
    void BridgeDispatched(bool a_sent);
    void BridgeRunning();
    void InterfaceRequested(std::string_view a_plugin);
    void Received(const Adapter::SLState& a_state);
    void Relayed(const char* a_what, Adapter::ThreadImpl& a_thread, std::size_t a_listeners);
    void Climax(std::int32_t a_tid, RE::Actor* a_actor, std::string_view a_result);
#else
    inline void Startup() {}
    inline void DataLoaded() {}
    inline void BridgeDispatched(bool) {}
    inline void BridgeRunning() {}
    inline void InterfaceRequested(std::string_view) {}
    inline void Received(const Adapter::SLState&) {}
    inline void Relayed(const char*, Adapter::ThreadImpl&, std::size_t) {}
    inline void Climax(std::int32_t, RE::Actor*, std::string_view) {}
#endif
}
