#pragma once
#include <ahn8.h>
uint16_t ahn8_audio_hz(uint16_t voice,uint16_t hz,uint8_t volume);
uint16_t ahn8_audio_note(uint16_t voice,uint8_t midi_note,uint8_t volume);
uint16_t ahn8_audio_volume(uint16_t voice,uint8_t volume);
uint16_t ahn8_audio_pan(uint16_t voice,uint8_t pan);
uint16_t ahn8_audio_timbre(uint16_t voice,uint8_t ratio,uint8_t index,uint8_t algorithm);
uint16_t ahn8_audio_effect(uint16_t voice,uint8_t effect,uint8_t volume);
void ahn8_audio_master(uint8_t volume);
