arena --loglevel info submit pytorch  \
    --toleration 'all' \
    --namespace mri \
    --name zhenqing-debug-gen3c \
    --gpus 1 \
    --workers 1 \
    --cpu 20 \
    --memory 100Gi \
    --data-dir /data-nas:/data-nas \
    --data-dir /data-high-nas:/data-high-nas \
    --image registry.qunhequnhe.com/mri/lyra:v2 \
    --image-pull-policy  Always \
    --working-dir=/workspace \
    --sync-mode git \
    --sync-source https://gitlab.qunhequnhe.com/zhenqing/Spatial3DV.git \
    --sync-branch develop \
    --clean-task-policy None \
    --shell "bash" \
    "env;
cd /data-nas/data/experiments/zhenqing/GEN3C/;
echo \$PWD;

pip config set global.index-url https://mirrors.aliyun.com/pypi/simple;


pip install --no-deps /data-nas/data/experiments/zhenqing/MoGe/;
pip install /data-nas/data/experiments/zhenqing/utils3d/;

sleep 344h
"