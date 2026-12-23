module dulse_runtime.io.shader_library;

import dulse_core.io.archive;
import dulse_sdl.graphics.desc;
import dulse_sdl.graphics.resource.shader;
import std.path;

class ShaderLibrary
{
	Archive _archive;

	this() @safe
	{
		this._archive = new Archive("shader.zip");
		return;
	}

	ShaderFile load(string filename)
	{
		import std.algorithm : predSwitch;

		return ShaderFile(
			this._archive.read(buildPath("build/spirv/", filename)),
			filename.extension.predSwitch(
				".spv", GpuShaderFormat.spirv,
				GpuShaderFormat.invalid,
		),
		filename.stripExtension.extension.predSwitch(
			".vert", GpuShaderStage.vertex,
			".frag", GpuShaderStage.fragment,
			GpuShaderStage.init,
		)
		);
	}
}
