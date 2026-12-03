
from database_connection import create_connection


def analyse_phrases():
    connection = create_connection()

    if connection is None:
        return

    cursor = connection.cursor(dictionary=True)

    cursor.execute("""
        SELECT phrase_text, industry_name,
               tactic_name, information_targeted
        FROM vishing_phrase_analysis
    """)

    phrases = cursor.fetchall()

    print("\n--- VISHING PHRASE ANALYSIS ---\n")

    for phrase in phrases:
        text = phrase["phrase_text"].lower()

        indicators = []

        if "otp" in text or "code" in text:
            indicators.append("Verification code")

        if "bank" in text or "banking" in text:
            indicators.append("Banking reference")

        if "confirm" in text or "verify" in text:
            indicators.append("Verification request")

        if "immediately" in text or "fraud" in text:
            indicators.append("Possible urgency")

        print(f"Phrase: {phrase['phrase_text']}")
        print(f"Industry: {phrase['industry_name']}")
        print(f"Indicators: {indicators or ['None detected']}")
        print("-" * 50)

    cursor.close()
    connection.close()


if __name__ == "__main__":
    analyse_phrases()
