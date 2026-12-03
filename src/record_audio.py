import sounddevice as sd
from scipy.io.wavfile import write
from datetime import datetime


def record_audio():

    # Recording settings
    duration = 10
    sample_rate = 44100
    device = 0

    print("Recording will start in 3 seconds...")
    sd.sleep(3000)

    print("Recording... Speak now!")

    audio = sd.rec(
        int(duration * sample_rate),
        samplerate=sample_rate,
        channels=1,
        dtype="int16",
        device=device
    )

    sd.wait()

    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"recording_{timestamp}.wav"

    write(filename, sample_rate, audio)

    print(f"Recording saved as {filename}")

    return filename


if __name__ == "__main__":
    record_audio()