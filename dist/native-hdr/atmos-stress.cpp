#include <AL/al.h>
#include <AL/alc.h>
#include <windows.h>
#include <cmath>
#include <cstdio>
int main() {
    auto *dev = alcOpenDevice(nullptr);
    if(!dev) return 1;
    auto *ctx = alcCreateContext(dev,nullptr);
    if(!ctx || !alcMakeContextCurrent(ctx)) return 2;
    printf("%s\n",alGetString(AL_RENDERER));
    ALuint buffer{},sources[28]{};
    short samples[4800];
    for(int i=0;i<4800;++i) samples[i]=short(22*std::sin(i*6.283185307*440/48000));
    alGenBuffers(1,&buffer);
    alBufferData(buffer,AL_FORMAT_MONO16,samples,sizeof(samples),48000);
    alGenSources(28,sources);
    for(auto source : sources) {
        alSourcei(source,AL_BUFFER,buffer);
        alSourcei(source,AL_LOOPING,AL_TRUE);
        alSource3f(source,AL_POSITION,0,0,-1);
    }
    alSourcePlayv(28,sources);
    for(int i=0;i<150;++i) {
        float a=i*6.2831853f/150;
        for(int j=0;j<28;++j) {
            float b=a+j*0.22f;
            alSourcef(sources[j],AL_GAIN,0.55f+0.45f*cosf(b*3));
            alSource3f(sources[j],AL_POSITION,sinf(b),sinf(b/2),-cosf(b));
        }
        if(i%5 == 0) alSourceStopv(28,sources);
        if(i%5 == 1) alSourcePlayv(28,sources);
        Sleep(20);
    }
    alSourceStopv(28,sources);
    alDeleteSources(28,sources);
    alDeleteBuffers(1,&buffer);
    auto error=alGetError();
    alcMakeContextCurrent(nullptr);
    alcDestroyContext(ctx);
    alcCloseDevice(dev);
    return error ? 3 : 0;
}
