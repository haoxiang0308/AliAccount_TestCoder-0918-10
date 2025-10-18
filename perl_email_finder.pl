#!/usr/bin/perl
use strict;
use warnings;

# Регулярное выражение для поиска email-адресов
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Пример текста для поиска
my $text = "Контактные данные: john.doe\@example.com, jane.smith\@test.org, invalid-email и admin\@site.net";

# Найти все email-адреса в тексте
my @emails = $text =~ /$email_regex/g;

print "Найденные email-адреса:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# Если нужно обработать ввод из командной строки или файла:
while (<>) {
    my @found_emails = $_ =~ /$email_regex/g;
    foreach my $email (@found_emails) {
        print "$email\n";
    }
}