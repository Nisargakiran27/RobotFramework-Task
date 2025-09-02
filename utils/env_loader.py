from dotenv import load_dotenv
import os, json
from robot.libraries.BuiltIn import BuiltIn

def load_env():
    load_dotenv()
    builtin = BuiltIn()

    # Load variables from .env
    for key in ["BROWSER","FNAME","LNAME","COMP_NAME","R_PASSWORD","RC_PASSWORD", "EMAIL","INVALID_EMAIL", "PASSWORD","EMPTY_PASSWORD","PRODUCT_NAME","CITY_NAME","ADDRESS1","PIN","MOBILE","CARD_NUM","MONTH","YEAR","CVV"]:
        builtin.set_global_variable(f"${{{key}}}", os.getenv(key))

    # Load variables from data.json
    base_dir = os.path.dirname(os.path.abspath(__file__))   # utils/
    config_path = os.path.join(base_dir, "..", "data.json")

    with open(config_path, "r") as f:
        config = json.load(f)
        for key, value in config.items():
            builtin.set_global_variable(f"${{{key}}}", value)

    # Debug print
    print("Loaded BASE_URL:", config.get("BASE_URL"))
