#!/usr/bin/perl
use strict;
use warnings;
use List::Util qw(shuffle);

# Crear un array de ejemplo
my @array = (1..10);

print "Array original: @array\n";

# Manipular el array: invertir, duplicar elementos, y mezclar
@array = reverse @array;
print "Array invertido: @array\n";

@array = map { $_ * 2 } @array;
print "Array duplicado: @array\n";

@array = shuffle @array;
print "Array mezclado: @array\n";

# Guardar el array manipulado en un archivo con nombre aleatorio
my $filename = "manipulated_array_" . int(rand(10000)) . ".txt";
open my $fh, '>', $filename or die "No se pudo abrir el archivo '$filename': $!";
print $fh "Array manipulado: @array\n";
close $fh;

print "El array manipulado ha sido guardado en: $filename\n";