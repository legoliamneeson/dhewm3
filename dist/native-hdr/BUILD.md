# Building the Windows x64 preview

Use VS 2022 x64 Native Tools, CMake, LLVM clang-cl, Ninja, Git and PowerShell.
The engine uses MSVC. OpenAL uses clang-cl with C++ modules disabled. In a fresh
parent directory with this checkout at dhewm3, use the following commands.

```powershell
git clone https://github.com/dhewm/dhewm3-libs.git
git -C dhewm3-libs checkout 57c565984c41356e8b1c4d31f182e763b6ea210a
git clone https://github.com/kcat/openal-soft.git
git -C openal-soft checkout 95095b698085511701c9d77b0f2f4df49b2597a8
git -C openal-soft apply --ignore-space-change ../dhewm3/dist/native-hdr/openal-spatial.patch
```

The companion source archive already includes patched openal-soft. Skip the
three OpenAL Git commands when using that archive.

```powershell
$libs = (Resolve-Path dhewm3-libs/x86_64-w64-mingw32).Path
cmake -S dhewm3/neo -B engine -G "Visual Studio 17 2022" -A x64 "-DDHEWM3LIBS=$libs"
cmake --build engine --config RelWithDebInfo --target dhewm3 base d3xp
cmake -S openal-soft -B audio -G Ninja -DCMAKE_BUILD_TYPE=Release -DALSOFT_ENABLE_MODULES=OFF -DALSOFT_EXAMPLES=OFF -DALSOFT_UTILS=OFF -DALSOFT_TESTS=OFF -DALSOFT_REQUIRE_WASAPI=ON -DCMAKE_CXX_COMPILER=clang-cl -DCMAKE_C_COMPILER=clang-cl -DCMAKE_CXX_FLAGS=--target=x86_64-pc-windows-msvc -DCMAKE_C_FLAGS=--target=x86_64-pc-windows-msvc
cmake --build audio --target OpenAL
./dhewm3/dist/native-hdr/Package.ps1 -Engine engine/RelWithDebInfo -Audio audio -OpenAL openal-soft -Libraries $libs -Destination release
```

Release the matching engine and patched audio source alongside the binary.
The runtime requires Windows x64 and the Visual C++ x64 runtime.

## Test

From the same prompt compile the synthetic test with
`cl /EHsc /Iopenal-soft/include dhewm3/dist/native-hdr/atmos-stress.cpp audio/OpenAL32.lib /Fe:audio/stress.exe`.
Copy alsoft.ini beside stress.exe, set ALSOFT_LOGLEVEL to 3 and ALSOFT_LOGFILE
to an absolute writable path. Run audio/stress.exe with Windows spatial sound
enabled. Expect exit code zero and check for a nonzero peak object count.
Repeat with dynamic-objects disabled and expect a zero count. The test plays
28 moving mono tones through repeated starts and stops. Verify the game with
Diagnose.cmd in a level that includes positional audio.
