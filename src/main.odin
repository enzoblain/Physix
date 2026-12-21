package main

import "core:fmt"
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

			if event.type == .MOUSE_BUTTON_DOWN {
				crx, cry := i32(event.button.x), i32(event.button.y)
				gx, gy := get_global_coordinates(window, crx, cry)

				fmt.printfln("gx: %d, gy: %d", gx, gy)
			}
		}
	}

	sdl.DestroyRenderer(renderer)
	sdl.DestroyWindow(window)
	sdl.Quit()
}

get_global_coordinates :: proc(window: ^sdl.Window, x, y: i32) -> (gx, gy: i32) {
	wx, wy: i32 = 0, 0
	sdl.GetWindowPosition(window, &wx, &wy)

	return wx + x, wy + y
}
