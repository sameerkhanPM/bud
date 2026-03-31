# Cuddle Buddies Music API

Base URL: `https://cuddle-buddies-admin.vercel.app/` (replace with your deployed URL)

---

## GET /api/music/demo

Returns all demo tracks.

**Auth:** None

**Request**
```
GET /api/music/demo
```

**Response 200**
```json
{
  "tracks": [
    {
      "id": "Song Name",
      "name": "Song Name",
      "audioUrl": "https://firebasestorage.googleapis.com/...",
      "coverUrl": "https://firebasestorage.googleapis.com/..."
    }
  ]
}
```

**Response 500**
```json
{ "error": "Failed to fetch demo tracks" }
```

---

## GET /api/music/full

Returns all full version tracks.

**Auth:** None

**Request**
```
GET /api/music/full
```

**Response 200**
```json
{
  "tracks": [
    {
      "id": "Song Name",
      "name": "Song Name",
      "audioUrl": "https://firebasestorage.googleapis.com/...",
      "coverUrl": "https://firebasestorage.googleapis.com/..."
    }
  ]
}
```

**Response 500**
```json
{ "error": "Failed to fetch tracks" }
```

---

## Fields

| Field      | Type            | Description                              |
|------------|-----------------|------------------------------------------|
| `id`       | string          | Folder name in Firebase Storage          |
| `name`     | string          | Display name of the track                |
| `audioUrl` | string          | Direct URL to the `.wav` file            |
| `coverUrl` | string or null  | Direct URL to the cover image, if exists |

---

## Storage Structure

```
Firebase Storage
├── full version musics/
│   └── Song Name/
│       ├── song.wav
│       └── cover.jpg
└── demo musics/
    └── Song Name/
        ├── song.wav
        └── cover.jpg
```

---

## Notes

- Both endpoints are public — no API key or token required.
- `coverUrl` is `null` if no image file exists in the song folder.
- Tracks with no `.wav` file are excluded from the response.
- Firebase Storage rules must allow public reads (`allow read, list: if true`).
