from fastapi import FastAPI, UploadFile, File
from torchvision import models, transforms
from torchvision.models import resnet18, ResNet18_Weights
from PIL import Image
import torch

app = FastAPI()

# Loading a pretrained model
weights = ResNet18_Weights.IMAGENET1K_V1
model = resnet18(weights=weights)
model.eval()    # Ensures Consistency

# Preprocessing Pipeline
preprocess = weights.transforms()

# Class labels
labels = weights.meta["categories"]

# Create the API endpoint
@app.post("predict")
async def predict(file: UploadFile = File(...)):
    image = Image.open(file.file).convert("RGB")
    tensor = preprocess(image).unsqueeze(0)
    with torch.no_grad():
        outputs = model(tensor)
        predicted = outputs.argmax(1).item()
    
    return {"class": labels[predicted]}