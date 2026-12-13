module dulse_runtime.graphics.vertex_input_state;

import dulse_sdl;

GpuGraphicsPipelineCreateInfo vertex_input_state(TypeList...)()
pure nothrow @nogc @safe
{
	GpuVertexInputState vertex_input_state;
	vertex_input_state = GpuVertexInputState(
		[
		vertex_buffer_description!(TypeList)()
	],
		vertex_attributes!(TypeList)(0),
	);
	return vertex_input_state.dup;
}

GpuVertexBufferDescription vertex_buffer_description(TypeList...)()
pure nothrow @nogc @safe
{
	scope uint size;
	foreach (Type; TypeList)
	{
		size += Type.sizeof;
	}
	return GpuVertexBufferDescription(
		0,
		size,
		GpuVertexInputRate.vertex,
		0
	);
}

GpuVertexAttribute[] vertex_attributes(TypeList...)(
	uint buffer_slot,
) pure nothrow @safe
{
	scope GpuVertexAttribute[] attribute_list;
	scope uint offset;
	foreach (count, Type; TypeList)
	{
		attribute_list ~= vertex_attribute!(Type)(buffer_slot, count, offset);
		offset += Type.sizeof;
	}
	return attribute_list.dup;
}

GpuVertexAttribute vertex_attribute(Type : float[N], size_t N)(
	in uint buffer_slot,
	in uint location,
	in uint offset,
) pure nothrow @nogc @safe
{
	static if (N == 2)
	{
		return GpuVertexAttribute(
			location, buffer_slot, GpuVertexElementFormat.float2, offset,
		);
	}
	else static if (N == 3)
	{
		return GpuVertexAttribute(
			location, buffer_slot, GpuVertexElementFormat.float3, offset,
		);
	}
	else static if (N == 4)
	{
		return GpuVertexAttribute(
			location, buffer_slot, GpuVertexElementFormat.float4, offset,
		);
	}
}
