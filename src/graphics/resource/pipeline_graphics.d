module dulse_runtime.graphics.resource.pipeline_graphics;

import dulse_sdl.graphics;
import dulse_runtime.graphics;

alias GraphicsPipeline = GfxGraphicsPipeline;

class GfxGraphicsPipeline : GpuGraphicsPipeline
{
	GfxGraphicsPipelineCreateInfo create_info;
	GpuVertexShader vertex_shader;
	GpuFragmentShader fragment_shader;

	this(GpuDevice device) pure nothrow @nogc @safe
	{
		super(device);
		return;
	}

	this(GraphicsContext context) pure nothrow @nogc @safe
	{
		super(context.device);
		return;
	}

	typeof(this) bind(TypeList...)(TypeList list)
	{
		foreach (ref elm; list)
		{
			this.bind(elm);
		}
		return this;
	}

	typeof(this) bind(GfxGraphicsPipelineCreateInfo create_info) pure nothrow @nogc @safe
	{
		this.create_info = create_info;
		return this;
	}

	typeof(this) bind(GpuVertexShader vertex_shader) pure nothrow @nogc @safe
	{
		create_info.vertex_shader = vertex_shader;
		return this;
	}

	typeof(this) bind(GpuFragmentShader fragment_shader) pure nothrow @nogc @safe
	{
		create_info.fragment_shader = fragment_shader;
		return this;
	}

	typeof(this) create() @trusted
	in (this.create_info.vertex_shader !is null)
	in (this.create_info.fragment_shader !is null)
	{
		super.create(cast(GpuGraphicsPipelineCreateInfo) create_info);
		return this;
	}

	typeof(this) create(GfxGraphicsPipelineCreateInfo create_info) @trusted
	{
		this.create_info = create_info;
		super.create(cast(GpuGraphicsPipelineCreateInfo) create_info);
		return this;
	}
}
