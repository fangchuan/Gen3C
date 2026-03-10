python cosmos_predict1/diffusion/inference/gen3c_single_image.py  \
       --checkpoint_dir /data-nas/models/cosmos/cosmos_predict1  \
       --input_image_path /data-nas/data/experiments/zhenqing/DiffSynth-Studio/debug_wan_vace_data_0124/L4D5119S403B0ENDOR2ZKZAUWJSJCLUFX6TNJPA8/reference_rgb.png   \
       --video_save_folder /data-nas/data/experiments/zhenqing/GEN3C/results_demo  \
       --video_save_name test_single_image   \
       --save_buffer \
       --guidance 1  --foreground_masking