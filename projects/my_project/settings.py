# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "Style Journal"            # the name at the top of every page
TAGLINE = "A personal wardrobe and thrift collection that tracks clothing purchases, spending, and wear history."
ICON = "bag-heart"                            # any icon name from icons.getbootstrap.com

YOUR_NAME = "Angelina Nguyen"
COURSE = "CIS 4720"                          # or CIS 2020
GITHUB_URL = "https://github.com/anguyen820/cis4720-capstone.git"                              # your repository address, once you have one

# What one row on the Browse page is called, for example "recipe" and "recipes"
ITEM = "garment"
ITEMS = "garments"

BROWSE_TITLE = "My Wardrobe"
BROWSE_INTRO = "Explore the wardrobe collection and click on a garment to view its details."

DETAIL_RELATED_TITLE = "Wear History"
DETAIL_RELATED_EMPTY = "This garment has not been worn yet."


SEARCH_HINT = "Search by garment name, brand, or category"

REPORT_TITLE = "Thrift Spending Analysis"
REPORT_INTRO = "Compare total spending, average purchase prices, and the number of garments purchased from each store."

ADD_TITLE = "Add a Garment"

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
    {"name": "garment_name", "label": "Garment Name", "type": "text", "required": True},
    {"name": "brand", "label": "Brand", "type": "text"},
    {"name": "category", "label": "Category", "type": "text", "required": True},
    {"name": "color", "label": "Color", "type": "text", "required": True},
    {"name": "size", "label": "Size", "type": "text"},
    {"name": "condition", "label": "Condition", "type": "text", "required": True},
    {"name": "purchase_price", "label": "Purchase Price", "type": "number", "required": True},
    {"name": "purchase_date", "label": "Purchase Date", "type": "date", "required": True},
    {"name": "store_id", "label": "Store", "type": "select",
     "options": "queries/add_options.sql", "required": True},
]