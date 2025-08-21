defmodule BlogWeb.ArticleController do
  use BlogWeb, :controller

  alias Blog.Article
  alias Blog.Repo

  def index(conn, _params) do
    articles = Repo.all(Article)
    render(conn, :index, articles: articles)
  end

  def show(conn, %{"id" => id}) do
    article = Repo.get(Article, id)
    render(conn, :show, article: article)
  end
end
