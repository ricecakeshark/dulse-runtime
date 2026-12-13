module dulse_runtime.subsystem;

import dulse_core.core;
import dulse_runtime;
import std.meta:AliasSeq;

Core append_gio_subsystem(ref Core core) @trusted
{
	core.subsystem.append!(
		SDLSubsystem,
		GraphicsSubsystem,//GfxAudioSubsystem,
		MixerSubsystem,
		InputSubsystem,
		ActionSubsystem,
	);
	return core;
}

alias GfxSubsystemList = AliasSeq!(
	SDLSubsystem, GraphicsSubsystem, MixerSubsystem, InputSubsystem, ActionSubsystem,
);
//core.subsystem.appned!GfxSubsytemList();