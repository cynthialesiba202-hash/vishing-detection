from scipy.io.wavfile import read

sample_rate, audio = read("test_recording.wav")

print("Sample rate:", sample_rate)
print("Audio shape:", audio.shape)
print("Audio data type:", audio.dtype)
print("Duration:", len(audio) / sample_rate, "seconds")