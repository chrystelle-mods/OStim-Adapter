#include "ostim/Diagnostics.h"

#ifdef OSTIM_ADAPTER_DIAGNOSTIC

#    include "ostim/Reverse.h"

namespace Diagnostics
{
    namespace
    {
        std::string Describe(RE::Actor* a_actor)
        {
            if (!a_actor) {
                return "[none]";
            }
            auto* race = a_actor->GetRace();
            const char* name = a_actor->GetDisplayFullName();
            const char* raceID = race ? race->GetFormEditorID() : nullptr;
            return std::format("[{:08X} '{}' race={} {:08X} schlong={}]", a_actor->GetFormID(), name ? name : "", raceID ? raceID : "",
                race ? race->GetFormID() : 0, Reverse::HasSchlong(a_actor));
        }

        std::string Join(const std::vector<std::string>& a_list)
        {
            std::string out;
            for (auto& item : a_list) {
                out += (out.empty() ? "" : ",") + item;
            }
            return out;
        }

        std::string ScriptState(const char* a_script)
        {
            auto* vm = RE::BSScript::Internal::VirtualMachine::GetSingleton();
            RE::BSTSmartPointer<RE::BSScript::ObjectTypeInfo> type;
            if (!vm || !vm->GetScriptObjectTypeNoLoad1(a_script, type) || !type) {
                return "not loaded";
            }
            return type->IsLinkedValid() ? "loaded" : type->IsLinked() ? "FAILED TO LINK" : "loaded, not linked";
        }

        bool ScriptFileExists(const char* a_script)
        {
            RE::BSResourceNiBinaryStream stream{ std::format("scripts\\{}.pex", a_script) };
            return stream.good();
        }

        // Hears SexLab's own events, so the log shows what SexLab sent even if the bridge script never passes it on.
        class SexLabEvents : public RE::BSTEventSink<SKSE::ModCallbackEvent>
        {
        public:
            RE::BSEventNotifyControl ProcessEvent(const SKSE::ModCallbackEvent* a_event, RE::BSTEventSource<SKSE::ModCallbackEvent>*) override
            {
                static constexpr std::array kNames{ "AnimationStarting"sv, "AnimationStart"sv, "StageStart"sv, "OrgasmStart"sv, "AnimationEnd"sv };
                if (a_event) {
                    const std::string_view name{ a_event->eventName.c_str() ? a_event->eventName.c_str() : "" };
                    if (std::ranges::any_of(kNames, [&](auto n) { return n.size() == name.size() && _strnicmp(n.data(), name.data(), n.size()) == 0; })) {
                        logger::info("[diag] SexLab sent {} for thread '{}'; FUOStimBridge {}", name, a_event->strArg.c_str(), ScriptState("FUOStimBridge"));
                    }
                }
                return RE::BSEventNotifyControl::kContinue;
            }
        };

        SexLabEvents events;
    }

    void Startup()
    {
        logger::info("[diag] DIAGNOSTIC BUILD " __DATE__ " " __TIME__);
    }

    void DataLoaded()
    {
        auto* handler = RE::TESDataHandler::GetSingleton();
        for (auto* script : { "SexLabFramework", "SexLabThread", "SexlabRegistry", "FUOStimBridge", "FUOStimBridgePlus" }) {
            logger::info("[diag] {}.pex {}", script, ScriptFileExists(script) ? "found" : "MISSING");
        }
        logger::info("[diag] OStim.esp main quest {}", handler && handler->LookupForm(0x801, "OStim.esp") ? "found" : "MISSING");
        if (auto* source = SKSE::GetModCallbackEventSource()) {
            source->AddEventSink(&events);
        }
    }

    void BridgeDispatched(bool a_sent)
    {
        logger::info("[diag] FUOStimBridge.Init call {}; script {}", a_sent ? "sent" : "REFUSED", ScriptState("FUOStimBridge"));
    }

    void BridgeRunning()
    {
        static std::atomic<bool> logged{ false };
        if (!logged.exchange(true)) {
            logger::info("[diag] FUOStimBridge is running");
        }
    }

    void InterfaceRequested(std::string_view a_plugin)
    {
        logger::info("[diag] OStim interfaces handed to {}", a_plugin);
    }

    void Received(const Adapter::SLState& a_state)
    {
        std::string actors, masks;
        for (auto* actor : a_state.positions) {
            actors += Describe(actor);
        }
        for (auto mask : a_state.interactions) {
            masks += std::format("{:X} ", mask);
        }
        logger::info("[diag] bridge passed on '{}': SexLab thread {}, animation '{}', stage {} '{}', victims {}, actors {}, tags {}, interactions [ {}]", a_state.type,
            a_state.tid, a_state.registry, a_state.stage, a_state.stageID, a_state.victims.size(), actors, Join(a_state.tags), masks);
    }

    void Relayed(const char* a_what, Adapter::ThreadImpl& a_thread, std::size_t a_listeners)
    {
        std::string actors, actions;
        for (auto& actor : a_thread.actors) {
            actors += Describe(actor->Actor());
        }
        if (auto* node = a_thread.node) {
            for (std::uint32_t i = 0; i < node->getActionCount(); ++i) {
                auto* action = node->getAction(i);
                actions += std::format("{}({}->{}) ", action->getType()->getActionID(), action->getActor(OStim::Role::ACTOR), action->getActor(OStim::Role::TARGET));
            }
        }
        logger::info("[diag] {} relayed to {} plugin listener(s): OStim thread {} (player {}), scene '{}', actors {}, actions [ {}]", a_what, a_listeners,
            a_thread.id, a_thread.id == 0, a_thread.node ? a_thread.node->Id() : "", actors, actions);
    }

    void Climax(std::int32_t a_tid, RE::Actor* a_actor, std::string_view a_result)
    {
        logger::info("[diag] climax of {} in SexLab thread {}: {}", Describe(a_actor), a_tid, a_result);
    }
}

#endif
