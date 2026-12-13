module dulse_runtime.graphics.graphics_subsystem;

import dulse_runtime;

import dulse_core.core.core;
import dulse_core.subsystem;
import dulse_core.core.container.resource_store;

import std.exception : enforce;

class GraphicsSubsystem : Subsystem!GraphicsSubsystem
{
	GfxGraphicsContext _context;

	this(Core core)
	{
		super(core);
	}

	override typeof(this) initialize()
	{
		this._context = new GfxGraphicsContext();
		return this;
	}

	override typeof(this) finalize()
	{
		return this;
	}

	override typeof(this) process()
	{
		return this;
	}

	@property ref GfxGraphicsContext context()
	{
		enforce(this._context !is null);
		return this._context;
	}
}
