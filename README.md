# Voice-Based Vishing Detection System

## Overview

This project is a Python-based cybersecurity project that explores the detection of voice phishing (vishing) attempts through audio recording, speech-to-text transcription, and analysis of suspicious language patterns i collected.

This is just a prototype, and it combines audio processing, a MySQL research database, and rule-based detection techniques to identify potential social-engineering indicators in spoken conversations.

## Features

- Records audio through a microphone.
- Transcribes speech using Faster-Whisper.
- Detects the spoken language.
- Stores transcripts and recording metadata in MySQL.
- Compares transcripts against a curated database of researched vishing phrases.
- Identifies preliminary indicators such as OTP requests, sensitive banking information requests, urgency, and suspicious approval requests.

## Technologies used

- Python
- MySQL
- Faster-Whisper (Tiny)
- SoundDevice
- SciPy
- MySQL Connector/Python
- python-dotenv

## Project Structure

```text
vishing_detection/
├── database/
│   ├── schema.sql
│   └── sample_data.sql
├── src/
│   ├── audio_inspection.py
│   ├── database_connection.py
│   ├── detection_engine.py
│   ├── main.py
│   ├── phrase_analysis.py
│   ├── record_audio.py
│   ├── save_transcription.py
│   ├── transcribe_audio.py
│   └── transcript_retrieval.py
├── .env.example
├── .gitignore
└── requirements.txt
```

## Setup

### 1. Clone the repository

```bash
git clone https://github.com/cynthialesiba202-hash/vishing-detection
cd vishing_detection
```

### 2. Create a Python environment

```bash
python3 -m venv .venv
source .venv/bin/activate
```

### 3. Install dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure MySQL

Create the database:

```sql
CREATE DATABASE vishing_detection_db;
```

Import the database structure and sample research data:

```bash
mysql -u root -p vishing_detection_db < database/schema.sql
mysql -u root -p vishing_detection_db < database/sample_data.sql
```

### 5. Configure environment variables

Create your own `.env` file using `.env.example` as a template.

Update it with your local MySQL connection details:

```env
DB_HOST=localhost
DB_USER=your_mysql_username
DB_PASSWORD=your_actual_mysql_password
DB_NAME=vishing_detection_db
```

!!!!Never commit your actual `.env` file.

## Running the project

Start the audio recording and transcription pipeline:

```bash
python3 src/main.py
```

Analyse the latest stored transcript:

```bash
python3 src/detection_engine.py
```

The first transcription run may download the Whisper Tiny model.

## Current Limitations

This is an experimental prototype, not a production fraud-detection system.

- The research phrase dataset is small and requires further verification and expansion.
- Phrase matching currently uses token overlap rather than a trained machine-learning model.
- Rule-based indicators may produce false positives or miss suspicious conversations.
- Audio quality and transcription errors can affect detection results.
- The system does not currently establish whether a call is genuinely fraudulent.

## Future Development

- Expand and validate the vishing research dataset.
- Improve contextual and linguistic analysis.
- Evaluate detection accuracy using legitimate and suspicious call examples.
- Explore machine-learning approaches for voice-based social-engineering detection.
- Improve audio processing and support for different languages.

## Privacy and Security

Audio recordings and transcripts may contain sensitive personal information. They are stored locally during development and are excluded from this repository.

Database credentials are stored in `.env`, which is excluded through `.gitignore`.

The shared SQL files contain only the research database structure and curated sample data.

## Disclaimer

This project is intended for my upskilling and cybersecurity research purposes. Its results should not be treated as proof that a conversation is fraudulent or legitimate, again lol it is just a prototype.