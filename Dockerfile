# uce-core — UCE 单细胞嵌入（Python + PyTorch + scanpy）
# 模型与源码放在 Galaxy PVC：/galaxy/server/database/config/uce（勿打入镜像）
#
# 在 Quay.io（或具备 Docker Hub 访问的 CI/构建机）构建并提交，无需本地构建：
#   cd /home/ubuntu/zhaoyiran/TOOL-Dockerfile/UCE/uce-core
#   docker build -t quay.io/1733295510/uce-core:V1.0.0 .
#   docker push quay.io/1733295510/uce-core:V1.0.0
#
# 同步到 Galaxy 集群镜像仓库（与 NHANES / EcoTyper 等工具一致）：
#   docker tag quay.io/1733295510/uce-core:V1.0.0 \
#     genaibase-cn-beijing.cr.volces.com/genaibase/uce-core:v1
#   docker push genaibase-cn-beijing.cr.volces.com/genaibase/uce-core:v1

FROM python:3.9-slim-bookworm

LABEL maintainer="1733295510 <1733295510@qq.com>"
LABEL org.opencontainers.image.title="uce-core"
LABEL org.opencontainers.image.description="UCE single-cell embedding: PyTorch, scanpy, accelerate, anndata."

ENV PIP_NO_CACHE_DIR=1 \
    PYTHONUNBUFFERED=1 \
    DEBIAN_FRONTEND=noninteractive \
    UCE_DATA_DIR=/galaxy/server/database/config/uce

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        libgomp1 \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --upgrade pip \
    && pip install \
        "numpy>=1.20.0" \
        "scipy>=1.7.0" \
        "pandas>=1.3.0" \
        "tqdm>=4.60.0" \
        "requests>=2.25.1" \
        "urllib3>=1.26.6" \
        "anndata>=0.8.0" \
        "scanpy>=1.8.0" \
        "accelerate>=0.10.0" \
    && pip install torch --index-url https://download.pytorch.org/whl/cpu

WORKDIR /work

RUN python3 -c "\
import torch; \
import scanpy; \
import accelerate; \
import anndata; \
print('uce-core OK: torch', torch.__version__, 'scanpy', scanpy.__version__)"

CMD ["python3", "--version"]
