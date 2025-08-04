class MoviesController < ApplicationController
  def index
    @movie_service = MovieApiService.new
    @page = params[:page]&.to_i || 1
    @movies = @movie_service.get_trending_movies(@page)
  end

  def show
    @movie_service = MovieApiService.new
    @movie = @movie_service.get_movie_details(params[:id])
    
    respond_to do |format|
      format.html
      format.json { render json: @movie }
    end
  end

  def search
    @query = params[:query]
    if @query.present?
      @movie_service = MovieApiService.new
      @search_results = @movie_service.search_movies(@query)
    else
      @search_results = []
    end
  end
  
  def play
    @movie_service = MovieApiService.new
    @movie = @movie_service.get_movie_details(params[:id])
    @videos = @movie_service.get_movie_videos(params[:id])
    @streaming_info = @movie_service.get_movie_streaming_info(params[:id])
    
    respond_to do |format|
      format.html { render :play }
      format.json { render json: { movie: @movie, videos: @videos, streaming: @streaming_info } }
    end
  end
end
