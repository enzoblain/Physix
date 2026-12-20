package main

import sdl "vendor:sdl3"

main :: proc() {
	if !sdl.Init({.VIDEO}) {
		panic("Failed to init sdl")
	}
	defer sdl.Quit()

	window := sdl.CreateWindow("Physix", 800, 500, {.INPUT_FOCUS})
	if window == nil {
		panic("Failed to create window")
	}

	renderer := sdl.CreateRenderer(window, nil)
	if renderer == nil {
		panic("Failed to create the renderer")
	}

	sdl.SetRenderVSync(renderer, 1)

	event: sdl.Event

	main: for {
		for sdl.PollEvent(&event) {
			if event.type == .QUIT {
				break main
			}
		}
	}

	sdl.DestroyRenderer(renderer)
	sdl.DestroyWindow(window)
	sdl.Quit()
}
