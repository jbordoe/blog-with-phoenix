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

  def new(conn, _params) do
    changeset = Article.changeset(%Article{}, %{})
    render(conn, :new, changeset: changeset)
  end

  def create(conn, %{"article" => article_params}) do
    case %Article{} |> Article.changeset(article_params) |> Repo.insert() do
      {:ok, article} ->
        conn
        |> put_flash(:info, "Article created successfully.")
        |> redirect(to: ~p"/articles/#{article}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :new, changeset: changeset)
    end
  end

  def edit(conn, %{"id" => id}) do
    article = Repo.get(Article, id)
    changeset = Article.changeset(article, %{})
    render(conn, :edit, article: article, changeset: changeset)
  end

  def update(conn, %{"id" => id, "article" => article_params}) do
    article = Repo.get(Article, id)

    case Article.changeset(article, article_params) |> Repo.update() do
      {:ok, article} ->
        conn
        |> put_flash(:info, "Article updated successfully.")
        |> redirect(to: ~p"/articles/#{article}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :edit, article: article, changeset: changeset)
    end
  end
end
