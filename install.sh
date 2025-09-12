#!/bin/bash
set -e  # 遇到错误立即退出

# 打包
python3 setup.py sdist

# 安装
cd dist
pip install ./pyparallelproj*.tar.gz
cd ..

# 覆盖 __init__.py
PYPARALLELPROJ_LIB="$CONDA_PREFIX/lib/python3.12/site-packages/pyparallelproj"

if [ -d "$PYPARALLELPROJ_LIB" ]; then
    echo "Overwriting __init__.py in $PYPARALLELPROJ_LIB"
    cp __init__.py "$PYPARALLELPROJ_LIB"
else
    echo "Error: $PYPARALLELPROJ_LIB not found!"
    exit 1
fi