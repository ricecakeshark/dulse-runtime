module dulse_runtime.input.manager.text;

import dulse_core.input.event.event;
import dulse_core.input.state.text;
import dulse_sdl.input.text;
import dulse_sdl.video.window;

final class TextManager
{
	InputTextState state;
	Window window;

	this()
	{
		return;
	}

	invariant
	{
		assert(this !is null);
	}

	typeof(this) initialize()
	{
		//this.start();
		return this;
	}

	typeof(this) finalize()
	{
		return this;
	}

	typeof(this) process()
	{
		return this;
	}

	typeof(this) update()
	{
		return this;
	}

	typeof(this) apply(in Event[] event_list...) pure nothrow @safe
	{
		this.state.apply(event_list);
		return this;
	}

	typeof(this) start() @safe
	{
		start_text_input(this.window);
		return this;
	}

	typeof(this) stop() @safe
	{
		stop_text_input(this.window);
		return this;
	}
}
