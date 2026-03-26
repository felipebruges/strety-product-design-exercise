module Posts
  class BookmarksController < ApplicationController
    before_action :set_post

    def create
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
      params.require(:bookmark).permit(:name)
    end
  end
end
