module dulse_runtime.text.render_text;

import dulse_core.graphics;
import dulse_sdl.graphics.command;
import dulse_sdl.graphics.desc;
import dulse_sdl.graphics.resource.texture;

ref GpuRenderPass render_text(G)(
	ref GpuRenderPass pass,
	in G[] geometry_list,
	GpuRefTexture[] texture_list,
	GpuSampler sampler,
) nothrow @nogc @safe
{
	scope uint vertex_offset;
	scope uint index_offset;
	foreach (count; 0 .. geometry_list.length)
	{
		pass
			.bind([
				GpuTextureSamplerBinding(texture_list[count].handle, sampler.handle)
		])
			.draw_indexed(ParamIndexedPrimitive(
					cast(uint) geometry_list[count].count_index,
					1u, index_offset, vertex_offset, 0u
			));
		vertex_offset += geometry_list[count].count_vertex;
		index_offset += geometry_list[count].count_index;
	}
	return pass;
}
