#!/usr/bin/env python3
"""
生物信息学Python示例
演示numpy, pandas, biopython的基本使用
"""

import numpy as np
import pandas as pd
from Bio.Seq import Seq
from Bio.SeqUtils import gc_fraction

def main():
    print("=" * 50)
    print("  Python 生物信息学环境验证")
    print("=" * 50)
    
    # NumPy示例
    print("\n[NumPy] 版本:", np.__version__)
    arr = np.array([1, 2, 3, 4, 5])
    print(f"  数组示例: {arr}, 平均值: {arr.mean()}")
    
    # Pandas示例
    print("\n[Pandas] 版本:", pd.__version__)
    df = pd.DataFrame({
        'Gene': ['BRCA1', 'TP53', 'EGFR'],
        'Expression': [2.5, 3.1, 1.8]
    })
    print(f"  DataFrame示例:\n{df}")
    
    # BioPython示例
    print("\n[BioPython] 序列分析示例:")
    seq = Seq("ATGCGATCGATCGATCGATCG")
    print(f"  序列: {seq}")
    print(f"  GC含量: {gc_fraction(seq) * 100:.1f}%")
    print(f"  互补链: {seq.complement()}")
    print(f"  翻译: {seq.translate()}")
    
    print("\n" + "=" * 50)
    print("  所有Python库工作正常！")
    print("=" * 50)

if __name__ == "__main__":
    main()
