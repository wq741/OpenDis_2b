#!/bin/bash
# 编译 exadis_disp_field 工具
# 在平台上第一次运行前先执行这个脚本

BASE=/data/home/dg000246c/OpenDis_2b
BUILD_DIR=$BASE/build

module purge
module load miniforge/25.3.1
source activate opendis_cpu

mkdir -p $BUILD_DIR
cd $BUILD_DIR

cmake $BASE/core/exadis \
    -DCMAKE_BUILD_TYPE=Release \
    -DEXADIS_BUILD_TOOLS=ON

make exadis_disp_field -j48

echo "编译完成，可执行文件位于: $BUILD_DIR/bin/exadis_disp_field"
