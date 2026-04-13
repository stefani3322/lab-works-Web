#!/usr/bin/perl
use strict;
use warnings;
use CGI qw(:standard);

print header(-type => 'text/html', -charset => 'UTF-8');

my $code = param('code');
my $name = param('name');

# Хеш (ассоциативный массив) цветов
my %colors = (
    "Red"    => "#FF0000",
    "Green"  => "#00FF00",
    "Blue"   => "#0000FF",
    "Yellow" => "#FFFF00",
    "Black"  => "#000000",
    "White"  => "#FFFFFF"
);

my $color_code = $colors{$name} || "#000000";

print <<HTML;
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Результат</title>
</head>
<body>

<h2>Результат выбора</h2>

<p>
Код цвета: <span style="color:$code; font-weight:bold;">$code</span>
</p>

<p>
Название цвета: <span style="color:$color_code; font-weight:bold;">$name</span>
</p>

<div style="width:200px; height:100px; background-color:$code; border:1px solid black;">
</div>

</body>
</html>
HTML