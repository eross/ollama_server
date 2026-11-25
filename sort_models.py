import json

def sort_models(file_path):
    with open(file_path, 'r') as f:
        data = json.load(f)

    if 'providers' in data:
        for provider_name, provider_info in data['providers'].items():
            if 'models' in provider_info:
                # Sort models by name or id. I'll use name as it's more likely to be the intended alphabetical order.
                # Actually, the user asked for "all the models in alphabetical order". 
                # Looking at the JSON, the models are objects within a list.
                # I will sort the list of models based on their "name" property.
                provider_info['models'].sort(key=lambda x: x.get('name', ''))

    with open(file_path, 'w') as f:
        json.dump(data, f, indent=2)

if __name__ == "__main__":
    import sys
    if len(sys.argv) < 2:
        print("Usage: python script.py <file_path>")
    else:
        sort_models(sys.argv[1])
