const express = require('express');

const app = express();
const PORT = process.env.PORT || 3000;
const TMDB_KEY = process.env.TMDB_API_KEY || 'a1e85ef0ea3af5c2b62dd47efa87d4cd';
let cache = { date: '', body: null };

app.get('/api/recommendation', async (req, res) => {
  try {
    const today = new Date().toISOString().slice(0, 10);
    if (cache.date === today && cache.body) {
      return res.json(cache.body);
    }
    const url = `https://api.themoviedb.org/3/trending/movie/week?api_key=${TMDB_KEY}`;
    const { results } = await fetch(url).then((r) => r.json());
    const m = results.reduce((a, b) => (b.vote_average > a.vote_average ? b : a));
    cache = {
      date: today,
      body: {
        recommendation: {
          title: m.title,
          reason:
            "Today's pick — highest-rated movie in this week's TMDB trending list.",
          movieId: m.id,
          posterPath: m.poster_path,
          rating: m.vote_average,
        },
      },
    };
    res.json(cache.body);
  } catch (err) {
    res.status(500).json({ error: 'Failed to load recommendation' });
  }
});

app.get('/', (req, res) => {
  res.json({ status: 'CineScope Backend is running' });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
