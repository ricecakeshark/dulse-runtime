module dulse_runtime.io.shader_library;

import dulse_core.io.archive;
import dulse_core.graphics.desc;
import dulse_sdl.graphics.desc;
import dulse_sdl.graphics.resource.shader;
import dulse_glslang;
import std.datetime : Clock;
import std.path : baseName, buildPath, extension, setExtension, stripExtension;
import std.stdio : writefln;
import std.zip : ArchiveMember;

class ShaderLibrary
{
	Archive _archive;
	string src_dir = "src/glsl/";
	string dest_dir = "build/spirv/";

	this() @safe
	{
		this._archive = new Archive("shader.zip");
		return;
	}

	typeof(this) compile()
	{
		scope (success)
		{
			this._archive.build();
			writefln("Builded");
		}

		foreach (am; this._archive.files(src_dir, ".glsl"))
		{
			string dest_path = buildPath(
				dest_dir, am.name.baseName.setExtension("spv")
			);

			if (
				this._archive.contain(dest_path)
				&& am.time < this._archive[dest_path].time
				)
			{
				writefln("skipped : '%s' -> '%s'", am.name, dest_path);
				continue;
			}

			ubyte[] spirv_code
				= compile_glslang(
					this._archive.read_text(am.name),
					path_to_stage(am.name)
				);

			ArchiveMember write_member;
			write_member = new ArchiveMember();
			write_member.name = dest_path;
			write_member.expandedData = spirv_code;
			write_member.time(Clock.currTime);
			this._archive.add(write_member);
			writefln("compiled : '%s' -> '%s'", am.name, dest_path);
		}
		return this;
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

ShaderStage path_to_stage(string path)
{
	switch (path.stripExtension.extension)
	{
	case ".vert":
		return ShaderStage.vertex;
	case ".frag":
		return ShaderStage.fragment;
	case ".comp":
		return ShaderStage.compute;
	default:
		assert(false);
	}
}
