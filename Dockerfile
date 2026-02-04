# Custom vLLM image with transformers 5.0 for GLM-4.7-Flash support
FROM vllm/vllm-openai:nightly

# Force install transformers 5.0.0rc3 which has glm4_moe_lite architecture support
# Using --force-reinstall to override the vLLM dependency constraint
RUN pip install --force-reinstall --no-deps transformers==5.0.0rc3 && \
    pip install tokenizers huggingface_hub safetensors

# Verify installation
RUN python3 -c "import transformers; print(f'Transformers version: {transformers.__version__}')"

# Expose the API port
EXPOSE 8000

# Default entrypoint for vLLM OpenAI-compatible server
ENTRYPOINT ["python3", "-m", "vllm.entrypoints.openai.api_server"]