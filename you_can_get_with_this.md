# Current Iteration



# Previous Iterations

## 2026-12-03

give me the syntax for rails scaffold generators for entities article and author.  an article belongs to an author / an author has many articles.  an article has the following attributes: title, body, published (boolean).  author has first name and last name

    Run the Author scaffold first, so its migration comes before the Article one that references it:

    bin/rails generate scaffold Author first_name:string last_name:string
    bin/rails generate scaffold Article title:string body:text published:boolean author:references
    bin/rails db:reset (clear out the previous stuff)
    bin/rails db:migrate

        Two things the generators won't do for you:
            author:references adds author_id and belongs_to :author to Article.     
            Rails 5+ makes belongs_to required by default, so an article without an author won't save.
            has_many on Author is a manual step. Add has_many :articles, dependent: :destroy to app/models/author.rb.
            I haven't run any of these, since they touch the repo root. Say the word and I'll run them.

            ^^ these are done now

modified controller with...

    private

    def get_authors
        @authors = Author.all
    end    

    before_action :get_authors, only: %i[new edit create update]

start the app 
    bin/dev

author crud is dialed in
article new needs help

changes 
    view
        form 
            <%= form.collection_select :author_id, @authors, :id, :last_name %>
it works 
changes
    author model
        def full_name
            "#{first_name} #{last_name}"
        end

    articles _form partial
        <%= form.collection_select :author_id, @authors, :id, :full_name %>
works
changes
    <%= article.author.full_name %>
works
now author name displays and not the id
added some css and learned how to add a header and footer
will do one micro task with routes then call this hour done
    set the default route
    changed the links from hard-coded to link_to
done