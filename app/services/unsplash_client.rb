class UnsplashClient
  BASE_URL = "https://api.unsplash.com/"
  ACCESS_PARAM = "client_id=#{Figaro.env.unsplash_access_key}"
  UTM_PARAMS = "utm_source=photo_gallery&utm_medium=referral"

  def get_collection(collection_id)
    HTTParty.get(
      "#{BASE_URL}/collections/#{collection_id}?#{ACCESS_PARAM}",
      headers: { "Accept-Version": "v1" }
    )
  end

  def get_collection_photos(collection_id)
    HTTParty.get(
      "#{BASE_URL}/collections/#{collection_id}/photos?#{ACCESS_PARAM}",
      headers: { "Accept-Version": "v1" }
    )
  end
end
