# MovieBox - Netflix-like Movie Streaming Platform

A modern, responsive Rails application that allows users to browse and search for movies, similar to Netflix. Built with Rails 8, Tailwind CSS, and integrated with a movie API.

## Features

- 🎬 **Netflix-like Design**: Dark theme with modern UI/UX
- 📱 **Fully Responsive**: Works perfectly on desktop, tablet, and mobile
- 🔍 **Movie Search**: Search for movies by title, genre, or keywords
- 🏠 **Home Dashboard**: Featured movies with different categories
- 📺 **Movie Details**: Detailed movie information with cast and crew
- ⭐ **Movie Ratings**: Display movie ratings and reviews
- 🎭 **Genre Categories**: Browse movies by different genres
- 🎨 **Modern UI**: Beautiful animations and hover effects

## Tech Stack

- **Backend**: Ruby on Rails 8
- **Frontend**: Tailwind CSS
- **Database**: PostgreSQL
- **API**: Movie Database API (via RapidAPI)
- **JavaScript**: Stimulus.js
- **Icons**: Font Awesome

## Prerequisites

Before running this application, make sure you have the following installed:

- Ruby 3.4.4 or higher
- Rails 8.0 or higher
- PostgreSQL
- Node.js (for Tailwind CSS)

## Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd moviebox
   ```

2. **Install Ruby dependencies**
   ```bash
   bundle install
   ```

3. **Set up the database**
   ```bash
   rails db:create
   rails db:migrate
   ```

4. **Build Tailwind CSS**
   ```bash
   rails tailwindcss:build
   ```

5. **Start the Rails server**
   ```bash
   rails server
   ```

6. **Open your browser**
   Navigate to `http://localhost:3000`

## API Configuration

The application uses the Movie Database API via RapidAPI. The API key is already configured in the `MovieApiService` class:

```ruby
# app/services/movie_api_service.rb
@headers = {
  'X-Rapidapi-Key' => '0133590149msh110b14f3940941fp10fecbjsn9d3b1493975a',
  'X-Rapidapi-Host' => 'yes-movie-api.p.rapidapi.com',
  'Content-Type' => 'application/json'
}
```

## Project Structure

```
moviebox/
├── app/
│   ├── controllers/
│   │   ├── home_controller.rb      # Home page controller
│   │   └── movies_controller.rb    # Movies controller
│   ├── models/
│   │   └── movie.rb               # Movie model
│   ├── services/
│   │   └── movie_api_service.rb   # API service for movies
│   ├── views/
│   │   ├── home/
│   │   │   └── index.html.erb     # Home page
│   │   ├── movies/
│   │   │   ├── index.html.erb     # All movies page
│   │   │   ├── show.html.erb      # Movie details page
│   │   │   └── search.html.erb    # Search page
│   │   └── layouts/
│   │       └── application.html.erb # Main layout
│   └── assets/
│       └── tailwind/
│           └── application.css    # Tailwind CSS styles
├── config/
│   └── routes.rb                  # Application routes
└── db/
    └── migrate/                   # Database migrations
```

## Routes

- `GET /` - Home page with featured movies
- `GET /movies` - Browse all movies
- `GET /movies/:id` - View movie details
- `GET /movies/search` - Search movies

## Features in Detail

### Home Page
- Hero section with call-to-action buttons
- Trending movies section
- Genre-based movie categories (Action, Comedy, Drama)
- Responsive grid layout

### Movie Browse
- Grid layout of all available movies
- Hover effects with movie information
- Rating display
- Release year information

### Search Functionality
- Real-time search with API integration
- Popular search suggestions
- Search results with movie details
- No results handling

### Movie Details
- Full-screen hero section with backdrop
- Movie poster and information
- Cast and crew information
- Movie statistics (budget, revenue)
- Genre tags

## Responsive Design

The application is fully responsive and works on:
- **Desktop**: Full layout with 6-column grid
- **Tablet**: 4-column grid layout
- **Mobile**: 2-column grid layout
- **Navigation**: Collapsible menu for mobile

## Customization

### Styling
- All styles are in `app/assets/tailwind/application.css`
- Uses Tailwind CSS utility classes
- Custom animations and transitions

### API Integration
- Modify `app/services/movie_api_service.rb` for different API endpoints
- Update API keys in the service class
- Add new movie data fields as needed

## Development

### Running in Development Mode
```bash
# Start the Rails server
rails server

# In another terminal, watch for CSS changes
rails tailwindcss:watch
```

### Database
```bash
# Create database
rails db:create

# Run migrations
rails db:migrate

# Reset database
rails db:reset
```

## Deployment

The application is ready for deployment with:
- PostgreSQL database
- Asset compilation with Tailwind CSS
- Environment-specific configurations

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is open source and available under the [MIT License](LICENSE).

## Support

For support or questions, please open an issue in the repository.

---

**Enjoy watching movies with MovieBox! 🎬🍿**
