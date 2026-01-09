from itsdangerous import URLSafeTimedSerializer
from config import secret_key,salt

#encodeing serializer
def endata(data):
    serializer=URLSafeTimedSerializer(secret_key)
    return serializer.dumps(data,salt=salt)


    #decodeing serializer
def dndata(data):
    serializer=URLSafeTimedSerializer(secret_key)
    return serializer.loads(data,salt=salt)