module dulse_runtime.graphics.desc.dulse_gfx_struct;

import dulse_sdl.graphics.resource;

struct GfxCopyBufferSequence
{
	GpuBufferTransferBuffer bt_buffer;
	GpuBuffer[] buffer_list;

	this(
		GpuBufferTransferBuffer bt_buffer, GpuBuffer[] buffer_list...
	) pure nothrow @safe
	{
		this.bt_buffer = bt_buffer;
		this.buffer_list = buffer_list.dup;
		return;
	}
}

GfxCopyBufferSequence sequence(
	GpuBufferTransferBuffer bt_buffer,
	GpuBuffer[] buffer_list...
) pure nothrow @safe
{
	return GfxCopyBufferSequence(bt_buffer, buffer_list);
}

struct GfxCopyTextureSequence
{
	GpuTextureTransferBuffer tt_buffer;
	GpuTexture[] texture_list;

	this(
		GpuTextureTransferBuffer tt_buffer, GpuTexture[] texture_list...
	) pure nothrow @safe
	{
		this.tt_buffer = tt_buffer;
		this.texture_list = texture_list.dup;
		return;
	}
}

GfxCopyTextureSequence sequence(
	GpuTextureTransferBuffer tt_buffer, GpuTexture[] texture_list...
) pure nothrow @safe
{
	return GfxCopyTextureSequence(tt_buffer, texture_list);
}
