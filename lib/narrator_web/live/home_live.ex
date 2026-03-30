defmodule NarratorWeb.HomeLive do
  use NarratorWeb, :live_view

  on_mount {NarratorWeb.LiveUserAuth, :live_user_required}

  @impl true
  def mount(_params, _session, socket) do
    bookmarks =
      Narrator.Bookmarks.Bookmark
      |> Ash.Query.sort(submitted_at: :desc)
      |> Ash.Query.load(:user)
      |> Ash.read!(actor: socket.assigns.current_user)

    {:ok, stream(socket, :bookmarks, bookmarks)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="mx-auto max-w-3xl py-10">
        <h1 class="text-3xl font-bold tracking-tight">Bookmarks</h1>

        <div id="bookmarks" phx-update="stream" class="mt-8 space-y-4">
          <div class="hidden only:block text-base-content/50 text-center py-12">
            No bookmarks yet.
          </div>
          <div
            :for={{id, bookmark} <- @streams.bookmarks}
            id={id}
            class="card bg-base-200 shadow-sm hover:shadow-md transition-shadow"
          >
            <div class="card-body p-4">
              <h2 class="card-title text-base">
                <a href={bookmark.url} target="_blank" rel="noopener" class="link link-hover">
                  {bookmark.title || bookmark.url}
                </a>
              </h2>
              <p :if={bookmark.description} class="text-sm text-base-content/70">
                {bookmark.description}
              </p>
              <div class="flex items-center gap-3 mt-1 text-xs text-base-content/50">
                <span>{bookmark.user.email}</span>
                <span>&middot;</span>
                <time datetime={DateTime.to_iso8601(bookmark.submitted_at)}>
                  {Calendar.strftime(bookmark.submitted_at, "%b %d, %Y at %H:%M")}
                </time>
              </div>
            </div>
          </div>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
