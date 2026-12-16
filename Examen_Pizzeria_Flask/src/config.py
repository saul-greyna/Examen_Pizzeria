import os


class DevelopmentConfig:
    DEBUG = os.getenv("FLASK_DEBUG", "1") == "1"

    # En Docker el host es el servicio `db`; sin Docker queda localhost.
    MYSQL_HOST = os.getenv("MYSQL_HOST", "localhost")
    MYSQL_PORT = int(os.getenv("MYSQL_PORT", "3306"))
    MYSQL_USER = os.getenv("MYSQL_USER", "root")
    MYSQL_PASSWORD = os.getenv("MYSQL_PASSWORD", "")
    MYSQL_DB = os.getenv("MYSQL_DB", "pizzeria")
    MYSQL_CURSORCLASS = "Cursor"


config = {"development": DevelopmentConfig}
