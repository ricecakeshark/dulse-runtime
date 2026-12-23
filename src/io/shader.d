module dulse_runtime.io.shader;

import dulse_core.graphics.desc;
import dulse_core.io;
import dulse_glslang;
import dulse_glslang.main;
import std.path : baseName, buildPath, extension, setExtension, stripExtension;
import std.stdio : writefln;
import std.datetime;
import std.zip;
import core.internal.gc.impl.conservative.gc;

string src_dir = "src/glsl/";
string dest_dir = "build/spirv/";

void compile_shader()
{
	auto archive = new Archive("shader.zip");

	scope (success)
	{
		archive.build();
		writefln("Builded");
		destroy(archive);
	}

	foreach (am; archive.files(src_dir, ".glsl"))
	{
		import std.stdio;

		string dest_path = buildPath(
			dest_dir, am.name.baseName.setExtension("spv")
		);

		if (
			archive.contain(dest_path)
			&& am.time < archive[dest_path].time
			)
		{
			writefln("skipped : '%s' -> '%s'", am.name, dest_path);
			continue;
		}

		writefln("read : '%s' : %s", am.name, am.expandedSize);
		ubyte[] spirv_code
			= compile_glslang(
				archive.read_text(am.name),
				path_to_stage(am.name)
			);

		ArchiveMember write_member;
		write_member = new ArchiveMember();
		write_member.name = dest_path;
		write_member.expandedData = spirv_code;
		write_member.time(Clock.currTime);
		archive.add(write_member);
		writefln("added : '%s' -> '%s'", am.name, dest_path);
	}

	return;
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
