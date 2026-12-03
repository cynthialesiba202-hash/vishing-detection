from record_audio import record_audio
from save_transcription import save_transcription


def main():

    print("\n================================")
    print("       VISHING DETECTION")
    print("================================")

    # Step 1: Record audio
    print("\nStarting audio recording...")

    audio_file = record_audio()

    if audio_file is None:
        print("Recording failed.")
        return

    # Step 2: Transcribe and save
    print("\nProcessing recorded audio...")

    save_transcription(audio_file)

    print("\nProcessing complete!")


if __name__ == "__main__":
    main()