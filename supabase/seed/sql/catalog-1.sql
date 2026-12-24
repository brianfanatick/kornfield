begin;
insert into categories (id,woo_id,slug,name,description,parent_id) values
(356,356,'awards','Awards',null,null),
(249,249,'banners','Banners',null,null),
(250,250,'brochures','Brochures',null,null),
(251,251,'bumper-stickers','Bumper Stickers',null,null),
(252,252,'business-cards','Business Cards',null,null),
(253,253,'carbonless-forms','Carbonless Forms',null,null),
(355,355,'custom-design','Custom Design',null,null),
(254,254,'door-hangers','Door Hangers',null,null),
(255,255,'envelopes','Envelopes',null,null),
(256,256,'flyers','Flyers',null,null),
(257,257,'labels','Labels',null,null),
(258,258,'letterhead','Letterhead',null,null),
(259,259,'magnets','Magnets',null,null),
(260,260,'menus','Menus',null,null),
(490,490,'plaques','Plaques',null,null),
(262,262,'pocket-folders','Pocket Folders',null,null),
(263,263,'postcards','Postcards',null,null),
(264,264,'posters','Posters',null,null),
(265,265,'rackcards','Rackcards',null,null),
(514,514,'signs','Signs',null,null),
(552,552,'store-dtf-transfers','Store DTF Transfers',null,null),
(15,15,'uncategorized','Uncategorized',null,null),
(266,266,'yard-signs','Yard Signs',null,null),
(517,517,'a-frame-signs','A-Frame Signs',null,514),
(419,419,'acrylic','Acrylic',null,356),
(516,516,'acrylic-signs','Acrylic Signs',null,514),
(518,518,'aluminum-signs','Aluminum Signs',null,514),
(479,479,'art-glass-sculptures','Art Glass Sculptures',null,356),
(519,519,'backdrops','Backdrops',null,514),
(531,531,'car-truck-magnets','Car & Truck Magnets',null,514),
(521,521,'clear-window-clings','Clear Window Clings',null,514),
(522,522,'clear-window-decals','Clear Window Decals',null,514),
(457,457,'clocks','Clocks',null,356),
(397,397,'crystal','Crystal',null,356),
(480,480,'cup-awards','Cup Awards',null,356),
(526,526,'custom-flags','Custom Flags',null,514),
(523,523,'fabric-banners','Fabric Banners',null,514),
(524,524,'falconboard-signs','Falconboard Signs',null,514),
(525,525,'feather-flag-banners','Feather Flag Banners',null,514),
(530,530,'floor-decals','Floor Decals',null,514),
(527,527,'foam-board-signs','Foam Board Signs',null,514),
(528,528,'gatorboard-signs','Gatorboard Signs',null,514),
(465,465,'gavels-eagle-sculptures','Gavels/Eagle Sculptures',null,356),
(464,464,'gavels-gavel-sets','Gavels/Gavel Sets',null,356),
(529,529,'giant-check','Giant Check',null,514),
(357,357,'glass','Glass',null,356),
(493,493,'leatherette-plaques','Leatherette Plaques',null,490),
(532,532,'mesh-banners','Mesh Banners',null,514),
(533,533,'metal-prints','Metal Prints',null,514),
(534,534,'opaque-window-clings','Opaque Window Clings',null,514),
(548,548,'perforated-vehicle-decals','Perforated Vehicle Decals',null,514),
(492,492,'perpetual-plaques','Perpetual Plaques',null,490),
(536,536,'pop-up-displays','Pop Up Displays',null,514),
(537,537,'promotional-magnets','Promotional Magnets',null,514),
(539,539,'rack-cards','Rack Cards',null,514),
(540,540,'retractable-banner-deluxe','Retractable Banner (Deluxe)',null,514),
(541,541,'retractable-banner-premium','Retractable Banner (Premium)',null,514),
(542,542,'retractable-banner-standard','Retractable Banner (Standard)',null,514),
(467,467,'star-sculptures','Star Sculptures',null,356),
(543,543,'step-repeat-banner','Step & Repeat Banner',null,514),
(544,544,'table-covers','Table Covers',null,514),
(515,515,'vinyl-banners','Vinyl Banners',null,514),
(491,491,'wood-plaques','Wood Plaques',null,490),
(547,547,'yard-signs-signs','Yard Signs',null,514)
on conflict (id) do update set woo_id = excluded.woo_id, slug = excluded.slug, name = excluded.name, description = excluded.description, parent_id = excluded.parent_id;
commit;
begin;
insert into products (id,woo_id,slug,name,sku,category_id,woo_type,base_price_cents,regular_price_cents,sale_price_cents,short_description,description,description_html,images,image_alts,options,in_stock,woo_url,active) values
(3911,3911,'pennywise-dtf-transfer','Pennywise DTF Transfer',null,552,'simple',400,400,null,null,null,null,array['https://kornfieldonline.com/wp-content/uploads/2025/12/Screenshot_2025-10-09_080646.webp']::text[],array['']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/pennywise-dtf-transfer/',true),
(3909,3909,'boots-on-the-ground-pink','Boots On The Ground (Pink)',null,552,'simple',400,400,null,null,null,null,array['https://kornfieldonline.com/wp-content/uploads/2025/12/boots.webp']::text[],array['']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/boots-on-the-ground-pink/',true),
(3907,3907,'juneteenth-black-history-dtf-transfer','Juneteenth Black History DTF Transfer',null,552,'simple',400,400,null,null,null,null,array['https://kornfieldonline.com/wp-content/uploads/2025/12/44921411-72bd-4451-97cd-be86d85eadee_5f97f7ea-c475-444f-9827-34eb369855ab.webp']::text[],array['']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/juneteenth-black-history-dtf-transfer/',true),
(3905,3905,'teach-love-inspire-dtf-transfers','Teach Love Inspire DTF Transfers',null,552,'simple',100,100,null,null,null,null,array['https://kornfieldonline.com/wp-content/uploads/2025/12/loveteach.webp']::text[],array['']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/teach-love-inspire-dtf-transfers/',true),
(3903,3903,'autism-flower-dtf-transfers','Autism Flower DTF Transfers',null,552,'simple',400,400,null,null,null,null,array['https://kornfieldonline.com/wp-content/uploads/2025/12/a0eddf6b-7e2c-4f7c-aac0-b686391bb86b_dfeda2c6-4005-402e-98e3-dcefe20e1583.webp']::text[],array['']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/autism-flower-dtf-transfers/',true),
(3901,3901,'all-american-dude','All American Dude',null,552,'simple',400,400,null,null,null,null,array['https://kornfieldonline.com/wp-content/uploads/2025/12/AllAmericanDude.webp']::text[],array['']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/all-american-dude/',true),
(3891,3891,'upload-print-ready-gang-sheet','Upload Print Ready Gang Sheet',null,null,'variable',1300,1300,null,null,null,null,array['https://kornfieldonline.com/wp-content/uploads/2025/12/Screenshot2023-12-15110548.webp']::text[],array['']::text[],'[{"name":"Size","values":["22.6 in x 24 in","22.6 in x 36 in","22.6 in x 60 in","22.6 in x 84 in","22.6 in x 120 in","22.6 in x 240 in"]},{"name":"Turnaround Time","values":["Regular (24-48hrs)","Rush (4hrs)"]}]'::jsonb,true,'https://kornfieldonline.com/product/upload-print-ready-gang-sheet/',true),
(3882,3882,'your-custom-dtf-gang-sheet','Your Custom DTF Gang Sheet',null,null,'variable',1300,1300,null,null,null,null,array['https://kornfieldonline.com/wp-content/uploads/2025/12/gangsheet_2_8ea5d234-2a1e-4243-92ad-fdf154caa6ba.webp']::text[],array['']::text[],'[{"name":"Size","values":["22.6in x 24in","22.6in x 36in","22.6in x 60in","22.6in x 84in","22.6in x 120in","22.6in x 240in"]},{"name":"Turnaround Time","values":["Standard (1 business day: Mon - Fri)","Rush (4hrs Mon - Fri)"]},{"name":"Material","values":["Regular DTF Film"]}]'::jsonb,true,'https://kornfieldonline.com/product/your-custom-dtf-gang-sheet/',true),
(3873,3873,'upload-single-dtf-image-by-size','Upload Single DTF Image by Size',null,null,'variable',300,300,null,null,null,null,array['https://kornfieldonline.com/wp-content/uploads/2025/12/CustomDTFTransfer.webp']::text[],array['']::text[],'[{"name":"Size","values":["3in x 22in","6in x 22in","9in x 22in","12in x 22in","15in x 22in","18in x 22in"]},{"name":"Turnaround Time","values":["Standard (1-2 Business Days)","Rush (4hrs Mon - Fri)"]}]'::jsonb,true,'https://kornfieldonline.com/product/upload-single-dtf-image-by-size/',true),
(3436,3436,'vrm','VRM',null,null,'simple',0,0,null,null,null,null,array['https://kornfieldonline.com/wp-content/uploads/2024/06/badge-1b.jpg']::text[],array['']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/vrm/',true),
(3369,3369,'perforated-vehicle-decals','Perforated Vehicle Decals',null,548,'simple',0,0,null,'Vehicle decals printed with UV-resistant ink on micro-perforated vinyl. Allows you to cover entire windows and still see outside them from the inside of your vehicle. A great way to increase brand exposure without obstructing your view!','What Are Rear Window Graphics?

Rear window graphics (also known as perforated car window decals) are specialized decals designed for your vehicle’s rear and side windows. These decals are made using perforated vinyl, a type of vinyl made with tiny holes called micropunctures which makes 50% of the material. The perforation allows the design on the decal to be visible from the outside and see-through from the inside.

Using rear window graphics is a great way to advertise your business or show off a custom design while maintaining clear visibility when looking out your vehicle’s windows. Custom rear window graphics are commonly used to cover the entire rear or side windows on cars, trucks, jeeps, vans, commercial vehicles, semi-trucks, and any other type of vehicle with windows.','<h3 id="what-are">What Are Rear Window Graphics?</h3>
<p>Rear window graphics (also known as perforated car window decals) are specialized decals designed for your vehicle’s rear and side windows. These decals are made using perforated vinyl, a type of vinyl made with tiny holes called micropunctures which makes 50% of the material. The perforation allows the design on the decal to be visible from the outside and see-through from the inside.</p>
<p>Using rear window graphics is a great way to advertise your business or show off a custom design while maintaining clear visibility when looking out your vehicle’s windows. Custom rear window graphics are commonly used to cover the entire rear or side windows on cars, trucks, jeeps, vans, commercial vehicles, semi-trucks, and any other type of vehicle with windows.</p>
<p>&nbsp;</p>
<p><img class="lazy-loaded" src="https://s1-ecp.signs.com/2257/RearWindowGraphics-WhatAre-6843.png" alt="What Are Rear Window Graphics?" data-src="https://s1-ecp.signs.com/2257/RearWindowGraphics-WhatAre-6843.png" /></p>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Perforated-Vehicle-Decal-SQS-3-10710-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Perforated-Vehicle-Decal-SQS-10711-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Perforated-Vehicle-Decal-Material-SQS-10706-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Perforated-Vehicle-Decal-Flower-Shop-SQS-10705-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Perforated-Vehicle-Decal-Signs-com-SQS-10708-1.jpg']::text[],array['','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/perforated-vehicle-decals/',true),
(3350,3350,'yard-signs','Yard Signs',null,514,'simple',0,0,null,'Full-color yard signs printed with weather-resistant UV ink on 4mm corrugated plastic. Wire stakes, metal frames, and more are available for displaying your signs. Great for political campaigns, real estate listings, business advertisements, and more!','What Are Yard Signs?

Our 4mm corrugated plastic yard signs with vertical fluting (fluting is vertical up to 48”) offer a durable and versatile outdoor signage solution. Yard signs can be displayed with optional wire stakes added during the order process, installed in frames (available for 24” x 18” yard signs common to real estate uses), or hung or propped in a variety of ways.

Yard signs are most commonly used on lawns and alongside roads for political advertising, business services promotion, real estate signage, and more. They also work great as informational signs, yard sale signs, announcements, and directing attendees to weddings and other events.

Yard signs can be single- or double-sided, cut to shape, and have wire stakes added for display purposes.

The most common sizes include: 24” x 6”, 24” x 18”, 18” x 12”, 36” x 18”, 2’ x 2’, and 4’ x 4’.','<div class="product-gallery-container ex-6643-sticky">
<div class="subtitle-text">
<div class="sms-wgt-text-image head-container scroll-lazy lazy-loaded">
<div class="wgt-text-title" role="heading">
<h3 id="what-are">What Are Yard Signs?</h3>
</div>
</div>
<div class="body-container reverse-display comp-2col-hl-catalog-container">
<div class="cat-group-container">
<div class="cat-item-container" data-page-id="">
<div class="cat-item-contents scroll-lazy lazy-loaded">
<div class="cat-image-container">
<p>Our 4mm corrugated plastic yard signs with vertical fluting (fluting is vertical up to 48”) offer a durable and versatile outdoor signage solution. Yard signs can be displayed with optional wire stakes added during the order process, installed in frames (available for 24” x 18” yard signs common to real estate uses), or hung or propped in a variety of ways.</p>
<p>Yard signs are most commonly used on lawns and alongside roads for political advertising, business services promotion, real estate signage, and more. They also work great as informational signs, yard sale signs, announcements, and directing attendees to weddings and other events.</p>
<p>Yard signs can be single- or double-sided, cut to shape, and have wire stakes added for display purposes.</p>
<p>The most common sizes include: 24” x 6”, 24” x 18”, 18” x 12”, 36” x 18”, 2’ x 2’, and 4’ x 4’.</p>
<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/1452/Sign-Stakes-3965.jpg" alt="Sign Stakes" data-srcset="https://s1-ecp.signs.com/1452/568x456/Sign-Stakes-3965.jpg 568w" data-src="https://s1-ecp.signs.com/1452/Sign-Stakes-3965.jpg" /></div>
<div class="cat-text-btn-container">
<div class="cat-text "></div>
</div>
</div>
</div>
</div>
</div>
</div>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Yard-signs-real-estate-sqs-11010-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Yard-signs-political-campaign-sqs-11009-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Yard-signs-weather-resistant-sqs-11012-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Yard-signs-vibrant-colors-sqs-11011-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Yard_Sign_Stakes-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Yard-signs-durable-metal-frames-sqs-11007-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/775x475-14262-2-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/signs-advantage-4-1.png']::text[],array['','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/yard-signs/',true),
(3306,3306,'table-covers','Table Covers',null,514,'simple',0,0,null,'Attention-grabbing table covers printed using an advanced dye sublimation process on 6.8 oz polyester fabric. Standard and 3-Sided options available in two different sizes. Fits most standard 6 ft or 8 ft tables and perfect for your next event!','What Are Custom Table Covers?

Turn a simple table into branded marketing material using our custom table covers, also known as table throws. Table covers are reusable, machine washable and made from 6.8 oz. polyester with a vibrant, dye-sublimation- printed design. These table covers are an ideal addition for any trade show, convention, or business event display.

Table covers are specifically suited for use on 6ft or 8ft wide tables and have rounded corners for added visual appeal. With a 3-sided table cover, you can conveniently access the back of your table. Choose standard table cover if you are wanting to completely enclose your table.

With the ability to print on all sides, both the standard and 3-sided table cover will give you the power of instant branding and professional presence at any event, trade show, farmers market or wherever you need a great looking table!','<h3 id="what-are">What Are Custom Table Covers?</h3>
<p>Turn a simple table into branded marketing material using our custom table covers, also known as table throws. Table covers are reusable, machine washable and made from 6.8 oz. polyester with a vibrant, dye-sublimation- printed design. These table covers are an ideal addition for any trade show, convention, or business event display.</p>
<p>Table covers are specifically suited for use on 6ft or 8ft wide tables and have rounded corners for added visual appeal. With a 3-sided table cover, you can conveniently access the back of your table. Choose standard table cover if you are wanting to completely enclose your table.</p>
<p>With the ability to print on all sides, both the standard and 3-sided table cover will give you the power of instant branding and professional presence at any event, trade show, farmers market or wherever you need a great looking table!</p>
<p><img class="lazy-loaded" src="https://s1-ecp.signs.com/1526/what-are-TC-web-749x460-9378.jpg" alt="what-are-TC-web" data-srcset="https://s1-ecp.signs.com/1526/608x373/what-are-TC-web-749x460-9378.jpg 608w" data-src="https://s1-ecp.signs.com/1526/what-are-TC-web-749x460-9378.jpg" /></p>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Table-Covers-Street-Market-10932-2.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Table-Covers-Biology-Club-10928-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Table-Covers-KingLawFirm-10929-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Table-Covers-In-Use-10925-2.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Table-Covers-Safari-10931-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Table-Covers-Front-View-10922-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Table-Covers-Corner-10921-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Table-Covers-Mountain-Land-10930-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/775x475-14262-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/signs-advantage-3-1.png','https://kornfieldonline.com/wp-content/uploads/2024/05/Table-Covers-In-Use-10925-1-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Table-Covers-AIM-4-sided-cover-10924-1-1.jpg']::text[],array['','','','','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/table-covers/',true),
(3290,3290,'step-and-repeat-banners','Step and Repeat Banners',null,514,'simple',0,0,null,'Stunning step and repeat banners printed with in full color with dye sublimation on 9 oz polyester fabric. Includes durable frame with interconnecting poles that can be set up in no time. Primarily used indoors at trade shows, conferences, weddings, and other events.','What Are Step and Repeat Banners?

Often referred to as backdrops, step and repeat banners are typically used as a backdrop for photos at trade shows and other events. They are comprised of one or more repeating logos, hence the name step-and-repeat.

They are a great way to advertise sponsors at an event as well as providing a great place for attendees to take pictures. They provide a great non-intrusive form of advertising.','<h3 id="what-are">What Are Step and Repeat Banners?</h3>
<p>Often referred to as backdrops, step and repeat banners are typically used as a backdrop for photos at trade shows and other events. They are comprised of one or more repeating logos, hence the name step-and-repeat.</p>
<p>They are a great way to advertise sponsors at an event as well as providing a great place for attendees to take pictures. They provide a great non-intrusive form of advertising.</p>
<p>&nbsp;</p>
<p><img class="lazy-loaded" src="https://s1-ecp.signs.com/2009/what-are-step-and-repeat-banners-8485.jpg" alt="Step And Repeat Banner" data-srcset="https://s1-ecp.signs.com/2009/568x442/what-are-step-and-repeat-banners-8485.jpg 568w" data-src="https://s1-ecp.signs.com/2009/what-are-step-and-repeat-banners-8485.jpg" /></p>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Banner-Case-SQS-10537-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Banner-SQS-10540-1-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Features-SQS-10546-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-SQS-10547-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Logo-SQS-10543-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Banner-Example-SQS-10549-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Corner-SQS-10542-1-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Base-SQS-10545-1-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Pole-SQS-10544-1-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Banner-Poles-SQS-10539-1-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Banner-Hardware-SQS-10538-1-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Case-SQS-10541-1-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Bag-with-Poles-SQS-10548-1-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/775x475-14262-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/signs-advantage-3-1.png']::text[],array['','','','','','','','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/step-and-repeat-banners/',true),
(3282,3282,'retractable-banner-standard','Retractable Banner (Standard)',null,542,'simple',0,0,null,'Vibrant banners made from either 13 oz. smooth vinyl or UV fabric designed to easily expand and retract from a durable metal base. Free carrying case included with every purchase. Available in standard, premium, and deluxe versions.','What are Retractable Banners?

Retractable banners pull out of and retract into an aluminum stand or base for maximum portability. This feature makes these banners the ultimate signage solution for trade shows, events and conferences.

Our retractable banners include the option of printing your graphic and messaging on 13 oz. smooth vinyl or UV fabric. Enhance your presentation with our premium and deluxe options, allowing you to customize the size of your display with the included adjustable pole (standard banners feature a non-adjustable pole). Each banner also comes with a padded carrying case that makes storage and travel a breeze. Optional LED display lights are also available to complete your display.

The durability, portability and ease of use coupled with professional quality printing means your next trade show or event using your retractable banner will be your best yet. Your retractable banner and metal base will last for many events and years to come.','<h3 id="what-are">What are Retractable Banners?</h3>
<div class="highlight-group">
<p class="highlight-text left">Retractable banners pull out of and retract into an aluminum stand or base for maximum portability. This feature makes these banners the ultimate signage solution for trade shows, events and conferences.</p>
<p class="highlight-text left">Our retractable banners include the option of printing your graphic and messaging on 13 oz. smooth vinyl or UV fabric. Enhance your presentation with our premium and deluxe options, allowing you to customize the size of your display with the included adjustable pole (standard banners feature a non-adjustable pole). Each banner also comes with a padded carrying case that makes storage and travel a breeze. Optional LED display lights are also available to complete your display.</p>
<p class="highlight-text left">The durability, portability and ease of use coupled with professional quality printing means your next trade show or event using your retractable banner will be your best yet. Your retractable banner and metal base will last for many events and years to come.</p>
<p><img class="lazy-loaded" src="https://s1-ecp.signs.com/3728/Richards-Tuxedos-7443.jpg" alt="Retractable Banners" data-srcset="https://s1-ecp.signs.com/3728/568x832/Richards-Tuxedos-7443.jpg 568w" data-src="https://s1-ecp.signs.com/3728/Richards-Tuxedos-7443.jpg" /></p>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Retractable-Banner-Standard-Sizing-Chart-15900-2-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Retractable-Banner-Standard-Accessory-LED-Light-15907-2-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Retractable-Banner-Standard-Product-Features-1-Setup-15966-2-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Retractable-Banner-Standard-Product-Features-2-Base-15902-3-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Retractable-Banner-Standard-Product-Features-3-Case-15901-1-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/775x475-14262-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/signs-advantage-4-1.png']::text[],array['','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/retractable-banner-standard/',true),
(3252,3252,'rack-cards','Rack Cards',null,539,'simple',0,0,null,'Professional rack cards digitally printed in full color on 14pt or 16pt cardstock. Comes in multiple sizes with multiple coatings to choose from. Perfect for restaurants, hotels, politics, and other businesses.','EASY TO USE DESIGN TOOL

Create your custom rack cards with our simple design tool. Upload images, create objects, add text, adjust sizing, change color, and so much more!

FREE PROFESSIONAL DESIGN SERVICES

Whether you need help uploading your design or are interested in creating something entirely new, our team of professional graphic designers is here to help. Nothing beats free!','<div class="catalog-item-wrapper">
<div class="catalog-item scroll-lazy lazy-loaded">
<h3 class="wgt-catalog-title">EASY TO USE DESIGN TOOL</h3>
<div class="wgt-catalog-image"><img class="thumbnail-image lazy-loaded" src="https://s1-ecp.signs.com/sms/WallDecals-DesignTool@2x-100-3996.jpg" alt="EASY TO USE DESIGN TOOL" data-src="https://s1-ecp.signs.com/sms/WallDecals-DesignTool@2x-100-3996.jpg" /></div>
<div class="wgt-details">Create your custom rack cards with our simple design tool. Upload images, create objects, add text, adjust sizing, change color, and so much more!</div>
</div>
</div>
<div class="catalog-item-wrapper">
<div class="catalog-item scroll-lazy lazy-loaded">
<h3 class="wgt-catalog-title">FREE PROFESSIONAL DESIGN SERVICES</h3>
<div class="wgt-catalog-image"><img class="thumbnail-image lazy-loaded" src="https://s1-ecp.signs.com/sms/WallDecals-DesignServices@2x-100-4011.jpg" alt="FREE PROFESSIONAL DESIGN SERVICES" data-src="https://s1-ecp.signs.com/sms/WallDecals-DesignServices@2x-100-4011.jpg" /></div>
<div class="wgt-details">Whether you need help uploading your design or are interested in creating something entirely new, our team of professional graphic designers is here to help. Nothing beats free!</div>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Rack-card-close-up-glossy-SQS-10386-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Rack-card-on-windshield-SQS-10389-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Rack-cards-in-travel-office-SQS-10394-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Rack-cards-stacked-SQS-10396-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Rack-cards-double-sided-SQS-10390-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Rack-card-front-and-back-2-SQS-10388-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Rack-cards-front-and-back-2-SQS-10391-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Rack-cards-front-and-back-SQS-10392-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Rack-card-close-up-SQS-10387-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/775x475-14262-2-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/signs-advantage-2-1.png']::text[],array['','','','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/rack-cards/',true),
(3240,3240,'promotional-magnets','Promotional Magnets',null,537,'simple',0,0,null,'Highly distributable promotional magnets are digitally printed in full color. Made from 17 pt. magnetic vinyl, you can order sets for your office or organization, campaign, or as promotional material for your clients.','EASY TO USE DESIGN TOOL

Create your promotional magnets with the easiest and simplest design tool in the signage industry. Upload images, create objects, add text, adjust sizing, change color, and so much more!

FREE PROFESSIONAL DESIGN SERVICES

Whether you need help uploading your design or are interested in creating something entirely new, our team of professional graphic designers is here to help. Nothing beats free!','<div class="catalog-item-wrapper">
<div class="catalog-item scroll-lazy lazy-loaded">
<h3 class="wgt-catalog-title">EASY TO USE DESIGN TOOL</h3>
<div class="wgt-catalog-image"><img class="thumbnail-image lazy-loaded" src="https://s1-ecp.signs.com/sms/WallDecals-DesignTool@2x-100-3996.jpg" alt="EASY TO USE DESIGN TOOL" data-src="https://s1-ecp.signs.com/sms/WallDecals-DesignTool@2x-100-3996.jpg" /></div>
<div></div>
<div class="wgt-details">Create your promotional magnets with the easiest and simplest design tool in the signage industry. Upload images, create objects, add text, adjust sizing, change color, and so much more!</div>
<div></div>
</div>
</div>
<div class="catalog-item-wrapper">
<div class="catalog-item scroll-lazy lazy-loaded">
<h3 class="wgt-catalog-title">FREE PROFESSIONAL DESIGN SERVICES</h3>
<div class="wgt-catalog-image"><img class="thumbnail-image lazy-loaded" src="https://s1-ecp.signs.com/sms/WallDecals-DesignServices@2x-100-4011.jpg" alt="FREE PROFESSIONAL DESIGN SERVICES" data-src="https://s1-ecp.signs.com/sms/WallDecals-DesignServices@2x-100-4011.jpg" /></div>
<div></div>
<div class="wgt-details">Whether you need help uploading your design or are interested in creating something entirely new, our team of professional graphic designers is here to help. Nothing beats free!</div>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Promotional-Magnets-0013-calender-year-info-on-fridge-10913-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Promotional-Magnets-0018-office-magnet-on-metal-cabinet-10918-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Promotional-Magnets-0017-Business-card-style-magnet-multiple-10917-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Promotional-Magnets-0019-travel-ad-magnet-10919-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Promotional-Magnets-0014-calendar-year-info-front-view-10914-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Promotional-Magnets-0015-Calendar-bent-10915-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/775x475-14262-2-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/signs-advantage-3-1.png']::text[],array['','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/promotional-magnets/',true),
(3214,3214,'pop-up-displays','Pop Up Displays',null,536,'simple',0,0,null,'Eye-catching pop up displays printed using full color dye sublimation on 8.8 oz tension polyester fabric. Includes durable pop up frame with locking support arms. Primarily used indoors for trade shows, photo backdrops and media events.','What are Pop Up Displays?

Pop up displays are comprised of two parts: the frame and the tension fabric. The plastic frame ‘pops up’ and the tension fabric is then stretched around it. The final product results in a large sign perfect for trade shows, conventions, and other similar events.

There are many benefits to pop up displays. They provide a great backdrop for your booth. They can display large amounts of information, both pictures and text. They can be set up and taken down in a matter of minutes. On top of all that, they can be easily transported from one event to the next using the carrying case (included in all orders).','<h3 id="what-are">What are Pop Up Displays?</h3>
<p>Pop up displays are comprised of two parts: the frame and the tension fabric. The plastic frame &#8216;pops up&#8217; and the tension fabric is then stretched around it. The final product results in a large sign perfect for trade shows, conventions, and other similar events.</p>
<p>There are many benefits to pop up displays. They provide a great backdrop for your booth. They can display large amounts of information, both pictures and text. They can be set up and taken down in a matter of minutes. On top of all that, they can be easily transported from one event to the next using the carrying case (included in all orders).</p>
<p><img class="lazy-loaded" src="https://s1-ecp.signs.com/1839/What-Are-Pop-Up-Displays-web-630x610-9524.jpg" alt="Pop up display with man standing in front" data-srcset="https://s1-ecp.signs.com/1839/568x549/What-Are-Pop-Up-Displays-web-630x610-9524.jpg 568w" data-src="https://s1-ecp.signs.com/1839/What-Are-Pop-Up-Displays-web-630x610-9524.jpg" /></p>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-3-SQS-10350-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-size-comparison-SQS-10364-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-close-up-SQS-10355-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-top-corner-SQS-10367-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-lights-2-SQS-10362-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-with-lights-SQS-10369-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-lights-SQS-10363-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-light-plug-SQS-10360-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-case-handles-SQS-10352-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-light-SQS-10361-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-case-SQS-10354-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-in-case-SQS-10359-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-collapsed-frame-SQS-10356-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-frame-close-up-SQS-10357-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-frame-SQS-10358-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-backside-SQS-10351-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Pop-up-display-top-frame-SQS-10368-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/775x475-14262-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/signs-advantage-2-1.png']::text[],array['','','','','','','','','','','','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/pop-up-displays/',true),
(3185,3185,'opaque-window-clings','Opaque Window Clings',null,534,'simple',0,0,null,'Add flexibility to your storefront’s style with opaque window clings. These are made with 0.17″-inch thick vinyl and can be easily removed and repositioned on smooth surfaces. Say goodbye to messy adhesives!','What Are Opaque Window Clings?

Window clings (sometimes known as static clings or static window clings) are similar to decals as they are printed onto a thin white vinyl material that can be easily applied to a smooth surface. Unlike decals, however, window clings stick to glass and other smooth surfaces without any adhesive. No sticky adhesive means no mess plus the benefit of being able to reuse and reposition your cling as you please. Opaque window clings are the perfect choice for temporary signage.

Opaque window clings are printed in full color with high resolution digital UV Ink. Having a brilliant print means you can proudly display a fantastic design in minutes with an opaque window cling. Although these window clings are not intended for vehicle use or other exterior applications, they provide excellent window signage for any occasion.','<div class="cat-text-btn-container">
<div class="cat-text ">
<div class="section-content-text">
<h3 id="what-are">What Are Opaque Window Clings?</h3>
<p>Window clings (sometimes known as static clings or static window clings) are similar to decals as they are printed onto a thin white vinyl material that can be easily applied to a smooth surface. Unlike decals, however, window clings stick to glass and other smooth surfaces without any adhesive. No sticky adhesive means no mess plus the benefit of being able to reuse and reposition your cling as you please. Opaque window clings are the perfect choice for temporary signage.</p>
<p>Opaque window clings are printed in full color with high resolution digital UV Ink. Having a brilliant print means you can proudly display a fantastic design in minutes with an opaque window cling. Although these window clings are not intended for vehicle use or other exterior applications, they provide excellent window signage for any occasion.</p>
</div>
</div>
</div>
<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/2905/cling-8899%20(1).png" alt="Opaque Window Clings" data-srcset="https://s1-ecp.signs.com/2905/608x415/cling-8899%20(1).png 608w" data-src="https://s1-ecp.signs.com/2905/cling-8899 (1).png" /></div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-Inside-Glass-10883-2.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-Outside-Glass-10890-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-Soup-10893-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-Inside-Glass-10883-1-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-Folded-10881-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-Smoothies-10892-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-Sale-10891-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-Store-Hours-10894-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-July-4-Hours-10889-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-Holiday-Sale-10882-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-Bakery-10878-1.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Opaque-Window-Cling-Dental-10879-1.jpg']::text[],array['','','','','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/opaque-window-clings/',true),
(3181,3181,'metal-prints','Metal Prints',null,533,'simple',0,0,null,'Display Your Print Where & How You Want

Rich, Vibrant Color Infused Into Your Print

Prints That Will Last A Lifetime','CUSTOM METAL PRINTS

Turn your picture or photo into a metal print that brilliantly brings to life that captured moment! Your picture will be infused into .045” aluminum through dye-sublimation printing for a vibrant and long lasting metal print that is both scratch and abrasion resistant. These custom metal prints feature outstanding clarity and resolution that is truly unrivaled as a home decor option.','<div class="sms-wgt-text-image head-container scroll-lazy lazy-loaded">
<div class="wgt-text-title" role="heading">
<h2>CUSTOM METAL PRINTS</h2>
</div>
</div>
<div class="sms-wgt-text-image image-container custom-metal-prints-img scroll-lazy lazy-loaded">
<div class="wgt-text-image"><img class="lazy-loaded" src="https://s1-ecp.signs.com/1072/section-secondary-img1-1286.jpg" alt="" data-src="https://s1-ecp.signs.com/1072/section-secondary-img1-1286.jpg" /></div>
</div>
<div class="sms-wgt-text-image body-container scroll-lazy lazy-loaded">
<div class="wgt-text-content">Turn your picture or photo into a metal print that brilliantly brings to life that captured moment! Your picture will be infused into .045” aluminum through dye-sublimation printing for a vibrant and long lasting metal print that is both scratch and abrasion resistant. These custom metal prints feature outstanding clarity and resolution that is truly unrivaled as a home decor option.</div>
</div>
<div id="upload_btn" class="sms-wgt-btn upload-btn-container"></div>','{}','{}','[]'::jsonb,true,'https://kornfieldonline.com/product/metal-prints/',true),
(3127,3127,'mesh-banners','Mesh Banners',null,532,'simple',0,0,null,'Weatherproof and Highly Durable 8 oz. Mesh Vinyl – Quick turnaround – 30% Perforated Mesh

Digitally printed mesh banners so strong they best the wind. Created with 8 oz. vinyl mesh material, our mesh banners are perfect for outdoor ad display, warning signs, and more.','What Are Mesh Banners?

Designed to endure strong winds, mesh banners are created with a net-like pattern that allows wind and gale to breeze through without damaging the material. They are typically hung on chain-linked fences to display ads and event details, but they can also be used for a variety of purposes and in different settings. Setting up is easy too! Our mesh banners can be customized with grommets or pole pockets to suit your location needs.

Our mesh banners have a vinyl to holes ratio of 70:30, which means 70% of the material is printable vinyl while 30% is comprised of holes. You may expect some transparency or what might look like a “muted appearance” from mesh banners compared with standard vinyl ones which are more vibrant. This is a common occurrence across all printing services and printing companies, but you can trust that we will only deliver high quality signs every single time.','<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/1675/MeshBannerRolledMeshBanner@2x-6657.png" alt="Rolled Mesh Banners" data-srcset="https://s1-ecp.signs.com/1675/568x308/MeshBannerRolledMeshBanner@2x-6657.png 568w" data-src="https://s1-ecp.signs.com/1675/MeshBannerRolledMeshBanner@2x-6657.png" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">
<h3 id="what_are">What Are Mesh Banners?</h3>
<p>Designed to endure strong winds, mesh banners are created with a net-like pattern that allows wind and gale to breeze through without damaging the material. They are typically hung on chain-linked fences to display ads and event details, but they can also be used for a variety of purposes and in different settings. Setting up is easy too! Our mesh banners can be customized with grommets or pole pockets to suit your location needs.</p>
<p>Our mesh banners have a vinyl to holes ratio of 70:30, which means 70% of the material is printable vinyl while 30% is comprised of holes. You may expect some transparency or what might look like a &#8220;muted appearance&#8221; from mesh banners compared with standard vinyl ones which are more vibrant. This is a common occurrence across all printing services and printing companies, but you can trust that we will only deliver high quality signs every single time.</p>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Mesh-Banner-Perforation-775x475-16427.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Mesh-banner-fence-SQS-10165.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Mesh-Banner-Construction-775x475-16430.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Mesh-Banner-Festival-775x475-2-16426.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Mesh-Banner-Sports-775x475-original-16431.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Mesh-Banner-Weatherproof-775x475-16428.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Mesh-Banner-Edge-Types-775x475-16429.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Mesh-Banner-Grommets-775x475-2-16433.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Mesh-Banner-Hanging-Accessories-775x475-16432.jpg']::text[],array['','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/mesh-banners/',true),
(3118,3118,'car-truck-magnets','Car & Truck Magnets',null,531,'simple',0,0,null,'Easy to Install – Damage-Free Removal – Weather-Proof

Advertise your business or upcoming event with our car and truck magnets. Made from heavy-duty and long-lasting materials, we guarantee that these vehicle magnets will stick for the long haul.','What Are Car Magnets?

Thin yet strong, car magnets can be attached to flat, smooth magnetic vehicle surfaces for advertising and growing your business on-the-go. Affordable, wind-tested, and durable custom car magnets are the perfect choice for removable signage on personal or business vehicles.

Car magnets are 100% customizable and paint-safe so you can design your own magnet, stick them on a car or truck, peel them off, and reuse them again and again. With our world class printers, you can rest assured your magnet will be fade-resistant and will look great on your vehicle. No minimum order required.','<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/2778/CarMagnets2018-WhatAreCarMagnets-4726.png" alt="Car Magnets" data-srcset="https://s1-ecp.signs.com/2778/568x458/CarMagnets2018-WhatAreCarMagnets-4726.png 568w" data-src="https://s1-ecp.signs.com/2778/CarMagnets2018-WhatAreCarMagnets-4726.png" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">
<h2 id="what-are">What Are Car Magnets?</h2>
<p>Thin yet strong, car magnets can be attached to flat, smooth magnetic vehicle surfaces for advertising and growing your business on-the-go. Affordable, wind-tested, and durable custom car magnets are the perfect choice for removable signage on personal or business vehicles.</p>
<p>Car magnets are 100% customizable and paint-safe so you can design your own magnet, stick them on a car or truck, peel them off, and reuse them again and again. With our world class printers, you can rest assured your magnet will be fade-resistant and will look great on your vehicle. No minimum order required.</p>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Magnet-Product-Features-1-15884.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Magnet-Product-Features-2-15885.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Magnets-Hero-CarMagnet-SQS-10264.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Magnet-In-Context-1-15882.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Magnets-PoliticalMagnet-SQS-10270.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Magnet-In-Context-3-15883.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Magnet-Product-Features-3-15886.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Magnet-Product-Features-4-15887.jpg']::text[],array['','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/car-truck-magnets/',true),
(3106,3106,'floor-decals','Floor Decals',null,530,'simple',0,0,null,'Durable – Removable – Certified Slip Resistant

Durable indoor floor decals with laminate protection and certified slip resistance. Printed with fade-resistant UV ink on 3.4 mil calendered vinyl with a protective laminate coating. Provide directions, advertise sales, direct traffic and more with a custom floor decal!','What are Floor Decals?

Floor decals are adhesive graphics made from 3.4 mil vinyl and are primarily used for advertising in your retail store or business location. These thin, yet resilient decals come with as certified slip resistance feature and are durable enough to withstand constant foot traffic without being a hazard or nuisance. They are perfect for in-store promotions, seasonal sales, wayfinding signs, and much more.

These custom vinyl floor graphics are easily installed on non-porous surfaces such as hardwood, tiles (without grout lines underneath), laminated flooring, and sealed concrete. Before installing a floor sticker, you should ensure that the surface has been properly cleaned and prepared for the decal. Our floor decals can last up to 3-5 years with proper care but can also be easily removed after a short period if needed.','<div class="cat-image-container"></div>
<div class="cat-text-btn-container">
<div class="cat-text ">
<h3 id="what_are">What are Floor Decals?</h3>
<p>Floor decals are adhesive graphics made from 3.4 mil vinyl and are primarily used for advertising in your retail store or business location. These thin, yet resilient decals come with as certified slip resistance feature and are durable enough to withstand constant foot traffic without being a hazard or nuisance. They are perfect for in-store promotions, seasonal sales, wayfinding signs, and much more.</p>
<p>These custom vinyl floor graphics are easily installed on non-porous surfaces such as hardwood, tiles (without grout lines underneath), laminated flooring, and sealed concrete. Before installing a floor sticker, you should ensure that the surface has been properly cleaned and prepared for the decal. Our floor decals can last up to 3-5 years with proper care but can also be easily removed after a short period if needed.</p>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Floor-Decal-SQS-10071201.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/775x475-Floor-Decal-Mock-13596.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Floor-decal-grocery-store-SQS-10067.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Floor-decal-restaurant-SQS-10070.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Floor-decal-in-use-SQS-10068.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Floor-decal-wood-SQS-10073.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Floor-decals-aisle-SQS-10074.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Floor-decal-fitness-SQS-10065.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Floor-decal-wedding-SQS-10072.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Floor-decals-cement-SQS-10076.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Floor-decal-cement-SQS-10062.jpg']::text[],array['','','','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/floor-decals/',true),
(3096,3096,'giant-check','Giant Check',null,529,'simple',0,0,null,'Dry Erase Laminate Option ? Quality Printing – Quick Turnaround

Professional giant checks made from 3/16″ thick paper-faced foam board. Fully customizable and great for contests, donations & other marketing events.','A dry erase big check let’s you take your fully customized design to the next level. Big check presentations have never been so easy when you can write in any award amount, name or reason for the celebration. Present a novelty giant check that will create long lasting memories. Dry erase giant checks are designed to be reusable?perfect for annual awards presented by foundations, companies, and more.

Dry Erase Details

Dry erase laminate over printed giant check

Writes on clear, wipes away clean

Order any size

Reusable','<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/2099/SampleCheck-Mock-7843.jpg" alt="Dry Erase Check" data-srcset="https://s1-ecp.signs.com/2099/568x908/SampleCheck-Mock-7843.jpg 568w" data-src="https://s1-ecp.signs.com/2099/SampleCheck-Mock-7843.jpg" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">
<p>A dry erase big check let&#8217;s you take your fully customized design to the next level. Big check presentations have never been so easy when you can write in any award amount, name or reason for the celebration. Present a novelty giant check that will create long lasting memories. Dry erase giant checks are designed to be reusable?perfect for annual awards presented by foundations, companies, and more.</p>
<h4>Dry Erase Details</h4>
<ul>
<li>Dry erase laminate over printed giant check</li>
<li>Writes on clear, wipes away clean</li>
<li>Order any size</li>
<li>Reusable</li>
</ul>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Easy-to-Clean-Giant-Check-16389.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Giant-Checks-10876.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/First-Place-Giant-Check-16387.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Charity-Giant-Check-16388.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Giant-Checks-Girl-Winner-10869.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Giant-Check-Dry-Erase-Laminate-Comparison-14842.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Custom-Sizes-Giant-Checks-16390.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Foam-Board-Material-for-Giant-Checks-16392.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Dry-Erase-Kit-for-Giant-Checks-16391.jpg']::text[],array['','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/giant-check/',true),
(3085,3085,'gatorboard-signs','Gatorboard Signs',null,528,'simple',0,0,null,'Any Custom Size ? Quality Printing – Quick Turnaround

Sturdy gatobrboard signs printed with UV ink on 3/16″ gatorfoam board. Order a gatorboard sign for a long lasting, durable and cost-effective indoor sign. Custom gatorboard signs are commonly used for vibrant indoor displays.','What are Gatorboard Signs?

Bring to life any retail display or business presentation with our gatorboard signs. Made from a lightweight polystyrene core and high-quality rigid paper faces, our 3/16? gatorboard is the perfect solution for temporary and permanent retail signage, storefront displays, and decorative pieces. We directly print your design onto the face of the material using UV ink, providing a clean & professional look. The official name for gatorboard is Gatorfoam Board, but it is more commonly known as gatorboard.

This indoor sign will upgrade your store, business, or home and is durable enough for reuse. Every gatorboard sign is printed using vibrant UV ink, making for a visually-appealing, yet cost-effective sign. We print your design directly on the gatorboard material to give you a long lasting sign to display for years to come.','<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/2498/What-Are-Gatorboard-Signs-9816.jpg" alt="What are Gatorboard Signs?" data-srcset="https://s1-ecp.signs.com/2498/568x157/What-Are-Gatorboard-Signs-9816.jpg 568w" data-src="https://s1-ecp.signs.com/2498/What-Are-Gatorboard-Signs-9816.jpg" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">
<h2 id="what-are">What are Gatorboard Signs?</h2>
<p>Bring to life any retail display or business presentation with our gatorboard signs. Made from a lightweight polystyrene core and high-quality rigid paper faces, our 3/16? gatorboard is the perfect solution for temporary and permanent retail signage, storefront displays, and decorative pieces. We directly print your design onto the face of the material using UV ink, providing a clean &amp; professional look. The official name for gatorboard is Gatorfoam Board, but it is more commonly known as gatorboard.</p>
<p>This indoor sign will upgrade your store, business, or home and is durable enough for reuse. Every gatorboard sign is printed using vibrant UV ink, making for a visually-appealing, yet cost-effective sign. We print your design directly on the gatorboard material to give you a long lasting sign to display for years to come.</p>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Gatorboard-7-SQS-9940.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Gatorboard-8-SQS-9941.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Gatorboard-4-SQS-9937.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Gatorboard-6-SQS-9939.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Gatorboard-3-SQS-9936.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Gatorboard-5-SQS-9938.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Gatorboard-2-SQS-9935.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Gatorboard-9-SQS-9942.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Gatorboard-10-SQS-9943.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Gatorboard-ultraboard-mounted-SQS-9944.jpg']::text[],array['','','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/gatorboard-signs/',true),
(3075,3075,'foam-board-signs','Foam Board Signs',null,527,'simple',0,0,null,'Any Custom Size ? Double-Sided Printing – Quick Turnaround

Design foam board signs you can easily setup and display outdoors. Print on both sides for maximum exposure and add dry erase laminate to write real-time updates.','What Are Foam Board Signs?

Foam boards or foamcore signs, offer a perfect blend of portability and professionalism. Thanks to their lightweight and compact design, you won?t have problems carrying them to your next presentation venue or displaying them in multiple store locations. They’re an excellent choice for creating large visual aids for meetings or for informing customers of specials. You can also use them for your indoor signages.','<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/2310/FoamBoardWhatAreFoamBoard-5579.png" alt="What are Foam Board Signs?" data-src="https://s1-ecp.signs.com/2310/FoamBoardWhatAreFoamBoard-5579.png" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">
<div class="display-only-container">
<h3 id="what-are">What Are Foam Board Signs?</h3>
<p>Foam boards or foamcore signs, offer a perfect blend of portability and professionalism. Thanks to their lightweight and compact design, you won?t have problems carrying them to your next presentation venue or displaying them in multiple store locations. They&#8217;re an excellent choice for creating large visual aids for meetings or for informing customers of specials. You can also use them for your indoor signages.</p>
</div>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Foamboard-Material-775x475-15013.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Foamboard-Hero-1-10934.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Foamboard-chart-display-10937.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Foamboard-menu-10939.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Foamboard-event-775x475-2-15011.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Foamboard-Vibrant-775x745-15012.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/foamboard-dry-erase-comarison-14841.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Foamboard-Double-Sided-775x475-15014.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Foamboard-Command-Strip-775x475-15015.jpg']::text[],array['','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/foam-board-signs/',true),
(3065,3065,'custom-flags','Custom Flags',null,526,'simple',0,0,null,'100% Custom – Long Lasting – Quick Turnaround

Showcase your support with custom flags. Our high quality 4 oz. polyester flags are printed using an advanced dye-sublimation process that produces vibrant color and offers fade-resistance. Display using grommets or optional flag mounts and poles.','Display
Installing a flag onto a standard flagpole or porch kit is a quick and simple process. The grommets on your flag will allow attachment to most flagpoles with clips or hooks. Adjust the clips to match the locations of the grommets to ensure the flag is pulled taut at the edge. When displaying without a flagpole, use string, rope, or zip ties to loop through the grommets to secure it in place. We offer a 72″ aluminum flag pole that is 1″ in diameter and consists of two pieces connected together. The pole comes with anti wrap clips and a spinnable top section to prevent your flag from tangling. It also has an adjustable bottom clip, allowing you to attach any flag up to 36″ in height. Additionally we offer an aluminum flag mount that works with any standard 1″ diameter flag pole. Flag mounts also come with the screws and plastic anchors, helping you with a quick and simple installation. Flag poles and flag mounts can be purchased separately or together alongside any custom flag purchase.

Care
The 4 oz. polyester allows for simple cleaning and caring of the flag. If the flag is dirty, clean using a damp cloth. Avoid using hard cleaning products (such as bleach); hard cleaning products may damage the quality of your flag?s design. The flag can also be machine washed on a low cycle using cold water. After washing, allow the flag to air dry (do not use a tumble dryer to dry the flag). We recommend properly storing your flag when it is not displayed. Fold the flag and place it on a shelf above the ground to ensure it is not stepped on. Avoid placing objects on top of the flag. Any wrinkles in the flag should come out while displaying in the sun or heat.','<div class="cat-text-btn-container">
<div class="cat-text ">
<div class="install-title">Display</div>
<div class="install-content">Installing a flag onto a standard flagpole or porch kit is a quick and simple process. The grommets on your flag will allow attachment to most flagpoles with clips or hooks. Adjust the clips to match the locations of the grommets to ensure the flag is pulled taut at the edge. When displaying without a flagpole, use string, rope, or zip ties to loop through the grommets to secure it in place. We offer a 72&#8243; aluminum flag pole that is 1&#8243; in diameter and consists of two pieces connected together. The pole comes with anti wrap clips and a spinnable top section to prevent your flag from tangling. It also has an adjustable bottom clip, allowing you to attach any flag up to 36&#8243; in height. Additionally we offer an aluminum flag mount that works with any standard 1&#8243; diameter flag pole. Flag mounts also come with the screws and plastic anchors, helping you with a quick and simple installation. Flag poles and flag mounts can be purchased separately or together alongside any custom flag purchase.</div>
<p>&nbsp;</p>
<div class="install-title">Care</div>
<div class="install-content">The 4 oz. polyester allows for simple cleaning and caring of the flag. If the flag is dirty, clean using a damp cloth. Avoid using hard cleaning products (such as bleach); hard cleaning products may damage the quality of your flag?s design. The flag can also be machine washed on a low cycle using cold water. After washing, allow the flag to air dry (do not use a tumble dryer to dry the flag). We recommend properly storing your flag when it is not displayed. Fold the flag and place it on a shelf above the ground to ensure it is not stepped on. Avoid placing objects on top of the flag. Any wrinkles in the flag should come out while displaying in the sun or heat.</div>
</div>
</div>
<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/2117/updated-flag-pole-6370.jpg" alt="updated-flag-pole" data-srcset="https://s1-ecp.signs.com/2117/608x719/updated-flag-pole-6370.jpg 608w" data-src="https://s1-ecp.signs.com/2117/updated-flag-pole-6370.jpg" /></div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Custom-Flag-Garage-13700.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Custom-Flag-Hero-Summer-Sale3-13703.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Custom-Flag-Coffee-Shop-13704.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/SIGNS_20Custom20Flag_Size_Spec20Image_2-scaled.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Custom-Flag-High-Shool-Basketball-Gym-13707.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Custom-Flag-Double-Sided-Printing-Available-13705.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Custom-Flag-Pole-and-Mount-13701.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Custom-Flags-DegreeFlag-10659.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Custom-Flags-Vibrant-Print-Quality-with-Fade-Resistant-Ink-13702.jpg']::text[],array['','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/custom-flags/',true),
(3054,3054,'feather-flag-banners','Feather Flag Banners',null,525,'simple',0,0,null,'Quick Production – Exceptional Quality – Fast Turnaround

100% Customizable

Single- or Double-sided

Indoor and Outdoor Use

Our custom feather flag banners are made from 4 oz. polyester fabric. We bring your unique design to life using a full-color dye-sublimation digital printing process. Choose from four popular sizes and four different bases depending on your intended use.','What are Feather Flags?

Feather flag banners, also known as flag signs, are the perfect outdoor and indoor signage solution for drawing attention to your business, product, or promotion. The flag is made from a 4 oz. polyester, which is weather-resistant and highly durable, making it perfect for outdoor use. The pole set is made with lightweight aluminum and fiberglass poles for durability.

The flag can be placed in grass or soil using the ground stake. We also offer additional base options that will allow the flag to be displayed on hard surfaces and indoors.

Click the links below for the design templates for each size if you plan on designing your custom feather flag before uploading them to our design tool.','<div class="cat-text-btn-container">
<div class="cat-text ">
<div class="highlight-section">
<div class="highlight-group">
<h2 id="what-are" class="highlight-header">What are Feather Flags?</h2>
<p class="highlight-text">Feather flag banners, also known as flag signs, are the perfect outdoor and indoor signage solution for drawing attention to your business, product, or promotion. The flag is made from a 4 oz. polyester, which is weather-resistant and highly durable, making it perfect for outdoor use. The pole set is made with lightweight aluminum and fiberglass poles for durability.</p>
<p class="highlight-text">The flag can be placed in grass or soil using the ground stake. We also offer additional base options that will allow the flag to be displayed on hard surfaces and indoors.</p>
<p class="highlight-text">Click the links below for the design templates for each size if you plan on designing your custom feather flag before uploading them to our design tool.</p>
</div>
</div>
</div>
</div>
<div class="cat-image-container"><img class="feather-flags lazy-loaded" src="https://s1-ecp.signs.com/3704/FeatherFlag2018RedBarnFlag-4440.png" alt="Feather Flags" data-src="https://s1-ecp.signs.com/3704/FeatherFlag2018RedBarnFlag-4440.png" /></div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Feather-flags-SQS-10024.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Feather-Flag-Images-Car-Wash2-16436.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Feather-Flag-Car-Sale2-16438.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Feather-Flag-Open-House-1-16434.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Feather-Flag-Vibrance-mock-16439.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Feather-Flag-Single-v-Double-Sided-16440.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Feather-Flag-Quick-Assembly-16435.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Feather-Flag-Indoor-V-Outdoor2-16437.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Feather-Flag-Multiple-Bases2-16441.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Feather-flag-size-comparison-SQS-10030.jpg']::text[],array['','','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/feather-flag-banners/',true),
(3052,3052,'falconboard-signs','Falconboard Signs',null,524,'simple',0,0,null,'Quick Production – Exceptional Quality – Fast Turnaround

High-quality custom fabric banners made from 6.8 oz. polyester with a dye-sublimated print. Free sewn hem and grommets for hanging. Great for indoor use in event centers, retail stores, offices, churches, and more!','What Are Fabric Banners?

Fabric banners are cloth banners made with 100% polyester, washable, and wrinkle-resistant fabric. They?re composed of thin and tightly woven threads, making them ultra-durable and lightweight. The 6.8 oz. polyester features minimal light reflection with a light sheen that enhances the dye-sublimated printed design and overall print quality of fabric banners. Signs.com?s fabric banners are seamless up to 9.5? x 50?, allowing you to get the size you need for nearly any application.

With their aesthetic appeal, multiple display options, and fully custom printing, fabric banners suit various indoor settings such as churches, retail stores, events, and more.','<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/2316/FabricBanner-SmoothieBanner@3x-6901.png" alt="Fabric Banners" data-srcset="https://s1-ecp.signs.com/2316/568x535/FabricBanner-SmoothieBanner@3x-6901.png 568w" data-src="https://s1-ecp.signs.com/2316/FabricBanner-SmoothieBanner@3x-6901.png" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">
<h2 id="what-are">What Are Fabric Banners?</h2>
<p>Fabric banners are cloth banners made with 100% polyester, washable, and wrinkle-resistant fabric. They?re composed of thin and tightly woven threads, making them ultra-durable and lightweight. The 6.8 oz. polyester features minimal light reflection with a light sheen that enhances the dye-sublimated printed design and overall print quality of fabric banners. Signs.com?s fabric banners are seamless up to 9.5? x 50?, allowing you to get the size you need for nearly any application.</p>
<p>With their aesthetic appeal, multiple display options, and fully custom printing, fabric banners suit various indoor settings such as churches, retail stores, events, and more.</p>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Fabric-Banners-business-design-with-logo-sqs-10735.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Fabric-banner-finishing-options-sqs-10731.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Fabric-Banners-ballet-image-printed-with-text-sqs-10734.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Fabric-banner-pole-pocket-sqs-10732.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Fabric-banner-sqs-10733.jpg']::text[],array['','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/falconboard-signs/',true),
(3047,3047,'fabric-banners','Fabric Banners',null,523,'simple',0,0,null,'Quick Production – Exceptional Quality – Fast Turnaround

High-quality custom fabric banners made from 6.8 oz. polyester with a dye-sublimated print. Free sewn hem and grommets for hanging. Great for indoor use in event centers, retail stores, offices, churches, and more!','What Are Fabric Banners?

Fabric banners are cloth banners made with 100% polyester, washable, and wrinkle-resistant fabric. They?re composed of thin and tightly woven threads, making them ultra-durable and lightweight. The 6.8 oz. polyester features minimal light reflection with a light sheen that enhances the dye-sublimated printed design and overall print quality of fabric banners. Signs.com?s fabric banners are seamless up to 9.5? x 50?, allowing you to get the size you need for nearly any application.

With their aesthetic appeal, multiple display options, and fully custom printing, fabric banners suit various indoor settings such as churches, retail stores, events, and more.','<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/2316/FabricBanner-SmoothieBanner@3x-6901.png" alt="Fabric Banners" data-srcset="https://s1-ecp.signs.com/2316/568x535/FabricBanner-SmoothieBanner@3x-6901.png 568w" data-src="https://s1-ecp.signs.com/2316/FabricBanner-SmoothieBanner@3x-6901.png" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">
<h2 id="what-are">What Are Fabric Banners?</h2>
<p>Fabric banners are cloth banners made with 100% polyester, washable, and wrinkle-resistant fabric. They?re composed of thin and tightly woven threads, making them ultra-durable and lightweight. The 6.8 oz. polyester features minimal light reflection with a light sheen that enhances the dye-sublimated printed design and overall print quality of fabric banners. Signs.com?s fabric banners are seamless up to 9.5? x 50?, allowing you to get the size you need for nearly any application.</p>
<p>With their aesthetic appeal, multiple display options, and fully custom printing, fabric banners suit various indoor settings such as churches, retail stores, events, and more.</p>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Fabric-banner-sqs-10733.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Fabric-banner-finishing-options-sqs-10731.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Fabric-Banners-ballet-image-printed-with-text-sqs-10734.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Fabric-banner-pole-pocket-sqs-10732.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Fabric-banner-sqs-10733.jpg']::text[],array['','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/fabric-banners/',true),
(3038,3038,'clear-window-decals','Clear Window Decals',null,522,'simple',0,0,null,'Weatherproof & Water-resistant ? Fast Turnaround ? Budget-friendly

Sophisticated messaging that sticks. Our clear window decals are made with premium quality adhesive and perfect for your storefront?s glass surfaces and more.','What Are Clear Window Decals?

A clear window decal is an image or graphic that is printed directly onto a sheet of transparent 3 mil vinyl material. These decals are transparent anywhere that does not contain your design, allowing you to display your logo or message on your window, glass door, or storefront without entirely obstructing your view.

Clear vinyl window decals are intended for both indoor and outdoor use. The ideal surface they are meant to be used on is glass, but they may also be used on electronic equipment, refrigerators, aluminum, stainless steel, plastics, or laminated surfaces. These decals are commonly used for business/storefront advertising, retail locations, displaying store hours, window decor, product promotion, window signage, and office branding.','<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/3292/ClearWindowDecalClearDecal-5056.png" alt="What Are Clear Window Decals" data-srcset="https://s1-ecp.signs.com/3292/568x672/ClearWindowDecalClearDecal-5056.png 568w" data-src="https://s1-ecp.signs.com/3292/ClearWindowDecalClearDecal-5056.png" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">
<h2 id="what-are">What Are Clear Window Decals?</h2>
<p>A clear window decal is an image or graphic that is printed directly onto a sheet of transparent 3 mil vinyl material. These decals are transparent anywhere that does not contain your design, allowing you to display your logo or message on your window, glass door, or storefront without entirely obstructing your view.</p>
<p>Clear vinyl window decals are intended for both indoor and outdoor use. The ideal surface they are meant to be used on is glass, but they may also be used on electronic equipment, refrigerators, aluminum, stainless steel, plastics, or laminated surfaces. These decals are commonly used for business/storefront advertising, retail locations, displaying store hours, window decor, product promotion, window signage, and office branding.</p>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Clear-Window-Decal-Hero-775x475-16449201.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Clear-Window-Decal-Material-775x475-16454.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Clear-Window-Decal-Cosmetic-775x475-16451.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Clear-Window-Decal-Laundry-775x475-16450.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Clear-Window-Decal-Print-Surfaces-775x475-16448.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Clear-Window-Decal-Installation-775x475-16452.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Clear-Window-Decal-Vibrant-775x475-3-16453.jpg']::text[],array['','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/clear-window-decals/',true),
(3033,3033,'clear-window-clings','Clear Window Clings',null,521,'simple',0,0,null,'No Order Minimums – Custom Sizes – Fast Turnaround

Display your decorative graphics on clear window clings. Designs are printed on transparent, repositionable, and protective UV ink that clings on the surface without using an adhesive. You can easily apply, remove, and update the temporary clear window cling on your storefront. Upload a design or start with a free template to personalize the details for your custom printing order.','What Are Clear Window Clings?

Completely customizable and easily repositionable, window clings are designed for installing on windows in less than a minute. Made from an optically clear vinyl material, clear window clings are designed to seamlessly showcase logos, fonts, and designs without messy adhesive. No adhesive, no problem. Window clings are designed for non-adhesive application while providing a secure ?cling? to the window, making for easy placement, removal, and repositioning or re-use. Custom window clings can be displayed on glass, metal, plastic, or any other non-porous surface for temporary or long-term use.

From customization to printing services, we cover every detail of your display requirements. Order your clear window clings today and enjoy affordable bulk printing prices.','<div class="cat-text-btn-container">
<div class="cat-text ">
<div class="highlight-section">
<div class="highlight-group">
<h2 id="what-are" class="highlight-header">What Are Clear Window Clings?</h2>
<p class="highlight-text">Completely customizable and easily repositionable, window clings are designed for installing on windows in less than a minute. Made from an optically clear vinyl material, clear window clings are designed to seamlessly showcase logos, fonts, and designs without messy adhesive. No adhesive, no problem. Window clings are designed for non-adhesive application while providing a secure ?cling? to the window, making for easy placement, removal, and repositioning or re-use. Custom window clings can be displayed on glass, metal, plastic, or any other non-porous surface for temporary or long-term use.</p>
<p>From customization to printing services, we cover every detail of your display requirements. Order your clear window clings today and enjoy affordable bulk printing prices.</p>
</div>
</div>
</div>
</div>
<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/2765/What-are-Clings-6833.png" alt="Clear window cling example showing thickness of vinyl material" data-srcset="https://s1-ecp.signs.com/2765/608x405/What-are-Clings-6833.png 608w" data-src="https://s1-ecp.signs.com/2765/What-are-Clings-6833.png" /></div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Clear-Window-Cling-Install2-10850.jpeg','https://kornfieldonline.com/wp-content/uploads/2024/05/Clear-Window-Cling-PeelingBacking-16484.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Clear-Window-Cling-Repositionable-and-Reusable-16485.jpg']::text[],array['','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/clear-window-clings/',true),
(3009,3009,'backdrops','Backdrops',null,519,'simple',0,0,null,'3 Standard Sizes – Indoor and Outdoor – Fast Turnaround

Backdrops printed with in full color with dye sublimation on 9 oz polyester fabric. Includes durable frame with interconnecting poles that can be set up in no time. Primarily used indoors at trade shows, conferences, weddings, and other events.','Why Should You Print Backdrops?

No event is complete without a backdrop that guests can flock to and take pictures for their social platforms. As the popular Internet phrase goes, ?pics or it didn?t happen?. Conferences, red carpets, tradeshows, festivals, concerts ? it doesn?t matter if it?s a formal or casual activity: a custom backdrop turns every photo opportunity into a keepsake meant to be shown off.

Having a backdrop as part of the d?cor also emphasizes your event theme and enhances the overall look of the venue. Apart from turning any space into a makeshift photo booth, it can also be used as a background for speakers to keep the audience?s focus on the stage.

Backdrops are also a subtle way to promote sponsors and partners. You can use their brand logos to create a pattern. If you?re holding an internal company event, include your tagline or company values! Once the activity?s finished, you can store it in the free carrying case for future use or use it as office decor.

Since our custom backdrop size is up to 8 ft. x 10 ft., which can fit up to four people, photo studios can order them without the stand to use as backgrounds for portrait shots.','<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/2009/what-are-step-and-repeat-banners-8485.jpg" alt="Step And Repeat Banner" data-srcset="https://s1-ecp.signs.com/2009/568x442/what-are-step-and-repeat-banners-8485.jpg 568w" data-src="https://s1-ecp.signs.com/2009/what-are-step-and-repeat-banners-8485.jpg" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">
<h3 id="what-are">Why Should You Print Backdrops?</h3>
<p>No event is complete without a backdrop that guests can flock to and take pictures for their social platforms. As the popular Internet phrase goes, ?pics or it didn?t happen?. Conferences, red carpets, tradeshows, festivals, concerts ? it doesn?t matter if it?s a formal or casual activity: a custom backdrop turns every photo opportunity into a keepsake meant to be shown off.</p>
<p>Having a backdrop as part of the d?cor also emphasizes your event theme and enhances the overall look of the venue. Apart from turning any space into a makeshift photo booth, it can also be used as a background for speakers to keep the audience?s focus on the stage.</p>
<p>Backdrops are also a subtle way to promote sponsors and partners. You can use their brand logos to create a pattern. If you?re holding an internal company event, include your tagline or company values! Once the activity?s finished, you can store it in the free carrying case for future use or use it as office decor.</p>
<p>Since our custom backdrop size is up to 8 ft. x 10 ft., which can fit up to four people, photo studios can order them without the stand to use as backgrounds for portrait shots.</p>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Signs_Backdrop_Product_Image_PDP_C_424-x-259.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Signs_Backdrop_Product_Image_PDP_B_424-x-259.63.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Signs_Backdrop_Product_Image_Gallery.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Banner-SQS-10540.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Corner-SQS-10542.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Base-SQS-10545.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Pole-SQS-10544.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Banner-Poles-SQS-10539.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Banner-Hardware-SQS-10538.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Bag-with-Poles-SQS-10548.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Step-and-Repeat-Case-SQS-10541.jpg']::text[],array['','','','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/backdrops/',true),
(2998,2998,'aluminum-signs','Aluminum Signs',null,518,'simple',0,0,null,'Weather Resistant – Vibrant – Fast Turnaround

Whether it?s to give directions, promote products and services, or to advertise your chosen candidate, these durable metal signs that can withstand heat, hail, and rain will surely get your message noticed!

Customizable shapes and sizes

Rust-and weather-resistant

Print today, ship tomorrow','Our aluminum signs are made of two pre-painted sheets of .008″ aluminum with a solid polyethylene core (for a total thickness of approximately 1/13?). They are weather-resistant and work great for a variety of uses including property, retail, manufacturing, and real estate signage.

Additional customization options available for aluminum signs include cutting signs to shape, drilling holes for easy hanging, and single or double-sided printing.

We offer a wide range of sizes for aluminum signs, and you can customize the dimensions according to your preference. Some of the most common sizes are 12″ x 12?, 24″ x 6″, 18″ x 24″, 2′ x 2′, and 4′ x 4′.','<div class="cat-text-btn-container">
<div class="cat-text ">
<div class="highlight-section">
<div class="highlight-group">
<p class="highlight-text">Our aluminum signs are made of two pre-painted sheets of .008&#8243; aluminum with a solid polyethylene core (for a total thickness of approximately 1/13?). They are weather-resistant and work great for a variety of uses including property, retail, manufacturing, and real estate signage.</p>
<p class="highlight-text">Additional customization options available for aluminum signs include cutting signs to shape, drilling holes for easy hanging, and single or double-sided printing.</p>
<p class="highlight-text">We offer a wide range of sizes for aluminum signs, and you can customize the dimensions according to your preference. Some of the most common sizes are 12&#8243; x 12?, 24&#8243; x 6&#8243;, 18&#8243; x 24&#8243;, 2&#8242; x 2&#8242;, and 4&#8242; x 4&#8242;.</p>
</div>
</div>
</div>
</div>
<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/3768/Signs-Aluminum-2017-02-2372.png" alt="aluminum signs" data-srcset="https://s1-ecp.signs.com/3768/608x192/Signs-Aluminum-2017-02-2372.png 608w" data-src="https://s1-ecp.signs.com/3768/Signs-Aluminum-2017-02-2372.png" /></div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Aluminum-Hero-775x475-15033.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Aluminum-restaurant-775x475-15035.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Aluminum-parking-775x475-2-15034.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/standard-1-15055.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Aluminum-Waterproof-775x475-15032.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Aluminum-Vibrant-775x475-15031.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/aluminum-lamination-comparison-14839.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Aluminum-Custom-Shape-775x475-15028.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Aluminum-Material-775x475-15030.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Aluminum-Drilled-Holes-775x475-2-15027.jpg']::text[],array['','','','','','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/aluminum-signs/',true),
(2991,2991,'a-frame-signs','A-Frame Signs',null,517,'simple',0,0,null,'Durable – Reusable – Portable – Weather Resistant

Durable A-Frame signs including custom graphics applied to a sturdy plastic frame. Easily collapsible and portable. Perfect for outdoor and sidewalk advertising.','What is an A-Frame Signage?

A-Frame signs, also known as sandwich board signs, are an easy and affordable way to advertise your business or event. The durable, thick plastic frame allows you to use them both indoors and outdoors in any conditions except extreme weather. They are also effortless to set up, take down, and move from one location to another as needed.

Both our Standard and Premium A-Frame signs come with corrugated plastic inserts where your graphic or artwork is printed. With the standard A-Frame sign, the graphic is attached to the frame using Velcro strips on each corner. Meanwhile, the premium A-Frame graphic can easily slide in and out using tabs on the sides of the frame to keep it in place. When you use A-frame signs, you can order multiple printed inserts and change your messaging in seconds as often as you like!','<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/1611/AFrameArtboard-17@2x-6801.png" alt="A-Frame Artboard" data-srcset="https://s1-ecp.signs.com/1611/568x568/AFrameArtboard-17@2x-6801.png 568w" data-src="https://s1-ecp.signs.com/1611/AFrameArtboard-17@2x-6801.png" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">
<h2 id="what_are">What is an A-Frame Signage?</h2>
<p>A-Frame signs, also known as sandwich board signs, are an easy and affordable way to advertise your business or event. The durable, thick plastic frame allows you to use them both indoors and outdoors in any conditions except extreme weather. They are also effortless to set up, take down, and move from one location to another as needed.</p>
<p>Both our Standard and Premium A-Frame signs come with corrugated plastic inserts where your graphic or artwork is printed. With the standard A-Frame sign, the graphic is attached to the frame using Velcro strips on each corner. Meanwhile, the premium A-Frame graphic can easily slide in and out using tabs on the sides of the frame to keep it in place. When you use A-frame signs, you can order multiple printed inserts and change your messaging in seconds as often as you like!</p>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Premium-A-Frame-Beach-Rentals-775x475-14585.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Premium-A-Frame-FoodTruck-775x475-14586.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Durable-A-Frame-775x475-2-16286.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/A-Frames-Composite-Hero-775x475-14591.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Standard-A-Frame-Arrow-775x475-14510.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/A-Frame-Pathos-Cafe-13419.jpg']::text[],array['','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/a-frame-signs/',true),
(2984,2984,'acrylic-signs','Acrylic Signs',null,516,'simple',0,0,null,'Resilient Acrylic Material ? Fast Turnaround

Say your message loud and clear with stunning acrylic signs. We print your design in full color with vibrant UV ink that stays bright for years. Perfect for indoor and outdoor use of businesses, offices, and more.','What Are Acrylic Signs?

Acrylic signs are made from a colorless, transparent, durable cast polymer and is a perfect substitute for traditional glass. Because of their depth, clarity, and resilience, they are often used as lobby, directional, and architectural signage.

Acrylic signs are made with UV ink printed directly onto the material. However, they can also be used as rigid substrates for attaching vinyl lettering or print films like opaque and clear window decals.

Acrylic signs are an excellent choice if you want to add a simple yet sophisticated look to any office, business, or professional setting. They are 100% customizable and one of the best ways to showcase your logo or brand.','<div class="cat-text-btn-container">
<div class="cat-text ">
<div class="display-only-container">
<h3 id="what_are">What Are Acrylic Signs?</h3>
<p>Acrylic signs are made from a colorless, transparent, durable cast polymer and is a perfect substitute for traditional glass. Because of their depth, clarity, and resilience, they are often used as lobby, directional, and architectural signage.</p>
<p>Acrylic signs are made with UV ink printed directly onto the material. However, they can also be used as rigid substrates for attaching vinyl lettering or print films like opaque and clear window decals.</p>
<p>Acrylic signs are an excellent choice if you want to add a simple yet sophisticated look to any office, business, or professional setting. They are 100% customizable and one of the best ways to showcase your logo or brand.</p>
</div>
</div>
</div>
<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/1812/WestminsterAcrylic-Web-4563.png" alt="Westminster Acrylic Signs" data-srcset="https://s1-ecp.signs.com/1812/608x516/WestminsterAcrylic-Web-4563.png 608w" data-src="https://s1-ecp.signs.com/1812/WestminsterAcrylic-Web-4563.png" /></div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Acrylic-Lobby-16069.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Acrylic-Standoffs-16071.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Acrylic-Hero-16068.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Acrylic-Room-Name-16070.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Acrylic-Directory-With-Logo-16067.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Acrylic-Vibrant-16072.jpg']::text[],array['','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-signs/',true),
(2977,2977,'vinyl-banners','Vinyl Banners',null,514,'simple',0,0,null,'Long Lasting ? Fast Turnaround

Custom vinyl banners printed with fade-resistant UV ink on durable 13 oz or 18 oz vinyl. Includes free grommets and a welded hem for added strength. Perfect for both indoor and outdoor use for businesses, events or any special occasion.','Durability
perfect for indoor and outdoor use

Our custom printed banners are made from 13 or 18 ounce, 100% vinyl material. They are manufactured with a weft inserted knit or an internal scrim for greater strength and durability, allowing for both indoor and outdoor usage in all types of weather.

Quality Production
from material to print to packaging

We start with the finest quality banner material and produce your design on world-class large format commercial printers using an eco-friendly four color print method with weather, fade, and abrasion resistant UV ink leaving your banner with gorgeous, vibrant colors.

Produced Fast. Shipped Free*
next day production & free shipping

We know that time is money and we don?t like to leave you waiting. Production of your banner starts just moments after you order and is produced and shipped the next business day. And we offer free ground shipping on all banner orders over $99.

Best-in-Class Guarantees
starting with your 100% satisfaction

Not sure if you?ll like it? Your banner is backed by our 100% satisfaction guarantee. Think you can find the same product at a better price elsewhere? We have a price match guarantee. We?ve got you covered.','<div class="cat-item-container" data-page-id="">
<div class="cat-item-contents scroll-lazy lazy-loaded">
<div class="cat-title-container">
<div class="cat-title">Durability</div>
<div class="cat-subtitle">perfect for indoor and outdoor use</div>
</div>
<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/sms/hammer-1134.png" alt="Durability icon showing hammer" data-src="https://s1-ecp.signs.com/sms/hammer-1134.png" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">Our custom printed banners are made from 13 or 18 ounce, 100% vinyl material. They are manufactured with a weft inserted knit or an internal scrim for greater strength and durability, allowing for both indoor and outdoor usage in all types of weather.</div>
</div>
</div>
</div>
<div class="cat-item-container" data-page-id="">
<div class="cat-item-contents scroll-lazy lazy-loaded">
<div class="cat-title-container">
<div class="cat-title">Quality Production</div>
<div class="cat-subtitle">from material to print to packaging</div>
</div>
<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/sms/award-1135.png" alt="Quality production icon showing a medal with number 1" data-src="https://s1-ecp.signs.com/sms/award-1135.png" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">We start with the <a href="https://www.signs.com/blog/banner-material-comparison-signage-101/">finest quality banner material</a> and produce your design on world-class large format commercial printers using an eco-friendly four color print method with weather, fade, and abrasion resistant UV ink leaving your banner with gorgeous, vibrant colors.</div>
</div>
</div>
</div>
<div class="cat-item-container" data-page-id="">
<div class="cat-item-contents scroll-lazy lazy-loaded">
<div class="cat-title-container">
<div class="cat-title">Produced Fast. Shipped Free*</div>
<div class="cat-subtitle">next day production &amp; free shipping</div>
</div>
<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/sms/fast-1136.png" alt="Produced Fast Icon showing a stick figure sprinting" data-src="https://s1-ecp.signs.com/sms/fast-1136.png" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">We know that time is money and we don?t like to leave you waiting. Production of your banner starts just moments after you order and is produced and shipped the next business day. And we offer free ground shipping on all banner orders over $99.</div>
</div>
</div>
</div>
<div class="cat-item-container" data-page-id="">
<div class="cat-item-contents scroll-lazy lazy-loaded">
<div class="cat-title-container">
<div class="cat-title">Best-in-Class Guarantees</div>
<div class="cat-subtitle">starting with your 100% satisfaction</div>
</div>
<div class="cat-image-container"><img class="lazy-loaded" src="https://s1-ecp.signs.com/sms/star-1137.png" alt="Best in class Icon" data-src="https://s1-ecp.signs.com/sms/star-1137.png" /></div>
<div class="cat-text-btn-container">
<div class="cat-text ">Not sure if you?ll like it? Your banner is backed by our 100% satisfaction guarantee. Think you can find the same product at a better price elsewhere? We have a price match guarantee. We?ve got you covered.</div>
</div>
</div>
</div>',array['https://kornfieldonline.com/wp-content/uploads/2024/05/Vinyl_Banner.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Rolled-Banner-sqs-9981.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Church-Banner-sqs-9974.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/Northwestern-Mutual-Banner-sqs-9979.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/In-Context-3-Happy-Birthday-16479.jpg','https://kornfieldonline.com/wp-content/uploads/2024/05/In-Context-5-Event-16480.jpg']::text[],array['','','','','','']::text[],'[]'::jsonb,true,'https://kornfieldonline.com/product/vinyl-banners/',true),
(2312,2312,'leatherette-plaques-llp6912','Leatherette Plaques – LLP6912','LLP6912',493,'simple',3000,3000,null,'Black/Silver 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','Black/Silver 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Black/Silver 9&#8243; x 12&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP6912-e7785aa6.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp6912/',true),
(2310,2310,'leatherette-plaques-llp6810','Leatherette Plaques – LLP6810','LLP6810',493,'simple',2600,2600,null,'Black/Silver 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','Black/Silver 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Black/Silver 8&#8243; x 10&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP6810-d16a418d.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp6810/',true),
(2308,2308,'leatherette-plaques-llp679','Leatherette Plaques – LLP679','LLP679',493,'simple',2300,2300,null,'Black/Silver 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','Black/Silver 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Black/Silver 7&#8243; x 9&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP679-9f4113cf.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp679/',true),
(2306,2306,'leatherette-plaques-llp61013','Leatherette Plaques – LLP61013','LLP61013',493,'simple',3400,3400,null,'Black/Silver 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','Black/Silver 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Black/Silver 10 1/2&#8243; x 13&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP61013-3d77a597.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp61013/',true),
(2304,2304,'leatherette-plaques-llp5912','Leatherette Plaques – LLP5912','LLP5912',493,'simple',3000,3000,null,'Gray 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','Gray 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Gray 9&#8243; x 12&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP5912-bfa6ee7f.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp5912/',true),
(2302,2302,'leatherette-plaques-llp5810','Leatherette Plaques – LLP5810','LLP5810',493,'simple',2600,2600,null,'Gray 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','Gray 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Gray 8&#8243; x 10&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP5810-58deccda.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp5810/',true),
(2300,2300,'leatherette-plaques-llp579','Leatherette Plaques – LLP579','LLP579',493,'simple',2300,2300,null,'Gray 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','Gray 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Gray 7&#8243; x 9&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP579-e54d8292.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp579/',true),
(2298,2298,'leatherette-plaques-llp51013','Leatherette Plaques – LLP51013','LLP51013',493,'simple',3400,3400,null,'Gray 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','Gray 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Gray 10 1/2&#8243; x 13&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP51013-4480f85a.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp51013/',true),
(2296,2296,'leatherette-plaques-llp4912','Leatherette Plaques – LLP4912','LLP4912',493,'simple',3000,3000,null,'Rawhide 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','Rawhide 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Rawhide 9&#8243; x 12&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP4912-01c0f8ad.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp4912/',true),
(2294,2294,'leatherette-plaques-llp4810','Leatherette Plaques – LLP4810','LLP4810',493,'simple',2600,2600,null,'Rawhide 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','Rawhide 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Rawhide 8&#8243; x 10&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP4810-0d38499e.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp4810/',true),
(2292,2292,'leatherette-plaques-llp479','Leatherette Plaques – LLP479','LLP479',493,'simple',2300,2300,null,'Rawhide 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','Rawhide 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Rawhide 7&#8243; x 9&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP479-77b89fbb.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp479/',true),
(2290,2290,'leatherette-plaques-llp41013','Leatherette Plaques – LLP41013','LLP41013',493,'simple',3400,3400,null,'Rawhide 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','Rawhide 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Rawhide 10 1/2&#8243; x 13&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP41013-1e9fd950.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp41013/',true),
(2288,2288,'leatherette-plaques-llp3912a','Leatherette Plaques – LLP3912A','LLP3912A',493,'simple',3000,3000,null,'Black/Gold 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','Black/Gold 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Black/Gold 9&#8243; x 12&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP3912A-704575b6.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp3912a/',true),
(2286,2286,'leatherette-plaques-llp3810a','Leatherette Plaques – LLP3810A','LLP3810A',493,'simple',2600,2600,null,'Black/Gold 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','Black/Gold 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Black/Gold 8&#8243; x 10&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP3810A-44beefeb.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp3810a/',true),
(2284,2284,'leatherette-plaques-llp379a','Leatherette Plaques – LLP379A','LLP379A',493,'simple',2300,2300,null,'Black/Gold 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','Black/Gold 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Black/Gold 7&#8243; x 9&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP379A-3c29fa09.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp379a/',true),
(2282,2282,'leatherette-plaques-llp31013a','Leatherette Plaques – LLP31013A','LLP31013A',493,'simple',3300,3300,null,'Black/Gold 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','Black/Gold 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Black/Gold 10 1/2&#8243; x 13&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP31013A-466d66fe.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp31013a/',true),
(2280,2280,'leatherette-plaques-llp2912','Leatherette Plaques – LLP2912','LLP2912',493,'simple',3000,3000,null,'Dark Brown 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','Dark Brown 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Dark Brown 9&#8243; x 12&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP2912-af4e617b.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp2912/',true),
(2278,2278,'leatherette-plaques-llp2810','Leatherette Plaques – LLP2810','LLP2810',493,'simple',2600,2600,null,'Dark Brown 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','Dark Brown 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Dark Brown 8&#8243; x 10&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP2810-82a2a722.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp2810/',true),
(2276,2276,'leatherette-plaques-llp279','Leatherette Plaques – LLP279','LLP279',493,'simple',2250,2250,null,'Dark Brown 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','Dark Brown 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Dark Brown 7&#8243; x 9&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP279-30ae4246.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp279/',true),
(2274,2274,'leatherette-plaques-llp21013','Leatherette Plaques – LLP21013','LLP21013',493,'simple',3400,3400,null,'Dark Brown 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','Dark Brown 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Dark Brown 10 1/2&#8243; x 13&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP21013-b87d68e7.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp21013/',true),
(2272,2272,'leatherette-plaques-llp1912','Leatherette Plaques – LLP1912','LLP1912',493,'simple',3000,3000,null,'Light Brown 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','Light Brown 9″ x 12″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Light Brown 9&#8243; x 12&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP1912-edba76f3.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp1912/',true),
(2270,2270,'leatherette-plaques-llp1810','Leatherette Plaques – LLP1810','LLP1810',493,'simple',2600,2600,null,'Light Brown 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','Light Brown 8″ x 10″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Light Brown 8&#8243; x 10&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP1810-22397e2b.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp1810/',true),
(2268,2268,'leatherette-plaques-llp179','Leatherette Plaques – LLP179','LLP179',493,'simple',2250,2250,null,'Light Brown 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','Light Brown 7″ x 9″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Light Brown 7&#8243; x 9&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP179-b69b2ea3.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp179/',true),
(2266,2266,'leatherette-plaques-llp11013','Leatherette Plaques – LLP11013','LLP11013',493,'simple',3400,3400,null,'Light Brown 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','Light Brown 10 1/2″ x 13″ Laserable Leatherette Plaque

Personalization cost extra.','<p>Light Brown 10 1/2&#8243; x 13&#8243; Laserable Leatherette Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/LLP11013-91c01adc.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/leatherette-plaques-llp11013/',true),
(2264,2264,'perpetual-plaques-wpp84','Perpetual Plaques – WPP84','WPP84',492,'simple',79200,79200,null,'Genuine Walnut Step Edge Perpetual Plaque with 84 Plates

Personalization cost extra.','Genuine Walnut Step Edge Perpetual Plaque with 84 Plates

Personalization cost extra.','<p>Genuine Walnut Step Edge Perpetual Plaque with 84 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WPP84-9cd0c822.jpg']::text[],array['']::text[],'[{"name":"Size","values":["18\" x 24\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-wpp84/',true),
(2262,2262,'perpetual-plaques-wpp72','Perpetual Plaques – WPP72','WPP72',492,'simple',72400,72400,null,'Genuine Walnut Step Edge Perpetual Plaque with 72 Plates

Personalization cost extra.','Genuine Walnut Step Edge Perpetual Plaque with 72 Plates

Personalization cost extra.','<p>Genuine Walnut Step Edge Perpetual Plaque with 72 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WPP72-0696a313.jpg']::text[],array['']::text[],'[{"name":"Size","values":["18\" x 24\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-wpp72/',true),
(2260,2260,'perpetual-plaques-wpp60','Perpetual Plaques – WPP60','WPP60',492,'simple',56600,56600,null,'Genuine Walnut Step Edge Perpetual Plaque with 60 Plates

Personalization cost extra.','Genuine Walnut Step Edge Perpetual Plaque with 60 Plates

Personalization cost extra.','<p>Genuine Walnut Step Edge Perpetual Plaque with 60 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WPP60-1f26be8d.jpg']::text[],array['']::text[],'[{"name":"Size","values":["16\" x 20\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-wpp60/',true),
(2258,2258,'perpetual-plaques-wpp45','Perpetual Plaques – WPP45','WPP45',492,'simple',51200,51200,null,'Genuine Walnut Step Edge Perpetual Plaque with 45 Plates

Personalization cost extra.','Genuine Walnut Step Edge Perpetual Plaque with 45 Plates

Personalization cost extra.','<p>Genuine Walnut Step Edge Perpetual Plaque with 45 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WPP45-8ff0f7bd.jpg']::text[],array['']::text[],'[{"name":"Size","values":["16\" x 20\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-wpp45/',true),
(2256,2256,'perpetual-plaques-wpp36','Perpetual Plaques – WPP36','WPP36',492,'simple',38800,38800,null,'Genuine Walnut Step Edge Perpetual Plaque with 36 Plates

Personalization cost extra.','Genuine Walnut Step Edge Perpetual Plaque with 36 Plates

Personalization cost extra.','<p>Genuine Walnut Step Edge Perpetual Plaque with 36 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WPP36-cc970301.jpg']::text[],array['']::text[],'[{"name":"Size","values":["12\" x 18\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-wpp36/',true),
(2254,2254,'perpetual-plaques-wpp24','Perpetual Plaques – WPP24','WPP24',492,'simple',28800,28800,null,'Genuine Walnut Step Edge Perpetual Plaque with 24 Plates

Personalization cost extra.','Genuine Walnut Step Edge Perpetual Plaque with 24 Plates

Personalization cost extra.','<p>Genuine Walnut Step Edge Perpetual Plaque with 24 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WPP24-6c7f534b.jpg']::text[],array['']::text[],'[{"name":"Size","values":["12\" x 15\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-wpp24/',true),
(2252,2252,'perpetual-plaques-wpp18','Perpetual Plaques – WPP18','WPP18',492,'simple',24000,24000,null,'Genuine Walnut Step Edge Perpetual Plaque with 18 Plates

Personalization cost extra.','Genuine Walnut Step Edge Perpetual Plaque with 18 Plates

Personalization cost extra.','<p>Genuine Walnut Step Edge Perpetual Plaque with 18 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WPP18-0dd750c5.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-wpp18/',true),
(2250,2250,'perpetual-plaques-wpp12','Perpetual Plaques – WPP12','WPP12',492,'simple',19600,19600,null,'Genuine Walnut Step Edge Perpetual Plaque with 12 Plates

Personalization cost extra.','Genuine Walnut Step Edge Perpetual Plaque with 12 Plates

Personalization cost extra.','<p>Genuine Walnut Step Edge Perpetual Plaque with 12 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WPP12-16294b13.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-wpp12/',true),
(2248,2248,'perpetual-plaques-wpp102','Perpetual Plaques – WPP102','WPP102',492,'simple',84000,84000,null,'Genuine Walnut Step Edge Perpetual Plaque with 102 Plates

Personalization cost extra.','Genuine Walnut Step Edge Perpetual Plaque with 102 Plates

Personalization cost extra.','<p>Genuine Walnut Step Edge Perpetual Plaque with 102 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WPP102-fefbd6b9.png']::text[],array['']::text[],'[{"name":"Size","values":["18\" x 24\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-wpp102/',true),
(2246,2246,'perpetual-plaques-rpp84','Perpetual Plaques – RPP84','RPP84',492,'simple',92800,92800,null,'Rosewood Piano Finish Perpetual Plaque with 84 Plates

Personalization cost extra.','Rosewood Piano Finish Perpetual Plaque with 84 Plates

Personalization cost extra.','<p>Rosewood Piano Finish Perpetual Plaque with 84 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RPP84-513285e6.jpg']::text[],array['']::text[],'[{"name":"Size","values":["18\" x 24\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-rpp84/',true),
(2244,2244,'perpetual-plaques-rpp72','Perpetual Plaques – RPP72','RPP72',492,'simple',82800,82800,null,'Rosewood Piano Finish Perpetual Plaque with 72 Plates

Personalization cost extra.','Rosewood Piano Finish Perpetual Plaque with 72 Plates

Personalization cost extra.','<p>Rosewood Piano Finish Perpetual Plaque with 72 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RPP72-c69be5e5.jpg']::text[],array['']::text[],'[{"name":"Size","values":["18\" x 24\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-rpp72/',true),
(2242,2242,'perpetual-plaques-rpp60','Perpetual Plaques – RPP60','RPP60',492,'simple',71200,71200,null,'Rosewood Piano Finish Perpetual Plaque with 60 Plates

Personalization cost extra.','Rosewood Piano Finish Perpetual Plaque with 60 Plates

Personalization cost extra.','<p>Rosewood Piano Finish Perpetual Plaque with 60 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RPP60-625dd5c9.jpg']::text[],array['']::text[],'[{"name":"Size","values":["16\" x 20\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-rpp60/',true),
(2240,2240,'perpetual-plaques-rpp45','Perpetual Plaques – RPP45','RPP45',492,'simple',60800,60800,null,'Rosewood Piano Finish Perpetual Plaque with 45 Plates

Personalization cost extra.','Rosewood Piano Finish Perpetual Plaque with 45 Plates

Personalization cost extra.','<p>Rosewood Piano Finish Perpetual Plaque with 45 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RPP45-83d64273.jpg']::text[],array['']::text[],'[{"name":"Size","values":["16\" x 20\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-rpp45/',true),
(2238,2238,'perpetual-plaques-rpp24','Perpetual Plaques – RPP24','RPP24',492,'simple',32800,32800,null,'Rosewood Piano Finish Perpetual Plaque with 24 Plates

Personalization cost extra.','Rosewood Piano Finish Perpetual Plaque with 24 Plates

Personalization cost extra.','<p>Rosewood Piano Finish Perpetual Plaque with 24 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RPP24-34967c64.jpg']::text[],array['']::text[],'[{"name":"Size","values":["12\" x 15\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-rpp24/',true),
(2236,2236,'perpetual-plaques-rpp18','Perpetual Plaques – RPP18','RPP18',492,'simple',28000,28000,null,'Rosewood Piano Finish Perpetual Plaque with 18 Plates

Personalization cost extra.','Rosewood Piano Finish Perpetual Plaque with 18 Plates

Personalization cost extra.','<p>Rosewood Piano Finish Perpetual Plaque with 18 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RPP18-28c3c396.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-rpp18/',true),
(2234,2234,'perpetual-plaques-rpp12','Perpetual Plaques – RPP12','RPP12',492,'simple',22800,22800,null,'Rosewood Piano Finish Perpetual Plaque with 12 Plates

Personalization cost extra.','Rosewood Piano Finish Perpetual Plaque with 12 Plates

Personalization cost extra.','<p>Rosewood Piano Finish Perpetual Plaque with 12 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RPP12-f2eb2799.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-rpp12/',true),
(2232,2232,'perpetual-plaques-ptp2','Perpetual Plaques – PTP2','PTP2',492,'simple',13600,13600,null,'Cherry Finish Perpetual Plaque with 12 Plates & 3 1/2″ x 5″ Photo Holder

Personalization cost extra.','Cherry Finish Perpetual Plaque with 12 Plates & 3 1/2″ x 5″ Photo Holder

Personalization cost extra.','<p>Cherry Finish Perpetual Plaque with 12 Plates &amp; 3 1/2&#8243; x 5&#8243; Photo Holder</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PTP2-ae035b08.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-ptp2/',true),
(2230,2230,'perpetual-plaques-cpp60','Perpetual Plaques – CPP60','CPP60',492,'simple',42000,42000,null,'Cherry Finish Perpetual Plaque with 60 Plates

Personalization cost extra.','Cherry Finish Perpetual Plaque with 60 Plates

Personalization cost extra.','<p>Cherry Finish Perpetual Plaque with 60 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CPP60-049facd1.jpg']::text[],array['']::text[],'[{"name":"Size","values":["16\" x 20\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-cpp60/',true),
(2228,2228,'perpetual-plaques-cpp45','Perpetual Plaques – CPP45','CPP45',492,'simple',36800,36800,null,'Cherry Finish Perpetual Plaque with 45 Plates

Personalization cost extra.','Cherry Finish Perpetual Plaque with 45 Plates

Personalization cost extra.','<p>Cherry Finish Perpetual Plaque with 45 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CPP45-620e5bab.jpg']::text[],array['']::text[],'[{"name":"Size","values":["16\" x 20\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-cpp45/',true),
(2226,2226,'perpetual-plaques-cpp36','Perpetual Plaques – CPP36','CPP36',492,'simple',31200,31200,null,'Cherry Finish Perpetual Plaque with 36 Plates

Personalization cost extra.','Cherry Finish Perpetual Plaque with 36 Plates

Personalization cost extra.','<p>Cherry Finish Perpetual Plaque with 36 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CPP36-9439f6b6.jpg']::text[],array['']::text[],'[{"name":"Size","values":["15\" x 18\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-cpp36/',true),
(2224,2224,'perpetual-plaques-cpp24','Perpetual Plaques – CPP24','CPP24',492,'simple',24400,24400,null,'Cherry Finish Grooved Perpetual Plaque with 12 Plates

Personalization cost extra.','Cherry Finish Grooved Perpetual Plaque with 12 Plates

Personalization cost extra.','<p>Cherry Finish Grooved Perpetual Plaque with 12 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CPP24-f391b622.jpg']::text[],array['']::text[],'[{"name":"Size","values":["11 3/4\" X 18 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-cpp24/',true),
(2222,2222,'perpetual-plaques-cpp18','Perpetual Plaques – CPP18','CPP18',492,'simple',20000,20000,null,'Cherry Finish Grooved Perpetual Plaque with 18 Plates

Personalization cost extra.','Cherry Finish Grooved Perpetual Plaque with 18 Plates

Personalization cost extra.','<p>Cherry Finish Grooved Perpetual Plaque with 18 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CPP18-ce505627.jpg']::text[],array['']::text[],'[{"name":"Size","values":["11 3/4\" x 15 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-cpp18/',true),
(2220,2220,'perpetual-plaques-cpp12','Perpetual Plaques – CPP12','CPP12',492,'simple',15800,15800,null,'Cherry Finish Grooved Perpetual Plaque with 12 Plates

Personalization cost extra.','Cherry Finish Grooved Perpetual Plaque with 12 Plates

Personalization cost extra.','<p>Cherry Finish Grooved Perpetual Plaque with 12 Plates</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CPP12-28092af9.jpg']::text[],array['']::text[],'[{"name":"Size","values":["11 3/4\" x 12 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/perpetual-plaques-cpp12/',true),
(2218,2218,'wood-plaques-8c604c','Wood Plaques – 8C604C','8C604C',490,'simple',11295,11295,null,'9 1/2″ x 12″ Rosewood Piano Finish Eclipse Plaque with Black Starburst 

Personalization cost extra.','9 1/2″ x 12″ Rosewood Piano Finish Eclipse Plaque with Black Starburst 

Personalization cost extra.','<p>9 1/2&#8243; x 12&#8243; Rosewood Piano Finish Eclipse Plaque with Black Starburst </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C604C-d6761925.png']::text[],array['']::text[],'[{"name":"Size","values":["9 1/2\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c604c/',true),
(2216,2216,'wood-plaques-8c604b','Wood Plaques – 8C604B','8C604B',490,'simple',9400,9400,null,'8 1/2″ X 10″ Rosewood Piano Finish Eclipse Plaque with Black Starburst 

Personalization cost extra.','8 1/2″ X 10″ Rosewood Piano Finish Eclipse Plaque with Black Starburst 

Personalization cost extra.','<p>8 1/2&#8243; X 10&#8243; Rosewood Piano Finish Eclipse Plaque with Black Starburst </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C604B-e4e49218.png']::text[],array['']::text[],'[{"name":"Size","values":["8 1/2\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c604b/',true),
(2214,2214,'wood-plaques-8c604a','Wood Plaques – 8C604A','8C604A',490,'simple',8200,8200,null,'7 1/2″ x 9″ Rosewood Piano Finish Eclipse Plaque with Black Starburst 

Personalization cost extra.','7 1/2″ x 9″ Rosewood Piano Finish Eclipse Plaque with Black Starburst 

Personalization cost extra.','<p>7 1/2&#8243; x 9&#8243; Rosewood Piano Finish Eclipse Plaque with Black Starburst </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C604A-d98304ec.png']::text[],array['']::text[],'[{"name":"Size","values":["7 1/2\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c604a/',true),
(2212,2212,'wood-plaques-8c602c','Wood Plaques – 8C602C','8C602C',490,'simple',14900,14900,null,'10 1/2″ x 14″ Rosewood Finish Scroll Plaque with Black 

Personalization cost extra.','10 1/2″ x 14″ Rosewood Finish Scroll Plaque with Black 

Personalization cost extra.','<p>10 1/2&#8243; x 14&#8243; Rosewood Finish Scroll Plaque with Black </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C602C-0f927a05.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 14\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c602c/',true),
(2210,2210,'wood-plaques-8c602b','Wood Plaques – 8C602B','8C602B',490,'simple',11100,11100,null,'9 1/2″ x 12″ Rosewood Finish Scroll Plaque with Black 

Personalization cost extra.','9 1/2″ x 12″ Rosewood Finish Scroll Plaque with Black 

Personalization cost extra.','<p>9 1/2&#8243; x 12&#8243; Rosewood Finish Scroll Plaque with Black </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C602B-6c2b30d9.png']::text[],array['']::text[],'[{"name":"Size","values":["9 1/2\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c602b/',true),
(2208,2208,'wood-plaques-8c602a','Wood Plaques – 8C602A','8C602A',490,'simple',8600,8600,null,'7 1/2″ x 8 3/4″ Rosewood Finish Scroll Plaque with Black 

Personalization cost extra.','7 1/2″ x 8 3/4″ Rosewood Finish Scroll Plaque with Black 

Personalization cost extra.','<p>7 1/2&#8243; x 8 3/4&#8243; Rosewood Finish Scroll Plaque with Black </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C602A-e3514590.png']::text[],array['']::text[],'[{"name":"Size","values":["7 1/2\" x 8 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c602a/',true),
(2206,2206,'wood-plaques-8c505d','Wood Plaques – 8C505D','8C505D',490,'simple',9800,9800,null,'9″ x 12″ Premium Black Piano Finish Plaque wiht Blue Artist 

Personalization cost extra.','9″ x 12″ Premium Black Piano Finish Plaque wiht Blue Artist 

Personalization cost extra.','<p>9&#8243; x 12&#8243; Premium Black Piano Finish Plaque wiht Blue Artist </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C505D-5d819ead.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c505d/',true),
(2204,2204,'wood-plaques-8c505c','Wood Plaques – 8C505C','8C505C',490,'simple',7300,7300,null,'8″ x 10″ Premium Black Piano Finish Plaque with Blue Artist 

Personalization cost extra.','8″ x 10″ Premium Black Piano Finish Plaque with Blue Artist 

Personalization cost extra.','<p>8&#8243; x 10&#8243; Premium Black Piano Finish Plaque with Blue Artist </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C505C-663fc753.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c505c/',true),
(2202,2202,'wood-plaques-8c505b','Wood Plaques – 8C505B','8C505B',490,'simple',6100,6100,null,'7″ x 9″ Premium Black Piano Finish Plaque with Blue Artist 

Personalization cost extra.','7″ x 9″ Premium Black Piano Finish Plaque with Blue Artist 

Personalization cost extra.','<p>7&#8243; x 9&#8243; Premium Black Piano Finish Plaque with Blue Artist </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C505B-2ba36aaf.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c505b/',true),
(2200,2200,'wood-plaques-8c504d','Wood Plaques – 8C504D','8C504D',490,'simple',10100,10100,null,'9″ x 12″ Rosewood Piano Finish Plaque wht Black Showtime 

Personalization cost extra.','9″ x 12″ Rosewood Piano Finish Plaque wht Black Showtime 

Personalization cost extra.','<p>9&#8243; x 12&#8243; Rosewood Piano Finish Plaque wht Black Showtime </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C504D-9c3a0312.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c504d/',true),
(2198,2198,'wood-plaques-8c504c','Wood Plaques – 8C504C','8C504C',490,'simple',7500,7500,null,'8″ X 10″ Rosewood Piano Finish Plaque with Black Showtime 

Personalization cost extra.','8″ X 10″ Rosewood Piano Finish Plaque with Black Showtime 

Personalization cost extra.','<p>8&#8243; X 10&#8243; Rosewood Piano Finish Plaque with Black Showtime </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C504C-f77acd6f.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c504c/',true),
(2196,2196,'wood-plaques-8c504b','Wood Plaques – 8C504B','8C504B',490,'simple',6300,6300,null,'7″ x 9″ Rosewood Piano Finish Plaque wiht Black Showtime 

Personalization cost extra.','7″ x 9″ Rosewood Piano Finish Plaque wiht Black Showtime 

Personalization cost extra.','<p>7&#8243; x 9&#8243; Rosewood Piano Finish Plaque wiht Black Showtime </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C504B-bafebf11.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c504b/',true),
(2194,2194,'wood-plaques-8c502d','Wood Plaques – 8C502D','8C502D',490,'simple',12500,12500,null,'9″ x 12″ Premium Black Piano Finish Plaque with Blue Rising Star 

Personalization cost extra.','9″ x 12″ Premium Black Piano Finish Plaque with Blue Rising Star 

Personalization cost extra.','<p>9&#8243; x 12&#8243; Premium Black Piano Finish Plaque with Blue Rising Star </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C502D-82bc803b.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c502d/',true),
(2192,2192,'wood-plaques-8c502c','Wood Plaques – 8C502C','8C502C',490,'simple',9300,9300,null,'8″ x 10″ Premium Black Piano Finish Plaque with Blue Rising Star 

Personalization cost extra.','8″ x 10″ Premium Black Piano Finish Plaque with Blue Rising Star 

Personalization cost extra.','<p>8&#8243; x 10&#8243; Premium Black Piano Finish Plaque with Blue Rising Star </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C502C-68d812f0.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c502c/',true),
(2190,2190,'wood-plaques-8c502b','Wood Plaques – 8C502B','8C502B',490,'simple',8000,8000,null,'7″ x 9″ Premium Black Piano Finish Plaque with Blue Rising Star 

Personalization cost extra.','7″ x 9″ Premium Black Piano Finish Plaque with Blue Rising Star 

Personalization cost extra.','<p>7&#8243; x 9&#8243; Premium Black Piano Finish Plaque with Blue Rising Star </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C502B-aadbee73.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c502b/',true),
(2188,2188,'wood-plaques-8c501d','Wood Plaques – 8C501D','8C501D',490,'simple',12500,12500,null,'9″ x 12″ Premium Rosewood Finish Plaque with Red Starburst 

Personalization cost extra.','9″ x 12″ Premium Rosewood Finish Plaque with Red Starburst 

Personalization cost extra.','<p>9&#8243; x 12&#8243; Premium Rosewood Finish Plaque with Red Starburst </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C501D-b795a1d3.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c501d/',true),
(2186,2186,'wood-plaques-8c501c','Wood Plaques – 8C501C','8C501C',490,'simple',9300,9300,null,'8″ x 10″ Premium Rosewood Finish Plaque with Red Starburst 

Personalization cost extra.','8″ x 10″ Premium Rosewood Finish Plaque with Red Starburst 

Personalization cost extra.','<p>8&#8243; x 10&#8243; Premium Rosewood Finish Plaque with Red Starburst </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C501C-73b5774c.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c501c/',true),
(2184,2184,'wood-plaques-8c501b','Wood Plaques – 8C501B','8C501B',490,'simple',8000,8000,null,'7″ x 9″ Premium Rosewood Finish Plaque wiht Red Starburst 

Personalization cost extra.','7″ x 9″ Premium Rosewood Finish Plaque wiht Red Starburst 

Personalization cost extra.','<p>7&#8243; x 9&#8243; Premium Rosewood Finish Plaque wiht Red Starburst </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C501B-8be51099.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c501b/',true),
(2182,2182,'wood-plaques-8c302d','Wood Plaques – 8C302D','8C302D',490,'simple',1950,1950,null,'9″ x 12″ Elegant Cherry Finish Plaque with Light Brown Leatherette 

Personalization cost extra.','9″ x 12″ Elegant Cherry Finish Plaque with Light Brown Leatherette 

Personalization cost extra.','<p>9&#8243; x 12&#8243; Elegant Cherry Finish Plaque with Light Brown Leatherette </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C302D-b19f7e6d.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c302d/',true),
(2180,2180,'wood-plaques-8c302c','Wood Plaques – 8C302C','8C302C',490,'simple',1425,1425,null,'8″ x 10″ Elegant Cherry Finish Plaque with Light Brown Leatherette 

Personalization cost extra.','8″ x 10″ Elegant Cherry Finish Plaque with Light Brown Leatherette 

Personalization cost extra.','<p>8&#8243; x 10&#8243; Elegant Cherry Finish Plaque with Light Brown Leatherette </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C302C-f6a4e01f.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c302c/',true),
(2178,2178,'wood-plaques-8c302b','Wood Plaques – 8C302B','8C302B',490,'simple',1225,1225,null,'7″ x 9″ Elegant Cherry Finish Plaque with Light Brown Leatherette 

Personalization cost extra.','7″ x 9″ Elegant Cherry Finish Plaque with Light Brown Leatherette 

Personalization cost extra.','<p>7&#8243; x 9&#8243; Elegant Cherry Finish Plaque with Light Brown Leatherette </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C302B-e4c60c0e.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c302b/',true),
(2176,2176,'wood-plaques-8c302a','Wood Plaques – 8C302A','8C302A',490,'simple',1050,1050,null,'6″ x 8″ Elegant Cherry Finish Plaque with Light Brown Leatherette 

Personalization cost extra.','6″ x 8″ Elegant Cherry Finish Plaque with Light Brown Leatherette 

Personalization cost extra.','<p>6&#8243; x 8&#8243; Elegant Cherry Finish Plaque with Light Brown Leatherette </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C302A-9b3a9fc9.png']::text[],array['']::text[],'[{"name":"Size","values":["6\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c302a/',true),
(2174,2174,'wood-plaques-8c301d','Wood Plaques – 8C301D','8C301D',490,'simple',3700,3700,null,'Black 9″ x 12″ Piano Finish Plaque with Rawhide Leatherette 

Personalization cost extra.','Black 9″ x 12″ Piano Finish Plaque with Rawhide Leatherette 

Personalization cost extra.','<p>Black 9&#8243; x 12&#8243; Piano Finish Plaque with Rawhide Leatherette </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C301D-f19a7c82.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c301d/',true),
(2172,2172,'wood-plaques-8c301c','Wood Plaques – 8C301C','8C301C',490,'simple',2975,2975,null,'Black 8″ x 10″ Piano Finish Plaque with Rawhide Leatherette 

Personalization cost extra.','Black 8″ x 10″ Piano Finish Plaque with Rawhide Leatherette 

Personalization cost extra.','<p>Black 8&#8243; x 10&#8243; Piano Finish Plaque with Rawhide Leatherette </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C301C-bb8c4648.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c301c/',true),
(2170,2170,'wood-plaques-8c301b','Wood Plaques – 8C301B','8C301B',490,'simple',2525,2525,null,'Black 7″ x 9″ Piano Finish Plaque with Rawhide Leatherette 

Personalization cost extra.','Black 7″ x 9″ Piano Finish Plaque with Rawhide Leatherette 

Personalization cost extra.','<p>Black 7&#8243; x 9&#8243; Piano Finish Plaque with Rawhide Leatherette </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C301B-430b4b80.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c301b/',true),
(2168,2168,'wood-plaques-8c301a','Wood Plaques – 8C301A','8C301A',490,'simple',2400,2400,null,'Black 6″ x 8″ Piano Finish Plaque with Rawhide Leatherette 

Personalization cost extra.','Black 6″ x 8″ Piano Finish Plaque with Rawhide Leatherette 

Personalization cost extra.','<p>Black 6&#8243; x 8&#8243; Piano Finish Plaque with Rawhide Leatherette </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C301A-9f21b385.png']::text[],array['']::text[],'[{"name":"Size","values":["6\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c301a/',true),
(2166,2166,'wood-plaques-8c1004d','Wood Plaques – 8C1004D','8C1004D',490,'simple',7600,7600,null,'9″ x 12″ Cherry Finish Plaque with Red Marbleized 

Personalization cost extra.','9″ x 12″ Cherry Finish Plaque with Red Marbleized 

Personalization cost extra.','<p>9&#8243; x 12&#8243; Cherry Finish Plaque with Red Marbleized </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1004D-232537e0.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1004d/',true),
(2164,2164,'wood-plaques-8c1004c','Wood Plaques – 8C1004C','8C1004C',490,'simple',5400,5400,null,'8″ x 10″ Cherry Finish Plaque with Red Marbleized 

Personalization cost extra.','8″ x 10″ Cherry Finish Plaque with Red Marbleized 

Personalization cost extra.','<p>8&#8243; x 10&#8243; Cherry Finish Plaque with Red Marbleized </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1004C-f90e37a9.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1004c/',true),
(2162,2162,'wood-plaques-8c1004b','Wood Plaques – 8C1004B','8C1004B',490,'simple',4650,4650,null,'7″ x 9″ Cherry Finish Plaque with Red Marbleized 

Personalization cost extra.','7″ x 9″ Cherry Finish Plaque with Red Marbleized 

Personalization cost extra.','<p>7&#8243; x 9&#8243; Cherry Finish Plaque with Red Marbleized </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1004B-7945684f.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1004b/',true),
(2160,2160,'wood-plaques-8c1004a','Wood Plaques – 8C1004A','8C1004A',490,'simple',3400,3400,null,'6″ x 8″ Cherry Finish Plaque with Red Marbleized 

Personalization cost extra.','6″ x 8″ Cherry Finish Plaque with Red Marbleized 

Personalization cost extra.','<p>6&#8243; x 8&#8243; Cherry Finish Plaque with Red Marbleized </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1004A-cab72c21.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1004a/',true),
(2158,2158,'wood-plaques-8c1003d','Wood Plaques – 8C1003D','8C1003D',490,'simple',6900,6900,null,'9″ X 12″ Black Marble Finish Plaque with Black Majestic 

Personalization cost extra.','9″ X 12″ Black Marble Finish Plaque with Black Majestic 

Personalization cost extra.','<p>9&#8243; X 12&#8243; Black Marble Finish Plaque with Black Majestic </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1003D-34b27296.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1003d/',true),
(2156,2156,'wood-plaques-8c1003c','Wood Plaques – 8C1003C','8C1003C',490,'simple',4800,4800,null,'8″ x 10″ Black Marble Finish Plaque with Black Majestic 

Personalization cost extra.','8″ x 10″ Black Marble Finish Plaque with Black Majestic 

Personalization cost extra.','<p>8&#8243; x 10&#8243; Black Marble Finish Plaque with Black Majestic </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1003C-7578cc7f.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1003c/',true),
(2154,2154,'wood-plaques-8c1003b','Wood Plaques – 8C1003B','8C1003B',490,'simple',4000,4000,null,'7″ x 9″ Black Marble Finish Plaque with Black Majestic 

Personalization cost extra.','7″ x 9″ Black Marble Finish Plaque with Black Majestic 

Personalization cost extra.','<p>7&#8243; x 9&#8243; Black Marble Finish Plaque with Black Majestic </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1003B-d6cea8e1.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1003b/',true),
(2152,2152,'wood-plaques-8c1002d','Wood Plaques – 8C1002D','8C1002D',490,'simple',7250,7250,null,'9″ x 12″ Blue Woodgrain Plaque with Blue Rising Star 

Personalization cost extra.','9″ x 12″ Blue Woodgrain Plaque with Blue Rising Star 

Personalization cost extra.','<p>9&#8243; x 12&#8243; Blue Woodgrain Plaque with Blue Rising Star </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1002D-2ada3a71.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1002d/',true),
(2150,2150,'wood-plaques-8c1002c','Wood Plaques – 8C1002C','8C1002C',490,'simple',5050,5050,null,'8″ x 10″ Blue Woodgrain Plaque with Blue Rising Star 

Personalization cost extra.','8″ x 10″ Blue Woodgrain Plaque with Blue Rising Star 

Personalization cost extra.','<p>8&#8243; x 10&#8243; Blue Woodgrain Plaque with Blue Rising Star </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1002C-3d687c10.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1002c/',true),
(2148,2148,'wood-plaques-8c1002b','Wood Plaques – 8C1002B','8C1002B',490,'simple',4200,4200,null,'7″ x 9″ Blue Woodgrain Plaque with Blue Rising Star 

Personalization cost extra.','7″ x 9″ Blue Woodgrain Plaque with Blue Rising Star 

Personalization cost extra.','<p>7&#8243; x 9&#8243; Blue Woodgrain Plaque with Blue Rising Star </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1002B-a0746a1a.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1002b/',true)
on conflict (id) do update set woo_id = excluded.woo_id, slug = excluded.slug, name = excluded.name, sku = excluded.sku, category_id = excluded.category_id, woo_type = excluded.woo_type, base_price_cents = excluded.base_price_cents, regular_price_cents = excluded.regular_price_cents, sale_price_cents = excluded.sale_price_cents, short_description = excluded.short_description, description = excluded.description, description_html = excluded.description_html, images = excluded.images, image_alts = excluded.image_alts, options = excluded.options, in_stock = excluded.in_stock, woo_url = excluded.woo_url, active = excluded.active;
commit;
begin;
insert into products (id,woo_id,slug,name,sku,category_id,woo_type,base_price_cents,regular_price_cents,sale_price_cents,short_description,description,description_html,images,image_alts,options,in_stock,woo_url,active) values
(2146,2146,'wood-plaques-8c1001d','Wood Plaques – 8C1001D','8C1001D',490,'simple',7100,7100,null,'9″ x 12″ Matte Black Finish Plaque with Black Starburst 

Personalization cost extra.','9″ x 12″ Matte Black Finish Plaque with Black Starburst 

Personalization cost extra.','<p>9&#8243; x 12&#8243; Matte Black Finish Plaque with Black Starburst </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1001D-ad68bd49.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1001d/',true),
(2144,2144,'wood-plaques-8c1001c','Wood Plaques – 8C1001C','8C1001C',490,'simple',4950,4950,null,'8″ x 10″ Matte Black Finish Plaque with Black Starburst 

Personalization cost extra.','8″ x 10″ Matte Black Finish Plaque with Black Starburst 

Personalization cost extra.','<p>8&#8243; x 10&#8243; Matte Black Finish Plaque with Black Starburst </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1001C-622dd650.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1001c/',true),
(2142,2142,'wood-plaques-8c1001b','Wood Plaques – 8C1001B','8C1001B',490,'simple',4100,4100,null,'7″ x 9″ Matte Black Finish Plaque with Black Sunburst 

Personalization cost extra.','7″ x 9″ Matte Black Finish Plaque with Black Sunburst 

Personalization cost extra.','<p>7&#8243; x 9&#8243; Matte Black Finish Plaque with Black Sunburst </p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C1001B-47f9ebab.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-8c1001b/',true),
(2140,2140,'wood-plaques-wlp09','Wood Plaques – WLP09','WLP09',490,'simple',4500,4500,null,'9″ Genuine Elmwood Log

Personalization cost extra.','9″ Genuine Elmwood Log

Personalization cost extra.','<p>9&#8243; Genuine Elmwood Log</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WLP09-f03b98f0.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-wlp09/',true),
(2138,2138,'wood-plaques-wlp07','Wood Plaques – WLP07','WLP07',490,'simple',2800,2800,null,'7″ Genuine Elmwood Log

Personalization cost extra.','7″ Genuine Elmwood Log

Personalization cost extra.','<p>7&#8243; Genuine Elmwood Log</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WLP07-93be2de0.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-wlp07/',true),
(2136,2136,'wood-plaques-psh24','Wood Plaques – PSH24','PSH24',490,'simple',10600,10600,null,'14″ x 14″ Rosewood Piano Finish Maltese Cross

Personalization cost extra.','14″ x 14″ Rosewood Piano Finish Maltese Cross

Personalization cost extra.','<p>14&#8243; x 14&#8243; Rosewood Piano Finish Maltese Cross</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PSH24-0deed204.png']::text[],array['']::text[],'[{"name":"Size","values":["14\" x 14\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-psh24/',true),
(2134,2134,'wood-plaques-psh22','Wood Plaques – PSH22','PSH22',490,'simple',9100,9100,null,'12″ x 12″ Rosewood Piano Finish Maltese Cross

Personalization cost extra.','12″ x 12″ Rosewood Piano Finish Maltese Cross

Personalization cost extra.','<p>12&#8243; x 12&#8243; Rosewood Piano Finish Maltese Cross</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PSH22-d6565829.png']::text[],array['']::text[],'[{"name":"Size","values":["12\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-psh22/',true),
(2132,2132,'wood-plaques-psh20','Wood Plaques – PSH20','PSH20',490,'simple',7500,7500,null,'10″ x 10″ Rosewood Piano Finish Maltese Cross

Personalization cost extra.','10″ x 10″ Rosewood Piano Finish Maltese Cross

Personalization cost extra.','<p>10&#8243; x 10&#8243; Rosewood Piano Finish Maltese Cross</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PSH20-fc0927d4.png']::text[],array['']::text[],'[{"name":"Size","values":["10\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-psh20/',true),
(2130,2130,'wood-plaques-psh11','Wood Plaques – PSH11','PSH11',490,'simple',5700,5700,null,'8 1/8″ x 9 3/4″ Rosewood Piano Finish Shield

Personalization cost extra.','8 1/8″ x 9 3/4″ Rosewood Piano Finish Shield

Personalization cost extra.','<p>8 1/8&#8243; x 9 3/4&#8243; Rosewood Piano Finish Shield</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PSH11-ecda5feb.png']::text[],array['']::text[],'[{"name":"Size","values":["8 1/8\" x 9 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-psh11/',true),
(2128,2128,'wood-plaques-psh10','Wood Plaques – PSH10','PSH10',490,'simple',4500,4500,null,'7 1/4″ x 8 3/4″ Rosewood Piano Finish Shield

Personalization cost extra.','7 1/4″ x 8 3/4″ Rosewood Piano Finish Shield

Personalization cost extra.','<p>7 1/4&#8243; x 8 3/4&#8243; Rosewood Piano Finish Shield</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PSH10-9dbb60d7.png']::text[],array['']::text[],'[{"name":"Size","values":["7 1/4\" x 8 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-psh10/',true),
(2126,2126,'wood-plaques-png912','Wood Plaques – PNG912','PNG912',490,'simple',6700,6700,null,'9″ x 12″ Premium Rosewood Piano Finish

Personalization cost extra.','9″ x 12″ Premium Rosewood Piano Finish

Personalization cost extra.','<p>9&#8243; x 12&#8243; Premium Rosewood Piano Finish</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PNG912-7bb836f3.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-png912/',true),
(2124,2124,'wood-plaques-png810','Wood Plaques – PNG810','PNG810',490,'simple',5400,5400,null,'8″ x 10″ Premium Rosewood Piano Finish

Personalization cost extra.','8″ x 10″ Premium Rosewood Piano Finish

Personalization cost extra.','<p>8&#8243; x 10&#8243; Premium Rosewood Piano Finish</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PNG810-4eff86b4.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-png810/',true),
(2122,2122,'wood-plaques-png79','Wood Plaques – PNG79','PNG79',490,'simple',4800,4800,null,'7″ x 9″ Premium Rosewood Piano Finish

Personalization cost extra.','7″ x 9″ Premium Rosewood Piano Finish

Personalization cost extra.','<p>7&#8243; x 9&#8243; Premium Rosewood Piano Finish</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PNG79-2e0bf17c.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-png79/',true),
(2120,2120,'wood-plaques-png1013','Wood Plaques – PNG1013','PNG1013',490,'simple',8700,8700,null,'10 1/2″ x 13″ Premium Rosewood Piano Finish

Personalization cost extra.','10 1/2″ x 13″ Premium Rosewood Piano Finish

Personalization cost extra.','<p>10 1/2&#8243; x 13&#8243; Premium Rosewood Piano Finish</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PNG1013-1ecc75ba.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-png1013/',true),
(2118,2118,'wood-plaques-gwst912','Wood Plaques – GWST912','GWST912',490,'simple',5300,5300,null,'9″ x 12″ Genuine Walnut Step Edge

Personalization cost extra.','9″ x 12″ Genuine Walnut Step Edge

Personalization cost extra.','<p>9&#8243; x 12&#8243; Genuine Walnut Step Edge</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GWST912-61006cd4.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gwst912/',true),
(2116,2116,'wood-plaques-gwst810','Wood Plaques – GWST810','GWST810',490,'simple',4200,4200,null,'8″ x 10″ Genuine Walnut Step Edge

Personalization cost extra.','8″ x 10″ Genuine Walnut Step Edge

Personalization cost extra.','<p>8&#8243; x 10&#8243; Genuine Walnut Step Edge</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GWST810-808b86c0.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gwst810/',true),
(2114,2114,'wood-plaques-gwst79','Wood Plaques – GWST79','GWST79',490,'simple',3200,3200,null,'7″ x 9″ Genuine Walnut Step Edge

Personalization cost extra.','7″ x 9″ Genuine Walnut Step Edge

Personalization cost extra.','<p>7&#8243; x 9&#8243; Genuine Walnut Step Edge</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GWST79-937380d0.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gwst79/',true),
(2112,2112,'wood-plaques-gwst68','Wood Plaques – GWST68','GWST68',490,'simple',2500,2500,null,'6″ x 8″ Genuine Walnut Step Edge

Personalization cost extra.','6″ x 8″ Genuine Walnut Step Edge

Personalization cost extra.','<p>6&#8243; x 8&#8243; Genuine Walnut Step Edge</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GWST68-5dccce4f.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gwst68/',true),
(2110,2110,'wood-plaques-gwst1013','Wood Plaques – GWST1013','GWST1013',490,'simple',6800,6800,null,'10 1/2″ x 13″ Genuine Walnut Step Edge

Personalization cost extra.','10 1/2″ x 13″ Genuine Walnut Step Edge

Personalization cost extra.','<p>10 1/2&#8243; x 13&#8243; Genuine Walnut Step Edge</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GWST1013-95e9b24f.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gwst1013/',true),
(2108,2108,'wood-plaques-gwer9120','Wood Plaques – GWER9120','GWER9120',490,'simple',5700,5700,null,'9″ x 12″ Genuine Walnut Eliptical Edge Round Corner

Personalization cost extra.','9″ x 12″ Genuine Walnut Eliptical Edge Round Corner

Personalization cost extra.','<p>9&#8243; x 12&#8243; Genuine Walnut Eliptical Edge Round Corner</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GWER9120-413e2c84.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gwer9120/',true),
(2106,2106,'wood-plaques-gwer8100','Wood Plaques – GWER8100','GWER8100',490,'simple',4300,4300,null,'8″ x 10″ Genuine Walnut Eliptical Edge Round Corner

Personalization cost extra.','8″ x 10″ Genuine Walnut Eliptical Edge Round Corner

Personalization cost extra.','<p>8&#8243; x 10&#8243; Genuine Walnut Eliptical Edge Round Corner</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GWER8100-63b618f5.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gwer8100/',true),
(2104,2104,'wood-plaques-gwer7900','Wood Plaques – GWER7900','GWER7900',490,'simple',3300,3300,null,'7″ x 9″ Genuine Walnut Eliptical Edge Round Corner

Personalization cost extra.','7″ x 9″ Genuine Walnut Eliptical Edge Round Corner

Personalization cost extra.','<p>7&#8243; x 9&#8243; Genuine Walnut Eliptical Edge Round Corner</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GWER7900-630b5fe7.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gwer7900/',true),
(2102,2102,'wood-plaques-gwer6800','Wood Plaques – GWER6800','GWER6800',490,'simple',2600,2600,null,'6″ x 8″ Genuine Walnut Eliptical Edge Round Corner

Personalization cost extra.','6″ x 8″ Genuine Walnut Eliptical Edge Round Corner

Personalization cost extra.','<p>6&#8243; x 8&#8243; Genuine Walnut Eliptical Edge Round Corner</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GWER6800-8519d351.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gwer6800/',true),
(2100,2100,'wood-plaques-gwer1013','Wood Plaques – GWER1013','GWER1013',490,'simple',7100,7100,null,'10 1/2″ x 13″ Genuine Walnut Eliptical Edge Round Corner

Personalization cost extra.','10 1/2″ x 13″ Genuine Walnut Eliptical Edge Round Corner

Personalization cost extra.','<p>10 1/2&#8243; x 13&#8243; Genuine Walnut Eliptical Edge Round Corner</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GWER1013-9c651909.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gwer1013/',true),
(2098,2098,'wood-plaques-gra912','Wood Plaques – GRA912','GRA912',490,'simple',3950,3950,null,'9″ x 12″ Genuine Red Alder

Personalization cost extra.','9″ x 12″ Genuine Red Alder

Personalization cost extra.','<p>9&#8243; x 12&#8243; Genuine Red Alder</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GRA912-ccee83c6.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gra912/',true),
(2096,2096,'wood-plaques-gra810','Wood Plaques – GRA810','GRA810',490,'simple',2975,2975,null,'8″ x 10″ Genuine Red Alder

Personalization cost extra.','8″ x 10″ Genuine Red Alder

Personalization cost extra.','<p>8&#8243; x 10&#8243; Genuine Red Alder</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GRA810-c25e0d6f.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gra810/',true),
(2094,2094,'wood-plaques-gra79','Wood Plaques – GRA79','GRA79',490,'simple',2300,2300,null,'7″ x 9″ Genuine Red Alder

Personalization cost extra.','7″ x 9″ Genuine Red Alder

Personalization cost extra.','<p>7&#8243; x 9&#8243; Genuine Red Alder</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GRA79-22d87c85.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gra79/',true),
(2092,2092,'wood-plaques-gra68','Wood Plaques – GRA68','GRA68',490,'simple',1750,1750,null,'6″ x 8″ Genuine Red Alder

Personalization cost extra.','6″ x 8″ Genuine Red Alder

Personalization cost extra.','<p>6&#8243; x 8&#8243; Genuine Red Alder</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GRA68-40502ff8.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gra68/',true),
(2090,2090,'wood-plaques-gra1013','Wood Plaques – GRA1013','GRA1013',490,'simple',5000,5000,null,'10 1/2″ x 13″ Genuine Red Alder

Personalization cost extra.','10 1/2″ x 13″ Genuine Red Alder

Personalization cost extra.','<p>10 1/2&#8243; x 13&#8243; Genuine Red Alder</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GRA1013-a6c9fc07.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gra1013/',true),
(2088,2088,'wood-plaques-gap912','Wood Plaques – GAP912','GAP912',490,'simple',5600,5600,null,'9″ x 12″ Genuine Red Alder Plus

Personalization cost extra.','9″ x 12″ Genuine Red Alder Plus

Personalization cost extra.','<p>9&#8243; x 12&#8243; Genuine Red Alder Plus</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GAP912-c05fa9fa.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gap912/',true),
(2086,2086,'wood-plaques-gap810','Wood Plaques – GAP810','GAP810',490,'simple',4500,4500,null,'8″ x 10″ Genuine Red Alder Plus

Personalization cost extra.','8″ x 10″ Genuine Red Alder Plus

Personalization cost extra.','<p>8&#8243; x 10&#8243; Genuine Red Alder Plus</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GAP810-3a9e1939.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gap810/',true),
(2084,2084,'wood-plaques-gap79','Wood Plaques – GAP79','GAP79',490,'simple',3775,3775,null,'7″ x 9″ Genuine Red Alder Plus

Personalization cost extra.','7″ x 9″ Genuine Red Alder Plus

Personalization cost extra.','<p>7&#8243; x 9&#8243; Genuine Red Alder Plus</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GAP79-ed6ea516.png']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gap79/',true),
(2082,2082,'wood-plaques-gap1013','Wood Plaques – GAP1013','GAP1013',490,'simple',6600,6600,null,'10 1/2″ x 13″ Genuine Red Alder Plus

Personalization cost extra.','10 1/2″ x 13″ Genuine Red Alder Plus

Personalization cost extra.','<p>10 1/2&#8243; x 13&#8243; Genuine Red Alder Plus</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GAP1013-db87b682.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-gap1013/',true),
(2080,2080,'wood-plaques-fpg2912','Wood Plaques – FPG2912','FPG2912',490,'simple',12200,12200,null,'9″x 12″ Black Piano Finish Floating Glass

Personalization cost extra.','9″x 12″ Black Piano Finish Floating Glass

Personalization cost extra.','<p>9&#8243;x 12&#8243; Black Piano Finish Floating Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPG2912-9cd88cfb.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpg2912/',true),
(2078,2078,'wood-plaques-fpg2810','Wood Plaques – FPG2810','FPG2810',490,'simple',10200,10200,null,'8″ x 10″ Black Piano Finish Floating Glass

Personalization cost extra.','8″ x 10″ Black Piano Finish Floating Glass

Personalization cost extra.','<p>8&#8243; x 10&#8243; Black Piano Finish Floating Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPG2810-6bf99ae4.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpg2810/',true),
(2076,2076,'wood-plaques-fpg21113','Wood Plaques – FPG21113','FPG21113',490,'simple',15400,15400,null,'10 1/2″ x 13″ Black Piano Finish Floating Glass

Personalization cost extra.','10 1/2″ x 13″ Black Piano Finish Floating Glass

Personalization cost extra.','<p>10 1/2&#8243; x 13&#8243; Black Piano Finish Floating Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPG21113-f47a800d.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpg21113/',true),
(2074,2074,'wood-plaques-fpg1912','Wood Plaques – FPG1912','FPG1912',490,'simple',12800,12800,null,'9″ x 12″ Rosewood Piano Finish Floating Glass

Personalization cost extra.','9″ x 12″ Rosewood Piano Finish Floating Glass

Personalization cost extra.','<p>9&#8243; x 12&#8243; Rosewood Piano Finish Floating Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPG1912-1384cc1c.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpg1912/',true),
(2072,2072,'wood-plaques-fpg1810','Wood Plaques – FPG1810','FPG1810',490,'simple',10200,10200,null,'8″ x 10″ Rosewood Piano Finish Floating Glass

Personalization cost extra.','8″ x 10″ Rosewood Piano Finish Floating Glass

Personalization cost extra.','<p>8&#8243; x 10&#8243; Rosewood Piano Finish Floating Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPG1810-312d770f.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpg1810/',true),
(2070,2070,'wood-plaques-fpg11113','Wood Plaques – FPG11113','FPG11113',490,'simple',15400,15400,null,'10 1/2″ x 13″ Rosewood Piano Finish Floating Glass

Personalization cost extra.','10 1/2″ x 13″ Rosewood Piano Finish Floating Glass

Personalization cost extra.','<p>10 1/2&#8243; x 13&#8243; Rosewood Piano Finish Floating Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPG11113-975c115e.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpg11113/',true),
(2068,2068,'wood-plaques-fpa2912','Wood Plaques – FPA2912','FPA2912',490,'simple',13050,13050,null,'9″ x 12″ Black Piano Finish Floating Acrylic

Personalization cost extra.','9″ x 12″ Black Piano Finish Floating Acrylic

Personalization cost extra.','<p>9&#8243; x 12&#8243; Black Piano Finish Floating Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPA2912-8b46f1f1.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpa2912/',true),
(2066,2066,'wood-plaques-fpa2810','Wood Plaques – FPA2810','FPA2810',490,'simple',9800,9800,null,'8″ x 10″ Black Piano Finish Floating Acrylic

Personalization cost extra.','8″ x 10″ Black Piano Finish Floating Acrylic

Personalization cost extra.','<p>8&#8243; x 10&#8243; Black Piano Finish Floating Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPA2810-eae36031.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpa2810/',true),
(2064,2064,'wood-plaques-fpa21113','Wood Plaques – FPA21113','FPA21113',490,'simple',15400,15400,null,'10 1/2″ x 13″ Black Piano Finish Floating Acrylic

Personalization cost extra.','10 1/2″ x 13″ Black Piano Finish Floating Acrylic

Personalization cost extra.','<p>10 1/2&#8243; x 13&#8243; Black Piano Finish Floating Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPA21113-02ae8c1f.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpa21113/',true),
(2062,2062,'wood-plaques-fpa1912','Wood Plaques – FPA1912','FPA1912',490,'simple',12800,12800,null,'9″ x 12″ Rosewood Piano Finish Floating Acrylic

Personalization cost extra.','9″ x 12″ Rosewood Piano Finish Floating Acrylic

Personalization cost extra.','<p>9&#8243; x 12&#8243; Rosewood Piano Finish Floating Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPA1912-863b189a.png']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpa1912/',true),
(2060,2060,'wood-plaques-fpa1810','Wood Plaques – FPA1810','FPA1810',490,'simple',10200,10200,null,'8″ x 10″ Rosewood Piano Finish Floating Acrylic

Personalization cost extra.','8″ x 10″ Rosewood Piano Finish Floating Acrylic

Personalization cost extra.','<p>8&#8243; x 10&#8243; Rosewood Piano Finish Floating Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPA1810-4d6588a1.png']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpa1810/',true),
(2058,2058,'wood-plaques-fpa11113','Wood Plaques – FPA11113','FPA11113',490,'simple',15400,15400,null,'10 1/2″ x 13″ Rosewood Piano Finish Floating Acrylic

Personalization cost extra.','10 1/2″ x 13″ Rosewood Piano Finish Floating Acrylic

Personalization cost extra.','<p>10 1/2&#8243; x 13&#8243; Rosewood Piano Finish Floating Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/FPA11113-5dfd92df.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-fpa11113/',true),
(2056,2056,'wood-plaques-csp912','Wood Plaques – CSP912','CSP912',490,'simple',23000,23000,null,'9″ x 12″ Genuine Walnut Step Edge Plaque with Metal Scroll Frame

Personalization cost extra.','9″ x 12″ Genuine Walnut Step Edge Plaque with Metal Scroll Frame

Personalization cost extra.','<p>9&#8243; x 12&#8243; Genuine Walnut Step Edge Plaque with Metal Scroll Frame</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CSP912-36f93a8b.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-csp912/',true),
(2054,2054,'wood-plaques-csp810','Wood Plaques – CSP810','CSP810',490,'simple',19400,19400,null,'8″ x 10″ Genuine Walnut Step Edge Plaque with Metal Scroll Frame

Personalization cost extra.','8″ x 10″ Genuine Walnut Step Edge Plaque with Metal Scroll Frame

Personalization cost extra.','<p>8&#8243; x 10&#8243; Genuine Walnut Step Edge Plaque with Metal Scroll Frame</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CSP810-ff84a628.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-csp810/',true),
(2052,2052,'wood-plaques-csp1215','Wood Plaques – CSP1215','CSP1215',490,'simple',32000,32000,null,'12″ x 15″ Genuine Walnut Step Edge Plaque with Metal Scroll Frame

Personalization cost extra.','12″ x 15″ Genuine Walnut Step Edge Plaque with Metal Scroll Frame

Personalization cost extra.','<p>12&#8243; x 15&#8243; Genuine Walnut Step Edge Plaque with Metal Scroll Frame</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CSP1215-17593731.jpg']::text[],array['']::text[],'[{"name":"Size","values":["12\" x 15\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-csp1215/',true),
(2050,2050,'wood-plaques-bam1912','Wood Plaques – BAM1912','BAM1912',490,'simple',1975,1975,null,'9″ x 12″ Genuine Bamboo

Personalization cost extra.','9″ x 12″ Genuine Bamboo

Personalization cost extra.','<p>9&#8243; x 12&#8243; Genuine Bamboo</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/BAM1912-9ef9516c.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-bam1912/',true),
(2048,2048,'wood-plaques-bam1810','Wood Plaques – BAM1810','BAM1810',490,'simple',1575,1575,null,'8″ x 10″ Genuine Bamboo

Personalization cost extra.','8″ x 10″ Genuine Bamboo

Personalization cost extra.','<p>8&#8243; x 10&#8243; Genuine Bamboo</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/BAM1810-61e61907.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-bam1810/',true),
(2046,2046,'wood-plaques-bam179','Wood Plaques – BAM179','BAM179',490,'simple',1275,1275,null,'7″ x 9″ Genuine Bamboo

Personalization cost extra.','7″ x 9″ Genuine Bamboo

Personalization cost extra.','<p>7&#8243; x 9&#8243; Genuine Bamboo</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/BAM179-8f242747.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-bam179/',true),
(2044,2044,'wood-plaques-bam168','Wood Plaques – BAM168','BAM168',490,'simple',1050,1050,null,'6″ X 8″ GENUINE BAMBOO

Personalization cost extra.','6″ X 8″ GENUINE BAMBOO

Personalization cost extra.','<p>6&#8243; X 8&#8243; GENUINE BAMBOO</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/BAM168-268990b1.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-bam168/',true),
(2042,2042,'wood-plaques-bam11013','Wood Plaques – BAM11013','BAM11013',490,'simple',2200,2200,null,'10 1/2″ x 13″ Genuine Bamboo

Personalization cost extra.','10 1/2″ x 13″ Genuine Bamboo

Personalization cost extra.','<p>10 1/2&#8243; x 13&#8243; Genuine Bamboo</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/BAM11013-d354e5f1.jpg']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\" x 13\""]}]'::jsonb,true,'https://kornfieldonline.com/product/wood-plaques-bam11013/',true),
(1994,1994,'cup-awards-awards-cry051s','Cup Awards Awards – CRY051S','CRY051S',356,'simple',21800,21800,null,'10 3/4″ Crystal Cup on a Black Crystal Base

Personalization cost extra.','10 3/4″ Crystal Cup on a Black Crystal Base

Personalization cost extra.','<p>10 3/4&#8243; Crystal Cup on a Black Crystal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY051S-da0cac49.png']::text[],array['']::text[],'[{"name":"Size","values":["10 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/cup-awards-awards-cry051s/',true),
(1992,1992,'cup-awards-awards-cry051m','Cup Awards Awards – CRY051M','CRY051M',356,'simple',23500,23500,null,'12 3/4″ Crystal Cup on a Black Crystal Base

Personalization cost extra.','12 3/4″ Crystal Cup on a Black Crystal Base

Personalization cost extra.','<p>12 3/4&#8243; Crystal Cup on a Black Crystal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY051M-e90b2c96.png']::text[],array['']::text[],'[{"name":"Size","values":["12 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/cup-awards-awards-cry051m/',true),
(1990,1990,'cup-awards-awards-cry051l','Cup Awards Awards – CRY051L','CRY051L',356,'simple',30500,30500,null,'14″ Crystal Cup on a Black Crystal Base

Personalization cost extra.','14″ Crystal Cup on a Black Crystal Base

Personalization cost extra.','<p>14&#8243; Crystal Cup on a Black Crystal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY051L-9c02512f.png']::text[],array['']::text[],'[{"name":"Size","values":["14\""]}]'::jsonb,true,'https://kornfieldonline.com/product/cup-awards-awards-cry051l/',true),
(1988,1988,'cup-awards-awards-cry039xl','Cup Awards Awards – CRY039XL','CRY039XL',356,'simple',22800,22800,null,'10″ Crystal Cup with Gold Metal Handles on Solid Marble Base

Personalization cost extra.','10″ Crystal Cup with Gold Metal Handles on Solid Marble Base

Personalization cost extra.','<p>10&#8243; Crystal Cup with Gold Metal Handles on Solid Marble Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY039XL-45f16338.png']::text[],array['']::text[],'[{"name":"Size","values":["10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/cup-awards-awards-cry039xl/',true),
(1986,1986,'cup-awards-awards-cry039m','Cup Awards Awards – CRY039M','CRY039M',356,'simple',13200,13200,null,'7 1/4″ Crystal Cup with Gold Metal Handles on Solid Marble Base

Personalization cost extra.','7 1/4″ Crystal Cup with Gold Metal Handles on Solid Marble Base

Personalization cost extra.','<p>7 1/4&#8243; Crystal Cup with Gold Metal Handles on Solid Marble Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY039M-ace66270.png']::text[],array['']::text[],'[{"name":"Size","values":["7 1/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/cup-awards-awards-cry039m/',true),
(1984,1984,'cup-awards-awards-cry039l','Cup Awards Awards – CRY039L','CRY039L',356,'simple',16000,16000,null,'8 1/2″ Crystal Cup with Gold Metal Handles on Solid Marble Base

Personalization cost extra.','8 1/2″ Crystal Cup with Gold Metal Handles on Solid Marble Base

Personalization cost extra.','<p>8 1/2&#8243; Crystal Cup with Gold Metal Handles on Solid Marble Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY039L-50044b46.png']::text[],array['']::text[],'[{"name":"Size","values":["8 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/cup-awards-awards-cry039l/',true),
(1982,1982,'art-glass-sculptures-awards-ags64','Art Glass Sculptures Awards – AGS64','AGS64',479,'simple',9400,9400,null,'Pink Heart

Personalization cost extra.','Pink Heart

Personalization cost extra.','<p>Pink Heart</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS64-2afb7a97.png']::text[],array['']::text[],'[{"name":"Size","values":["9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags64/',true),
(1980,1980,'art-glass-sculptures-awards-ags60','Art Glass Sculptures Awards – AGS60','AGS60',479,'simple',7600,7600,null,'Red Apple

Personalization cost extra.','Red Apple

Personalization cost extra.','<p>Red Apple</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS60-ae3822e8.png']::text[],array['']::text[],'[{"name":"Size","values":["5 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags60/',true),
(1978,1978,'art-glass-sculptures-awards-ags54','Art Glass Sculptures Awards – AGS54','AGS54',479,'simple',12800,12800,null,'Blue, White & Black Twist Rain Drop Art Glass

Personalization cost extra.','Blue, White & Black Twist Rain Drop Art Glass

Personalization cost extra.','<p>Blue, White &amp; Black Twist Rain Drop Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS54-969658f2.png']::text[],array['']::text[],'[{"name":"Size","values":["12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags54/',true),
(1976,1976,'art-glass-sculptures-awards-ags50','Art Glass Sculptures Awards – AGS50','AGS50',479,'simple',7000,7000,null,'Red Heart Art Glass

Personalization cost extra.','Red Heart Art Glass

Personalization cost extra.','<p>Red Heart Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS50-a8ed820f.png']::text[],array['']::text[],'[{"name":"Size","values":["6 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags50/',true),
(1974,1974,'art-glass-sculptures-awards-ags49','Art Glass Sculptures Awards – AGS49','AGS49',479,'simple',11000,11000,null,'Rainbow Twist Art Glass

Personalization cost extra.','Rainbow Twist Art Glass

Personalization cost extra.','<p>Rainbow Twist Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS49-1fa66811.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags49/',true),
(1972,1972,'art-glass-sculptures-awards-ags48','Art Glass Sculptures Awards – AGS48','AGS48',479,'simple',17500,17500,null,'Blue Cup Art Glass

Personalization cost extra.','Blue Cup Art Glass

Personalization cost extra.','<p>Blue Cup Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS48-6c9b05a5.png']::text[],array['']::text[],'[{"name":"Size","values":["12 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags48/',true),
(1970,1970,'art-glass-sculptures-awards-ags47','Art Glass Sculptures Awards – AGS47','AGS47',479,'simple',18000,18000,null,'Blue/Gold Dual Rising

Personalization cost extra.','Blue/Gold Dual Rising

Personalization cost extra.','<p>Blue/Gold Dual Rising</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS47-bd2c7e58.png']::text[],array['']::text[],'[{"name":"Size","values":["12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags47/',true),
(1968,1968,'art-glass-sculptures-awards-ags46','Art Glass Sculptures Awards – AGS46','AGS46',479,'simple',19000,19000,null,'Pink/Green Art Glass

Personalization cost extra.','Pink/Green Art Glass

Personalization cost extra.','<p>Pink/Green Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS46-fa8883f7.png']::text[],array['']::text[],'[{"name":"Size","values":["15 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags46/',true),
(1966,1966,'art-glass-sculptures-awards-ags45','Art Glass Sculptures Awards – AGS45','AGS45',479,'simple',19000,19000,null,'Blue Aspire Art Glass

Personalization cost extra.','Blue Aspire Art Glass

Personalization cost extra.','<p>Blue Aspire Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS45-3b7a2093.png']::text[],array['']::text[],'[{"name":"Size","values":["17\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags45/',true),
(1964,1964,'art-glass-sculptures-awards-ags37','Art Glass Sculptures Awards – AGS37','AGS37',479,'simple',21000,21000,null,'Faceted Rain Drop

Personalization cost extra.','Faceted Rain Drop

Personalization cost extra.','<p>Faceted Rain Drop</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS37-9f8b8dbe.png']::text[],array['']::text[],'[{"name":"Size","values":["12\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags37/',true),
(1962,1962,'art-glass-sculptures-awards-ags36','Art Glass Sculptures Awards – AGS36','AGS36',479,'simple',23000,23000,null,'Duo Figure Rising

Personalization cost extra.','Duo Figure Rising

Personalization cost extra.','<p>Duo Figure Rising</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS36-cdefd012.png']::text[],array['']::text[],'[{"name":"Size","values":["16 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags36/',true),
(1960,1960,'art-glass-sculptures-awards-ags35','Art Glass Sculptures Awards – AGS35','AGS35',479,'simple',20500,20500,null,'Solo Figure Rising

Personalization cost extra.','Solo Figure Rising

Personalization cost extra.','<p>Solo Figure Rising</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS35-c907c52f.png']::text[],array['']::text[],'[{"name":"Size","values":["17\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags35/',true),
(1958,1958,'art-glass-sculptures-awards-ags27','Art Glass Sculptures Awards – AGS27','AGS27',479,'simple',12600,12600,null,'Blue Twist Raindrop Art Glass

Personalization cost extra.','Blue Twist Raindrop Art Glass

Personalization cost extra.','<p>Blue Twist Raindrop Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS27-764f5c7d.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags27/',true),
(1956,1956,'art-glass-sculptures-awards-ags24','Art Glass Sculptures Awards – AGS24','AGS24',479,'simple',12600,12600,null,'Colored Spiral Art Glass

Personalization cost extra.','Colored Spiral Art Glass

Personalization cost extra.','<p>Colored Spiral Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS24-6ca3a0b5.png']::text[],array['']::text[],'[{"name":"Size","values":["9 1/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags24/',true),
(1954,1954,'art-glass-sculptures-awards-ags22','Art Glass Sculptures Awards – AGS22','AGS22',479,'simple',16400,16400,null,'Color Twist Art Glass

Personalization cost extra.','Color Twist Art Glass

Personalization cost extra.','<p>Color Twist Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS22-9cccb178.png']::text[],array['']::text[],'[{"name":"Size","values":["14\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags22/',true),
(1952,1952,'art-glass-sculptures-awards-ags19','Art Glass Sculptures Awards – AGS19','AGS19',479,'simple',15200,15200,null,'Blue Raindrop Art Glass

Personalization cost extra.','Blue Raindrop Art Glass

Personalization cost extra.','<p>Blue Raindrop Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS19-90947de7.png']::text[],array['']::text[],'[{"name":"Size","values":["12 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags19/',true),
(1950,1950,'art-glass-sculptures-awards-ags18','Art Glass Sculptures Awards – AGS18','AGS18',479,'simple',7500,7500,null,'Blue Oval Swirl Art Glass

Personalization cost extra.','Blue Oval Swirl Art Glass

Personalization cost extra.','<p>Blue Oval Swirl Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS18-e239e4cc.png']::text[],array['']::text[],'[{"name":"Size","values":["6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags18/',true),
(1948,1948,'art-glass-sculptures-awards-ags16','Art Glass Sculptures Awards – AGS16','AGS16',479,'simple',19800,19800,null,'Together Art Glass

Personalization cost extra.','Together Art Glass

Personalization cost extra.','<p>Together Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS16-1df927ee.png']::text[],array['']::text[],'[{"name":"Size","values":["13 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags16/',true),
(1946,1946,'art-glass-sculptures-awards-ags15','Art Glass Sculptures Awards – AGS15','AGS15',479,'simple',18600,18600,null,'Red and Black Flame Art Glass

Personalization cost extra.','Red and Black Flame Art Glass

Personalization cost extra.','<p>Red and Black Flame Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS15-77e250a6.png']::text[],array['']::text[],'[{"name":"Size","values":["16\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags15/',true),
(1944,1944,'art-glass-sculptures-awards-ags14','Art Glass Sculptures Awards – AGS14','AGS14',479,'simple',19400,19400,null,'Twist Spire Art Glass

Personalization cost extra.','Twist Spire Art Glass

Personalization cost extra.','<p>Twist Spire Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS14-12761c6d.png']::text[],array['']::text[],'[{"name":"Size","values":["15\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags14/',true),
(1942,1942,'art-glass-sculptures-awards-ags13','Art Glass Sculptures Awards – AGS13','AGS13',479,'simple',21400,21400,null,'Diamond Twist Art Glass

Personalization cost extra.','Diamond Twist Art Glass

Personalization cost extra.','<p>Diamond Twist Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS13-ead89597.png']::text[],array['']::text[],'[{"name":"Size","values":["11\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags13/',true),
(1940,1940,'art-glass-sculptures-awards-ags12','Art Glass Sculptures Awards – AGS12','AGS12',479,'simple',12600,12600,null,'Diamond Twist Art Glass

Personalization cost extra.','Diamond Twist Art Glass

Personalization cost extra.','<p>Diamond Twist Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS12-6250074d.png']::text[],array['']::text[],'[{"name":"Size","values":["11\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags12/',true),
(1938,1938,'art-glass-sculptures-awards-ags11','Art Glass Sculptures Awards – AGS11','AGS11',479,'simple',9000,9000,null,'7 3/4″ Twisted Body Art Glass

Personalization cost extra.','7 3/4″ Twisted Body Art Glass

Personalization cost extra.','<p>7 3/4&#8243; Twisted Body Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS11-ee330d8a.png']::text[],array['']::text[],'[{"name":"Size","values":["7 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags11/',true),
(1936,1936,'art-glass-sculptures-awards-ags04','Art Glass Sculptures Awards – AGS04','AGS04',479,'simple',13800,13800,null,'Red & Black Twist Art Glass

Personalization cost extra.','Red & Black Twist Art Glass

Personalization cost extra.','<p>Red &amp; Black Twist Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS04-98e35859.png']::text[],array['']::text[],'[{"name":"Size","values":["13 1/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags04/',true),
(1934,1934,'art-glass-sculptures-awards-ags02','Art Glass Sculptures Awards – AGS02','AGS02',479,'simple',16600,16600,null,'10 1/4″ Winner Art Glass

Personalization cost extra.','10 1/4″ Winner Art Glass

Personalization cost extra.','<p>10 1/4&#8243; Winner Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS02-50b08f06.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags02/',true),
(1932,1932,'art-glass-sculptures-awards-ags01','Art Glass Sculptures Awards – AGS01','AGS01',479,'simple',15000,15000,null,'8 1/2″ Winner Art Glass

Personalization cost extra.','8 1/2″ Winner Art Glass

Personalization cost extra.','<p>8 1/2&#8243; Winner Art Glass</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AGS01-648c07d9.png']::text[],array['']::text[],'[{"name":"Size","values":["8 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/art-glass-sculptures-awards-ags01/',true),
(1930,1930,'star-sculptures-awards-8c3102','Star Sculptures Awards – 8C3102','8C3102',356,'simple',6800,6800,null,'Gold Metal Rising Star on Black Plastic Base

Personalization cost extra.','Gold Metal Rising Star on Black Plastic Base

Personalization cost extra.','<p>Gold Metal Rising Star on Black Plastic Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C3102-42682770.png']::text[],array['']::text[],'[{"name":"Size","values":["6 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-8c3102/',true),
(1928,1928,'star-sculptures-awards-8c3101','Star Sculptures Awards – 8C3101','8C3101',356,'simple',11500,11500,null,'Gold Metal Rising 3-Star on Rosewood Piano Finish Base

Personalization cost extra.','Gold Metal Rising 3-Star on Rosewood Piano Finish Base

Personalization cost extra.','<p>Gold Metal Rising 3-Star on Rosewood Piano Finish Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C3101-9f6bcafd.png']::text[],array['']::text[],'[{"name":"Size","values":["9 1/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-8c3101/',true),
(1926,1926,'star-sculptures-awards-cry7105m','Star Sculptures Awards – CRY7105M','CRY7105M',356,'simple',19400,19400,null,'8 3/4″ Premier Crystal Outline Star on a Black Crystal Base

Personalization cost extra.','8 3/4″ Premier Crystal Outline Star on a Black Crystal Base

Personalization cost extra.','<p>8 3/4&#8243; Premier Crystal Outline Star on a Black Crystal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY7105M-93495cbd.png']::text[],array['']::text[],'[{"name":"Size","values":["8 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-cry7105m/',true),
(1924,1924,'star-sculptures-awards-cry7105l','Star Sculptures Awards – CRY7105L','CRY7105L',356,'simple',24400,24400,null,'9 1/2″ Premier Crystal Outline Star on a Black Crystal Base

Personalization cost extra.','9 1/2″ Premier Crystal Outline Star on a Black Crystal Base

Personalization cost extra.','<p>9 1/2&#8243; Premier Crystal Outline Star on a Black Crystal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY7105L-2cd7576a.png']::text[],array['']::text[],'[{"name":"Size","values":["9 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-cry7105l/',true),
(1922,1922,'star-sculptures-awards-cry312','Star Sculptures Awards – CRY312','CRY312',356,'simple',13600,13600,null,'6 3/4″ Premier Crystal Star on a Black Crystal Base

Personalization cost extra.','6 3/4″ Premier Crystal Star on a Black Crystal Base

Personalization cost extra.','<p>6 3/4&#8243; Premier Crystal Star on a Black Crystal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY312-5aef449b.png']::text[],array['']::text[],'[{"name":"Size","values":["6 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-cry312/',true),
(1920,1920,'star-sculptures-awards-cry259','Star Sculptures Awards – CRY259','CRY259',356,'simple',27400,27400,null,'10″ Crystal Star Column

Personalization cost extra.','10″ Crystal Star Column

Personalization cost extra.','<p>10&#8243; Crystal Star Column</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY259-51464ec3.png']::text[],array['']::text[],'[{"name":"Size","values":["10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-cry259/',true),
(1918,1918,'star-sculptures-awards-cry258','Star Sculptures Awards – CRY258','CRY258',356,'simple',26400,26400,null,'9″ Crystal Star Column

Personalization cost extra.','9″ Crystal Star Column

Personalization cost extra.','<p>9&#8243; Crystal Star Column</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY258-15ffe423.png']::text[],array['']::text[],'[{"name":"Size","values":["9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-cry258/',true),
(1916,1916,'star-sculptures-awards-cry257','Star Sculptures Awards – CRY257','CRY257',356,'simple',24400,24400,null,'8″ Crystal Star Column

Personalization cost extra.','8″ Crystal Star Column

Personalization cost extra.','<p>8&#8243; Crystal Star Column</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY257-cf36c6d4.png']::text[],array['']::text[],'[{"name":"Size","values":["8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-cry257/',true),
(1914,1914,'star-sculptures-awards-cry031s','Star Sculptures Awards – CRY031S','CRY031S',356,'simple',20600,20600,null,'8 3/4″ Crystal Frosted Star Column on a Black Crystal Base

Personalization cost extra.','8 3/4″ Crystal Frosted Star Column on a Black Crystal Base

Personalization cost extra.','<p>8 3/4&#8243; Crystal Frosted Star Column on a Black Crystal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY031S-583fc1cf.png']::text[],array['']::text[],'[{"name":"Size","values":["8 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-cry031s/',true),
(1912,1912,'star-sculptures-awards-cry031m','Star Sculptures Awards – CRY031M','CRY031M',356,'simple',27000,27000,null,'10 1/2″ Crystal Frosted Star Column on a Black Crystal Base

Personalization cost extra.','10 1/2″ Crystal Frosted Star Column on a Black Crystal Base

Personalization cost extra.','<p>10 1/2&#8243; Crystal Frosted Star Column on a Black Crystal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY031M-0bd397e8.png']::text[],array['']::text[],'[{"name":"Size","values":["10 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-cry031m/',true),
(1910,1910,'star-sculptures-awards-cry031l','Star Sculptures Awards – CRY031L','CRY031L',356,'simple',32800,32800,null,'11 3/4″ Crystal Frosted Star Column on a Black Crystal Base

Personalization cost extra.','11 3/4″ Crystal Frosted Star Column on a Black Crystal Base

Personalization cost extra.','<p>11 3/4&#8243; Crystal Frosted Star Column on a Black Crystal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY031L-f1f71766.png']::text[],array['']::text[],'[{"name":"Size","values":["11 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-cry031l/',true),
(1908,1908,'star-sculptures-awards-cry010s','Star Sculptures Awards – CRY010S','CRY010S',356,'simple',31600,31600,null,'9 1/4″ Crystal Star Column on a Black Crystal Base

Personalization cost extra.','9 1/4″ Crystal Star Column on a Black Crystal Base

Personalization cost extra.','<p>9 1/4&#8243; Crystal Star Column on a Black Crystal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY010S-9f318978.png']::text[],array['']::text[],'[{"name":"Size","values":["9 1/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-cry010s/',true),
(1906,1906,'star-sculptures-awards-cry010l','Star Sculptures Awards – CRY010L','CRY010L',356,'simple',38800,38800,null,'10″ Crystal Star Column on a Black Crystal Base

Personalization cost extra.','10″ Crystal Star Column on a Black Crystal Base

Personalization cost extra.','<p>10&#8243; Crystal Star Column on a Black Crystal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY010L-1ae37b03.png']::text[],array['']::text[],'[{"name":"Size","values":["10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-cry010l/',true),
(1904,1904,'star-sculptures-awards-ast8gd','Star Sculptures Awards – AST8GD','AST8GD',356,'simple',12350,12350,null,'8″ Gold Sculpted Star Acrylic

Personalization cost extra.','8″ Gold Sculpted Star Acrylic

Personalization cost extra.','<p>8&#8243; Gold Sculpted Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AST8GD-09652041.png']::text[],array['']::text[],'[{"name":"Size","values":["8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-ast8gd/',true),
(1902,1902,'star-sculptures-awards-ast8bu','Star Sculptures Awards – AST8BU','AST8BU',356,'simple',12350,12350,null,'8″ Blue Sculpted Star Acrylic

Personalization cost extra.','8″ Blue Sculpted Star Acrylic

Personalization cost extra.','<p>8&#8243; Blue Sculpted Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AST8BU-61a7c2da.png']::text[],array['']::text[],'[{"name":"Size","values":["8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-ast8bu/',true),
(1900,1900,'star-sculptures-awards-ast6gd','Star Sculptures Awards – AST6GD','AST6GD',356,'simple',10200,10200,null,'6″ Gold Sculpted Star Acrylic

Personalization cost extra.','6″ Gold Sculpted Star Acrylic

Personalization cost extra.','<p>6&#8243; Gold Sculpted Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AST6GD-6f3f46d2.png']::text[],array['']::text[],'[{"name":"Size","values":["6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-ast6gd/',true),
(1898,1898,'star-sculptures-awards-ast6bu','Star Sculptures Awards – AST6BU','AST6BU',356,'simple',10200,10200,null,'6″ Blue Sculpted Star Acrylic

Personalization cost extra.','6″ Blue Sculpted Star Acrylic

Personalization cost extra.','<p>6&#8243; Blue Sculpted Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AST6BU-f51d725a.png']::text[],array['']::text[],'[{"name":"Size","values":["6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-ast6bu/',true),
(1896,1896,'star-sculptures-awards-ast10gd','Star Sculptures Awards – AST10GD','AST10GD',356,'simple',14500,14500,null,'10″ Gold Sculpted Star Acrylic

Personalization cost extra.','10″ Gold Sculpted Star Acrylic

Personalization cost extra.','<p>10&#8243; Gold Sculpted Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AST10GD-76b88c02.png']::text[],array['']::text[],'[{"name":"Size","values":["10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-ast10gd/',true),
(1894,1894,'star-sculptures-awards-ast10bu','Star Sculptures Awards – AST10BU','AST10BU',356,'simple',14500,14500,null,'10″ Blue Sculpted Star Acrylic

Personalization cost extra.','10″ Blue Sculpted Star Acrylic

Personalization cost extra.','<p>10&#8243; Blue Sculpted Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/AST10BU-1711b2b1.png']::text[],array['']::text[],'[{"name":"Size","values":["10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/star-sculptures-awards-ast10bu/',true),
(1892,1892,'gavels-eagle-sculptures-awards-8c3104','Gavels/Eagle Sculptures Awards – 8C3104','8C3104',356,'simple',27000,27000,null,'Hand Painted Eagle on a Genuine Walnut Base

Personalization cost extra.','Hand Painted Eagle on a Genuine Walnut Base

Personalization cost extra.','<p>Hand Painted Eagle on a Genuine Walnut Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C3104-b6981473.png']::text[],array['']::text[],'[{"name":"Size","values":["17\""]}]'::jsonb,true,'https://kornfieldonline.com/product/gavels-eagle-sculptures-awards-8c3104/',true),
(1890,1890,'gavels-eagle-sculptures-awards-8c3103','Gavels/Eagle Sculptures Awards – 8C3103','8C3103',356,'simple',17000,17000,null,'Hand Painted Eagle on a Rosewood Finish Base

Personalization cost extra.','Hand Painted Eagle on a Rosewood Finish Base

Personalization cost extra.','<p>Hand Painted Eagle on a Rosewood Finish Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C3103-effdadd2.png']::text[],array['']::text[],'[{"name":"Size","values":["13 7/8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/gavels-eagle-sculptures-awards-8c3103/',true),
(1888,1888,'gavels-eagle-sculptures-awards-egl80ag','Gavels/Eagle Sculptures Awards – EGL80AG','EGL80AG',356,'simple',6600,6600,null,'Antique Gold Eagle with Base

Personalization cost extra.','Antique Gold Eagle with Base

Personalization cost extra.','<p>Antique Gold Eagle with Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/EGL80AG-23e0a747.png']::text[],array['']::text[],'[{"name":"Size","values":["10 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/gavels-eagle-sculptures-awards-egl80ag/',true),
(1886,1886,'gavels-eagle-sculptures-awards-egl79','Gavels/Eagle Sculptures Awards – EGL79','EGL79',356,'simple',5200,5200,null,'Eagle Head on Base

Personalization cost extra.','Eagle Head on Base

Personalization cost extra.','<p>Eagle Head on Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/EGL79-aaa3118c.png']::text[],array['']::text[],'[{"name":"Size","values":["7 1/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/gavels-eagle-sculptures-awards-egl79/',true),
(1884,1884,'gavels-gavel-sets-awards-8c2404','Gavels/Gavel Sets Awards – 8C2404','8C2404',356,'simple',15400,15400,null,'10″ Rosewood Piano Finish Gavel with Brass Band & Sounding Block

Personalization cost extra.','10″ Rosewood Piano Finish Gavel with Brass Band & Sounding Block

Personalization cost extra.','<p>10&#8243; Rosewood Piano Finish Gavel with Brass Band &amp; Sounding Block</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C2404-c2419639.png']::text[],array['']::text[],'[{"name":"Size","values":["10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/gavels-gavel-sets-awards-8c2404/',true),
(1882,1882,'gavels-gavel-sets-awards-pfds10a','Gavels/Gavel Sets Awards – PFDS10A','PFDS10A',356,'simple',38800,38800,null,'9″ x 12″ Genuine Walnut Plaque with 8″ Gavel & Brass Band

Personalization cost extra.','9″ x 12″ Genuine Walnut Plaque with 8″ Gavel & Brass Band

Personalization cost extra.','<p>9&#8243; x 12&#8243; Genuine Walnut Plaque with 8&#8243; Gavel &amp; Brass Band</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PFDS10A-4f4c3dd3.png']::text[],array['']::text[],'[{"name":"Size","values":["10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/gavels-gavel-sets-awards-pfds10a/',true),
(1880,1880,'clocks-awards-t154','Clocks Awards – T154','T154',356,'simple',14600,14600,null,'Rosewood Piano Finish Desk Clock on Base with 2 Pens

Personalization cost extra.','Rosewood Piano Finish Desk Clock on Base with 2 Pens

Personalization cost extra.','<p>Rosewood Piano Finish Desk Clock on Base with 2 Pens</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/T154-a09ac345.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 4 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-t154/',true),
(1878,1878,'clocks-awards-t140','Clocks Awards – T140','T140',356,'simple',12600,12600,null,'Rosewood Piano Finish Book Clock with Black Plate

Personalization cost extra.','Rosewood Piano Finish Book Clock with Black Plate

Personalization cost extra.','<p>Rosewood Piano Finish Book Clock with Black Plate</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/T140-502dbcec.jpg']::text[],array['']::text[],'[{"name":"Size","values":["5 3/8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-t140/',true),
(1876,1876,'clocks-awards-t138','Clocks Awards – T138','T138',356,'simple',10000,10000,null,'Glass Clock with Rosewood Finish Bevel Columns

Personalization cost extra.','Glass Clock with Rosewood Finish Bevel Columns

Personalization cost extra.','<p>Glass Clock with Rosewood Finish Bevel Columns</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/T138-743d5af7.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7 1/8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-t138/',true),
(1874,1874,'clocks-awards-t133','Clocks Awards – T133','T133',356,'simple',10400,10400,null,'Arch Glass Clock with Posts & Rosewood Finish Base

Personalization cost extra.','Arch Glass Clock with Posts & Rosewood Finish Base

Personalization cost extra.','<p>Arch Glass Clock with Posts &amp; Rosewood Finish Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/T133-b166c5ea.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-t133/',true),
(1872,1872,'clocks-awards-t061','Clocks Awards – T061','T061',356,'simple',8500,8500,null,'Rosewood Piano Finish Horizontal Desk Clock with Gold Trim

Personalization cost extra.','Rosewood Piano Finish Horizontal Desk Clock with Gold Trim

Personalization cost extra.','<p>Rosewood Piano Finish Horizontal Desk Clock with Gold Trim</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/T061-96294791.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7 1/2\" x 4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-t061/',true),
(1870,1870,'clocks-awards-t007','Clocks Awards – T007','T007',356,'simple',16800,16800,null,'Rosewood Piano Finish Arch Desk Clock with Gold Columns

Personalization cost extra.','Rosewood Piano Finish Arch Desk Clock with Gold Columns

Personalization cost extra.','<p>Rosewood Piano Finish Arch Desk Clock with Gold Columns</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/T007-0a8078d4.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8 1/4\" x 7 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-t007/',true),
(1868,1868,'clocks-awards-t006','Clocks Awards – T006','T006',356,'simple',7500,7500,null,'Rosewood Piano Finish Bell Shaped Desk Clock

Personalization cost extra.','Rosewood Piano Finish Bell Shaped Desk Clock

Personalization cost extra.','<p>Rosewood Piano Finish Bell Shaped Desk Clock</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/T006-df7d9a86.jpg']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 5\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-t006/',true),
(1866,1866,'clocks-awards-t001','Clocks Awards – T001','T001',356,'simple',7000,7000,null,'Rosewood Piano Finish Arch Desk Clock

Personalization cost extra.','Rosewood Piano Finish Arch Desk Clock

Personalization cost extra.','<p>Rosewood Piano Finish Arch Desk Clock</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/T001-b7b0e1d1.jpg']::text[],array['']::text[],'[{"name":"Size","values":["4\" x 5\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-t001/',true),
(1864,1864,'clocks-awards-mf002','Clocks Awards – MF002','MF002',356,'simple',6200,6200,null,'Mahogany Finish & Glass Square Arch Clock

Personalization cost extra.','Mahogany Finish & Glass Square Arch Clock

Personalization cost extra.','<p>Mahogany Finish &amp; Glass Square Arch Clock</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MF002-e6dcecd1.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-mf002/',true),
(1862,1862,'clocks-awards-mf001','Clocks Awards – MF001','MF001',356,'simple',6200,6200,null,'Mahogany Finish & Glass Arch Clock

Personalization cost extra.','Mahogany Finish & Glass Arch Clock

Personalization cost extra.','<p>Mahogany Finish &amp; Glass Arch Clock</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MF001-55332da6.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-mf001/',true)
on conflict (id) do update set woo_id = excluded.woo_id, slug = excluded.slug, name = excluded.name, sku = excluded.sku, category_id = excluded.category_id, woo_type = excluded.woo_type, base_price_cents = excluded.base_price_cents, regular_price_cents = excluded.regular_price_cents, sale_price_cents = excluded.sale_price_cents, short_description = excluded.short_description, description = excluded.description, description_html = excluded.description_html, images = excluded.images, image_alts = excluded.image_alts, options = excluded.options, in_stock = excluded.in_stock, woo_url = excluded.woo_url, active = excluded.active;
commit;
begin;
insert into products (id,woo_id,slug,name,sku,category_id,woo_type,base_price_cents,regular_price_cents,sale_price_cents,short_description,description,description_html,images,image_alts,options,in_stock,woo_url,active) values
(1860,1860,'clocks-awards-gp03','Clocks Awards – GP03','GP03',356,'simple',33600,33600,null,'Grand Piano Mantle Clock

Personalization cost extra.','Grand Piano Mantle Clock

Personalization cost extra.','<p>Grand Piano Mantle Clock</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GP03-a8e8831f.jpg']::text[],array['']::text[],'[{"name":"Size","values":["13 1/4\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-gp03/',true),
(1858,1858,'clocks-awards-gp02','Clocks Awards – GP02','GP02',356,'simple',32000,32000,null,'Grand Piano Step-Arch Clock

Personalization cost extra.','Grand Piano Step-Arch Clock

Personalization cost extra.','<p>Grand Piano Step-Arch Clock</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GP02-bb8efc48.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9 1/4 x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-gp02/',true),
(1856,1856,'clocks-awards-gp01','Clocks Awards – GP01','GP01',356,'simple',31200,31200,null,'Grand Piano Arch Clock

Personalization cost extra.','Grand Piano Arch Clock

Personalization cost extra.','<p>Grand Piano Arch Clock</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GP01-0a244ead.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7 3/4\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-gp01/',true),
(1854,1854,'clocks-awards-gck102','Clocks Awards – GCK102','GCK102',356,'simple',5000,5000,null,'Square Arch Glass Clock with Black Border and Base

Personalization cost extra.','Square Arch Glass Clock with Black Border and Base

Personalization cost extra.','<p>Square Arch Glass Clock with Black Border and Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GCK102-9466400f.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6 1/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-gck102/',true),
(1852,1852,'clocks-awards-gck101','Clocks Awards – GCK101','GCK101',356,'simple',5000,5000,null,'Arch Glass Clock with Black Border and Base

Personalization cost extra.','Arch Glass Clock with Black Border and Base

Personalization cost extra.','<p>Arch Glass Clock with Black Border and Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GCK101-dc5d03c3.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6 1/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-gck101/',true),
(1850,1850,'clocks-awards-gck003','Clocks Awards – GCK003','GCK003',356,'simple',7500,7500,null,'Square Glass Clock with Top

Personalization cost extra.','Square Glass Clock with Top

Personalization cost extra.','<p>Square Glass Clock with Top</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GCK003-b7912203.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-gck003/',true),
(1848,1848,'clocks-awards-gck001','Clocks Awards – GCK001','GCK001',356,'simple',5700,5700,null,'Arch Premier Glass Clock on Clear Glass Base

Personalization cost extra.','Arch Premier Glass Clock on Clear Glass Base

Personalization cost extra.','<p>Arch Premier Glass Clock on Clear Glass Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/GCK001-bd7f5538.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6 1/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-gck001/',true),
(1846,1846,'clocks-awards-cry171','Clocks Awards – CRY171','CRY171',356,'simple',14500,14500,null,'Premier Crystal Clock with Black Crystal Trim

Personalization cost extra.','Premier Crystal Clock with Black Crystal Trim

Personalization cost extra.','<p>Premier Crystal Clock with Black Crystal Trim</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY171-d82aae97.png']::text[],array['']::text[],'[{"name":"Size","values":["6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-cry171/',true),
(1844,1844,'clocks-awards-cry170','Clocks Awards – CRY170','CRY170',356,'simple',6700,6700,null,'Arch Premier Crystal Clock

Personalization cost extra.','Arch Premier Crystal Clock

Personalization cost extra.','<p>Arch Premier Crystal Clock</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY170-dcf5e8de.png']::text[],array['']::text[],'[{"name":"Size","values":["5 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-cry170/',true),
(1842,1842,'clocks-awards-cry169','Clocks Awards – CRY169','CRY169',356,'simple',6300,6300,null,'Round Premier Crystal Clock

Personalization cost extra.','Round Premier Crystal Clock

Personalization cost extra.','<p>Round Premier Crystal Clock</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY169-91ad097a.png']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-cry169/',true),
(1840,1840,'clocks-awards-cry053','Clocks Awards – CRY053','CRY053',356,'simple',18800,18800,null,'Premier Crystal Clock on Black Pedestal Base

Personalization cost extra.','Premier Crystal Clock on Black Pedestal Base

Personalization cost extra.','<p>Premier Crystal Clock on Black Pedestal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/CRY053-0df6a50c.png']::text[],array['']::text[],'[{"name":"Size","values":["5 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/clocks-awards-cry053/',true),
(1838,1838,'acrylic-awards-8c5605','Acrylic Awards – 8C5605','8C5605',419,'simple',7800,7800,null,'7″ Blue Marble Arch Pop-In Acrylic with Gold Base

Personalization cost extra.','7″ Blue Marble Arch Pop-In Acrylic with Gold Base

Personalization cost extra.','<p>7&#8243; Blue Marble Arch Pop-In Acrylic with Gold Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C5605-b684888d.png']::text[],array['']::text[],'[{"name":"Size","values":["3\" X 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-8c5605/',true),
(1836,1836,'acrylic-awards-8c5604b','Acrylic Awards – 8C5604B','8C5604B',419,'simple',3650,3650,null,'7″ Clear Corners Pop-In Acrylic with Gold Pedestal Base

Personalization cost extra.','7″ Clear Corners Pop-In Acrylic with Gold Pedestal Base

Personalization cost extra.','<p>7&#8243; Clear Corners Pop-In Acrylic with Gold Pedestal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C5604B-1645424a.png']::text[],array['']::text[],'[{"name":"Size","values":["3\" X 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-8c5604b/',true),
(1834,1834,'acrylic-awards-8c5604a','Acrylic Awards – 8C5604A','8C5604A',419,'simple',3600,3600,null,'6″ Clear Peak Pop-In Acrylic with Black Pedestal Base

Personalization cost extra.','6″ Clear Peak Pop-In Acrylic with Black Pedestal Base

Personalization cost extra.','<p>6&#8243; Clear Peak Pop-In Acrylic with Black Pedestal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C5604A-22283553.png']::text[],array['']::text[],'[{"name":"Size","values":["3\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-8c5604a/',true),
(1832,1832,'acrylic-awards-8c5603b','Acrylic Awards – 8C5603B','8C5603B',419,'simple',3650,3650,null,'7″ Clear Corners Pop-In Acrylic with Gold Pedestal Base

Personalization cost extra.','7″ Clear Corners Pop-In Acrylic with Gold Pedestal Base

Personalization cost extra.','<p>7&#8243; Clear Corners Pop-In Acrylic with Gold Pedestal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C5603B-880383d4.png']::text[],array['']::text[],'[{"name":"Size","values":["3\" X 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-8c5603b/',true),
(1830,1830,'acrylic-awards-8c5603a','Acrylic Awards – 8C5603A','8C5603A',419,'simple',2550,2550,null,'6″ Clear Corners Pop-In Acrylic with Gold Pedestal Base

Personalization cost extra.','6″ Clear Corners Pop-In Acrylic with Gold Pedestal Base

Personalization cost extra.','<p>6&#8243; Clear Corners Pop-In Acrylic with Gold Pedestal Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C5603A-c971371a.png']::text[],array['']::text[],'[{"name":"Size","values":["3\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-8c5603a/',true),
(1828,1828,'acrylic-awards-8c5602b','Acrylic Awards – 8C5602B','8C5602B',419,'simple',2900,2900,null,'7″ Clear Triangle Pop-In Acrylic with Black Base

Personalization cost extra.','7″ Clear Triangle Pop-In Acrylic with Black Base

Personalization cost extra.','<p>7&#8243; Clear Triangle Pop-In Acrylic with Black Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C5602B-41c51418.png']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-8c5602b/',true),
(1826,1826,'acrylic-awards-8c5602a','Acrylic Awards – 8C5602A','8C5602A',419,'simple',2800,2800,null,'6″ Clear Triangle Pop-In Acrylic with Black Base

Personalization cost extra.','6″ Clear Triangle Pop-In Acrylic with Black Base

Personalization cost extra.','<p>6&#8243; Clear Triangle Pop-In Acrylic with Black Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C5602A-84b4335e.png']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-8c5602a/',true),
(1824,1824,'acrylic-awards-8c5601b','Acrylic Awards – 8C5601B','8C5601B',419,'simple',2400,2400,null,'7″ Clear Prism Pop-In Acrylic with Black Base

Personalization cost extra.','7″ Clear Prism Pop-In Acrylic with Black Base

Personalization cost extra.','<p>7&#8243; Clear Prism Pop-In Acrylic with Black Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C5601B-3e9c5f46.png']::text[],array['']::text[],'[{"name":"Size","values":["3\" X 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-8c5601b/',true),
(1822,1822,'acrylic-awards-8c5601a','Acrylic Awards – 8C5601A','8C5601A',419,'simple',2350,2350,null,'6″ Clear Prism Pop-In Acrylic with Black Base

Personalization cost extra.','6″ Clear Prism Pop-In Acrylic with Black Base

Personalization cost extra.','<p>6&#8243; Clear Prism Pop-In Acrylic with Black Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/8C5601A-78882e00.png']::text[],array['']::text[],'[{"name":"Size","values":["3\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-8c5601a/',true),
(1820,1820,'acrylic-awards-wea3s','Acrylic Awards – WEA3S','WEA3S',419,'simple',7800,7800,null,'Silver Wave Edge Acrylic

Personalization cost extra.','Silver Wave Edge Acrylic

Personalization cost extra.','<p>Silver Wave Edge Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WEA3S-c5a817c7.png']::text[],array['']::text[],'[{"name":"Size","values":["6\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-wea3s/',true),
(1818,1818,'acrylic-awards-wea3g','Acrylic Awards – WEA3G','WEA3G',419,'simple',7800,7800,null,'Gold Wave Edge Acrylic

Personalization cost extra.','Gold Wave Edge Acrylic

Personalization cost extra.','<p>Gold Wave Edge Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WEA3G-ea9aaa3d.png']::text[],array['']::text[],'[{"name":"Size","values":["6\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-wea3g/',true),
(1816,1816,'acrylic-awards-wea3bu','Acrylic Awards – WEA3BU','WEA3BU',419,'simple',7800,7800,null,'Blue Wave Edge Acrylic

Personalization cost extra.','Blue Wave Edge Acrylic

Personalization cost extra.','<p>Blue Wave Edge Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WEA3BU-4b429840.png']::text[],array['']::text[],'[{"name":"Size","values":["6\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-wea3bu/',true),
(1814,1814,'acrylic-awards-wea2s','Acrylic Awards – WEA2S','WEA2S',419,'simple',6300,6300,null,'Silver Wave Edge Acrylic

Personalization cost extra.','Silver Wave Edge Acrylic

Personalization cost extra.','<p>Silver Wave Edge Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WEA2S-96d0b544.png']::text[],array['']::text[],'[{"name":"Size","values":["5\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-wea2s/',true),
(1812,1812,'acrylic-awards-wea2g','Acrylic Awards – WEA2G','WEA2G',419,'simple',6300,6300,null,'Gold Wave Edge Acrylic

Personalization cost extra.','Gold Wave Edge Acrylic

Personalization cost extra.','<p>Gold Wave Edge Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WEA2G-3b9460f1.png']::text[],array['']::text[],'[{"name":"Size","values":["5\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-wea2g/',true),
(1810,1810,'acrylic-awards-wea2bu','Acrylic Awards – WEA2BU','WEA2BU',419,'simple',6300,6300,null,'Blue Wave Edge Acrylic

Personalization cost extra.','Blue Wave Edge Acrylic

Personalization cost extra.','<p>Blue Wave Edge Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WEA2BU-02f46d0f.png']::text[],array['']::text[],'[{"name":"Size","values":["5\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-wea2bu/',true),
(1808,1808,'acrylic-awards-wea1s','Acrylic Awards – WEA1S','WEA1S',419,'simple',5200,5200,null,'Silver Wave Edge Acrylic

Personalization cost extra.','Silver Wave Edge Acrylic

Personalization cost extra.','<p>Silver Wave Edge Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WEA1S-ff59df49.png']::text[],array['']::text[],'[{"name":"Size","values":["4\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-wea1s/',true),
(1806,1806,'acrylic-awards-wea1g','Acrylic Awards – WEA1G','WEA1G',419,'simple',5200,5200,null,'Gold Wave Edge Acryic

Personalization cost extra.','Gold Wave Edge Acryic

Personalization cost extra.','<p>Gold Wave Edge Acryic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WEA1G-a6ddf6b7.png']::text[],array['']::text[],'[{"name":"Size","values":["4\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-wea1g/',true),
(1804,1804,'acrylic-awards-wea1bu','Acrylic Awards – WEA1BU','WEA1BU',419,'simple',5200,5200,null,'Blue Wave Edge Acrylic

Personalization cost extra.','Blue Wave Edge Acrylic

Personalization cost extra.','<p>Blue Wave Edge Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/WEA1BU-bcefa849.png']::text[],array['']::text[],'[{"name":"Size","values":["4\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-wea1bu/',true),
(1802,1802,'acrylic-awards-tba3s','Acrylic Awards – TBA3S','TBA3S',419,'simple',8000,8000,null,'Silver Tribute Acrylic

Personalization cost extra.','Silver Tribute Acrylic

Personalization cost extra.','<p>Silver Tribute Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TBA3S-4996ca2c.png']::text[],array['']::text[],'[{"name":"Size","values":["3\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tba3s/',true),
(1800,1800,'acrylic-awards-tba3g','Acrylic Awards – TBA3G','TBA3G',419,'simple',8000,8000,null,'Gold Tribute Acrylic

Personalization cost extra.','Gold Tribute Acrylic

Personalization cost extra.','<p>Gold Tribute Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TBA3G-528b6843.png']::text[],array['']::text[],'[{"name":"Size","values":["3\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tba3g/',true),
(1798,1798,'acrylic-awards-tba3bu','Acrylic Awards – TBA3BU','TBA3BU',419,'simple',8000,8000,null,'Blue Tribute Acrylic

Personalization cost extra.','Blue Tribute Acrylic

Personalization cost extra.','<p>Blue Tribute Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TBA3BU-2f8ebb51.png']::text[],array['']::text[],'[{"name":"Size","values":["3\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tba3bu/',true),
(1796,1796,'acrylic-awards-tba2s','Acrylic Awards – TBA2S','TBA2S',419,'simple',7200,7200,null,'Silver Tribute Acrylic

Personalization cost extra.','Silver Tribute Acrylic

Personalization cost extra.','<p>Silver Tribute Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TBA2S-d4499670.png']::text[],array['']::text[],'[{"name":"Size","values":["2 3/4\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tba2s/',true),
(1794,1794,'acrylic-awards-tba2g','Acrylic Awards – TBA2G','TBA2G',419,'simple',7200,7200,null,'Gold Tribute Acrylic

Personalization cost extra.','Gold Tribute Acrylic

Personalization cost extra.','<p>Gold Tribute Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TBA2G-18cdfc26.png']::text[],array['']::text[],'[{"name":"Size","values":["2 3/4\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tba2g/',true),
(1792,1792,'acrylic-awards-tba2bu','Acrylic Awards – TBA2BU','TBA2BU',419,'simple',7200,7200,null,'Blue Tribute Acrylic

Personalization cost extra.','Blue Tribute Acrylic

Personalization cost extra.','<p>Blue Tribute Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TBA2BU-6dbbdefd.png']::text[],array['']::text[],'[{"name":"Size","values":["2 3/4\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tba2bu/',true),
(1790,1790,'acrylic-awards-tba1s','Acrylic Awards – TBA1S','TBA1S',419,'simple',6800,6800,null,'Silver Tribute Acrylic

Personalization cost extra.','Silver Tribute Acrylic

Personalization cost extra.','<p>Silver Tribute Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TBA1S-8e0f488f.png']::text[],array['']::text[],'[{"name":"Size","values":["2 3/4\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tba1s/',true),
(1788,1788,'acrylic-awards-tba1g','Acrylic Awards – TBA1G','TBA1G',419,'simple',6800,6800,null,'Gold Tribute Acrylic

Personalization cost extra.','Gold Tribute Acrylic

Personalization cost extra.','<p>Gold Tribute Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TBA1G-e040fa58.png']::text[],array['']::text[],'[{"name":"Size","values":["2 3/4\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tba1g/',true),
(1786,1786,'acrylic-awards-tba1bu','Acrylic Awards – TBA1BU','TBA1BU',419,'simple',6800,6800,null,'Blue Tribute Acrylic

Personalization cost extra.','Blue Tribute Acrylic

Personalization cost extra.','<p>Blue Tribute Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TBA1BU-4446208e.png']::text[],array['']::text[],'[{"name":"Size","values":["2 3/4\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tba1bu/',true),
(1784,1784,'acrylic-awards-tac58rbw','Acrylic Awards – TAC58RBW','TAC58RBW',419,'simple',12100,12100,null,'8″ x 5 1/2″ Rainbow Acrylic Crescent

Personalization cost extra.','8″ x 5 1/2″ Rainbow Acrylic Crescent

Personalization cost extra.','<p>8&#8243; x 5 1/2&#8243; Rainbow Acrylic Crescent</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TAC58RBW-136e48ed.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 5 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tac58rbw/',true),
(1782,1782,'acrylic-awards-tac58gd','Acrylic Awards – TAC58GD','TAC58GD',419,'simple',12100,12100,null,'8″ x 5 1/2″ Gold Acrylic Crescent

Personalization cost extra.','8″ x 5 1/2″ Gold Acrylic Crescent

Personalization cost extra.','<p>8&#8243; x 5 1/2&#8243; Gold Acrylic Crescent</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TAC58GD-97c1842d.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 5 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tac58gd/',true),
(1780,1780,'acrylic-awards-tac58bu','Acrylic Awards – TAC58BU','TAC58BU',419,'simple',12100,12100,null,'8″ x 5 1/2″ Blue Acrylic Crescent

Personalization cost extra.','8″ x 5 1/2″ Blue Acrylic Crescent

Personalization cost extra.','<p>8&#8243; x 5 1/2&#8243; Blue Acrylic Crescent</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TAC58BU-355921b9.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 5 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tac58bu/',true),
(1778,1778,'acrylic-awards-tac47rbw','Acrylic Awards – TAC47RBW','TAC47RBW',419,'simple',8500,8500,null,'7″ x 4 1/2″ Rainbow Acrylic Crescent

Personalization cost extra.','7″ x 4 1/2″ Rainbow Acrylic Crescent

Personalization cost extra.','<p>7&#8243; x 4 1/2&#8243; Rainbow Acrylic Crescent</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TAC47RBW-ecace783.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 4 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tac47rbw/',true),
(1776,1776,'acrylic-awards-tac47gd','Acrylic Awards – TAC47GD','TAC47GD',419,'simple',8500,8500,null,'7″ x 4 1/2″ Gold Acrylic Crescent

Personalization cost extra.','7″ x 4 1/2″ Gold Acrylic Crescent

Personalization cost extra.','<p>7&#8243; x 4 1/2&#8243; Gold Acrylic Crescent</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TAC47GD-3a4147fe.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 4 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tac47gd/',true),
(1774,1774,'acrylic-awards-tac47bu','Acrylic Awards – TAC47BU','TAC47BU',419,'simple',8500,8500,null,'7″ x 4 1/2″ Blue Acrylic Crescent

Personalization cost extra.','7″ x 4 1/2″ Blue Acrylic Crescent

Personalization cost extra.','<p>7&#8243; x 4 1/2&#8243; Blue Acrylic Crescent</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TAC47BU-c689f08e.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 4 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tac47bu/',true),
(1772,1772,'acrylic-awards-tac35rbw','Acrylic Awards – TAC35RBW','TAC35RBW',419,'simple',6650,6650,null,'5″ x 3 1/2″ Rainbow Acrylic Crescent

Personalization cost extra.','5″ x 3 1/2″ Rainbow Acrylic Crescent

Personalization cost extra.','<p>5&#8243; x 3 1/2&#8243; Rainbow Acrylic Crescent</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TAC35RBW-4c588aa8.jpg']::text[],array['']::text[],'[{"name":"Size","values":["5\" x 3 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tac35rbw/',true),
(1770,1770,'acrylic-awards-tac35gd','Acrylic Awards – TAC35GD','TAC35GD',419,'simple',6650,6650,null,'5″ x 3 1/2″ Gold Acrylic Crescent

Personalization cost extra.','5″ x 3 1/2″ Gold Acrylic Crescent

Personalization cost extra.','<p>5&#8243; x 3 1/2&#8243; Gold Acrylic Crescent</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TAC35GD-ec6a7e1b.jpg']::text[],array['']::text[],'[{"name":"Size","values":["5\" x 3 1/2\" x 1\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tac35gd/',true),
(1768,1768,'acrylic-awards-tac35bu','Acrylic Awards – TAC35BU','TAC35BU',419,'simple',6650,6650,null,'5″ x 3 1/2″ Blue Acrylic Crescent

Personalization cost extra.','5″ x 3 1/2″ Blue Acrylic Crescent

Personalization cost extra.','<p>5&#8243; x 3 1/2&#8243; Blue Acrylic Crescent</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/TAC35BU-fd8f4697.jpg']::text[],array['']::text[],'[{"name":"Size","values":["5\" x 3 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-tac35bu/',true),
(1766,1766,'acrylic-awards-ssp911rm','Acrylic Awards – SSP911RM','SSP911RM',419,'simple',11000,11000,null,'9″ x 11″ Red Marble Shooting Star Acrylic Plaque

Personalization cost extra.','9″ x 11″ Red Marble Shooting Star Acrylic Plaque

Personalization cost extra.','<p>9&#8243; x 11&#8243; Red Marble Shooting Star Acrylic Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SSP911RM-35a6a314.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 11\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-ssp911rm/',true),
(1764,1764,'acrylic-awards-ssp911gm','Acrylic Awards – SSP911GM','SSP911GM',419,'simple',11000,11000,null,'9″ x 11″ Green Marble Shooting Star Acrylic Plaque

Personalization cost extra.','9″ x 11″ Green Marble Shooting Star Acrylic Plaque

Personalization cost extra.','<p>9&#8243; x 11&#8243; Green Marble Shooting Star Acrylic Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SSP911GM-444e71ce.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 11\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-ssp911gm/',true),
(1762,1762,'acrylic-awards-ssp911bm','Acrylic Awards – SSP911BM','SSP911BM',419,'simple',11000,11000,null,'9″ x 11″ Blue Marble Shooting Star Acrylic Plaque

Personalization cost extra.','9″ x 11″ Blue Marble Shooting Star Acrylic Plaque

Personalization cost extra.','<p>9&#8243; x 11&#8243; Blue Marble Shooting Star Acrylic Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SSP911BM-06a39e05.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9\" x 11\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-ssp911bm/',true),
(1760,1760,'acrylic-awards-ssp810rm','Acrylic Awards – SSP810RM','SSP810RM',419,'simple',10000,10000,null,'8″ x 10″ Red Marble Shooting Star Acrylic Plaque

Personalization cost extra.','8″ x 10″ Red Marble Shooting Star Acrylic Plaque

Personalization cost extra.','<p>8&#8243; x 10&#8243; Red Marble Shooting Star Acrylic Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SSP810RM-72eccfd0.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\" Red"]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-ssp810rm/',true),
(1758,1758,'acrylic-awards-ssp810gm','Acrylic Awards – SSP810GM','SSP810GM',419,'simple',10000,10000,null,'8″ x 10″ Green Marble Shooting Star Acrylic Plaque

Personalization cost extra.','8″ x 10″ Green Marble Shooting Star Acrylic Plaque

Personalization cost extra.','<p>8&#8243; x 10&#8243; Green Marble Shooting Star Acrylic Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SSP810GM-155e8bf4.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\"x10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-ssp810gm/',true),
(1756,1756,'acrylic-awards-ssp810bm','Acrylic Awards – SSP810BM','SSP810BM',419,'simple',10000,10000,null,'8″ x 10″ Blue Marble Shooting Star Acrylic Plaque

Personalization cost extra.','8″ x 10″ Blue Marble Shooting Star Acrylic Plaque

Personalization cost extra.','<p>8&#8243; x 10&#8243; Blue Marble Shooting Star Acrylic Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SSP810BM-86fc7600.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8\" x 10\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-ssp810bm/',true),
(1754,1754,'acrylic-awards-ssp79rm','Acrylic Awards – SSP79RM','SSP79RM',419,'simple',8500,8500,null,'7″ x 9″ Red Marble Shooting Star Acrylic Plaque

Personalization cost extra.','7″ x 9″ Red Marble Shooting Star Acrylic Plaque

Personalization cost extra.','<p>7&#8243; x 9&#8243; Red Marble Shooting Star Acrylic Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SSP79RM-86fe6a33.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-ssp79rm/',true),
(1752,1752,'acrylic-awards-ssp79gm','Acrylic Awards – SSP79GM','SSP79GM',419,'simple',8500,8500,null,'7″ x 9″ Green Marble Shooting Star Acrylic Plaque

Personalization cost extra.','7″ x 9″ Green Marble Shooting Star Acrylic Plaque

Personalization cost extra.','<p>7&#8243; x 9&#8243; Green Marble Shooting Star Acrylic Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SSP79GM-9fddf700.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-ssp79gm/',true),
(1750,1750,'acrylic-awards-ssp79bm','Acrylic Awards – SSP79BM','SSP79BM',419,'simple',8500,8500,null,'7″ x 9″ Blue Marble Shooting Star Acrylic Plaque

Personalization cost extra.','7″ x 9″ Blue Marble Shooting Star Acrylic Plaque

Personalization cost extra.','<p>7&#8243; x 9&#8243; Blue Marble Shooting Star Acrylic Plaque</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SSP79BM-70c60aea.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\" x 9\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-ssp79bm/',true),
(1748,1748,'acrylic-awards-shs3rm','Acrylic Awards – SHS3RM','SHS3RM',419,'simple',13300,13300,null,'4 1/2″ x 6 3/4″ Red Marble Rounded Shooting Star Acrylic

Personalization cost extra.','4 1/2″ x 6 3/4″ Red Marble Rounded Shooting Star Acrylic

Personalization cost extra.','<p>4 1/2&#8243; x 6 3/4&#8243; Red Marble Rounded Shooting Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SHS3RM-0218c97e.jpg']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 6 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-shs3rm/',true),
(1746,1746,'acrylic-awards-shs3gm','Acrylic Awards – SHS3GM','SHS3GM',419,'simple',13300,13300,null,'4 1/2″ x 6 3/4″ Green Marble Rounded Shooting Star Acrylic

Personalization cost extra.','4 1/2″ x 6 3/4″ Green Marble Rounded Shooting Star Acrylic

Personalization cost extra.','<p>4 1/2&#8243; x 6 3/4&#8243; Green Marble Rounded Shooting Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SHS3GM-68d2d0fa.jpg']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 6 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-shs3gm/',true),
(1744,1744,'acrylic-awards-shs3bm','Acrylic Awards – SHS3BM','SHS3BM',419,'simple',13300,13300,null,'4 1/2″ x 7 3/4″ Blue Marble Rounded Shooting Star Acrylic

Personalization cost extra.','4 1/2″ x 7 3/4″ Blue Marble Rounded Shooting Star Acrylic

Personalization cost extra.','<p>4 1/2&#8243; x 7 3/4&#8243; Blue Marble Rounded Shooting Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SHS3BM-222be4d4.jpg']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 6 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-shs3bm/',true),
(1742,1742,'acrylic-awards-shs2rm','Acrylic Awards – SHS2RM','SHS2RM',419,'simple',12200,12200,null,'4 1/2″ x 6 3/4″ Red Marble Rounded Shooting Star Acrylic

Personalization cost extra.','4 1/2″ x 6 3/4″ Red Marble Rounded Shooting Star Acrylic

Personalization cost extra.','<p>4 1/2&#8243; x 6 3/4&#8243; Red Marble Rounded Shooting Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SHS2RM-cc88b78c.jpg']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 6 3/4\" B"]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-shs2rm/',true),
(1740,1740,'acrylic-awards-shs2gm','Acrylic Awards – SHS2GM','SHS2GM',419,'simple',12200,12200,null,'4 1/2″ x 6 3/4″ Green Marble Rounded Shooting Star Acrylic

Personalization cost extra.','4 1/2″ x 6 3/4″ Green Marble Rounded Shooting Star Acrylic

Personalization cost extra.','<p>4 1/2&#8243; x 6 3/4&#8243; Green Marble Rounded Shooting Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SHS2GM-76719966.jpg']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 6 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-shs2gm/',true),
(1738,1738,'acrylic-awards-shs2bm','Acrylic Awards – SHS2BM','SHS2BM',419,'simple',12200,12200,null,'4 1/2″ x 6 3/4″ Blue Marble Rounded Shooting Star Acrylic

Personalization cost extra.','4 1/2″ x 6 3/4″ Blue Marble Rounded Shooting Star Acrylic

Personalization cost extra.','<p>4 1/2&#8243; x 6 3/4&#8243; Blue Marble Rounded Shooting Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SHS2BM-dfe05531.jpg']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 6 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-shs2bm/',true),
(1736,1736,'acrylic-awards-shs1rm','Acrylic Awards – SHS1RM','SHS1RM',419,'simple',11200,11200,null,'4 1/2″ x 6″ Red Marble Rounded Shooting Star Acrylic

Personalization cost extra.','4 1/2″ x 6″ Red Marble Rounded Shooting Star Acrylic

Personalization cost extra.','<p>4 1/2&#8243; x 6&#8243; Red Marble Rounded Shooting Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SHS1RM-6ef3bb82.jpg']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-shs1rm/',true),
(1734,1734,'acrylic-awards-shs1gm','Acrylic Awards – SHS1GM','SHS1GM',419,'simple',11200,11200,null,'4 1/2″ x 6″ Green Marble Rounded Shooting Star Acrylic

Personalization cost extra.','4 1/2″ x 6″ Green Marble Rounded Shooting Star Acrylic

Personalization cost extra.','<p>4 1/2&#8243; x 6&#8243; Green Marble Rounded Shooting Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SHS1GM-e8703472.jpg']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-shs1gm/',true),
(1732,1732,'acrylic-awards-shs1bm','Acrylic Awards – SHS1BM','SHS1BM',419,'simple',11200,11200,null,'4 1/2″ x 6″ Blue Marble Rounded Shooting Star Acrylic

Personalization cost extra.','4 1/2″ x 6″ Blue Marble Rounded Shooting Star Acrylic

Personalization cost extra.','<p>4 1/2&#8243; x 6&#8243; Blue Marble Rounded Shooting Star Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SHS1BM-4aa6c33f.jpg']::text[],array['']::text[],'[{"name":"Size","values":["4 1/2\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-shs1bm/',true),
(1730,1730,'acrylic-awards-scm3s','Acrylic Awards – SCM3S','SCM3S',419,'simple',7300,7300,null,'Silver Star Column Acrylic

Personalization cost extra.','Silver Star Column Acrylic

Personalization cost extra.','<p>Silver Star Column Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SCM3S-7e4637e6.png']::text[],array['']::text[],'[{"name":"Size","values":["8 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-scm3s/',true),
(1728,1728,'acrylic-awards-scm3g','Acrylic Awards – SCM3G','SCM3G',419,'simple',7300,7300,null,'Gold Star Column Acrylic

Personalization cost extra.','Gold Star Column Acrylic

Personalization cost extra.','<p>Gold Star Column Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SCM3G-1f463694.png']::text[],array['']::text[],'[{"name":"Size","values":["8 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-scm3g/',true),
(1726,1726,'acrylic-awards-scm3bu','Acrylic Awards – SCM3BU','SCM3BU',419,'simple',7300,7300,null,'Blue Star Column Acrylic

Personalization cost extra.','Blue Star Column Acrylic

Personalization cost extra.','<p>Blue Star Column Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SCM3BU-4ae41c9a.png']::text[],array['']::text[],'[{"name":"Size","values":["8 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-scm3bu/',true),
(1724,1724,'acrylic-awards-scm2s','Acrylic Awards – SCM2S','SCM2S',419,'simple',6300,6300,null,'Silver Star Column Acrylic

Personalization cost extra.','Silver Star Column Acrylic

Personalization cost extra.','<p>Silver Star Column Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SCM2S-3229b7c0.png']::text[],array['']::text[],'[{"name":"Size","values":["7 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-scm2s/',true),
(1722,1722,'acrylic-awards-scm2g','Acrylic Awards – SCM2G','SCM2G',419,'simple',6300,6300,null,'Gold Star Column Acrylic

Personalization cost extra.','Gold Star Column Acrylic

Personalization cost extra.','<p>Gold Star Column Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SCM2G-428ebcec.png']::text[],array['']::text[],'[{"name":"Size","values":["7 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-scm2g/',true),
(1720,1720,'acrylic-awards-scm2bu','Acrylic Awards – SCM2BU','SCM2BU',419,'simple',6300,6300,null,'Blue Star Column Acrylic

Personalization cost extra.','Blue Star Column Acrylic

Personalization cost extra.','<p>Blue Star Column Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SCM2BU-22ee3913.png']::text[],array['']::text[],'[{"name":"Size","values":["7 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-scm2bu/',true),
(1718,1718,'acrylic-awards-scm1s','Acrylic Awards – SCM1S','SCM1S',419,'simple',5500,5500,null,'Silver Star Column Acrylic

Personalization cost extra.','Silver Star Column Acrylic

Personalization cost extra.','<p>Silver Star Column Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SCM1S-a063cada.png']::text[],array['']::text[],'[{"name":"Size","values":["6 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-scm1s/',true),
(1716,1716,'acrylic-awards-scm1g','Acrylic Awards – SCM1G','SCM1G',419,'simple',5500,5500,null,'Gold Star Column Acrylic

Personalization cost extra.','Gold Star Column Acrylic

Personalization cost extra.','<p>Gold Star Column Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SCM1G-a3b2bb89.png']::text[],array['']::text[],'[{"name":"Size","values":["6 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-scm1g/',true),
(1714,1714,'acrylic-awards-scm1bu','Acrylic Awards – SCM1BU','SCM1BU',419,'simple',5500,5500,null,'Blue Star Column Acrylic

Personalization cost extra.','Blue Star Column Acrylic

Personalization cost extra.','<p>Blue Star Column Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/SCM1BU-0b28c687.png']::text[],array['']::text[],'[{"name":"Size","values":["6 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-scm1bu/',true),
(1712,1712,'acrylic-awards-rms8ss','Acrylic Awards – RMS8SS','RMS8SS',419,'simple',10600,10600,null,'8″ Stars & Stripes Marble Rounded Premier Acrylic

Personalization cost extra.','8″ Stars & Stripes Marble Rounded Premier Acrylic

Personalization cost extra.','<p>8&#8243; Stars &amp; Stripes Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS8SS-476432d5.jpg']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms8ss/',true),
(1710,1710,'acrylic-awards-rms8rm','Acrylic Awards – RMS8RM','RMS8RM',419,'simple',10600,10600,null,'8″ Red Marble Rounded Premier Acrylic

Personalization cost extra.','8″ Red Marble Rounded Premier Acrylic

Personalization cost extra.','<p>8&#8243; Red Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS8RM-09250a55.jpg']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms8rm/',true),
(1708,1708,'acrylic-awards-rms8gm','Acrylic Awards – RMS8GM','RMS8GM',419,'simple',10600,10600,null,'8″ Green Marble Rounded Premier Acrylic

Personalization cost extra.','8″ Green Marble Rounded Premier Acrylic

Personalization cost extra.','<p>8&#8243; Green Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS8GM-64e5c284.jpg']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms8gm/',true),
(1706,1706,'acrylic-awards-rms8bm','Acrylic Awards – RMS8BM','RMS8BM',419,'simple',10600,10600,null,'8″ Green Marble Rounded Premier Acrylic

Personalization cost extra.','8″ Green Marble Rounded Premier Acrylic

Personalization cost extra.','<p>8&#8243; Green Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS8BM-a1e3c4d7.jpg']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms8bm/',true),
(1704,1704,'acrylic-awards-rms7ss','Acrylic Awards – RMS7SS','RMS7SS',419,'simple',7800,7800,null,'7″ Green Marble Rounded Premier Acrylic

Personalization cost extra.','7″ Green Marble Rounded Premier Acrylic

Personalization cost extra.','<p>7&#8243; Green Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS7SS-cf4d7ab1.jpg']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms7ss/',true),
(1702,1702,'acrylic-awards-rms7rm','Acrylic Awards – RMS7RM','RMS7RM',419,'simple',7800,7800,null,'7″ Red Marble Rounded Premier Acrylic

Personalization cost extra.','7″ Red Marble Rounded Premier Acrylic

Personalization cost extra.','<p>7&#8243; Red Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS7RM-124f3818.jpg']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms7rm/',true),
(1700,1700,'acrylic-awards-rms7gm','Acrylic Awards – RMS7GM','RMS7GM',419,'simple',7800,7800,null,'7″ Green Marble Rounded Premier Acrylic

Personalization cost extra.','7″ Green Marble Rounded Premier Acrylic

Personalization cost extra.','<p>7&#8243; Green Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS7GM-b45c58cd.jpg']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms7gm/',true),
(1698,1698,'acrylic-awards-rms7bm','Acrylic Awards – RMS7BM','RMS7BM',419,'simple',7800,7800,null,'7″ Blue Marble Rounded Premier Acrylic

Personalization cost extra.','7″ Blue Marble Rounded Premier Acrylic

Personalization cost extra.','<p>7&#8243; Blue Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS7BM-6a1257ca.jpg']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms7bm/',true),
(1696,1696,'acrylic-awards-rms6ss','Acrylic Awards – RMS6SS','RMS6SS',419,'simple',8900,8900,null,'6″ Stars & Stripes Marble Rounded Premier Acrylic

Personalization cost extra.','6″ Stars & Stripes Marble Rounded Premier Acrylic

Personalization cost extra.','<p>6&#8243; Stars &amp; Stripes Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS6SS-5b1252f2.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms6ss/',true),
(1694,1694,'acrylic-awards-rms6rm','Acrylic Awards – RMS6RM','RMS6RM',419,'simple',8900,8900,null,'6″ Red Marble Rounded Premier Acrylic

Personalization cost extra.','6″ Red Marble Rounded Premier Acrylic

Personalization cost extra.','<p>6&#8243; Red Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS6RM-b3bf1262.jpg']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms6rm/',true),
(1692,1692,'acrylic-awards-rms6gm','Acrylic Awards – RMS6GM','RMS6GM',419,'simple',8900,8900,null,'6″ Green Marble Rounded Premier Acrylic

Personalization cost extra.','6″ Green Marble Rounded Premier Acrylic

Personalization cost extra.','<p>6&#8243; Green Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS6GM-7958d965.jpg']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 6"]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms6gm/',true),
(1690,1690,'acrylic-awards-rms6bm','Acrylic Awards – RMS6BM','RMS6BM',419,'simple',8900,8900,null,'6″ Blue Marble Rounded Premier Acrylic

Personalization cost extra.','6″ Blue Marble Rounded Premier Acrylic

Personalization cost extra.','<p>6&#8243; Blue Marble Rounded Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/RMS6BM-d265e6d3.jpg']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-rms6bm/',true),
(1688,1688,'acrylic-awards-pta43','Acrylic Awards – PTA43','PTA43',419,'simple',13600,13600,null,'9 1/2″ Diamond Prestige Acrylic with Rosewood Piano Finish Base

Personalization cost extra.','9 1/2″ Diamond Prestige Acrylic with Rosewood Piano Finish Base

Personalization cost extra.','<p>9 1/2&#8243; Diamond Prestige Acrylic with Rosewood Piano Finish Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PTA43-9575ea3b.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-pta43/',true),
(1686,1686,'acrylic-awards-pta41','Acrylic Awards – PTA41','PTA41',419,'simple',11000,11000,null,'8 1/2″ Diamond Prestige Acrylic with Rosewood Piano Finish Base

Personalization cost extra.','8 1/2″ Diamond Prestige Acrylic with Rosewood Piano Finish Base

Personalization cost extra.','<p>8 1/2&#8243; Diamond Prestige Acrylic with Rosewood Piano Finish Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PTA41-66a6c0a4.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8 1/2\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-pta41/',true),
(1684,1684,'acrylic-awards-pta23','Acrylic Awards – PTA23','PTA23',419,'simple',11000,11000,null,'9 3/4″ Rectangle Prestige Acrylic with Rosewood Piano Finish Base

Personalization cost extra.','9 3/4″ Rectangle Prestige Acrylic with Rosewood Piano Finish Base

Personalization cost extra.','<p>9 3/4&#8243; Rectangle Prestige Acrylic with Rosewood Piano Finish Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PTA23-bb7fa5d0.jpg']::text[],array['']::text[],'[{"name":"Size","values":["9 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-pta23/',true),
(1682,1682,'acrylic-awards-pta22','Acrylic Awards – PTA22','PTA22',419,'simple',10800,10800,null,'8 3/4″ Rectangle Prestige Acrylic with Rosewood Piano Finish Base

Personalization cost extra.','8 3/4″ Rectangle Prestige Acrylic with Rosewood Piano Finish Base

Personalization cost extra.','<p>8 3/4&#8243; Rectangle Prestige Acrylic with Rosewood Piano Finish Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PTA22-8b438eed.jpg']::text[],array['']::text[],'[{"name":"Size","values":["8 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-pta22/',true),
(1680,1680,'acrylic-awards-pta21','Acrylic Awards – PTA21','PTA21',419,'simple',9600,9600,null,'7 3/4″ Rectangle Prestige Acrylic with Rosewood Piano Finish Base

Personalization cost extra.','7 3/4″ Rectangle Prestige Acrylic with Rosewood Piano Finish Base

Personalization cost extra.','<p>7 3/4&#8243; Rectangle Prestige Acrylic with Rosewood Piano Finish Base</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/PTA21-833c1c6b.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7 3/4\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-pta21/',true),
(1678,1678,'acrylic-awards-oct7rm','Acrylic Awards – OCT7RM','OCT7RM',419,'simple',9000,9000,null,'7″ Red Marble Octagon Premier Acrylic

Personalization cost extra.','7″ Red Marble Octagon Premier Acrylic

Personalization cost extra.','<p>7&#8243; Red Marble Octagon Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT7RM-a4f98e08.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct7rm/',true),
(1676,1676,'acrylic-awards-oct7gm','Acrylic Awards – OCT7GM','OCT7GM',419,'simple',9000,9000,null,'7″ Green Marble Octagon Acrylic

Personalization cost extra.','7″ Green Marble Octagon Acrylic

Personalization cost extra.','<p>7&#8243; Green Marble Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT7GM-4254f861.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct7gm/',true),
(1674,1674,'acrylic-awards-oct7gd','Acrylic Awards – OCT7GD','OCT7GD',419,'simple',10200,10200,null,'7″ Gold Octagon Acrylic

Personalization cost extra.','7″ Gold Octagon Acrylic

Personalization cost extra.','<p>7&#8243; Gold Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT7GD-c9efd208.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct7gd/',true),
(1672,1672,'acrylic-awards-oct7bu','Acrylic Awards – OCT7BU','OCT7BU',419,'simple',10200,10200,null,'7″ Blue Octagon Acrylic

Personalization cost extra.','7″ Blue Octagon Acrylic

Personalization cost extra.','<p>7&#8243; Blue Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT7BU-625df2ec.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct7bu/',true),
(1670,1670,'acrylic-awards-oct7bm','Acrylic Awards – OCT7BM','OCT7BM',419,'simple',9000,9000,null,'7″ Blue Marble Octagon Acrylic

Personalization cost extra.','7″ Blue Marble Octagon Acrylic

Personalization cost extra.','<p>7&#8243; Blue Marble Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT7BM-7f2be618.jpg']::text[],array['']::text[],'[{"name":"Size","values":["7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct7bm/',true),
(1668,1668,'acrylic-awards-oct6rm','Acrylic Awards – OCT6RM','OCT6RM',419,'simple',9650,9650,null,'6″ Red Marble Octagon Premier Acrylic

Personalization cost extra.','6″ Red Marble Octagon Premier Acrylic

Personalization cost extra.','<p>6&#8243; Red Marble Octagon Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT6RM-24d3d8b8.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct6rm/',true),
(1666,1666,'acrylic-awards-oct6gm','Acrylic Awards – OCT6GM','OCT6GM',419,'simple',9650,9650,null,'6″ Green Marble Octagon Acrylic

Personalization cost extra.','6″ Green Marble Octagon Acrylic

Personalization cost extra.','<p>6&#8243; Green Marble Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT6GM-d662d4fd.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6''"]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct6gm/',true),
(1664,1664,'acrylic-awards-oct6gd','Acrylic Awards – OCT6GD','OCT6GD',419,'simple',8600,8600,null,'6″ Gold Octagon Acrylic

Personalization cost extra.','6″ Gold Octagon Acrylic

Personalization cost extra.','<p>6&#8243; Gold Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT6GD-c907815c.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct6gd/',true),
(1662,1662,'acrylic-awards-oct6bu','Acrylic Awards – OCT6BU','OCT6BU',419,'simple',8600,8600,null,'6″ Blue Octagon Acrylic

Personalization cost extra.','6″ Blue Octagon Acrylic

Personalization cost extra.','<p>6&#8243; Blue Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT6BU-d307ce35.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct6bu/',true),
(1660,1660,'acrylic-awards-oct6bm','Acrylic Awards – OCT6BM','OCT6BM',419,'simple',9650,9650,null,'6″ Blue Marble Octagon Acrylic

Personalization cost extra.','6″ Blue Marble Octagon Acrylic

Personalization cost extra.','<p>6&#8243; Blue Marble Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT6BM-45c86e65.jpg']::text[],array['']::text[],'[{"name":"Size","values":["6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct6bm/',true),
(1658,1658,'acrylic-awards-oct5rm','Acrylic Awards – OCT5RM','OCT5RM',419,'simple',8050,8050,null,'5″ Red Marble Octagon Premier Acrylic

Personalization cost extra.','5″ Red Marble Octagon Premier Acrylic

Personalization cost extra.','<p>5&#8243; Red Marble Octagon Premier Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT5RM-c6b0a7b6.jpg']::text[],array['']::text[],'[{"name":"Size","values":["5\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct5rm/',true),
(1656,1656,'acrylic-awards-oct5gm','Acrylic Awards – OCT5GM','OCT5GM',419,'simple',8050,8050,null,'5″ Green Marble Octagon Acrylic

Personalization cost extra.','5″ Green Marble Octagon Acrylic

Personalization cost extra.','<p>5&#8243; Green Marble Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT5GM-2bee02bd.jpg']::text[],array['']::text[],'[{"name":"Size","values":["5\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct5gm/',true),
(1654,1654,'acrylic-awards-oct5gd','Acrylic Awards – OCT5GD','OCT5GD',419,'simple',6850,6850,null,'5″ Gold Octagon Acrylic

Personalization cost extra.','5″ Gold Octagon Acrylic

Personalization cost extra.','<p>5&#8243; Gold Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT5GD-754281df.jpg']::text[],array['']::text[],'[{"name":"Size","values":["5''"]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct5gd/',true),
(1652,1652,'acrylic-awards-oct5bu','Acrylic Awards – OCT5BU','OCT5BU',419,'simple',6850,6850,null,'5″ Blue Octagon Acrylic

Personalization cost extra.','5″ Blue Octagon Acrylic

Personalization cost extra.','<p>5&#8243; Blue Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT5BU-ffde71cb.jpg']::text[],array['']::text[],'[{"name":"Size","values":["5\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct5bu/',true),
(1650,1650,'acrylic-awards-oct5bm','Acrylic Awards – OCT5BM','OCT5BM',419,'simple',8050,8050,null,'5″ Blue Marble Octagon Acrylic

Personalization cost extra.','5″ Blue Marble Octagon Acrylic

Personalization cost extra.','<p>5&#8243; Blue Marble Octagon Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/OCT5BM-7ae6db9a.jpg']::text[],array['']::text[],'[{"name":"Size","values":["5\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-oct5bm/',true),
(1648,1648,'acrylic-awards-mr63s','Acrylic Awards – MR63S','MR63S',419,'simple',7300,7300,null,'5″ x 7″ Silver Apex Mirage Acrylic

Personalization cost extra.','5″ x 7″ Silver Apex Mirage Acrylic

Personalization cost extra.','<p>5&#8243; x 7&#8243; Silver Apex Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR63S-7efd4ee3.png']::text[],array['']::text[],'[{"name":"Size","values":["5\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr63s/',true),
(1646,1646,'acrylic-awards-mr63g','Acrylic Awards – MR63G','MR63G',419,'simple',7300,7300,null,'5″ x 7″ Gold Apex Mirage Acrylic

Personalization cost extra.','5″ x 7″ Gold Apex Mirage Acrylic

Personalization cost extra.','<p>5&#8243; x 7&#8243; Gold Apex Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR63G-87ca6338.png']::text[],array['']::text[],'[{"name":"Size","values":["5\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr63g/',true),
(1644,1644,'acrylic-awards-mr63bu','Acrylic Awards – MR63BU','MR63BU',419,'simple',7300,7300,null,'5″ x 7″ Blue Apex Mirage Acrylic

Personalization cost extra.','5″ x 7″ Blue Apex Mirage Acrylic

Personalization cost extra.','<p>5&#8243; x 7&#8243; Blue Apex Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR63BU-4b15ad3c.png']::text[],array['']::text[],'[{"name":"Size","values":["5\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr63bu/',true),
(1642,1642,'acrylic-awards-mr62s','Acrylic Awards – MR62S','MR62S',419,'simple',5800,5800,null,'4 1/4″ x 6″ Silver Apex Mirage Acrylic

Personalization cost extra.','4 1/4″ x 6″ Silver Apex Mirage Acrylic

Personalization cost extra.','<p>4 1/4&#8243; x 6&#8243; Silver Apex Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR62S-f7eef41b.png']::text[],array['']::text[],'[{"name":"Size","values":["4 1/4\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr62s/',true),
(1640,1640,'acrylic-awards-mr62g','Acrylic Awards – MR62G','MR62G',419,'simple',5800,5800,null,'4 1/4″ x 6″ Gold Apex Mirage Acrylic

Personalization cost extra.','4 1/4″ x 6″ Gold Apex Mirage Acrylic

Personalization cost extra.','<p>4 1/4&#8243; x 6&#8243; Gold Apex Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR62G-c5dc4596.png']::text[],array['']::text[],'[{"name":"Size","values":["4 1/4\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr62g/',true),
(1638,1638,'acrylic-awards-mr62bu','Acrylic Awards – MR62BU','MR62BU',419,'simple',5800,5800,null,'4 1/4″ x 6″ Blue Apex Mirage Acrylic

Personalization cost extra.','4 1/4″ x 6″ Blue Apex Mirage Acrylic

Personalization cost extra.','<p>4 1/4&#8243; x 6&#8243; Blue Apex Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR62BU-70c6d9b3.png']::text[],array['']::text[],'[{"name":"Size","values":["4 1/4\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr62bu/',true),
(1636,1636,'acrylic-awards-mr61s','Acrylic Awards – MR61S','MR61S',419,'simple',4500,4500,null,'3 1/2″ x 5″ Silver Apex Mirage Acrylic

Personalization cost extra.','3 1/2″ x 5″ Silver Apex Mirage Acrylic

Personalization cost extra.','<p>3 1/2&#8243; x 5&#8243; Silver Apex Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR61S-ff61377a.png']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 5\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr61s/',true),
(1634,1634,'acrylic-awards-mr61g','Acrylic Awards – MR61G','MR61G',419,'simple',4500,4500,null,'3 1/2″ x 5″ Gold Apex Mirage Acrylic

Personalization cost extra.','3 1/2″ x 5″ Gold Apex Mirage Acrylic

Personalization cost extra.','<p>3 1/2&#8243; x 5&#8243; Gold Apex Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR61G-290acdac.png']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 5\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr61g/',true),
(1632,1632,'acrylic-awards-mr61bu','Acrylic Awards – MR61BU','MR61BU',419,'simple',4500,4500,null,'3 1/2″ x 5″ Blue Apex Mirage Acrylic

Personalization cost extra.','3 1/2″ x 5″ Blue Apex Mirage Acrylic

Personalization cost extra.','<p>3 1/2&#8243; x 5&#8243; Blue Apex Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR61BU-9c052e80.png']::text[],array['']::text[],'[{"name":"Size","values":["3 1/2\" x 5\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr61bu/',true),
(1630,1630,'acrylic-awards-mr44g','Acrylic Awards – MR44G','MR44G',419,'simple',9500,9500,null,'6 x 8 Gold Jewel Mirage Acrylic

Personalization cost extra.','6 x 8 Gold Jewel Mirage Acrylic

Personalization cost extra.','<p>6 x 8 Gold Jewel Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR44G-58cb1f1b.png']::text[],array['']::text[],'[{"name":"Size","values":["6\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr44g/',true),
(1628,1628,'acrylic-awards-mr44bu','Acrylic Awards – MR44BU','MR44BU',419,'simple',9500,9500,null,'6 x 8 Blue Jewel Mirage Acrylic

Personalization cost extra.','6 x 8 Blue Jewel Mirage Acrylic

Personalization cost extra.','<p>6 x 8 Blue Jewel Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR44BU-5e04b950.png']::text[],array['']::text[],'[{"name":"Size","values":["6\" x 8\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr44bu/',true),
(1626,1626,'acrylic-awards-mr43g','Acrylic Awards – MR43G','MR43G',419,'simple',6900,6900,null,'5″ x 7″ Gold Jewel Mirage Acrylic

Personalization cost extra.','5″ x 7″ Gold Jewel Mirage Acrylic

Personalization cost extra.','<p>5&#8243; x 7&#8243; Gold Jewel Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR43G-07a3fedf.png']::text[],array['']::text[],'[{"name":"Size","values":["5\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr43g/',true),
(1624,1624,'acrylic-awards-mr43bu','Acrylic Awards – MR43BU','MR43BU',419,'simple',6900,6900,null,'5″ x 7″ Blue Jewel Mirage Acrylic

Personalization cost extra.','5″ x 7″ Blue Jewel Mirage Acrylic

Personalization cost extra.','<p>5&#8243; x 7&#8243; Blue Jewel Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR43BU-9c80b8b1.png']::text[],array['']::text[],'[{"name":"Size","values":["5\" x 7\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr43bu/',true),
(1622,1622,'acrylic-awards-mr42g','Acrylic Awards – MR42G','MR42G',419,'simple',5400,5400,null,'4 1/4″ x 6″ Gold Jewel Mirage Acrylic

Personalization cost extra.','4 1/4″ x 6″ Gold Jewel Mirage Acrylic

Personalization cost extra.','<p>4 1/4&#8243; x 6&#8243; Gold Jewel Mirage Acrylic</p>
<p>Personalization cost extra.</p>',array['https://kornfieldonline.com/wp-content/uploads/2024/04/MR42G-284cfc19.png']::text[],array['']::text[],'[{"name":"Size","values":["4 1/4\" x 6\""]}]'::jsonb,true,'https://kornfieldonline.com/product/acrylic-awards-mr42g/',true)
on conflict (id) do update set woo_id = excluded.woo_id, slug = excluded.slug, name = excluded.name, sku = excluded.sku, category_id = excluded.category_id, woo_type = excluded.woo_type, base_price_cents = excluded.base_price_cents, regular_price_cents = excluded.regular_price_cents, sale_price_cents = excluded.sale_price_cents, short_description = excluded.short_description, description = excluded.description, description_html = excluded.description_html, images = excluded.images, image_alts = excluded.image_alts, options = excluded.options, in_stock = excluded.in_stock, woo_url = excluded.woo_url, active = excluded.active;
commit;
