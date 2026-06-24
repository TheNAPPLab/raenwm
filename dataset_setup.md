# Adding New Datasets (Go Stanford & Huron) to RAE-NWM

To add the newly downloaded `go_stanford` and `huron` datasets to the training pipeline, you'll need to follow three main steps:

### 1. Data Placement & Preprocessing
Make sure your datasets are correctly structured in the `data` and `data_splits` directories. 
You can use the data-wrangling scripts from the NoMaD/GNM repositories (e.g., `process_bags.py`) to process raw rosbags into the required image/trajectory format.

Your folder structure must look like this:
```text
raenwm/
├── data/
│   ├── go_stanford/       <-- Processed images and traj_data.pkl
│   └── huron/             <-- Processed images and traj_data.pkl
└── data_splits/
    ├── go_stanford/
    │   ├── train/         <-- Contains traj_names.txt
    │   └── test/          <-- Contains traj_names.txt
    └── huron/
        ├── train/         <-- Contains traj_names.txt
        └── test/          <-- Contains traj_names.txt
```

### 2. Update `data_config.yaml`
The dataset needs to be registered with its specific `metric_waypoint_spacing`. 
I have automatically added `huron` to `config/data_config.yaml` for you (Note: `go_stanford` is already present).

*⚠️ Important: Please verify the correct `metric_waypoint_spacing` value for `huron` based on how the dataset was recorded.*

### 3. Update Training Configuration
To actually include these datasets during the training process, they need to be listed under the `datasets:` section in your training configuration file (e.g., `config/raenwm.yaml`). 

I have automatically appended `go_stanford` and `huron` to the datasets list in `config/raenwm.yaml` for you.

When you start training with `python train.py --config config/raenwm.yaml ...`, the model will now load data from all the specified datasets, including `go_stanford` and `huron`!


# Run
python train.py   --config config/recon.yaml   --epochs 50   --global-seed 42   --log-every 100   --ckpt-every 5000   --eval-every 1000   --torch-compile 1   --is-quadro

python train.py   --config config/raenwm.yaml   --epochs 50   --global-seed 42   --log-every 100   --ckpt-every 5000   --eval-every 1000   --torch-compile 1   --is-quadro