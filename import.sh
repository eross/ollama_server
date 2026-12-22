# script for installing all my favorite models.

export OLAMA_HOST="${OLAMA_HOST:-0.0.0.0:1143}"
# For wsl2 use 172.xx.xx.xx
# Use the netstat -rn returned gateway address (usually ends in 0.1)
ollama pull devstral-small-2:24b
#ollama pull gpt-oss:20b
ollama pull qwen3.5:9b
ollama pull qwen3.5:4b
ollama pull qwen3.5:2b
ollama pull qwen3:8b
ollama pull qwen3:14b
ollama pull qwen3:4b
ollama pull mistral
ollama pull hf.co/IFM/K2-Horizon-7B-GGUF:Q5_K_M
ollama pull hf.co/ccore/Qwen3.5-4B-3D-Coder:Q4_K_M
ollama pull hf.co/abenzerps/NeoHorse-1-9B-Uncensored-GSQ-RCO-GGUF:IQ3_M
ollama pull hf.co/empero-ai/Qwen3.8-4B-Distill-GGUF:Q4_K_M
ollama pull hf.co/empero-ai/Qwen3.8-4B-Distill-GGUF:Q8_0
ollama pull hf.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF:Q8_0
ollama cp hf.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF:Q8_0 qwen2.5_preferred
ollama pull hf.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-4GB:Q4_K_M
ollama pull hf.co/ISTA-DASLab/Qwen3.8-27B-GSQ-RCO-GGUF:IQ2_S
ollama pull hf.co/Nanbeige/Nanbeige4.3-3B-GGUF:Q4_K_M
ollama create -f models/nanbeige.model nanbeig4.3
ollama pull hf.co/ornith-ai/Ornith-1.5-9B-GGUF:Q4_K_M 
ollama pull hf.co/HauhauCS/Gemma-4-E4B-Uncensored-HauhauCS-Aggressive:Q4_K_M
ollama cp hf.co/HauhauCS/Gemma-4-E4B-Uncensored-HauhauCS-Aggressive:Q4_K_M gemma_aggressive
ollama pull hf.co/unsloth/Muse-Glimmer-1.5-30B-GGUF:UD-IQ2_XXS
ollama create -f muse-glimmer-1.5 muse_glimmer_1.5




ollama pull hf.co/nvidia/NVIDIA-Nemotron-3-Nano-4B-GGUF:Q4_K_M
ollama cp hf.co/nvidia/NVIDIA-Nemotron-3-Nano-4B-GGUF:Q4_K_M nemotron
ollama pull hf.co/unsloth/gemma-4-26B-A4B-it-GGUF:UD-IQ2_M
ollama cp hf.co/unsloth/gemma-4-26B-A4B-it-GGUF:UD-IQ2_M gemma-4M:26b
ollama pull hf.co/unsloth/gemma-4-26B-A4B-it-GGUF:UD-IQ2_XXS
ollama cp hf.co/unsloth/gemma-4-26B-A4B-it-GGUF:UD-IQ2_XXS gemma-4XXS:26b

# Base GGUF required by models/qwen3-coder.model
ollama pull hf.co/m4ven/Qwen3-Coder-30B-A3B-Instruct-Q3_K_M-GGUF:Q3_K_M
ollama create -f models/qwen3-coder.model qwen3-coder-30b:q2_k_m

ollama create -f models/big_qwen.model big_qwen




