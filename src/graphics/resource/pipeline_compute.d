module dulse_runtime.graphics.resource.pipeline_compute;

import dulse_runtime.graphics.graphics_context;
import dulse_runtime.graphics.desc;
import dulse_sdl.graphics.desc;
import dulse_sdl.graphics.resource : GpuComputePipeline;

alias ComputePipeline = GfxComputePipeline;

class GfxComputePipeline : GpuComputePipeline
{
	protected GfxComputePipelineCreateInfo _create_info;

	this(GraphicsContext gc) pure nothrow @nogc @safe
	{
		super(gc.device);
		return;
	}

	@property ref GfxComputePipelineCreateInfo create_info() pure nothrow @nogc @safe
	{
		return this._create_info;
	}

	typeof(this) bind(GfxComputePipelineCreateInfo info) pure nothrow @nogc @safe
	{
		this._create_info = info;
		return this;
	}

	typeof(this) create() @trusted
	{
		super.create(cast(GpuComputePipelineCreateInfo) this._create_info);
		return this;
	}
}
