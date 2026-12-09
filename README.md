[![Update](https://github.com/BMCV/galaxy-image-analysis-docker/actions/workflows/update.yml/badge.svg)](https://github.com/BMCV/galaxy-image-analysis-docker/actions/workflows/update.yml)
[![Build](https://github.com/BMCV/galaxy-image-analysis-docker/actions/workflows/build.yml/badge.svg)](https://github.com/BMCV/galaxy-image-analysis-docker/actions/workflows/build.yml)

# Docker Image for Galaxy Image Analysis

Galaxy Image Analysis: https://github.com/BMCV/galaxy-image-analysis

Updating the toolset:
```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python scripts/fetch-tools.py tools.yml --extra_tools_file extra_tools.yml --verbose
```

Building the image:
```bash
docker build -t galaxy-image-analysis .
```

Running the container:
```bash
 docker run --rm --privileged -p 8080:80 -p 8021:21 -p 8022:22 \
    kostrykin/galaxy-image-analysis:latest
 ```
or just `galaxy-image-analysis` for the locally built image.

To enable hardware acceleration using an NVIDIA GPU, also include the parameters `--gpus all -e NVIDIA_VISIBLE_DEVICES=all -e NVIDIA_DRIVER_CAPABILITIES=graphics,compute`. In that case, the full command line is:
```bash
 docker run --rm --privileged -p 8080:80 -p 8021:21 -p 8022:22 \
    --gpus all -e NVIDIA_VISIBLE_DEVICES=all -e NVIDIA_DRIVER_CAPABILITIES=graphics,compute \
    kostrykin/galaxy-image-analysis:latest
 ```

 You can also use the parameter `-e NATIVE_SPEC="--ntasks=1 --cpus-per-task=16 --share"` to specify the number of CPU cores allocated per task (16 in this example).

Also see the [instructions for the Galaxy base image](https://github.com/bgruening/docker-galaxy?tab=readme-ov-file#table-of-contents-). 
