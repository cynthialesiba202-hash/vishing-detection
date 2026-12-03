from database_connection import create_connection


def get_latest_transcript():

    connection = create_connection()

    if connection is None:
        print("Database connection failed.")
        return None

    cursor = connection.cursor(dictionary=True)

    query = """
        SELECT recording_id, audio_filename, transcript
        FROM call_recordings
        ORDER BY recording_id DESC
        LIMIT 1
    """

    cursor.execute(query)

    result = cursor.fetchone()

    cursor.close()
    connection.close()

    if result is None:
        print("No transcripts found.")
        return None

    print("\n--- LATEST CALL ---")
    print("Recording ID:", result["recording_id"])
    print("Audio file:", result["audio_filename"])
    print("Transcript:", result["transcript"])

    return result


if __name__ == "__main__":
    get_latest_transcript()