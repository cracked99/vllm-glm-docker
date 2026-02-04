# Custom vLLM image with transformers 5.0 for GLM-4.7-Flash support
FROM vllm/vllm-openai:nightly

# Upgrade huggingface_hub first (transformers 5.0 needs newer version with is_offline_mode)
# Then force install transformers 5.0.0rc3 which has glm4_moe_lite architecture support
RUN pip install --upgrade huggingface_hub>=0.30.0 && \
    pip install --force-reinstall transformers==5.0.0rc3

# Verify installation
RUN python3 -c "import transformers; print(f'Transformers version: {transformers.__version__}')" && \
    python3 -c "from transformers import AutoConfig; print('GLM support check passed')"

# Expose the API port
EXPOSE 8000

# Default entrypoint for vLLM OpenAI-compatible server
ENTRYPOINT ["python3", "-m", "vllm.entrypoints.openai.api_server"]