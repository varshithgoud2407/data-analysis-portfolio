import pandas as pd
from textblob import TextBlob
import re

try:
    df = pd.read_csv('../project-2-nlp/data/migration_tweets.csv')
except Exception:
    try:
        df = pd.read_csv('data/migration_tweets.csv')
    except Exception as e:
        print('Could not find data/migration_tweets.csv in project. Create the file or update the path.')
        raise


def clean_text(text):
    if not isinstance(text, str):
        return ''
    text = re.sub(r'http\S+','', text)
    text = re.sub(r'@\w+','', text)
    text = re.sub(r'#','', text)
    text = re.sub(r'[^\w\s]','', text)
    text = text.lower().strip()
    return text

print('Loaded rows:', len(df))

if 'text' not in df.columns:
    print('No `text` column found in CSV. Available columns:', df.columns.tolist())
else:
    df['clean_text'] = df['text'].apply(clean_text)
    df['sentiment'] = df['clean_text'].apply(lambda x: TextBlob(x).sentiment.polarity)
    print('\nSentiment summary:')
    print(df['sentiment'].describe())
    top = df.sort_values('sentiment', ascending=False).head(5)[['text','sentiment']]
    print('\nTop 5 positive examples:')
    print(top.to_string(index=False))
