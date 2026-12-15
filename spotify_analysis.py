# Spotify Top 50 Worldwide - Data Analysis
# Simple project using pandas, numpy and matplotlib

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import os

# 1. Load the dataset
df = pd.read_csv("spotify-top-50-world-cleaned.csv")

# 2. Convert date columns
df["date"] = pd.to_datetime(df["date"])
df["release_date"] = pd.to_datetime(df["release_date"])

# 3. Basic information
print("Total chart entries:", len(df))
print("Unique songs:", df["song"].nunique())
print("Unique artists:", df["artist"].nunique())
print("Average popularity:", round(df["popularity"].mean(), 2))
print("Average duration (minutes):", round(df["duration_minutes"].mean(), 2))

# 4. Top 10 artists by chart entries
artist_count = df["artist"].value_counts().head(10)
print("\nTop 10 artists:")
print(artist_count)

# 5. Top 10 songs by chart entries
song_count = df["song"].value_counts().head(10)
print("\nTop 10 songs:")
print(song_count)

# 6. Monthly chart entries
df["month"] = df["date"].dt.to_period("M").astype(str)
monthly = df.groupby("month")["song"].count()

# 7. Explicit and non-explicit entries
explicit_count = df["is_explicit"].value_counts()
print("\nExplicit analysis:")
print(explicit_count)

# 8. Save charts
os.makedirs("charts", exist_ok=True)

plt.figure(figsize=(10, 5))
artist_count.sort_values().plot(kind="barh")
plt.title("Top 10 Artists by Chart Entries")
plt.xlabel("Chart Entries")
plt.tight_layout()
plt.savefig("charts/top_10_artists.png")
plt.close()

plt.figure(figsize=(10, 5))
monthly.plot(kind="line", marker="o")
plt.title("Monthly Spotify Chart Entries")
plt.xlabel("Month")
plt.ylabel("Entries")
plt.xticks(rotation=45)
plt.tight_layout()
plt.savefig("charts/monthly_chart_entries.png")
plt.close()

plt.figure(figsize=(8, 5))
explicit_count.rename(index={True: "Explicit", False: "Non-Explicit"}).plot(kind="bar")
plt.title("Explicit vs Non-Explicit Entries")
plt.ylabel("Chart Entries")
plt.tight_layout()
plt.savefig("charts/explicit_analysis.png")
plt.close()

plt.figure(figsize=(10, 5))
df.groupby("album_type")["popularity"].mean().sort_values().plot(kind="bar")
plt.title("Average Popularity by Album Type")
plt.xlabel("Album Type")
plt.ylabel("Average Popularity")
plt.tight_layout()
plt.savefig("charts/popularity_by_album_type.png")
plt.close()

print("\nAnalysis completed. Charts saved in the charts folder.")
