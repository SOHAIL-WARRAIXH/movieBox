require 'httparty'

class MovieApiService
  include HTTParty
  
  base_uri 'https://api.themoviedb.org/3'
  
  def initialize
    @api_key = '887b5cba99dbcf624081865a3dde7371'
    @access_token = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI4ODdiNWNiYTk5ZGJjZjYyNDA4MTg2NWEzZGRlNzM3MSIsIm5iZiI6MTc1NDMwMjIzMS4xNTYsInN1YiI6IjY4OTA4NzE3NDVjZTMxMTAwYTExZGU1NSIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.7EItTDaxzgxr41zDLQ2YIhd6X8fUO79jb3Ji2r8uO4w'
    @headers = {
      'Authorization' => "Bearer #{@access_token}",
      'Content-Type' => 'application/json',
      'Accept' => 'application/json'
    }
  end
  
  def search_movies(query)
    response = self.class.get('/search/movie', {
      query: {
        query: query,
        language: 'en-US',
        page: 1,
        include_adult: false
      },
      headers: @headers
    })
    
    Rails.logger.debug "MovieApiService search response: #{response.body}"
    if response.success?
      JSON.parse(response.body)
    else
      { error: 'Failed to fetch movies', results: [] }
    end
  rescue => e
    Rails.logger.error "MovieApiService search error: #{e.message}"
    { error: "API Error: #{e.message}", results: [] }
  end
  
  def get_trending_movies(page = 1)
    response = self.class.get('/trending/movie/week', {
      query: {
        language: 'en-US',
        page: page
      },
      headers: @headers
    })
    
    Rails.logger.debug "MovieApiService trending response: #{response.body}"
    if response.success?
      JSON.parse(response.body)
    else
      { error: 'Failed to fetch trending movies', results: [] }
    end
  rescue => e
    Rails.logger.error "MovieApiService trending error: #{e.message}"
    { error: "API Error: #{e.message}", results: [] }
  end
  
  def get_movies_by_genre(genre)
    genre_id = get_genre_id(genre)
    if genre_id
      response = self.class.get('/discover/movie', {
        query: {
          with_genres: genre_id,
          language: 'en-US',
          sort_by: 'popularity.desc',
          page: 1,
          include_adult: false
        },
        headers: @headers
      })
      
      Rails.logger.debug "MovieApiService genre response: #{response.body}"
      if response.success?
        JSON.parse(response.body)
      else
        { error: 'Failed to fetch movies by genre', results: [] }
      end
    else
      { error: 'Genre not found', results: [] }
    end
  rescue => e
    Rails.logger.error "MovieApiService genre error: #{e.message}"
    { error: "API Error: #{e.message}", results: [] }
  end
  
  def get_movie_details(movie_id)
    response = self.class.get("/movie/#{movie_id}", {
      query: {
        language: 'en-US',
        append_to_response: 'credits,videos,images'
      },
      headers: @headers
    })
    
    Rails.logger.debug "MovieApiService details response: #{response.body}"
    if response.success?
      JSON.parse(response.body)
    else
      { error: 'Failed to fetch movie details' }
    end
  rescue => e
    Rails.logger.error "MovieApiService details error: #{e.message}"
    { error: "API Error: #{e.message}" }
  end
  
  def get_movie_videos(movie_id)
    response = self.class.get("/movie/#{movie_id}/videos", {
      query: {
        language: 'en-US'
      },
      headers: @headers
    })
    
    Rails.logger.debug "MovieApiService videos response: #{response.body}"
    if response.success?
      JSON.parse(response.body)
    else
      { error: 'Failed to fetch movie videos', results: [] }
    end
  rescue => e
    Rails.logger.error "MovieApiService videos error: #{e.message}"
    { error: "API Error: #{e.message}", results: [] }
  end
  
  def get_movie_streaming_info(movie_id)
    # Get streaming providers for the movie
    response = self.class.get("/movie/#{movie_id}/watch/providers", {
      query: {
        language: 'en-US'
      },
      headers: @headers
    })
    
    Rails.logger.debug "MovieApiService streaming response: #{response.body}"
    if response.success?
      JSON.parse(response.body)
    else
      { error: 'Failed to fetch streaming info', results: {} }
    end
  rescue => e
    Rails.logger.error "MovieApiService streaming error: #{e.message}"
    { error: "API Error: #{e.message}", results: {} }
  end
  
  private
  
  def get_genre_id(genre_name)
    genre_map = {
      'action' => 28,
      'adventure' => 12,
      'animation' => 16,
      'comedy' => 35,
      'crime' => 80,
      'documentary' => 99,
      'drama' => 18,
      'family' => 10751,
      'fantasy' => 14,
      'history' => 36,
      'horror' => 27,
      'music' => 10402,
      'mystery' => 9648,
      'romance' => 10749,
      'science fiction' => 878,
      'tv movie' => 10770,
      'thriller' => 53,
      'war' => 10752,
      'western' => 37
    }
    
    genre_map[genre_name.downcase]
  end
end 