module dulse_runtime.graphics.resource.buffer;

import dulse_core.graphics.resource.geometry;
import dulse_core.graphics.resource.mesh;
import dulse_sdl.graphics.resource.buffer;
import dulse_sdl.video.surface;

alias VertexBuffer = GpuVertexBuffer;
alias IndexBuffer = GpuIndexBuffer;
alias StorageBuffer = GpuStorageBuffer;

GpuBufferTransferBuffer prepare(G : GfxGeometry!(V, I), V, I)(
	GpuBufferTransferBuffer buffer,
	G geometry, bool cycle = false,
) @safe
{
	buffer
		.create_by_size(cast(uint) geometry.size)
		.map(cycle)
		.set(geometry.vertices, geometry.offset_vertex)
		.set(geometry.indices, geometry.offset_index)
		.unmap();
	return buffer;
}

GpuBufferTransferBuffer prepare(M : GfxMesh!(V, I), V, I)(
	GpuBufferTransferBuffer buffer,
	M mesh, bool cycle = false,
) @safe
{
	buffer
		.create_by_size(cast(uint) mesh.size)
		.map(cycle)
		.set(mesh.vertices!M(), mesh.offset_vertex)
		.set(mesh.indices!M(), mesh.offset_index)
		.unmap();
	return buffer;
}

GpuBufferTransferBuffer prepare(M : GfxMesh!(V, I), V, I)(
	GpuBufferTransferBuffer buffer,
	M mesh, bool cycle = false,
) @safe
{
	buffer
		.create_by_size(cast(uint) mesh.size)
		.map(cycle)
		.set(mesh.vertices!M(), mesh.offset_vertex)
		.set(mesh.indices!M(), mesh.offset_index)
		.unmap();
	return buffer;
}

GpuTextureTransferBuffer prepare(
	GpuTextureTransferBuffer buffer, Surface surface,
) @safe
{
	buffer
		.create(surface.size)
		.map()
		.set(surface)
		.unmap();
	return buffer;
}
