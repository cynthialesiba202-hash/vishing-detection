from database_connection import create_connection
from transcribe_audio import transcribe_audio


def save_transcription(audio_file):

    #Transcribe the audio
    print("\nProcessing:", audio_file)

    transcript, info = transcribe_audio(audio_file)

    #Connect to MySQL
    connection = create_connection()

    if connection is None:
        print("Database connection failed.")
        return

    cursor = connection.cursor()

    # Save the transcription
    query = """
        INSERT INTO call_recordings
        (audio_filename, transcript, detected_language, language_probability)
        VALUES (%s, %s, %s, %s)
    """

    values = (
        audio_file,
        transcript,
        info.language,
        info.language_probability
    )

    cursor.execute(query, values)
    connection.commit()

    print("\nTranscription saved successfully!")
    print("Recording:", audio_file)
    print("Transcript:", transcript)

    cursor.close()
    connection.close()


if __name__ == "__main__":
    save_transcription("test_recording.wav")