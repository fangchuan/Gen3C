import os
import sys
import json
import pandas as pd
from typing import Dict, List



def read_prompts_from_file(prompt_file: str) -> List[Dict[str, str]]:
    """Read prompts from a JSONL file where each line is a dict with 'prompt' key and optionally 'visual_input' key.

    Args:
        prompt_file (str): Path to JSONL file containing prompts

    Returns:
        List[Dict[str, str]]: List of prompt dictionaries
    """
    prompts = []
    with open(prompt_file, "r") as f:
        for line in f:
            prompt_dict = json.loads(line.strip())
            prompts.append(prompt_dict)
    return prompts

if __name__ == "__main__":
    # spatialvideo_test_split_file = "/data-nas/data/dataset/open_source/RealEstate10K/DFoT_processed_data/datasets/real-estate-10k/test_256_150/process_re10k_wan_vace_data/metadata_wan_funcontrol_captioned.csv"
    # spatialvideo_test_split_file = "/data-nas/data/dataset/open_source/DL3DV-10K/benchmark_140_process_dl3dv_wan_vace_data/metadata_wan_funcontrol_captioned.csv"
    spatialvideo_test_split_file = "/data-nas/data/dataset/qunhe/SpatialVideo/test_v3/process_wan_vace_data/metadata_wan_funcontrol_captioned.csv"
    output_jsonl_file = "/data-nas/data/experiments/zhenqing/GEN3C/spatialvideo_test_split_v3.jsonl"
    
    # Read the spatial video test data
    df = pd.read_csv(spatialvideo_test_split_file)
    
    # Write to a jsonl file to match the format of read_prompts_from_file
    with open(output_jsonl_file, "w") as f:
        for idx, row in df.iterrows():
            ref_img_path = row["reference_image"]
            ref_cameras_path = os.path.dirname(ref_img_path) + "/cameras.npz"
            prompt_data = {
                "prompt": str(row["prompt"]),
                "visual_input": str(ref_img_path),
                "given_cameras_path": str(ref_cameras_path)
            }
            print(f"Writing prompt {idx}: ref_img_path:{ref_img_path}, ref_cameras_path:{ref_cameras_path}")
            f.write(json.dumps(prompt_data) + "\n")
            
    print(f"Successfully converted {len(df)} lines to {output_jsonl_file}")
    