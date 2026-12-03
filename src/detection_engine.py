from transcript_retrieval import get_latest_transcript
from database_connection import create_connection
import re


def get_vishing_phrases():
    
    connection = create_connection()

    if connection is None:
        return []

    cursor = connection.cursor(dictionary=True)

    query = """
        SELECT phrase_text, tactic_name,
               information_targeted, action_requested
        FROM vishing_phrase_analysis
    """

    cursor.execute(query)
    phrases = cursor.fetchall()

    cursor.close()
    connection.close()

    print(f"\nLoaded {len(phrases)} researched phrases from MySQL.")

    return phrases
def match_researched_phrases(transcript):
    
    researched_phrases = get_vishing_phrases()

    stopwords = {
        "the", "a", "an", "is", "are", "was",
        "were", "has", "have", "had", "on",
        "to", "of", "your", "you", "me", "we",
        "can", "please", "there", "been", "my"
    }

    transcript_words = set(
        re.findall(r"\b[a-z0-9]+\b", transcript.lower())
    )

    matches = []

    for item in researched_phrases:

        phrase_words = set(
            re.findall(
                r"\b[a-z0-9]+\b",
                item["phrase_text"].lower()
            )
        )

        important_words = phrase_words - stopwords

        if not important_words:
            continue

        common_words = important_words.intersection(
            transcript_words
        )

        similarity = len(common_words) / len(important_words)

        if similarity >= 0.60:
            item["similarity"] = round(similarity * 100, 1)
            matches.append(item)

    print("\n--- RESEARCHED PHRASE MATCHES ---")

    if matches:
        for match in matches:
            print("\nMatched phrase:", match["phrase_text"])
            print("Similarity:", match["similarity"], "%")
            print("Tactic:", match["tactic_name"])
            print("Information targeted:", match["information_targeted"])
            print("Action requested:", match["action_requested"])
    else:
        print("No researched phrases matched.")

    return matches
def analyse_transcript(transcript):

    if not transcript:
        print("No transcript available for analysis.")
        return

    text = transcript.lower()
    database_matches = match_researched_phrases(transcript)

    indicators = {
        "OTP or verification code request": [
            "otp", "one-time pin", "verification code",
            "read back the code"
        ],
        "Sensitive banking information request": [
            "cvv", "banking details", "bank account",
            "password", "pin"
        ],
        "Urgency or pressure": [
            "immediately", "urgent", "right now",
            "account will be blocked"
        ],
        "Suspicious approval request": [
            "approve the request", "activation request",
            "tap accept", "approve the transaction"
        ]
    }

    detected = []

    for category, phrases in indicators.items():
        for phrase in phrases:
            if phrase in text:
                detected.append(category)
                break

    print("\n--- VISHING ANALYSIS ---")

    if detected:
        for indicator in detected:
            print("Potential indicator:", indicator)
    else:
        print("No known indicators detected.")

    print("\nTotal indicators:", len(detected))
    print("Database phrase matches:", len(database_matches))


def main():

    latest_call = get_latest_transcript()

    if latest_call:
        analyse_transcript(latest_call["transcript"])


if __name__ == "__main__":
    main()