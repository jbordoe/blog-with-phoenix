# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     Blog.Repo.insert!(%Blog.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.
alias Blog.Article
alias Blog.Repo

defmodule Seeder do
  def seed do
    Repo.delete_all(Article)

    for _ <- 1..50 do
      # Sentence length between 1 and 10
      title_length = Enum.random(1..10)
      num_paragraphs = Enum.random(1..6)

      body =
        Enum.map(1..num_paragraphs, fn _ ->
          random_paragraph()
        end)
        |> Enum.join("\n\n")

      %Article{
        title: Faker.Lorem.sentence(title_length),
        body: body,
      }
      |> Repo.insert!()
    end
  end
  def random_paragraph do
    Faker.Lorem.paragraph(Enum.random(1..6))
  end
end

Seeder.seed()
