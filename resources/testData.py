import random
import string


def generate_login(length: int = 8) -> str:
    chars = string.ascii_letters + string.digits
    return "".join(random.choice(chars) for _ in range(length))


def generate_password(length: int = 12) -> str:
    chars = string.ascii_letters + string.digits + string.punctuation
    return "".join(random.choice(chars) for _ in range(length))


login = generate_login(10)
password = generate_password(12)

login_yernar = "YernarReal"
password_yernar = "123456789"

baseUrl = "https://www.demoblaze.com/"
