module Posts
  class BookmarksController < ApplicationController
    before_action :set_post

    def create
      Bookmark.update_all("position = position + 1")
      @bookmark = @post.bookmarks.create!
      @bookmarks = Bookmark.includes(:bookmarkable).ordered

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @post }
      end
    end

    def destroy
      @post.bookmarks.destroy_all
      @bookmarks = Bookmark.includes(:bookmarkable).ordered

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @post }
      end
    end

    def edit
      @bookmark = @post.bookmarks.first!
      @bookmarks = Bookmark.includes(:bookmarkable).ordered
    end

    def update
      @bookmark = @post.bookmarks.first!

      if bookmark_params[:position].present? && bookmark_params[:name].blank?
        @bookmark.update!(position: bookmark_params[:position])
        head :no_content
        return
      end

      name = bookmark_params[:name].strip

      if name == "Untitled" || !@bookmark.update(name: name)
        @bookmarks = Bookmark.includes(:bookmarkable).ordered
        redirect_to root_path
        return
      end

      @bookmarks = Bookmark.includes(:bookmarkable).ordered

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @post }
      end
    end

    private

    def set_post
      @post = Post.find(params[:post_id])
    end

    def bookmark_params
      params.require(:bookmark).permit(:name, :position)
    end
  end
end
