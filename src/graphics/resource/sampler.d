module dulse_runtime.graphics.resource.sampler;

import dulse_sdl.graphics.resource.texture;
import dulse_runtime.graphics.resource.texture;

alias Sampler = GpuSampler;

ref GpuSampler set_to(
	return ref GpuSampler sampler, GfxTexture[] texture_list...
) pure nothrow @nogc @safe
in (sampler !is null, "sampler is null")
{
	foreach (ref texture; texture_list)
	{
		texture.set(sampler);
	}
	return sampler;
}
