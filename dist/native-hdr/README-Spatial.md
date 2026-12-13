# dhewm3 Native HDR + Spatial Audio | Windows x64 preview 1

Extract the entire dhewm3-spatial folder into the original Doom 3 directory.
Keep it beside base, so the launcher can find ../base/pak000.pk4. Run Play.cmd.
Use Play-RoE.cmd for Resurrection of Evil with the expansion installed.
No game assets are included. BFG Edition data is incompatible.
Use single-player. See README-dhewm3.md for the multiplayer security warning.

Enable Windows HDR and choose your spatial sound format on the intended Windows
output before starting. Dolby Atmos for Headphones and Dolby Atmos for Home
Theater require their respective Windows setup. The renderer also works with
Windows Spatial Sound. It includes no Dolby software or licenses. Restart the
game after switching endpoints. See README-HDR.md for display controls.

The launcher uses the existing Documents/My Games/dhewm3 profile and saves.
It enables EFX and disables OpenAL headphone processing to avoid double
virtualization. Back up your profile before changing versions. The program
folder is portable. Delete it to uninstall. Steam launch settings stay intact.

## Mix and troubleshooting

The modified OpenAL Soft renderer requests a 48 kHz 7.1.4 bed and up to 32
objects, subject to Windows availability. A 120 ms peak release and a modest
onset and elevation preference stabilize assignments. Distant and wide
emitters retain more of the speaker mix. Reverb, stereo content and overflow
voices stay in the bed. Master gain is reduced by 3 dB. The game supplies the
positions. There is no automatic dialogue identification or synthetic height.

Exit other games first. Run Diagnose.cmd, reproduce the issue, then quit normally.
Open %TEMP%\dhewm3-spatial.log and look for "Spatial object summary".
Peak objects shows the maximum number assigned at once. No-slot requests count
attempts without an object. Failed updates indicate API errors. Repaired tails
count missing endings smoothed to silence. Boundary steps count changes above
0.35 between adjacent object blocks. Full-scale blocks contain at least one
object sample at or above 1.0 magnitude. These are clues, not proof of a click.
The counters cannot detect downstream HDMI or headphone glitches.
To compare the same scene with only the bed, change dynamic-objects to false
in alsoft.ini and restart. Restore true afterwards. For standard WASAPI output
rename alsoft.ini and restart. Check Windows spatial sound if objects stay at zero.

## Source and credits

Based on dhewm3 and OpenAL Soft 1.25.2 with a custom Windows spatial patch.
Matching source is supplied in the companion source archive. Build instructions
are in dhewm3/dist/native-hdr/BUILD.md. See Licenses for redistribution terms.
PsychoV35 by ShortFuse and Musa. Independent community preview.
