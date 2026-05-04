import logging
import sys
import json
from datetime import datetime

class StructuredLogger:
    def __init__(self, service_name: str):
        self.service_name = service_name
        self.logger = logging.getLogger(service_name)
        self.logger.setLevel(logging.INFO)
        
        handler = logging.StreamHandler(sys.stdout)
        self.logger.addHandler(handler)

    def info(self, message: str, **kwargs):
        log_entry = {
            "timestamp": datetime.utcnow().isoformat(),
            "level": "INFO",
            "service": self.service_name,
            "message": message,
            **kwargs
        }
        self.logger.info(json.dumps(log_entry))

    def error(self, message: str, **kwargs):
        log_entry = {
            "timestamp": datetime.utcnow().isoformat(),
            "level": "ERROR",
            "service": self.service_name,
            "message": message,
            **kwargs
        }
        self.logger.error(json.dumps(log_entry))

def get_logger(service_name: str) -> StructuredLogger:
    return StructuredLogger(service_name)
