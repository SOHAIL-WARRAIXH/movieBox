# 🎬 MovieBox - Netflix-like Movie Streaming Application

A modern, responsive movie streaming application built with Ruby on Rails and integrated with TMDB API. Features a Netflix-like interface with real movie data, trailers, and user watchlists.

## ✨ Features

### 🎥 Movie Streaming
- **Real Movie Trailers**: Watch actual movie trailers from YouTube via TMDB API
- **Dedicated Play Page**: Full-screen video player with movie information
- **Multiple Video Sources**: Browse all available videos for each movie
- **Streaming Information**: See where to watch full movies (Netflix, Amazon, etc.)

### 📱 User Experience
- **Watchlist Management**: Add/remove movies to your personal watchlist
- **Favorites System**: Like and save your favorite movies
- **Persistent Data**: All user data saved in localStorage (no account required)
- **Responsive Design**: Works perfectly on desktop, tablet, and mobile

### 🎨 Netflix-like Interface
- **Dark Theme**: Professional dark UI with red accents
- **Movie Cards**: Hover effects and smooth animations
- **Sidebar**: Quick access to your watchlist and favorites
- **Search Functionality**: Find movies by title, actor, or genre

### 🔍 Advanced Features
- **Load More Movies**: Infinite scrolling with pagination
- **Genre Categories**: Browse movies by Action, Comedy, Drama, etc.
- **Movie Details**: Cast, crew, ratings, budget, and revenue information
- **Real-time Updates**: Instant feedback for all user actions

## 🚀 Technology Stack

- **Backend**: Ruby on Rails 8.0.2
- **Frontend**: Tailwind CSS, JavaScript (ES6+)
- **API**: TMDB (The Movie Database) API
- **Database**: PostgreSQL
- **Video Player**: YouTube Embed API
- **Icons**: Font Awesome

## 📋 Prerequisites

- Ruby 3.4.4 or higher
- Rails 8.0.2
- PostgreSQL
- Node.js (for asset compilation)

## 🛠️ Installation

1. **Clone the repository**
   ```bash
   git clone git@github.com:SOHAIL-WARRAIXH/movieBox.git
   cd movieBox
   ```

2. **Install dependencies**
   ```bash
   bundle install
   ```

3. **Set up database**
   ```bash
   rails db:create
   rails db:migrate
   ```

4. **Configure TMDB API**
   - Get your API key from [TMDB](https://www.themoviedb.org/settings/api)
   - Update the API key in `app/services/movie_api_service.rb`

5. **Start the server**
   ```bash
   rails server
   ```

6. **Visit the application**
   ```
   http://localhost:3000
   ```

## 🔧 Configuration

### TMDB API Setup
1. Sign up at [TMDB](https://www.themoviedb.org/signup)
2. Go to Settings → API
3. Request an API key
4. Update the API key in the MovieApiService

### Environment Variables
Create a `.env` file in the root directory:
```env
TMDB_API_KEY=your_api_key_here
TMDB_ACCESS_TOKEN=your_access_token_here
```

## 📁 Project Structure

```
movieBox/
├── app/
│   ├── controllers/
│   │   ├── home_controller.rb
│   │   └── movies_controller.rb
│   ├── services/
│   │   └── movie_api_service.rb
│   └── views/
│       ├── home/
│       ├── movies/
│       └── layouts/
├── config/
│   ├── routes.rb
│   └── database.yml
├── public/
└── README.md
```

## 🎯 Key Features Explained

### Real Movie Playback
- Fetches actual movie trailers from TMDB API
- YouTube integration for high-quality video playback
- Auto-play functionality with full controls

### User Data Persistence
- localStorage-based data storage
- No server-side user accounts required
- Cross-page data synchronization

### Responsive Design
- Mobile-first approach
- Netflix-inspired UI/UX
- Smooth animations and transitions

## 🔗 API Endpoints

- `GET /` - Home page with trending movies
- `GET /movies` - All movies with pagination
- `GET /movies/:id` - Movie details page
- `GET /movies/:id/play` - Movie video player
- `GET /movies/search` - Search movies

## 🎨 Customization

### Styling
- Modify Tailwind CSS classes in views
- Update color scheme in `tailwind.config.js`
- Custom animations in `application.css`

### Features
- Add new movie categories
- Implement user authentication
- Add movie reviews and ratings
- Create movie recommendations

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Sohail Abbas**
- Email: sohailabbasarraich@gmail.com
- GitHub: [@SOHAIL-WARRAIXH](https://github.com/SOHAIL-WARRAIXH)

## 🙏 Acknowledgments

- [TMDB](https://www.themoviedb.org/) for providing the movie data API
- [Tailwind CSS](https://tailwindcss.com/) for the styling framework
- [Font Awesome](https://fontawesome.com/) for the icons
- [YouTube](https://www.youtube.com/) for video hosting

## 📊 Project Stats

- **Lines of Code**: 2,000+
- **API Calls**: TMDB Integration
- **Features**: 15+ core features
- **Responsive**: Mobile, Tablet, Desktop

---

⭐ **Star this repository if you found it helpful!**
