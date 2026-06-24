import pickle
import numpy as np

with open('data/go_stanford/no23vc_11_0/traj_data.pkl', 'rb') as f:
    traj_data = pickle.load(f)

for k, v in traj_data.items():
    print(f"Key: {k}")
    v_new = np.array(v.tolist(), dtype=float)
    if len(v_new.shape) == 3 and v_new.shape[2] == 1:
        v_new = v_new.squeeze(2)
    print("tolist worked. New shape:", v_new.shape)
    print("-" * 20)

with open('data/sacson/Dec-12-2022-bww8_00000000_0/traj_data.pkl', 'rb') as f:
    sacson_data = pickle.load(f)
for k, v in sacson_data.items():
    print(f"Sacson Key: {k}")
    v_new = np.array(v.tolist(), dtype=float)
    if len(v_new.shape) == 3 and v_new.shape[2] == 1:
        v_new = v_new.squeeze(2)
    print("tolist worked. New shape:", v_new.shape)

