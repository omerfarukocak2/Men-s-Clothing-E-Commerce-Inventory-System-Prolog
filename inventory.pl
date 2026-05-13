%% Men's Clothing E-Commerce Inventory Knowledge Base System
%% SWI-Prolog — term project knowledge base and rules
%%
%% Consult in SWI-Prolog:
%%   ?- [inventory].
%%
%% Product fact structure (product/7):
%%   product(ProductId, Category, ProductName, AvailableSizes, AvailableColors,
%%           StockQuantity, Price).
%%
%% Categories represented: t_shirt, shirt, jogger, trouser, hoodie,
%%   sweatshirt, jacket, jeans, shoe.

:- discontiguous product/7.

%% ---------------------------------------------------------------------------
%% Knowledge base — sample products
%% ---------------------------------------------------------------------------

product(p001, t_shirt, 'Classic Crew Neck Tee',
        [xs, s, m, l, xl, xxl], [black, white, navy, grey], 120, 19.99).

product(p002, t_shirt, 'V-Neck Essential Tee',
        [s, m, l, xl], [white, black, olive], 85, 22.50).

product(p003, shirt, 'Oxford Button-Down Shirt',
        [s, m, l, xl, xxl], [white, light_blue, navy], 64, 49.99).

product(p004, shirt, 'Slim Fit Dress Shirt',
        [s, m, l, xl], [white, black, charcoal], 40, 54.00).

product(p005, jogger, 'Tapered Fleece Joggers',
        [xs, s, m, l, xl], [black, grey, navy], 95, 39.99).

product(p006, jogger, 'Tech Knit Joggers',
        [s, m, l, xl, xxl], [black, olive, stone], 72, 44.50).

product(p007, trouser, 'Chino Trousers Regular Fit',
        [s, m, l, xl, xxl], [khaki, navy, charcoal, black], 58, 59.99).

product(p008, trouser, 'Pleated Dress Trousers',
        [s, m, l, xl], [black, charcoal, navy], 33, 69.00).

product(p009, hoodie, 'Pullover Fleece Hoodie',
        [xs, s, m, l, xl, xxl], [black, grey, burgundy, navy], 110, 54.99).

product(p010, hoodie, 'Zip-Up Hoodie',
        [s, m, l, xl], [black, olive, stone], 67, 59.99).

product(p011, sweatshirt, 'Crewneck Sweatshirt',
        [xs, s, m, l, xl], [grey, navy, black], 88, 42.00).

product(p012, sweatshirt, 'Quarter-Zip Sweatshirt',
        [s, m, l, xl, xxl], [charcoal, navy, black], 45, 48.50).

product(p013, jacket, 'Bomber Jacket',
        [s, m, l, xl], [black, olive, navy], 36, 89.99).

product(p014, jacket, 'Lightweight Parka',
        [m, l, xl, xxl], [black, olive, stone], 28, 119.00).

product(p015, jeans, 'Slim Fit Denim Jeans',
        [28, 30, 32, 34, 36, 38], [indigo, black, light_blue], 102, 64.99).

product(p016, jeans, 'Straight Leg Jeans',
        [30, 32, 34, 36, 38, 40], [indigo, black], 76, 59.99).

product(p017, shoe, 'Leather Sneakers',
        [40, 41, 42, 43, 44, 45], [white, black, navy], 55, 79.99).

product(p018, shoe, 'Running Trainers',
        [41, 42, 43, 44, 45, 46], [black, grey, red_black], 48, 94.50).

%% Out of stock example (for testing in_stock/1 and available products)
product(p019, t_shirt, 'Limited Edition Graphic Tee',
        [m, l, xl], [black, white], 0, 29.99).

%% ---------------------------------------------------------------------------
%% Required query support (1) and (2)
%% ---------------------------------------------------------------------------

%% 1. Show available body sizes of a clothing product (by product ID).
product_sizes(ProductId, Sizes) :-
    product(ProductId, _, _, Sizes, _, _, _).

%% 2. Show available color list of a clothing product (by product ID).
product_colors(ProductId, Colors) :-
    product(ProductId, _, _, _, Colors, _, _).

%% ---------------------------------------------------------------------------
%% Extra rules
%% ---------------------------------------------------------------------------

%% Find products by category (ProductId unifies for each match).
products_by_category(Category, ProductId) :-
    product(ProductId, Category, _, _, _, _, _).

%% Find products that offer a given size (size appears in AvailableSizes).
products_by_size(Size, ProductId) :-
    product(ProductId, _, _, Sizes, _, _, _),
    member(Size, Sizes).

%% Find products that offer a given color.
products_by_color(Color, ProductId) :-
    product(ProductId, _, _, _, Colors, _, _),
    member(Color, Colors).

%% Product is in stock when stock quantity is strictly greater than zero.
in_stock(ProductId) :-
    product(ProductId, _, _, _, _, Stock, _),
    Stock > 0.

%% Products priced strictly below the given maximum (same currency as facts).
products_under_price(MaxPrice, ProductId) :-
    product(ProductId, _, _, _, _, _, Price),
    Price < MaxPrice.

%% List all products that are in stock (ProductId).
available_products(ProductId) :-
    in_stock(ProductId).

%% Optional: full row for reporting / UI-style listing.
product_row(ProductId, Category, Name, Sizes, Colors, Stock, Price) :-
    product(ProductId, Category, Name, Sizes, Colors, Stock, Price).

%% ---------------------------------------------------------------------------
%% Example queries and expected outputs (SWI-Prolog)
%% ---------------------------------------------------------------------------
%%
%% Load the file, then try:
%%
%% ?- product_sizes(p001, S).
%% S = [xs, s, m, l, xl, xxl].
%%
%% ?- product_colors(p003, C).
%% C = [white, light_blue, navy].
%%
%% ?- products_by_category(hoodie, Id).
%% Id = p009 ;
%% Id = p010.
%%
%% ?- products_by_size(m, Id).
%% Id = p001 ; Id = p002 ; ...   (all products whose size list contains m)
%%
%% ?- products_by_color(black, Id).
%% Id = p001 ; Id = p002 ; ...   (all products offering black)
%%
%% ?- in_stock(p001).
%% true.
%%
%% ?- in_stock(p019).
%% false.
%%
%% ?- products_under_price(50.0, Id).
%% Id = p001 ; Id = p002 ; ...   (products with Price < 50.0)
%%
%% ?- available_products(Id).
%% Id = p001 ; Id = p002 ; ...   (excludes p019 while stock is 0)
%%
%% ?- product_row(p015, Cat, N, Sz, Col, St, Pr).
%% Cat = jeans,
%% N = 'Slim Fit Denim Jeans',
%% Sz = [28, 30, 32, 34, 36, 38],
%% Col = [indigo, black, light_blue],
%% St = 102,
%% Pr = 64.99.
%%
%% Aggregate examples (SWI-Prolog builtins):
%%
%% ?- findall(Id, products_by_category(jeans, Id), L).
%% L = [p015, p016].
%%
%% ?- findall(Name, (available_products(Id), product(Id, _, Name, _, _, _, _)), Names).
%% Names = ['Classic Crew Neck Tee', 'V-Neck Essential Tee', ...].
