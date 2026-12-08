# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "Brewery Production & Keg Inventory Tracker"            # the name at the top of every page
TAGLINE = "The production and keg inventory of a local brewery"
ICON = "cup-fill"                            # any icon name from icons.getbootstrap.com

YOUR_NAME = "Alyssa Splitstone"
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = "https://github.com/a-splitstone/cis4720-capstone.git"                              # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "batch"
ITEMS = "batches"

BROWSE_TITLE = "Production Batches"
BROWSE_INTRO = "View all brewery production batches. Click a batch to see its details and kegs."

DETAIL_RELATED_TITLE = "Kegs in This Batch"
DETAIL_RELATED_EMPTY = "No kegs have been recorded for this batch yet."

SEARCH_HINT = "Search by beer name, style, brew date, or kegged date."

REPORT_TITLE = "Keg Inventory by Beer"
REPORT_INTRO = "See how many kegs are in stock, on tap, or empty for each beer."

ADD_TITLE = "Add a Production Batch"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). Leave this list empty until you reach Step 11 of Part 4.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
#
# Example, from the library:
#   ADD_FORM = [
#       {"name": "title", "label": "Title", "type": "text", "required": True},
#       {"name": "author_id", "label": "Author", "type": "select",
#        "options": "queries/add_options.sql", "required": True},
#       {"name": "pages", "label": "Pages", "type": "number"},
#   ]
ADD_FORM = [
    {"name": "beer_id", "label": "Beer", "type": "select", "options": "queries/add_options.sql", "required": True},
    {"name": "brew_date", "label": "Brew Date", "type":"date", "required": True},
    {"name": "kegged_date", "label": "Kegged Date", "type":"date", "required": False},
]
