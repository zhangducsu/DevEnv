#!/usr/bin/env perl
# 生物信息学Perl示例
# 演示基本的序列处理

use strict;
use warnings;

print "=" x 50 . "\n";
print "  Perl 生物信息学环境验证\n";
print "=" x 50 . "\n\n";

# 序列处理示例
my $sequence = "ATGCGATCGATCGATCGATCG";

print "[序列分析]\n";
print "  原始序列: $sequence\n";
print "  序列长度: " . length($sequence) . "\n";

# 计算GC含量
my $gc_count = ($sequence =~ tr/GCgc//);
my $gc_content = ($gc_count / length($sequence)) * 100;
printf "  GC含量: %.1f%%\n", $gc_content;

# 互补链
my %complement = (
    'A' => 'T', 'T' => 'A', 'G' => 'C', 'C' => 'G'
);
my $complement = join('', map { $complement{$_} // $_ } split(//, $sequence));
print "  互补链: $complement\n";

# 反向互补
my $reverse_complement = reverse($complement);
print "  反向互补: $reverse_complement\n";

print "\n" . "=" x 50 . "\n";
print "  Perl环境工作正常！\n";
print "=" x 50 . "\n";
