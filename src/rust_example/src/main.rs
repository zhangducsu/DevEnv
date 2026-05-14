// 生物信息学Rust示例
// 演示基本的序列处理

fn gc_content(seq: &str) -> f64 {
    let gc = seq.chars().filter(|&c| c == 'G' || c == 'C').count();
    (gc as f64 / seq.len() as f64) * 100.0
}

fn reverse_complement(seq: &str) -> String {
    let complement: std::collections::HashMap<char, char> = [
        ('A', 'T'), ('T', 'A'), ('G', 'C'), ('C', 'G')
    ].iter().cloned().collect();
    
    seq.chars()
        .rev()
        .map(|c| *complement.get(&c).unwrap_or(&c))
        .collect()
}

fn main() {
    println!("{}", "=".repeat(50));
    println!("  Rust 生物信息学环境验证");
    println!("{}", "=".repeat(50));
    println!();

    let sequence = "ATGCGATCGATCGATCGATCG";
    
    println!("[序列分析]");
    println!("  原始序列: {}", sequence);
    println!("  序列长度: {}", sequence.len());
    println!("  GC含量: {:.1}%", gc_content(sequence));
    println!("  反向互补: {}", reverse_complement(sequence));
    
    println!();
    println!("{}", "=".repeat(50));
    println!("  Rust环境工作正常！");
    println!("{}", "=".repeat(50));
}
