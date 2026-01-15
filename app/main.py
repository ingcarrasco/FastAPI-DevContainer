from fastapi import FastAPI
import datetime
app = FastAPI()

@app.get('/')
async def root():
    return {'message': 'I just hacked the matrix!'}

@app.get('/time')
async def time():
    time = datetime.datetime.now()
    return {'time': time.strftime("%H:%M:%S")}
