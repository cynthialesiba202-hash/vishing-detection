from faster_whisper import WhisperModel

def transcribe_audio(audio_file):

    print("Loading Whisper Tiny model...")

    model = WhisperModel(
        "tiny",
        device="cpu",
        compute_type="int8"
    )

    print("Transcribing audio...")

    segments, info = model.transcribe(
        audio_file,
        beam_size=5
    )

    transcript = " ".join(
        segment.text.strip()
        for segment in segments
    )

    return transcript, info


if __name__ == "__main__":

    transcript, info = transcribe_audio("test_recording.wav")

    print("\n--- TRANSCRIPTION ---")
    print(transcript)

    print("\nLanguage detected:", info.language)
    print("Language probability:", info.language_probability)