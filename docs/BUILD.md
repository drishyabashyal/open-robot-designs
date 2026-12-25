# Build guide: Two Wheel Bot v1

> This design has not been printed or assembled yet. Expect fixes. Read the whole guide first, especially the battery and first power-up steps.

## Before you print

### Print in this order

- The print steps below are already in order.
- Rocker links first, as a fit test. The hood, deck, hatch and tub come last, once you've measured your parts.

### Set up the Adventurer 5M

- Fit the 0.4 mm nozzle for everything but the badge. The 0.25 mm one also works, but takes far longer.
- Pick the Adventurer 5M in your slicer before you open the files.
- PETG can stick too well: wipe on a thin layer of glue stick.

### Choose the print colors

- The printer has one nozzle, so print one color at a time.

### Measure before you print some parts

- Battery, at most 75 x 35 x 27 mm: before the tub and hatch. Set its size in the battery part.
- Power switch, for a 20.3 mm hole: before the tub.
- Low-voltage cutoff, at most 45 x 22 mm: before the tub.
- Servo, ear holes 49.6 x 10 mm apart and nothing wrapped round its case: before the tub.
- Motor driver's hole spacing and the servo regulator's width: before the deck. Set both in the deck.
- Display's holes, 62.2 x 35.5 mm apart: before the hood.
- Servo horn, 14.8 mm hub and 28 mm long: before the thighs.

### Work out the motor's stall current

- Measure the winding resistance with a meter, and divide 12.6 V by it.
- Above about 1.2 A, a TB6612 can overheat in a stall. Use a bigger driver, or one with current limiting.

## Tools

- 2, 2.5, 3 and 4 mm hex keys
- Small screwdrivers for M2 and M2.5
- 7 mm and 5.5 mm wrenches
- Soldering iron
- Wire cutters and strippers
- Multimeter
- A box to hold the wheels off the bench

## Print the parts, in this order

1. **Print the rocker links first.** Flat, no supports. They're also your fit test: a bearing should push in with firm thumb pressure. If it won't, or it drops out, adjust the slicer's hole compensation before printing the rest.
2. **Print the bearing spacers.** Eight are 1 mm high, two are 2 mm. Print a few spares.
3. **Print the servo clamp bars.** Flat, no supports.
4. **Melt the inserts into the bars.** M3, two in each bar.
5. **Print the display clamps.** Flat, no supports.
6. **Melt the inserts into the clamps.** M3, one in each.
7. **Print the shanks.** Outer face down, no supports. Try a gearbox in the collar before going on.
8. **Melt an insert into each shank.** M3, in the small hole beside the knee, from the outer face.
9. **Print the wheels.** Inner face down, no supports. The hex should slide in without play.
10. **Print the tyres.** Dry the spool first, and feed it straight in with little drag. Print slowly, at about 30 mm/s, no supports.
11. **Print the hip caps.** Outer face down with the posts up, no supports. Let the posts cool between layers if they look melted.
12. **Melt the inserts into the hip caps.** M3, in the ends of the two posts.
13. **Print the visor.** Front face down, no supports. The two eye rings print into the bed side.
14. **Print the Raspberry Pi tray.** Flat, no supports.
15. **Print the top cover.** Flat side down, no supports. It closes the roof until you have a lidar.
16. **Print the badge with the 0.25 mm nozzle.** Flat, 0.1 mm layers. Pause at 1.6 mm and swap to orange, so the sweep and the name stand out.
17. **Print the thighs.** Flat, with supports in the horn pocket and under the thin guard fin. Check your servo horn's size first. Clear the pocket fully: the horn must sit all the way in.
18. **Melt the inserts into the thighs.** M3: one at the hip and one at the knee, from the inner face, the side with the horn pocket.
19. **Print the hood.** Roof down, with supports. Measure your display first. The outside of the roof then gets the bed's finish.
20. **Melt the inserts into the hood.** M3: one in each of the four tabs, four in the roof.
21. **Print the electronics deck.** Flat, no supports. Measure your motor driver and servo regulator first.
22. **Melt the inserts into the deck.** M3, one in each hollow post: four for the converter, two for the ESP32, two for the IMU, four for the motor driver.
23. **Print the battery hatch.** Flat, no supports. Measure your battery first.
24. **Print the body tub.** Belly down, with supports. Measure your battery, switch, cutoff and servos first. Clear the supports from the servo openings and the visor recess, so those parts sit flat.
25. **Melt the inserts into the body tub.** About 240 C, straight in, flush with the plastic. All are M3. One in each side boss, two behind the visor, four in the ledges, four in the belly.

## Assemble

### 1. Center both servos

- Before anything is bolted on, power each servo from the 6 V regulator.
- Send 1500 us from the ESP32, then unplug.
- Don't turn the shafts by hand after this.

### 2. Tie down the fuse and cutoff

- They sit under the servos, so they go in first. Leave their leads long.
- A cable tie through the slots holds each one.
- Later you reach the fuse through the battery hatch.

