class HomeController < ApplicationController
  def index
    @movie_service = MovieApiService.new
    @trending_movies = @movie_service.get_trending_movies
    @action_movies = @movie_service.get_movies_by_genre('action')
    @comedy_movies = @movie_service.get_movies_by_genre('comedy')
    @drama_movies = @movie_service.get_movies_by_genre('drama')
  end
end
