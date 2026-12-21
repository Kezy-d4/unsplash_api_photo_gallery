class StaticPagesController < ApplicationController
  def search_unsplash_collection
  end

  def show_unsplash_collection
    @client = UnsplashClient.new
    @collection = @client.get_collection(params[:collection_id])
    @photos = @client.get_collection_photos(params[:collection_id])
  end
end
