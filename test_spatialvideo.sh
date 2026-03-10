# CUDA_HOME=$CONDA_PREFIX PYTHONPATH=$(pwd) python cosmos_predict1/diffusion/inference/gen3c_single_image_cam.py \
#     --checkpoint_dir /data-nas/models/cosmos/cosmos_predict1 \
#     --input_image_path /data-nas/data/experiments/zhenqing/DiffSynth-Studio/debug_wan_vace_data_0124/L4D5119S403B0ENDOR2ZKZAUWJSJCLUFX6TNJPA8/reference_rgb.png \
#     --video_save_folder /data-nas/data/experiments/zhenqing/GEN3C/results_spatialvideo  \
#     --given_traj_path /data-nas/data/experiments/zhenqing/DiffSynth-Studio/debug_wan_vace_data_0124/L4D5119S403B0ENDOR2ZKZAUWJSJCLUFX6TNJPA8/cameras.npz \
#     --video_save_name test_single_image \
#     --save_buffer \
#     --guidance 1 \
#     --foreground_masking
BATCH_INPUT_FILEPATH=$1
OUTPUT_FOLDER=$2
start_index=$3
end_index=$4

# conda activate lyra
eval "$(conda shell.bash hook)"
conda activate lyra
# pip install moge dependency
pip install --no-deps /data-nas/data/experiments/zhenqing/MoGe/
pip install /data-nas/data/experiments/zhenqing/utils3d/

CUDA_HOME=$CONDA_PREFIX PYTHONPATH=$(pwd) python cosmos_predict1/diffusion/inference/gen3c_single_image_cam.py \
    --checkpoint_dir /data-nas/models/cosmos/cosmos_predict1 \
    --batch_input_path $BATCH_INPUT_FILEPATH \
    --video_save_folder $OUTPUT_FOLDER  \
    --start_index $start_index \
    --end_index $end_index \
    --save_buffer \
    --guidance 1 \
    --foreground_masking