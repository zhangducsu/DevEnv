# 生物信息学R示例
# 演示tidyverse的基本使用

library(tidyverse)

cat("=" , rep("=", 49), "\n", sep="")
cat("  R 生物信息学环境验证\n")
cat("=" , rep("=", 49), "\n\n", sep="")

# 数据处理示例
cat("[Tidyverse] 数据处理示例:\n")
df <- tibble(
  Gene = c("BRCA1", "TP53", "EGFR", "MYC"),
  Expression = c(2.5, 3.1, 1.8, 4.2),
  P_value = c(0.001, 0.005, 0.023, 0.0001)
)

df_filtered <- df %>%
  filter(P_value < 0.01) %>%
  mutate(Significant = "Yes")

print(df_filtered)

# 简单可视化
cat("\n[ggplot2] 创建散点图...\n")
p <- ggplot(df, aes(x = Gene, y = Expression, fill = Gene)) +
  geom_bar(stat = "identity") +
  theme_minimal() +
  labs(title = "Gene Expression Levels")

print(p)

cat("\n" , "=" , rep("=", 48), "\n", sep="")
cat("  所有R库工作正常！\n")
cat("=" , rep("=", 49), "\n", sep="")
