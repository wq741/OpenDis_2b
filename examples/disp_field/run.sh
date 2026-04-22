#!/bin/bash
#SBATCH --partition=comp
#SBATCH --job-name=disp_field
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=48
#SBATCH --time=02:00:00
#SBATCH --mail-type=END,FAIL

BASE=/data/home/dg000246c/OpenDis_2b
BUILD_DIR=$BASE/build
BIN=$BUILD_DIR/bin/exadis_disp_field
OUT_DIR=$BASE/examples/disp_field/output

module purge
module load miniforge/25.3.1
source activate opendis_cpu

# 如果可执行文件不存在，先编译
if [ ! -f "$BIN" ]; then
    echo "未找到可执行文件，开始编译..."
    mkdir -p $BUILD_DIR
    cd $BUILD_DIR
    cmake $BASE/core/exadis \
        -DCMAKE_BUILD_TYPE=Release
    make exadis_disp_field -j48
fi

# 运行
mkdir -p $OUT_DIR
cd $OUT_DIR

echo "开始计算位移场..."
$BIN

echo "计算完成，结果保存在: $OUT_DIR/displacement_field.dat"
