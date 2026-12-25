# Open Robot Designs

3D-printable robots and underwater vehicle parts by Drishya Bashyal, a computer science student at the University of Southern Mississippi.

![Two Wheel Bot v1](docs/images/v1-front.png)

| Project | Status | What's here |
|---|---|---|
| [Two Wheel Bot v1](two-wheel-bot/v1) | Design finished, getting ready to print | STL, STEP, editable source, build guide |
| [Two Wheel Bot v2](two-wheel-bot/v2-concept) | Early concept with a known error | Editable source only |
| [Vector ROV](vector-rov) | Concept | Interactive 3D viewer |
| [Battery tray for a 6-inch hull](battery-tray-6in-hull) | Design | STL, STEP, source |
| [Jetson Orin Nano case](jetson-orin-nano-case) | Design | STL, one STEP, source |
| [Rail wire clip](rail-wire-clip) | Foot test-printed, rest is design | STL, STEP, source |

**None of these has been fully built and tested yet, and there is no robot firmware yet.** I'll update this page as the build goes.

## Two Wheel Bot v1

A two-wheel self-balancing robot with legs that squat and rise. One servo per hip drives a linkage in each leg.

- **ESP32:** balance control, two encoder gearmotors, two hip servos and the IMU
- **Raspberry Pi 5:** rear status display and front ultrasonic sensor, linked to the ESP32 by USB
- **Power:** 3S LiPo, with a fuse, low-voltage cutoff and separate 5 V and 6 V supplies
- **Weight:** about 1.6 kg, estimated from the CAD model
- **Printing:** PETG body and legs, TPU tyres, M3 heat-set inserts. Set up for a Flashforge Adventurer 5M.
- **Later:** a small lidar can go on the roof

| Back | Inside |
|---|---|
| ![Back view](docs/images/v1-back.png) | ![Inside view](docs/images/v1-inside.png) |

Start with the [parts list](docs/PARTS.md), then the [build guide](docs/BUILD.md). Measure your own components before printing the big parts, because the motor driver and servo regulator sizes are still guesses.

### Roadmap

- [x] Mechanical design
- [ ] Print and fit-test the parts
- [ ] Assemble and wire
- [ ] ESP32 firmware: motor cutoffs first, then balance control
- [ ] Raspberry Pi software: display, sensor, ROS 2
- [ ] Add a lidar

## Two Wheel Bot v2 (concept)

A spring-legged version meant to hop. It is on hold until v1 works. One of its leg linkages doesn't close properly in CAD yet, so don't print it.

![v2 concept](docs/images/v2-concept.png)

## Vector ROV (concept)

An underwater glider ROV with two swivelling thrusters, meant to steer like a normal ROV but glide to save battery. The figures in the viewer are design estimates.

![Vector ROV](docs/images/vector-rov.png)

To open the viewer, run `python3 -m http.server` in `vector-rov` and go to `http://localhost:8000`. It needs an internet connection to load three.js.

## Underwater vehicle parts

| Battery tray | Jetson case | Wire clip |
|---|---|---|
| ![Battery tray](docs/images/battery-tray.png) | ![Jetson case](docs/images/jetson-case.png) | ![Wire clip](docs/images/wire-clip.png) |

- **Battery tray:** bolts to the end flange of a 6-inch enclosure (150 mm inside) and holds a round battery with two straps, plus a holder for a voltage alarm. The size is adjustable in the source.
- **Jetson Orin Nano case:** a slim vented cover and tray, with brackets for a ZED Mini camera.
- **Rail wire clip:** locks into a 15 mm slotted rail with a quarter turn. Comes in one, two and three wire sizes.

## Files

- `stl/`: one printable copy of each part, laid flat for the bed
- `step/`: the same parts for Fusion 360 and other CAD programs. Three Jetson case parts are STL only.
- `source/`: the parametric CAD text (Partdown). Models of bought components, such as the Raspberry Pi and motors, are left out because they aren't mine to share. Some full assemblies won't rebuild without them.

## Safety

The robot's legs can pinch, and lithium batteries can catch fire if damaged, shorted or charged badly. Have someone qualified check the design before you build or use it. An underwater enclosure needs its own leak test.

## How it was made

I designed these with help from Claude, Anthropic's AI assistant, including its CAD tool.

## Contributing

Fit problems, print results and fixes are very welcome. Please open an issue.

## License

[MIT](LICENSE)
