module dulse_runtime.graphics.command.command_buffer;

import dulse_sdl.graphics;
import dulse_sdl.graphics.desc;
import dulse_runtime.graphics.command;
import dulse_runtime.graphics.resource;
import dulse_runtime.graphics.desc.dulse_gfx_struct;

import dulse_core.core.meta;

alias CommandBuffer = GpuCommandBuffer;

CommandBuffer begin(
	CommandBuffer command_buffer,
) @safe
{
	command_buffer.acquire_buffer();
	command_buffer.push("a frame");
	return command_buffer;
}

CommandBuffer begin(
	CommandBuffer command_buffer,
	ref GpuSwapchainTexture swapchain_texture,
) @safe
{
	command_buffer.acquire_buffer();
	command_buffer.acquire_texture(swapchain_texture);
	command_buffer.push("a frame");
	return command_buffer;
}

CommandBuffer end(
	CommandBuffer command_buffer,
)
{
	command_buffer.pop();
	command_buffer.submit();
	return command_buffer;
}

CommandBuffer copy(
	CommandBuffer command_buffer,
	void delegate(ref GpuCopyPass) @safe dlg,
) @safe
{
	GpuCopyPass copy_pass = GpuCopyPass(command_buffer);
	copy_pass.begin();
	dlg(copy_pass);
	copy_pass.end();
	return command_buffer;
}

CommandBuffer copy(TypeSeq...)(
	CommandBuffer command_buffer,
	TypeSeq sequence_list,
) nothrow @nogc @safe
in (AliasList!(GfxCopyBufferSequence, GfxCopyTextureSequence).contain_all!(TypeSeq))
{
	scope GpuCopyPass copy_pass = GpuCopyPass(command_buffer);
	copy_pass.begin();
	foreach (sequence; filter_by_type!(
			GfxCopyBufferSequence, sequence_list))
	{
		copy_pass.upload(
			sequence.bt_buffer,
			sequence.buffer_list,
		);
	}
	foreach (sequence; filter_by_type!(
			GfxCopyTextureSequence, sequence_list))
	{
		copy_pass.upload(
			sequence.tt_buffer,
			sequence.texture_list,
		);
	}
	copy_pass.end();
	return command_buffer;
}

CommandBuffer render(string debug_label = null, TypeSeq...)(
	CommandBuffer command_buffer,
	scope void delegate(scope RenderPass) dlg,
	TypeSeq info_list,
)
in (ColorTargetInfo.contain_all!TypeSeq)
{
	scope RenderPass render_pass = RenderPass(command_buffer);
	scope GpuColorTargetInfo[] color_info
		= cast(GpuColorTargetInfo[])[
			filter_by_type!(GpuColorTargetInfo, info_list)
	];
	scope GpuDepthStencilTargetInfo[] depth_info
		= (cast(GpuDepthStencilTargetInfo[])[
			filter_by_type!(GpuDepthStencilTargetInfo, info_list)
	]);
	static if (debug_label !is null)
	{
		command_buffer.push(debug_label);
		scope (exit)
		{
			command_buffer.pop();
		}
	}
	if (depth_info.length >= 1)
	{
		render_pass.begin(
			(color_info.length >= 1) ? color_info : null,
			depth_info[0],
		);
	}
	else
	{
		render_pass.begin(
			(color_info.length >= 1) ? color_info : null,
		);
	}
	scope (exit)
	{
		render_pass.end();
	}
	dlg(render_pass);
	return command_buffer;
}

// begin() -> process -> end() with Compute pass.
CommandBuffer compute(string debug_label = null)(
	CommandBuffer command_buffer,
	scope void delegate(scope ComputePass) dlg,
)
{
	scope ComputePass compute_pass = ComputePass(command_buffer);
	static if (debug_label !is null)
	{
		command_buffer.push(debug_label);
		scope (exit)
		{
			command_buffer.pop();
		}
	}
	compute_pass.begin();
	dlg(compute_pass);
	compute_pass.end();
	return command_buffer;
}

CommandBuffer compute(string debug_label = null, TypeSeq...)(
	CommandBuffer command_buffer,
	scope void delegate(scope ComputePass) dlg,
	TypeSeq bindable_list,
) if (ComputeBinding.contain_all!TypeSeq)
{
	import std : map, array;

	scope ComputePass compute_pass = ComputePass(command_buffer);
	static if (debug_label !is null)
	{
		command_buffer.push(debug_label);
		scope (exit)
		{
			command_buffer.pop();
		}
	}

	compute_pass.begin(
		(cast(GpuStorageTextureReadWriteBinding[])[
		filter_by_type!(GpuStorageTextureReadWriteBinding, bindable_list),
	])
		~ (cast(GfxTexture[])[filter_by_type!(GfxTexture, bindable_list)])
			.map!(tex => GpuStorageTextureReadWriteBinding(cast(GpuTexture) tex))
			.array,
		(cast(GpuStorageBufferReadWriteBinding[])[
			filter_by_type!(GpuStorageBufferReadWriteBinding, bindable_list),
	])
		~ (cast(StorageBuffer[])[
			filter_by_type!(StorageBuffer, bindable_list)
	])
		.map!(sb => GpuStorageBufferReadWriteBinding(sb))
		.array
	);
	dlg(compute_pass);
	compute_pass.end();
	return command_buffer;
}

CommandBuffer blit(
	CommandBuffer cb,
	Texture texture_src,
	Texture texture_dest,
) nothrow @safe
{
	cb.push("blit texture");
	scope (exit)
	{
		cb.pop();
	}

	cb.blit(
		GpuBlitInfo(
			GpuBlitRegion(texture_src),
			GpuBlitRegion(texture_dest),
	),
	);

	return cb;
}

alias ColorTargetInfo = AliasList!(
	GpuColorTargetInfo, GpuDepthStencilTargetInfo,
);

alias ComputeBinding = AliasList!(
	GfxComputePipeline,
	GfxTexture,
	GpuStorageTextureReadWriteBinding,
	GpuStorageBufferReadWriteBinding,
	GpuStorageBuffer,
	StorageBuffer,
	GpuTextureSamplerBinding,
);

template to_strw_binding(alias symbol)
{
	static assert(is(typeof(symbol) == GfxTexture));
	alias to_strw_binding = GpuStorageTextureReadWriteBinding(symbol);
}

template to_sbrw_binding(alias symbol)
{
	static assert(is(typeof(symbol) == GpuStorageBuffer));
	alias to_sbrw_binding = GpuStorageBufferReadWriteBinding(symbol);
}
