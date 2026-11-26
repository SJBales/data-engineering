# Grain

What each row of a table represents. This must be decided first because each column in a table must receive a value at this precision. Fan-out is a central concept and is the result of mixing several grains.

# Keys

How each row of a table is identified. This should be a value that uniquely identifies a record at the defined grain (i.e. NCT ID for a clinical trial in a table where one row represents a clinical trial).

# Relationships

How tables relate to one another. Linking keys between tables is the most efficient. Pay close attention to one-to-many and many-to-many relationships. One-to-many relationships are handled with foreign keys. Bridge tables are often the most effective way to handle many-to-many relationships.

# Facts and Dimensions

Facts: events or measurements you can count and sum
Dimensions: descriptions you filter and group by

One fact table with several dimension tables is a STAR schema.

# History

How to keep the past when something changes (i.e. master record changes).