### 3. Bolt in the hip servos

- Drop each in from above and push its shaft out through the side.
- Put a clamp bar behind each pair of ears.
- Four M3 x 12 screws from outside, into the bars.

### 4. Fit the aluminium horns

- Point each arm down and back, along the thigh.
- Use the nearest spline tooth, and the center screw that came with the servo.

### 5. Press in the leg bearings

- Two in each end of a rocker link, two in each shank, one in each hip cap from the inside.
- The 2 mm spacer goes between the pair in the shank.
- If one is loose, use a drop of bearing retainer on the outer ring only.

### 6. Bolt the motors into the shanks

- Slide the gearbox into the collar from the inside.
- Two M3 x 5 screws only. Longer ones can jam the gears.

### 7. Join each shank to its thigh

- On the bench. One M3 x 20 screw at each knee, with a 1 mm spacer under its head.
- Tighten until the play is gone and the knee still swings freely.

### 8. Add the rocker links

- Slide each link in from the inside, behind the thigh's thin guard fin.
- One M3 x 20 screw, with a 1 mm spacer under its head. It must swing freely, clear of the fin.

### 9. Hang the legs on the servos

- Slip a 1 mm spacer between each rocker's free end and the body's side boss.
- The horn drops into the thigh's pocket.
- One M3 screw through the thigh into the horn, with thread locker.

### 10. Fit the hip caps

- Two M3 x 12 screws from inside the body, with the short end of the key.

### 11. Bolt the hips and rocker links

- M3 x 12 at the hip, with a 1 mm spacer under its head.
- M3 x 30 through the rocker.
- Thread locker on both. The leg should still move smoothly.

### 12. Fit the ultrasonic sensor and visor

- Four M2 screws hold the sensor behind the visor.
- Then two M3 x 8 screws hold the visor on the body.

### 13. Fit the power switch

- It snaps in from behind.

### 14. Load the electronics deck

- Tie the servo regulator flat under the deck, with thin foam tape between.
- M3 x 8 screws for the converter, ESP32, motor driver and IMU.
- The ESP32 has screws at its USB end only.
- Keep the IMU tight and square: any wobble upsets the balance.
- Standoffs screw on from under the deck.

### 15. Wire the power, with no battery

- Battery plug, 10 A fuse, low-voltage cutoff, switch, then three branches:
- motor driver, 5 V converter for the Pi, and 6 V regulator for the servos, never above 6.8 V.
- Cover every joint with heat-shrink, and join all the grounds.
- Check each output with a meter before connecting anything.

### 16. Drop the deck in

- Lead the motor and encoder wires up through the belly slots first, with slack for the legs to move.
- Sleeve them at the slots, and tie them so the legs can't tug the joints.
- Four M3 x 8 screws.

### 17. Wire the signals

- ESP32: motor driver, both encoders, both servo signals and the IMU.
- Raspberry Pi: display and ultrasonic sensor. USB cable between Pi and ESP32.
- The sensor's echo pin needs the 1k and 2k divider.
- Write each pin in the wiring log as you go.

### 18. Mount the Raspberry Pi

- Four M2.5 screws into the tray, then four M3 x 8 into the standoffs.

### 19. Fit the display in the hood

- From inside, behind its window.
- Four M3 x 10 screws from outside, into the four clamps.

### 20. Close the roof

- Four M3 x 10 screws hold the top cover.
- If you add a lidar later, get one marked Class 1, the eye-safe class. Its adapter uses the same screws.

### 21. Close the hood

- Plug in the display, and lower the hood without pinching a wire.
- Two M3 x 8 screws each side.
- Glue the badge into its seat with two small drops.

### 22. Fit the wheels

- Slide the hex onto the motor shaft, with its set screw on the flat.
- Stretch the tyre over the wheel, push the wheel on, and add the M4 end screw with thread locker.

### 23. Fit the battery and hatch

- Loop the strap through the hatch's two slots and over the pack, and pull it tight. Don't run the robot without it.
- Check the switch is off and the pack is at least 11.1 V.
- Plug in the voltage alarm, set to 3.5 V a cell. Four M3 x 8 screws.
- After every run, unplug the pack and alarm, and take the pack out.
- Never charge it in the robot or unattended. Stop using a dented or puffy pack.

### 24. Load the motor cutoffs first

- Before the motors get power, the ESP32 code should turn them off:
- beyond about 40 degrees of lean;
- after 0.5 s of drive with no encoder movement;
- or if the control loop or IMU stops.
- Keep them off until you re-arm by hand. Limit the servos' range, and move the legs slowly.

### 25. First power-up, wheels off the bench

- Rest the body on a box. Switch off before you touch the legs, since they can pinch.
- Keep children and pets away while it's on.
- Switch off at once if anything smells or gets hot.
- Test one motor, then one servo slowly within 10 degrees either way.
- Tune the balance with the legs held at one height.
